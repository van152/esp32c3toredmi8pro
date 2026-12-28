/* H4 host transport and Central ISO HCI shim for the C3 v0.3 controller. */
#include "radio.h"
#include "esp_bt.h"
#include "esp_chip_info.h"
#include "esp_timer.h"
#include "driver/usb_serial_jtag.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "freertos/queue.h"

typedef struct { uint16_t n; uint8_t b[268]; } packet;
static QueueHandle_t incoming;
static volatile bool overflow;
static bool v2;
static uint8_t le_mask[8];
static struct {
    bool up,secure;
    uint16_t interval,timeout;
} acl[ACL_COUNT];

enum state { IDLE, PENDING, STARTING, OPEN, CLOSING };
typedef struct {
    cis_cfg cfg;
    enum state state;
    bool path;
    uint16_t expected,used,credits,seq;
    unsigned rejected;
    int64_t pending_until;
    uint8_t sdu[ISO_MTU];
} stream;
static stream streams[STREAMS];
static unsigned num;
static bool reset_pending;
static int64_t partial_time;

static void usb(const uint8_t *p,int n){
    while(n>0){
        int k=usb_serial_jtag_write_bytes(p,n,pdMS_TO_TICKS(100));
        if(k<=0){overflow=true;return;}
        p+=k;n-=k;
    }
}
// Vendor-specific event consumed by the local bridge, not by BTstack.
// Fixed-width numerical counters only; no traffic, addresses or key material.
void hci_trace(unsigned i,unsigned tag,unsigned a,unsigned b,unsigned c,unsigned d){
    if(reset_pending)return;
    uint8_t b4[25]={4,0xff,22,'C','3','I','S',tag,FIRST_CIS+i};
    uint32_t fields[]={a,b,c,d};
    memcpy(b4+9,fields,sizeof fields);
    usb(b4,sizeof b4);
}
static int receive(uint8_t *data,uint16_t n){
    if(!n || (data[0]!=2 && data[0]!=4))return 0;
    packet p;
    if(n>sizeof p.b){overflow=true;return 0;}
    p.n=n;memcpy(p.b,data,n);
    if(xQueueSend(incoming,&p,0)!=pdTRUE){
        if(!(n>3 && data[0]==4 && data[1]==62 && (data[3]==2 || data[3]==13)))overflow=true;
    }
    return 0;
}
static void ready(void){}
static esp_vhci_host_callback_t cb={.notify_host_recv=receive,.notify_host_send_available=ready};
static void complete(unsigned op,unsigned status,const void *ret,unsigned n){
    uint8_t b[32]={4,14,4+n,1,op,op>>8,status};
    if(n)memcpy(b+7,ret,n);
    usb(b,7+n);
}
static void status(unsigned op,unsigned code){
    uint8_t b[]={4,15,4,code,1,op,op>>8};
    usb(b,sizeof b);
}
void hci_credit(unsigned i,unsigned count){
    if(count && !reset_pending){
        uint8_t b[]={4,19,5,1,FIRST_CIS+i,0,count,count>>8};
        usb(b,sizeof b);
    }
}
static void flush(unsigned i){
    stream *s=&streams[i];
    s->path=false;
    iso_flush(i);
    hci_credit(i,s->credits);
    s->credits=s->used=s->expected=0;
}
static void stop(unsigned i){
    radio_cancel(i);flush(i);iso_stop(i);streams[i].state=IDLE;
}
static void clear_all(void){
    for(unsigned i=0;i<num;i++)stop(i);
    num=0;v2=false;wipe(acl,sizeof acl);wipe(streams,sizeof streams);
    memset(le_mask,0,sizeof le_mask);
}
void hci_established(unsigned i,unsigned code){
    if(i>=num || streams[i].state!=STARTING || reset_pending)return;
    stream *s=&streams[i];
    const cis_cfg *c=&s->cfg;
    uint8_t b[32]={4,62,29,25,code,FIRST_CIS+i,0};
    if(!code){
        s->state=OPEN;
        put24(b+7,c->group_us);put24(b+10,c->sync_us);
        put24(b+13,c->group_us+(c->ft-1)*10000);
        put24(b+16,c->group_us+(c->rx_ft-1)*10000);
        b[19]=c->phy;b[20]=c->rx_phy;b[21]=c->nse;b[22]=1;
        b[24]=c->ft;b[25]=c->rx_ft;
        put16(b+26,c->sdu);put16(b+30,8);
    }else stop(i);
    if(le_mask[3]&1)usb(b,sizeof b);
}
void hci_lost(unsigned i,unsigned reason){
    if(i>=num || reset_pending || streams[i].state==IDLE)return;
    if(streams[i].state==PENDING)streams[i].state=STARTING;
    if(streams[i].state==STARTING){hci_established(i,reason);return;}
    stop(i);
    uint8_t b[]={4,5,4,0,FIRST_CIS+i,0,reason};
    usb(b,sizeof b);
}
// Only ISO-originated loss may start TERM. Never echo a peer TERM or try
// LLCP on an ACL that has already disconnected. Keep STARTING for the
// failed CIS Established event; OPEN completes as Disconnection Complete.
void hci_local_lost(unsigned i,unsigned reason){
    if(i>=num || reset_pending)return;
    stream *s=streams+i;
    if(s->state==CLOSING)return;
    if((s->state==OPEN || s->state==STARTING) && acl[s->cfg.acl].secure &&
       !radio_disconnect(i,reason,true)){
        if(s->state==OPEN)s->state=CLOSING;
        flush(i);iso_stop(i);
        return;
    }
    hci_lost(i,reason);
}
static unsigned set_group(const uint8_t *p,unsigned n,bool test){
    unsigned base=15, step=test?14:9;
    if(n<base || !p[14] || p[14]>STREAMS || p[0]>0xef || n!=base+p[14]*step)return 0x12;
    // BlueCaster can abandon Remove CIG after a failed multi-CIS setup.
    // Only replace a previous group when all its links are already idle.
    for(unsigned i=0;i<num;i++)if(streams[i].state!=IDLE)return 12;
    // One complete unframed SDU per 10 ms event. No microphone transport.
    if(get24(p+1)!=10000 || p[test?13:9] || p[test?12:8]>1)return 0x11;
    if(test && (get16(p+9)!=8 || p[7]!=1 || !p[8]))return 0x11;
    if(!test && (get16(p+10)<5 || get16(p+10)>4000))return 0x12;
    cis_cfg tmp[STREAMS]={0};
    unsigned total=0;
    for(unsigned i=0;i<p[14];i++){
        const uint8_t *q=p+base+i*step;
        cis_cfg *c=&tmp[i];
        c->cig=p[0];c->cis=q[0];c->sdu=get16(q+(test?2:1));
        if(q[0]>0xef || (i && q[0]==tmp[0].cis))return 0x12;
        if(!c->sdu || c->sdu>ISO_MTU || get16(q+(test?4:3)))return 0x11;
        if(!(q[test?10:5]&2) || !(q[test?11:6]&2))return 0x11;
        if(test && (get16(q+6)!=c->sdu || get16(q+8) || q[12]!=1 || q[13]))return 0x11;
        c->phy=c->rx_phy=1;c->ft=1;c->rx_ft=test?p[8]:1;
        c->reverse_us=get24(p+4);
        if(!c->reverse_us)c->reverse_us=10000;
        if(c->reverse_us>0xfffff)return 0x12;
        c->nse=test?q[1]:(q[7]>2?3:q[7]+1);
        if(!c->nse || c->nse>3)return 0x11;
        if(c->nse>2)c->nse=2;
        // A short LC3 SDU (<=104 octets, presets like 48_2_2) leaves room for
        // three 1M subevents: 3 * 1500 us * 2 CIS = 9000 us per interval.
        if(!test && c->sdu<=104)c->nse=3;
        // At 1M the 155-octet exchange reserves 1672 us; the remaining
        // 328 us cover descriptor rearm and the ET submission lead.
        unsigned span=c->nse>2?1500:c->sdu>208?1600:c->nse>1?2000:1250;
        c->sub=c->nse==1?0:span;
        total+=span*c->nse;
    }
    if(total>9000 || (!test && total>get16(p+10)*1000u))return 0x11;
    num=p[14];
    unsigned delay=total;
    for(unsigned i=0;i<num;i++){
        tmp[i].group_us=total;tmp[i].sync_us=delay;
        delay-=tmp[i].nse*(tmp[i].sub ? tmp[i].sub : (tmp[i].sdu>208 ? 1600 : 1250));
        streams[i].cfg=tmp[i];
    }
    return 0;
}
static unsigned create(const uint8_t *p,unsigned n){
    if(!n || !p[0] || p[0]>num || n!=1+4u*p[0])return 0x12;
    unsigned mask=0,parents=0;
    for(unsigned j=0;j<p[0];j++){
        unsigned i=get16(p+1+4*j)-FIRST_CIS,h=get16(p+3+4*j);
        if(i>=num || h>=ACL_COUNT || !acl[h].up)return 2;
        if((mask&(1u<<i)) || streams[i].state!=IDLE)return 12;
        if(!acl[h].secure)return 0x2f;
        if(acl[h].interval<8 || acl[h].interval%8)return 0x3b;
        if(h>=4 || (parents&(1u<<h)))return 0x11;
        parents|=1u<<h;mask|=1u<<i;
    }
    for(unsigned j=0;j<p[0];j++){
        unsigned i=get16(p+1+4*j)-FIRST_CIS,h=get16(p+3+4*j);
        streams[i].cfg.acl=h;streams[i].cfg.interval=acl[h].interval;
        streams[i].cfg.timeout=acl[h].timeout;
        streams[i].pending_until=esp_timer_get_time()+1000000;
        streams[i].state=PENDING;
    }
    return 0;
}
static void iso_input(uint8_t *b,unsigned n){
    // HCI ISO PB encoding differs from ACL: 00 first, 01 continuation,
    // 10 complete SDU, 11 last. Only first/complete carry the SDU header.
    enum { FIRST=0, CONT=1, SINGLE=2, LAST=3 };
    unsigned hf=get16(b+1),pb=(hf>>12)&3,i=(hf&4095)-FIRST_CIS;
    if(i>=num)return;
    stream *s=&streams[i];
    unsigned at=5;
    if(!s->path || s->state!=OPEN || n-5>ISO_MTU)goto bad;
    if(pb==SINGLE || pb==FIRST){
        if(s->credits)goto bad;
        if(hf&0x4000)at+=4;
        if(n<at+4)goto bad;
        s->seq=get16(b+at);
        s->expected=get16(b+at+2)&4095;at+=4;
        if(s->expected>s->cfg.sdu)goto bad;
    }else if(!s->credits || (hf&0x4000))goto bad;
    if(s->used+n-at>s->expected)goto bad;
    memcpy(s->sdu+s->used,b+at,n-at);s->used+=n-at;
    if(pb==SINGLE || pb==LAST){
        if(s->used!=s->expected || iso_data(i,s->sdu,s->used,s->credits+1,s->seq))goto bad;
        s->credits=s->expected=s->used=0;
    }else s->credits++;
    return;
bad:
    if(++s->rejected==1 || !(s->rejected%500))hci_trace(i,7,pb,n-5,s->expected,s->rejected);
    hci_credit(i,s->credits+1);s->credits=s->expected=s->used=0;
}
static void pump(void);
static void send_native(uint8_t *b,unsigned n){
    int64_t end=esp_timer_get_time()+200000;
    while(!esp_vhci_host_check_send_available()){
        pump();
        if(esp_timer_get_time()>end){overflow=true;return;}
        vTaskDelay(1);
    }
    esp_vhci_host_send_packet(b,n);
}
static void host(uint8_t *b,unsigned len){
    if(b[0]==5){iso_input(b,len);return;}
    if(b[0]==2){
        if(len<=260)send_native(b,len);
        else overflow=true;
        return;
    }
    unsigned op=get16(b+1),n=b[3];
    uint8_t *p=b+4;
    unsigned h=n>=2?get16(p):0xffff,i=h-FIRST_CIS;
    switch(op){
    case 0x0c03:
        reset_pending=true;clear_all();break;
    case 0x2042:
    case 0x200c:
        // Native scanning is not coordinated with the private CIS ET jobs.
        // Always allow scan disable, including during teardown.
        if(n==(op==0x2042?6:2) && p[0]==1){
            for(unsigned k=0;k<num;k++)if(streams[k].state!=IDLE){
                complete(op,0x0c,NULL,0);return;
            }
        }
        break;
    case 0x2001:
        if(n==8)memcpy(le_mask,p,8);
        break;
    case 0x2019:
        if(n==28 && h<ACL_COUNT && acl[h].up)radio_encrypt(h,p+12);
        break;
    case 0x2060:
        if(n){complete(op,0x12,NULL,0);return;}
        v2=true;put16(b+1,0x2002);break;
    case 0x2074:
        complete(op,n!=2 || p[1]>1?0x12:p[0]!=32?0x11:0,NULL,0);return;
    case 0x2062:case 0x2063:{
        unsigned rc=set_group(p,n,op==0x2063);
        uint8_t a[6]={n?p[0]:0,rc?0:num,FIRST_CIS,0,FIRST_CIS+1,0};
        complete(op,rc,a,2+2*a[1]);return;
    }
    case 0x2064:status(op,create(p,n));return;
    case 0x2065:{
        unsigned rc=n!=1?0x12:!num || *p!=streams[0].cfg.cig?2:0;
        for(unsigned k=0;k<num && !rc;k++)if(streams[k].state!=IDLE)rc=12;
        if(!rc){wipe(streams,sizeof streams);num=0;}
        uint8_t id=n?p[0]:0;
        complete(op,rc,&id,1);return;
    }
    case 0x206e:case 0x206f:{
        uint8_t a[2]={h,h>>8};
        unsigned rc=i>=num?2:streams[i].state!=OPEN?12:0;
        if(!rc && op==0x206e){ // HCI input: host-to-controller audio.
            if(n<13 || n!=13u+p[12])rc=0x12;
            else if(p[2]!=0 || p[3]!=0)rc=0x11;
            else if(streams[i].path)rc=12;
            else streams[i].path=true;
        }else if(!rc){
            if(n!=3 || p[2]!=1)rc=0x12;
            else if(!streams[i].path)rc=12;
            else flush(i);
        }
        complete(op,rc,a,2);return;
    }
    case 0x0406:
        if(i>=STREAMS)break;
        if(n!=3 || i>=num || streams[i].state==IDLE){status(op,2);return;}
        if(streams[i].state==OPEN){
            if(radio_disconnect(i,p[2],false)){status(op,12);return;}
            streams[i].state=CLOSING;status(op,0);return;
        }
        if(streams[i].state==CLOSING){status(op,12);return;}
        status(op,0);hci_lost(i,0x44);return;
    }
    send_native(b,len);
}
static void controller(packet *pkt){
    uint8_t *b=pkt->b;
    unsigned n=pkt->n;
    if(b[0]==4 && n>=7 && b[1]==14){ // Command Complete
        unsigned op=get16(b+4);
        if(op==0x0c03){
            reset_pending=false;iso_reset();radio_reset();radio_host_cis();
        }
        if(!b[6]){
            if(op==0x1001 && n==15)b[7]=b[10]=11;
            if(op==0x1002 && n==71){
                b[7+41]|=0xa0;b[7+42]|=7;b[7+43]|=0x18;b[7+44]|=2;
            }
            if(op==0x2003 && n==15){b[10]|=0x10;b[11]|=1;}
            if(op==0x2002 && v2 && n==10){
                v2=false;put16(b+4,0x2060);b[2]+=3;
                put16(b+10,ISO_MTU);b[12]=ISO_CREDITS;n=13;
            }
        }
    }
    if(b[0]==4 && n>=7 && b[1]==62 && !b[4]){
        unsigned h=get16(b+5);
        if(h<ACL_COUNT){
            if((b[3]==1 && n>=22) || (b[3]==10 && n>=34)){
                wipe(&acl[h],sizeof acl[h]);acl[h].up=true;
                unsigned at=b[3]==1?15:27;
                acl[h].interval=get16(b+at);
                acl[h].timeout=get16(b+at+4);
            }else if(b[3]==3 && n>=13){
                acl[h].interval=get16(b+7);
                acl[h].timeout=get16(b+11);
            }
        }
    }
    if(b[0]==4 && n>=7 && (b[1]==5 || b[1]==8)){
        unsigned h=get16(b+4);
        if(h<ACL_COUNT){
            if(b[1]==8){
                acl[h].secure=!b[3] && b[6];
                radio_encrypted(h,acl[h].secure);
            }else if(!b[3]){
                radio_forget(h);
                for(unsigned k=0;k<num;k++)if(streams[k].cfg.acl==h)hci_lost(k,b[6]);
                wipe(&acl[h],sizeof acl[h]);
            }
        }
    }
    usb(b,n);
}
static void pump(void){
    if(!reset_pending && iso_urgent())iso_service();
    packet p;
    for(int k=0;k<8 && xQueueReceive(incoming,&p,0);k++)controller(&p);
    if(reset_pending)return;
    iso_service();
    radio_poll();
    unsigned mask=0;
    cis_cfg cfg[STREAMS]={0};
    for(unsigned i=0;i<num;i++)if(streams[i].state==PENDING){
        mask|=1u<<i;
        cfg[i]=streams[i].cfg;
    }
    if(mask){
        int rc=radio_begin(mask,cfg);
        if(rc==1){
            if(esp_timer_get_time()<streams[__builtin_ctz(mask)].pending_until)return;
            rc=0x3e; // Clock sample unavailable or a previous cancellation did not retire.
        }
        for(unsigned i=0;i<num;i++)if(mask&(1u<<i)){
            streams[i].state=STARTING;
            if(rc)hci_established(i,rc);
        }
    }
}
void app_main(void){
    esp_chip_info_t chip;esp_chip_info(&chip);
    if(chip.revision<3)return;
    usb_serial_jtag_driver_config_t usb_cfg={.tx_buffer_size=4096,.rx_buffer_size=4096};
    if(usb_serial_jtag_driver_install(&usb_cfg)!=ESP_OK)return;
    incoming=xQueueCreate(32,sizeof(packet));
    // Keep the chip-specific Bluetooth address supplied by ESP-IDF.
    esp_bt_controller_config_t cfg=BT_CONTROLLER_INIT_CONFIG_DEFAULT();
    unsigned pwr0=0;
    if(!incoming || esp_bt_controller_init(&cfg) || esp_bt_controller_enable(ESP_BT_MODE_BLE) ||
       esp_vhci_host_register_callback(&cb))return;
    pwr0=(unsigned)esp_ble_tx_power_get(ESP_BLE_PWR_TYPE_DEFAULT);
    esp_ble_tx_power_set(ESP_BLE_PWR_TYPE_DEFAULT,ESP_PWR_LVL_P20);
    esp_ble_tx_power_set(ESP_BLE_PWR_TYPE_ADV,ESP_PWR_LVL_P20);
    esp_ble_tx_power_set(ESP_BLE_PWR_TYPE_SCAN,ESP_PWR_LVL_P20);
    esp_ble_tx_power_set_enhanced(ESP_BLE_ENHANCED_PWR_TYPE_INIT,0xffff,ESP_PWR_LVL_P20);
    unsigned pwr1=(unsigned)esp_ble_tx_power_get(ESP_BLE_PWR_TYPE_DEFAULT);
    if(radio_init())return;
    hci_trace(0,23,pwr0,pwr1,(unsigned)esp_ble_tx_power_get(ESP_BLE_PWR_TYPE_CONN_HDL0),0);
    radio_host_cis();
    vTaskPrioritySet(NULL,configMAX_PRIORITIES-5);
    static uint8_t data[1029];
    unsigned used=0,want=1;
    for(;;){
        pump();
        if(overflow){
            overflow=false;
            uint8_t fault[]={4,16,1,1};usb(fault,sizeof fault);
            used=0;want=1;
        }
        if(used && esp_timer_get_time()-partial_time>500000){used=0;want=1;}
        int n=usb_serial_jtag_read_bytes(data+used,want-used,iso_urgent()?0:1);
        if(n<=0)continue;
        partial_time=esp_timer_get_time();used+=n;
        if(used<want)continue;
        if(used==1){
            if(*data==1)want=4;
            else if(*data==2 || *data==5)want=5;
            else used=0;
            continue;
        }
        want=*data==1?4+data[3]:5+(get16(data+3)&0x3fff);
        if(want>sizeof data){used=0;want=1;overflow=true;continue;}
        if(used==want){
            host(data,used);wipe(data,used);used=0;want=1;
        }
    }
}

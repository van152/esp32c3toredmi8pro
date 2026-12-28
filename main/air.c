/* ESP32-C3 BLE controller-only ACL + LE SC + PACS/ASCS base. */
#include <stdio.h>
#include "radio.h"
#include "tinycrypt/aes.h"
#include "tinycrypt/constants.h"

#include <stdint.h>
#include <string.h>
#include <strings.h>
#include "sdkconfig.h"
#include "esp_bt.h"
#include "esp_rom_spiflash.h"
#include "esp_rom_crc.h"
#include <stddef.h>
#include "esp_heap_caps.h"
#include "esp_chip_info.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "freertos/queue.h"
#if !CONFIG_IDF_TARGET_ESP32C3 || !CONFIG_APP_BUILD_TYPE_PURE_RAM_APP || !CONFIG_APP_BUILD_TYPE_RAM || CONFIG_ESP_PHY_CALIBRATION_AND_DATA_STORAGE || CONFIG_ESP_PHY_INIT_DATA_IN_PARTITION || !CONFIG_BT_CTRL_BLE_MASTER || !CONFIG_BT_CTRL_BLE_SCAN
#error C3 RAM central only
#endif
#define OUT(...) do {printf("C3P " __VA_ARGS__);printf("\n");fflush(stdout);}while(0)
typedef struct { uint16_t n; uint8_t b[268]; } event;
static QueueHandle_t queue;
static volatile unsigned dropped;
static uint16_t link=0xffff;
static unsigned connected, ended, reason, remote, peerrole, requestSMP, rx, tx;
static uint8_t target[7], peers[2][7];
static int peak[2]={-128,-128};
static unsigned counts[2],npeers,mask[2];
static unsigned matched,ambiguous,all,partial,ext,connectable,peer_phy[2],init_phy;
static int best=-128;
static int64_t first,limit;
static uint16_t word(const uint8_t *p){return p[0]+256u*p[1];}
static void wr(uint8_t *p,unsigned x){p[0]=x;p[1]=x>>8;}
static int64_t ms(void){return esp_timer_get_time()/1000;}
static void ready(void){}
static int receive(uint8_t *b,uint16_t n){
    if(!n || n>268 || (b[0]!=4 && b[0]!=2))return 0;
    if((b[0]==4 && (n<3 || n!=3+b[2])) || (b[0]==2 && (n<5 || n!=5+word(b+3))))return 0;
    if(b[0]==4 && b[1]==19)return 0;
    event e={.n=n};memcpy(e.b,b,n);
    if(xQueueSend(queue,&e,0)!=pdTRUE)dropped++;
    return 0;
}
static esp_vhci_host_callback_t cb={.notify_host_recv=receive,.notify_host_send_available=ready};
static void dump(const char *dir,const uint8_t *p,unsigned n){
    static const char hex[]="0123456789abcdef";
    char line[2*268+1];
    if(n>268)return;
    for(unsigned i=0;i<n;i++){line[2*i]=hex[p[i]>>4];line[2*i+1]=hex[p[i]&15];}
    line[2*n]=0;OUT("%s n=%u %s",dir,n,line);
}
static int send(uint8_t *b,unsigned n){
    if(b[0]==1){
        if(word(b+1)!=0x2019)dump("HCI>",b,n);
        else OUT("HCI> LE Start Encryption handle=%u",link);
    }
    for(int i=0;i<140;i++){
        if(esp_vhci_host_check_send_available()){esp_vhci_host_send_packet(b,n);return 0;}
        vTaskDelay(1);
    }
    return -11;
}
static int take(event *e,int64_t until){
    int64_t t=until-ms();if(t<=0)return 0;
    if(t>80)t=80;
    if(xQueueReceive(queue,e,pdMS_TO_TICKS((unsigned)t))!=pdTRUE)return 0;
    if(e->b[0]==4 && !(e->b[1]==62 && e->n>3 && e->b[3]==13))dump("HCI<",e->b,e->n);
    return 1;
}
static unsigned fields(const uint8_t *p,unsigned n){
    static const char model[]="REDMI Buds 8 Pro";
    unsigned f=0;
    while(n && *p && *p<n){
        unsigned k=*p++;n--;
        if((p[0]==8 || p[0]==9) && k>=13 &&
           !strncasecmp((const char*)p+1,model,k<sizeof model?k-1:sizeof(model)-1))f|=8;
        if(p[0]==2 || p[0]==3 || p[0]==0x16){
            for(unsigned j=1;j+1<k;j+=2){
                unsigned u=word(p+j);
                if(u==0x184e)f|=1;
                if(u==0x1850)f|=2;
                if(u==0x1853)f|=4;
                if(p[0]==0x16)break;
            }
        }
        n-=k;p+=k;
    }
    return f;
}
static const uint8_t buds[2][7]={{0x00,0x02,0x00,0x00,0x00,0x00,0x02},{0x00,0x01,0x00,0x00,0x00,0x00,0x02}};
static int ear_index(const uint8_t *a);
static void scanreport(const event *e){
    if(e->n<5 || e->b[0]!=4 || e->b[1]!=62 || e->b[3]!=13)return;
    unsigned at=5;
    for(unsigned i=0;i<e->b[4];i++){
        if(at+24>e->n)return;
        const uint8_t *p=e->b+at;unsigned size=p[23];at+=24+size;
        if(at>e->n)return;
        all++;ext+=!(p[0]&16);connectable+=p[0]&1;
        if(p[2]>1)continue;
        int f=fields(p+24,size);
        int ear=ear_index(p+2);
        if(ear>=0)f|=8;
        if(!f)continue;
        if(partial<8 || ((f&8) && !matched))dump("AUDIO_ADV",p,24+size);
        partial++;
        if(!(f&8) || !(p[0]&1))continue;
        if(ear<0)continue;
        int r=(int8_t)p[13];
        if(!matched)OUT("first RSSI=%d",r);
        unsigned k=0;
        for(;k<npeers;k++)if(ear_index(peers[k])==ear)break;
        if(k==npeers){
            if(npeers>=2){ambiguous++;continue;}
            if(!k)first=ms();
            npeers++;
            OUT("BOND matched ear=%d addr_type=%u",ear,p[2]);
        }
        memcpy(peers[k],p+2,7);peer_phy[k]=p[9]==3?4:1;
        counts[k]++;mask[k]|=f;
        if(r>peak[k])peak[k]=r;
        if(r>best)best=r;
        matched++;
    }
}
static uint8_t public_addr[6];
static int addr_ok,encrypted;
enum { SC_AUTH=0x09 };
typedef struct {
    uint8_t version,local[6],peer[7],ltk_le[16];
    // v2 uses the old slot padding. peer remains the original ear identifier.
    uint8_t has_irk,identity[7],irk_le[16];
} bond_record;
// This board: bootloader ends at 0x4960, partition table starts at 0x8000.
// Append only; never erase an occupied sector or a record on disconnect.
enum { BOND_BASE=0x7000, BOND_MAGIC=0x33424143, BOND_SLOTS=64 };
typedef struct {
    uint32_t magic;
    bond_record b;
    uint8_t pad[2];
    uint32_t crc;
} bond_slot;
_Static_assert(sizeof(bond_slot)==64,"four records per page");
static int latest[2]={-1,-1};
static unsigned next_slot;
static int flash_bonds_init(void){
    esp_rom_spiflash_attach(0,false);
    int rc=esp_rom_spiflash_config_param(0x1620c2,4*1024*1024,65536,4096,256,0xffff);
    uint32_t table[3]={0};
    if(!rc)rc=esp_rom_spiflash_read(0x8000,table,sizeof table);
    if(rc || table[0]!=0x020150aa || table[1]!=0x9000 || table[2]!=0x5000)return -1;
    return 0;
}
static uint8_t known[2];
static unsigned resumed,enc_error;
static void zero_secret(void *,size_t);
static uint8_t peer_irk[2][16],peer_identity[2][7],irk_valid[2];
// HCI order: hash[0..2], prand[3..5]. TinyCrypt uses big-endian AES inputs.
static int resolves(const uint8_t *addr,const uint8_t *irk){
    if(addr[0]!=1 || (addr[6]&0xc0)!=0x40)return 0;
    struct tc_aes_key_sched_struct ks;
    uint8_t k[16],m[16]={0},out[16];
    for(unsigned i=0;i<16;i++)k[i]=irk[15-i];
    m[15]=addr[4];m[14]=addr[5];m[13]=addr[6];
    int match=tc_aes128_set_encrypt_key(&ks,k)==TC_CRYPTO_SUCCESS &&
              tc_aes_encrypt(out,m,&ks)==TC_CRYPTO_SUCCESS &&
              out[15]==addr[1] && out[14]==addr[2] && out[13]==addr[3];
    zero_secret(k,sizeof k);zero_secret(&ks,sizeof ks);zero_secret(out,sizeof out);
    return match;
}
static int ear_index(const uint8_t *a){
    for(int i=0;i<2;i++)if(!memcmp(a,buds[i],7))return i;
    int ear=-1;
    for(int i=0;i<2;i++)if(irk_valid[i] &&
       (!memcmp(a,peer_identity[i],7) || resolves(a,peer_irk[i]))){
        if(ear>=0)return -1;
        ear=i;
    }
    return ear;
}
static int slot_read(unsigned pos,bond_slot *s){
    if(pos>=BOND_SLOTS)return -1;
    return esp_rom_spiflash_read(BOND_BASE+pos*sizeof *s,(uint32_t*)s,sizeof *s);
}
static int valid_slot(const bond_slot *s){
    return s->magic==BOND_MAGIC && (s->b.version==1 || s->b.version==2) &&
           esp_rom_crc32_le(0,(const uint8_t*)s,offsetof(bond_slot,crc))==s->crc;
}
static int scan_store(void){
    bond_slot s;
    unsigned used=0;
    for(unsigned i=0;i<BOND_SLOTS;i++){
        if(slot_read(i,&s)){zero_secret(&s,sizeof s);return -1;}
        const uint8_t *v=(const uint8_t*)&s;
        unsigned n=0;
        while(n<sizeof s && v[n]==0xff)n++;
        if(n==sizeof s)continue;
        if(s.magic!=BOND_MAGIC){zero_secret(&s,sizeof s);return -2;}
        used=i+1;
        if(!valid_slot(&s) || memcmp(s.b.local,public_addr,6))continue;
        int k=ear_index(s.b.peer);
        if(k>=0)latest[k]=i;
    }
    next_slot=used;zero_secret(&s,sizeof s);
    OUT("FLASH store=%04x used=%u capacity=%u",BOND_BASE,next_slot,BOND_SLOTS);
    return 0;
}
static int read_bond(int i,bond_record *b){
    if(i<0 || i>=2 || latest[i]<0)return ESP_ERR_NOT_FOUND;
    bond_slot s;
    int rc=slot_read(latest[i],&s);
    if(!rc && (!valid_slot(&s) || memcmp(s.b.local,public_addr,6) ||
               memcmp(s.b.peer,buds[i],7)))rc=ESP_ERR_INVALID_STATE;
    if(!rc)*b=s.b;
    zero_secret(&s,sizeof s);
    return rc;
}
static void cache_identity(unsigned i,const bond_record *b){
    irk_valid[i]=b->version==2 && b->has_irk==1;
    if(irk_valid[i]){
        memcpy(peer_irk[i],b->irk_le,16);memcpy(peer_identity[i],b->identity,7);
    }else zero_secret(peer_irk[i],16);
}
static int save_bond(int i,const uint8_t *key,const uint8_t *irk,const uint8_t *identity){
    if(i<0 || i>=2 || next_slot>=BOND_SLOTS)return -1;
    bond_slot s={.magic=BOND_MAGIC,.b.version=2},check;
    memcpy(s.b.local,public_addr,6);memcpy(s.b.peer,buds[i],7);memcpy(s.b.ltk_le,key,16);
    if(irk && identity){
        s.b.has_irk=1;memcpy(s.b.irk_le,irk,16);memcpy(s.b.identity,identity,7);
    }
    s.crc=esp_rom_crc32_le(0,(const uint8_t*)&s,offsetof(bond_slot,crc));
    unsigned slot=next_slot++;
    int rc=slot_read(slot,&check);
    if(!rc)for(unsigned j=0;j<sizeof check;j++)if(((uint8_t*)&check)[j]!=0xff)rc=-2;
    if(!rc)rc=esp_rom_spiflash_write(BOND_BASE+slot*sizeof s,(const uint32_t*)&s,sizeof s);
    if(!rc)rc=slot_read(slot,&check);
    if(!rc && (!valid_slot(&check) || memcmp(&s,&check,sizeof s)))rc=-3;
    if(!rc)cache_identity(i,&check.b);
    zero_secret(&s,sizeof s);zero_secret(&check,sizeof check);
    OUT("BOND commit ear=%d slot=%u verify=%u rc=%d",i,slot,!rc,rc);
    if(!rc){latest[i]=slot;known[i]=1;}
    return rc;
}
static void list_bonds(void){
    for(int i=0;i<2;i++){
        bond_record b={0};
        int rc=read_bond(i,&b);
        known[i]=!rc;
        if(!rc)cache_identity(i,&b);
        OUT("IRK load ear=%d present=%u version=%u",i,irk_valid[i],b.version);
        const uint8_t *a=buds[i];
        OUT("BOND load ear=%d addr=%02x:%02x:%02x:%02x:%02x:%02x valid=%u rc=%x",
            i,a[6],a[5],a[4],a[3],a[2],a[1],known[i],(unsigned)rc);
        zero_secret(&b,sizeof b);
    }
}
static unsigned version_seen;
static unsigned peer_host,peer_2m,interval_units;
static unsigned dle_count,tx_oct,tx_time,rx_oct,rx_time;
static void observe(const event *e){
    const uint8_t *b=e->b;
    if(b[0]==4 && b[1]==12 && e->n==11 && word(b+4)==link){
        version_seen=1;
        OUT("VERSION status=%02x ll=%02x company=%04x sub=%04x",b[3],b[6],word(b+7),word(b+9));
    }
    if(b[0]==4 && b[1]==62 && e->n==13 && b[3]==3 && !b[4] && word(b+5)==link){
        interval_units=word(b+7);
        OUT("ACL update interval=%u latency=%u",interval_units,word(b+9));
    }
    if(b[0]==4 && b[1]==62 && e->n==14 && b[3]==7 && word(b+4)==link){
        tx_oct=word(b+6);tx_time=word(b+8);rx_oct=word(b+10);rx_time=word(b+12);dle_count++;
        OUT("DLE change tx=%u/%u rx=%u/%u count=%u",tx_oct,tx_time,rx_oct,rx_time,dle_count);
    }
    if(b[0]==4 && b[1]==62 && e->n==9 && b[3]==12 && word(b+5)==link)
        OUT("PHY change status=%u tx=%u rx=%u",b[4],b[7],b[8]);
    if(b[0]==4 && e->n==13 && b[1]==14 && word(b+4)==0x1009 && !b[6]){
        memcpy(public_addr,b+7,6);addr_ok=1;
    }
    if(b[0]==4 && e->n==7 && b[1]==8 && word(b+4)==link && connected){
        enc_error=b[3];
        encrypted=(!b[3] && b[6]==1)?1:-1;
        OUT("ENCRYPT status=%u enabled=%u",b[3],b[6]);
    }
    if(e->n>=7 && b[0]==4 && b[1]==5 && !b[3] && word(b+4)==link){ended=1;reason=b[6];return;}
    if(e->n>=15 && b[0]==4 && b[1]==62 && b[3]==4 && !b[4] && word(b+5)==link){
        peerrole=(b[10]>>5)&1;peer_host=b[11]&1;peer_2m=b[8]&1;remote=1;
        OUT("PEER dle=%u phy2m=%u peripheral=%u host=%u",!!(b[7]&32),peer_2m,peerrole,peer_host);
        OUT("REMOTE cis_peripheral=%u features=%02x%02x%02x%02x%02x%02x%02x%02x",peerrole,b[7],b[8],b[9],b[10],b[11],b[12],b[13],b[14]);
    }
    if(e->n>=10 && b[0]==2 && (word(b+1)&4095)==link && word(b+7)==6)requestSMP++;
}
static int command(unsigned opcode,const uint8_t *p,unsigned n){
    uint8_t b[40]={1,opcode,opcode>>8,n};
    if(n>36)return -12;
    if(n)memcpy(b+4,p,n);
    int txrc=send(b,n+4);
    if(opcode==0x2019){volatile uint8_t *v=b;for(unsigned i=0;i<sizeof(b);i++)v[i]=0;}
    if(txrc)return -13;
    int64_t end=ms()+1200; event e;
    while(ms()<end){
        if(!take(&e,end))continue;
        observe(&e);
        if(e.n<7 || e.b[0]!=4)continue;
        if(e.b[1]==14 && word(e.b+4)==opcode){
            if(opcode==0x2030 && e.n==11 && !e.b[6] && word(e.b+7)==link)
                OUT("ACL PHY tx=%u rx=%u",e.b[9],e.b[10]);
            if(opcode==0x2003 && e.n==15 && !e.b[6])
                OUT("LOCAL dle=%u phy2m=%u cis_central=%u",!!(e.b[7]&32),e.b[8]&1,(e.b[10]>>4)&1);
            if(opcode==0x1405 && e.n==10 && !e.b[6] && word(e.b+7)==link)
                OUT("RSSI %d",(int8_t)e.b[9]);
            return e.b[6];
        }
        if(e.b[1]==15 && word(e.b+5)==opcode)return e.b[3];
    }
    return -14;
}
static char trial;
static int64_t connected_ms;
static int scan(int direct){
    uint8_t m[]={0x90,0xe8,0,0,0,0,0,0x20},le[]={0x4d,0x1a,0,0,0,0,0,0};
    uint8_t cfg[]={0,0,5,1,80,0,80,0,1,80,0,80,0}, on[]={1,0,0,0,0,0},off[6]={0};
    npeers=0;all=ext=partial=matched=ambiguous=connectable=0;
    memset(counts,0,sizeof counts);memset(mask,0,sizeof mask);
    peak[0]=peak[1]=best=-128;first=0;
    if(!addr_ok){
        if(command(0x1009,NULL,0)||!addr_ok)return -19;
        command(0x2003,NULL,0);command(0x202f,NULL,0);
        uint8_t host_feature[]={32,1};
        int host_rc=command(0x2074,host_feature,sizeof host_feature);
        OUT("NATIVE LE Set Host Feature bit32 rc=%d",host_rc);
        radio_host_cis();
        if(command(0x0c01,m,8) || command(0x2001,le,8))return -20;
        if(scan_store()){OUT("FLASH error store unavailable");return -97;}
        list_bonds();
    }
    if((known[0] || known[1]) && direct && !irk_valid[0] && !irk_valid[1]){
        OUT("BOND direct public, no pairing scan");
        for(int pass=1;pass>=0;pass--)for(int i=0;i<2;i++)if(known[i]==pass){
            memcpy(peers[npeers],buds[i],7);peer_phy[npeers++]=1;
        }
        return 0;
    }
    if(command(0x2041,cfg,sizeof cfg)){
        cfg[2]=1;
        if(command(0x2041,cfg,8))return -20;
    }
    if(command(0x2042,on,6))return -20;
    OUT("SCAN");
    unsigned next=0;
    event e;int64_t end=ms()+70000;
    while(ms()<end){
        if(take(&e,end))scanreport(&e);
        if(all>=next){OUT("SCAN reports=%u extended=%u connectable=%u audio=%u matched=%u",all,ext,connectable,partial,matched);next=all+400;}
        if(matched && (npeers==2 || ms()-first>=900))break;
    }
    int rc=command(0x2042,off,6);
    OUT("FOUND reports=%u eligible=%u extended=%u audio=%u ambiguous=%u rssi=%d",all,matched,ext,partial,ambiguous,best);
    if(rc)return -21;
    if(!matched){
        OUT("DIRECT retry bonded public addresses");
        memcpy(peers,buds,sizeof peers);
        npeers=2;peer_phy[0]=peer_phy[1]=1;
    }
    if(npeers==1 && known[0] && known[1]){
        int ear=ear_index(peers[0]);
        if(ear>=0){memcpy(peers[1],buds[1-ear],7);peer_phy[1]=1;npeers=2;}
    }
    for(unsigned k=0;k<npeers;k++){
        OUT("CAND id=%u seen=%u peak=%d services=%u",k,counts[k],peak[k],mask[k]);
        uint8_t *a=peers[k];OUT("ADDR %02x:%02x:%02x:%02x:%02x:%02x type=%u",a[6],a[5],a[4],a[3],a[2],a[1],a[0]);
    }
    return 0;
}
static int connect_one(void){
    uint8_t p[26]={0};
    memcpy(p+2,target,7);p[9]=init_phy;
    wr(p+10,64);wr(p+12,64);wr(p+14,24);wr(p+16,24);wr(p+20,400);
    int rc=command(0x2043,p,sizeof(p));
    if(rc){OUT("CREATE status=%d",rc);return -30;}
    event e;int64_t end=ms()+4500;
    while(ms()<end){
        if(!take(&e,end))continue;
        uint8_t *b=e.b;
        if(e.n<5 || b[0]!=4 || b[1]!=62 || (b[3]!=1 && b[3]!=10))continue;
        if(b[4]){OUT("CONNECT status=%u",b[4]);return -31;}
        if(e.n<(b[3]==1?22:34))return -32;
        link=word(b+5);connected=1;connected_ms=ms();
        if(b[7]!=0 || memcmp(target,b+8,7) || link>0xeff)return -33;
        unsigned start=b[3]==1?15:27;
        interval_units=word(b+start);
        OUT("CONNECTED central=1 match=1 interval_units=%u latency=%u timeout=%u",word(b+start),word(b+start+2),word(b+start+4));
        return 0;
    }
    int cancel=command(0x200e,NULL,0);
    if(!cancel){
        int64_t finish=ms()+700;
        while(ms()<finish){
            if(!take(&e,finish))continue;
            if(e.n>=5 && e.b[0]==4 && e.b[1]==62 && (e.b[3]==1 || e.b[3]==10))break;
        }
    }
    return -34;
}
enum { MTU=128 };
static unsigned mtu=23;
static int attout(const uint8_t *a,int n){
    if(!connected || ended || n<1 || n>mtu || ms()>=limit)return -41;
    uint8_t b[MTU+9]={2};wr(b+1,link);wr(b+3,n+4);wr(b+5,n);wr(b+7,4);memcpy(b+9,a,n);
    dump("ATT>",a,n);tx++;return send(b,n+9);
}
static int answer_mtu(const uint8_t *a){
    uint8_t reply[]={3,MTU,0};
    mtu=word(a+1)<MTU?word(a+1):MTU;
    return attout(reply,3);
}
/* LE Secure Connections Just Works central (TinyCrypt). */
#include "esp_random.h"
#include "tinycrypt/constants.h"
#include "tinycrypt/cmac_mode.h"
#include "tinycrypt/ecc_dh.h"
static void zero_secret(void *v,size_t n){volatile uint8_t *p=v;while(n--)*p++=0;}
static int random_bytes(uint8_t *p,unsigned n){esp_fill_random(p,n);return 1;}
static void reverse(uint8_t *d,const uint8_t *p,unsigned n){for(unsigned i=0;i<n;i++)d[i]=p[n-1-i];}
static int equals(const uint8_t *a,const uint8_t *b,unsigned n){
    volatile unsigned d=0;for(unsigned i=0;i<n;i++)d|=a[i]^b[i];return d==0;
}
static int mac(const uint8_t *key,const uint8_t *data,size_t len,uint8_t *out){
    struct tc_aes_key_sched_struct ks;
    struct tc_cmac_struct st;
    int ok=tc_cmac_setup(&st,key,&ks)==TC_CRYPTO_SUCCESS &&
           tc_cmac_init(&st)==TC_CRYPTO_SUCCESS &&
           tc_cmac_update(&st,data,len)==TC_CRYPTO_SUCCESS &&
           tc_cmac_final(out,&st)==TC_CRYPTO_SUCCESS;
    zero_secret(&st,sizeof(st));zero_secret(&ks,sizeof(ks));return ok;
}
static struct {
    uint8_t pub[64],priv[32],peer[64],dh[32],na[16],nb[16],cb[16],m[65],t[16],mk[16],ltk[16],check[16];
    uint8_t addrA[7],addrB[7],rsp[7],out[65],in[65],hci[32];
} sc;
static int sm_out(const uint8_t *msg,unsigned n){
    if(ended||!connected||!n||n>65||ms()>=limit)return -70;
    if(!((n==7 && msg[0]==1 && msg[1]==3 && !msg[2] && msg[3]==SC_AUTH && msg[4]==16 && !msg[5] && msg[6]==2) ||
         (n==65 && msg[0]==12) || (n==17 && (msg[0]==4 || msg[0]==13))))return -71;
    uint8_t b[74]={2};wr(b+1,link);wr(b+3,n+4);wr(b+5,n);wr(b+7,6);memcpy(b+9,msg,n);
    int rc=send(b,n+9);zero_secret(b,sizeof(b));return rc;
}
static int sm_wait(unsigned op,unsigned size){
    event e;unsigned goal=0,got=0;
    int64_t until=ms()+4000;
    while(!ended && ms()<until && ms()<limit){
        if(!take(&e,until))continue;
        observe(&e);if(ended)return -72;
        if(!op && encrypted)return 0;
        const uint8_t *b=e.b;
        if(b[0]!=2||e.n<5||(word(b+1)&4095)!=link)continue;
        unsigned pb=(word(b+1)>>12)&3,at=5;
        if(pb!=1){
            if(e.n<9||goal)return -73;
            unsigned cid=word(b+7);
            if(cid==4 && e.n==12 && b[9]==2){
                if(answer_mtu(b+9))return -74;
                continue;
            }
            if(cid!=6)continue;
            goal=word(b+5);at=9;got=0;
            if(!goal||goal>sizeof(sc.in))return -75;
        }
        if(!goal||got+e.n-at>goal)return -76;
        memcpy(sc.in+got,b+at,e.n-at);got+=e.n-at;
        if(got<goal)continue;
        if(goal==2 && sc.in[0]==11){
            if(sc.in[1]&4)return -77;
            goal=got=0;continue;
        }
        if(goal==2 && sc.in[0]==5){OUT("REJECT reason=%u",sc.in[1]);return -78;}
        if(!op||sc.in[0]!=op||goal!=size)return -79;
        return 0;
    }
    return -80;
}
static int dhcheck(int local){
    uint8_t *m=sc.m;
    memcpy(m,local?sc.na:sc.nb,16);memcpy(m+16,local?sc.nb:sc.na,16);memset(m+32,0,16);
    m[48]=local?SC_AUTH:sc.rsp[3];m[49]=local?0:sc.rsp[2];m[50]=local?3:sc.rsp[1];
    memcpy(m+51,local?sc.addrA:sc.addrB,7);memcpy(m+58,local?sc.addrB:sc.addrA,7);
    return mac(sc.mk,m,65,sc.check);
}
static int start_encryption(const uint8_t *key_le){
    uint8_t param[28]={0};
    wr(param,link);memcpy(param+12,key_le,16);
    encrypted=0;enc_error=0;
    int rc=command(0x2019,param,sizeof param);
    zero_secret(param,sizeof param);
    if(rc)return -92;
    if(!encrypted){rc=sm_wait(0,0);if(rc)return rc;}
    return encrypted==1 && !ended ? 0 : -93;
}
static int establish_sc(void){
    static const uint8_t preq[7]={1,3,0,SC_AUTH,16,0,2};
    static const uint8_t salt[16]={0x6c,0x88,0x83,0x91,0xaa,0xf5,0xa5,0x38,0x60,0x37,0x0b,0xdb,0x5a,0x60,0x83,0xbe};
    uECC_Curve curve=uECC_secp256r1();
    if(!addr_ok||!connected||ended)return -81;
    sc.addrA[0]=0;reverse(sc.addrA+1,public_addr,6);
    sc.addrB[0]=target[0];reverse(sc.addrB+1,target+1,6);
    uECC_set_rng(random_bytes);
    if(!uECC_make_key(sc.pub,sc.priv,curve))return -82;
    esp_fill_random(sc.na,16);
    int rc=sm_out(preq,7);if(rc)return rc;
    rc=sm_wait(2,7);if(rc)return rc;
    memcpy(sc.rsp,sc.in,7);
    OUT("PAIR sc=%u mitm=%u bondflag=%u keysize=%u",!!(sc.rsp[3]&8),!!(sc.rsp[3]&4),sc.rsp[3]&3,sc.rsp[4]);
    if(sc.rsp[1]>4 || sc.rsp[2] || !(sc.rsp[3]&8) || (sc.rsp[3]&4) || sc.rsp[4]!=16 || sc.rsp[5] || (sc.rsp[6]&~2u))return -83;
    sc.out[0]=12;reverse(sc.out+1,sc.pub,32);reverse(sc.out+33,sc.pub+32,32);
    rc=sm_out(sc.out,65);if(rc)return rc;
    rc=sm_wait(12,65);if(rc)return rc;
    reverse(sc.peer,sc.in+1,32);reverse(sc.peer+32,sc.in+33,32);
    if(uECC_valid_public_key(sc.peer,curve)<0||equals(sc.peer,sc.pub,32))return -84;
    if(!uECC_shared_secret(sc.peer,sc.priv,sc.dh,curve))return -85;
    zero_secret(sc.priv,sizeof(sc.priv));
    rc=sm_wait(3,17);if(rc)return rc;
    reverse(sc.cb,sc.in+1,16);
    sc.out[0]=4;reverse(sc.out+1,sc.na,16);
    rc=sm_out(sc.out,17);if(rc)return rc;
    rc=sm_wait(4,17);if(rc)return rc;
    reverse(sc.nb,sc.in+1,16);
    memcpy(sc.m,sc.peer,32);memcpy(sc.m+32,sc.pub,32);sc.m[64]=0;
    if(!mac(sc.nb,sc.m,65,sc.check)||!equals(sc.check,sc.cb,16))return -86;
    if(!mac(salt,sc.dh,32,sc.t))return -87;
    sc.m[0]=0;memcpy(sc.m+1,"btle",4);memcpy(sc.m+5,sc.na,16);memcpy(sc.m+21,sc.nb,16);
    memcpy(sc.m+37,sc.addrA,7);memcpy(sc.m+44,sc.addrB,7);sc.m[51]=1;sc.m[52]=0;
    if(!mac(sc.t,sc.m,53,sc.mk))return -88;
    sc.m[0]=1;if(!mac(sc.t,sc.m,53,sc.ltk))return -89;
    if(!dhcheck(1))return -90;
    sc.out[0]=13;reverse(sc.out+1,sc.check,16);
    rc=sm_out(sc.out,17);if(rc)return rc;
    rc=sm_wait(13,17);if(rc)return rc;
    reverse(sc.t,sc.in+1,16);
    if(!dhcheck(0)||!equals(sc.t,sc.check,16))return -91;
    reverse(sc.hci,sc.ltk,16);
    rc=start_encryption(sc.hci);
    if(rc)return rc;
    if((sc.rsp[3]&3)!=1){OUT("BOND not negotiated");return -94;}
    int ear=ear_index(target);
    if(sc.rsp[6]&2){
        rc=sm_wait(8,17);
        if(rc){OUT("IRK identity information rc=%d",rc);return rc;}
        memcpy(sc.hci+16,sc.in+1,16);
        rc=sm_wait(9,8);
        if(rc){OUT("IRK identity address rc=%d",rc);return rc;}
        const uint8_t *a=sc.in+1;
        if(a[0]>1 || (a[0] && (a[6]&0xc0)!=0xc0))return -98;
        int other=ear_index(a);
        if(other>=0 && other!=ear)return -98;
        if(!target[0] && memcmp(a,target,7))return -98;
        if(target[0] && (target[6]&0xc0)==0x40 && !resolves(target,sc.hci+16))return -98;
        OUT("IRK received ear=%d identity_type=%u",ear,a[0]);
        return save_bond(ear,sc.hci,sc.hci+16,a) ? -95 : 0;
    }
    OUT("IRK not negotiated ear=%d",ear);
    return save_bond(ear,sc.hci,NULL,NULL) ? -95 : 0;
}

static struct {
    uint16_t cp,sink[2],end[3];
    uint8_t id[2],state[2],op,reply,reason,notice,lc3;
    unsigned location;
} audio;
static struct {unsigned goal,got,cid;uint8_t data[MTU];} frag;
static unsigned rd24(const uint8_t *p){return word(p)+(p[2]<<16);}
static void wr24(uint8_t *p,unsigned n){wr(p,n);p[2]=n>>16;}
static unsigned stream_seen;
static void notified(unsigned h,const uint8_t *v,unsigned n){
    if(h==audio.cp && n>=5){
        OUT("CP op=%02x count=%u ase=%u response=%02x reason=%02x",v[0],v[1],v[2],v[3],v[4]);
        if(v[0]==audio.op && (v[2]==audio.id[0] || v[1]==255)){
            audio.reply=v[3];audio.reason=v[4];
        }
    }
    for(int i=0;i<2;i++)if(h==audio.sink[i] && n>=2 && v[0]==audio.id[i]){
        if(v[1]==3 || v[1]==4){
            if(n<5 || v[2]!=0 || v[3]!=0 || n!=5u+v[4]){
                OUT("ASE invalid stream binding h=%u n=%u",h,n);
                return;
            }
        }
        if(!i && v[1]==4 && audio.state[i]==3){
            stream_seen=1;
            OUT("STREAM notify 3->4 event=%u ack=%u",iso_events(),iso_acks());
        }
        audio.state[i]=v[1];audio.notice|=1<<i;
        OUT("ASE notify h=%u id=%u state=%u",h,v[0],v[1]);
    }
}
static int next_att(int64_t until,uint8_t *r){
    event e;
    while(ms()<until && ms()<limit && !ended){
        if(!take(&e,until))continue;
        observe(&e);if(ended)return -44;
        uint8_t *b=e.b;
        if(b[0]!=2 || (word(b+1)&4095)!=link)continue;
        unsigned at=5;
        if(((word(b+1)>>12)&3)!=1){
            if(e.n<9)return -45;
            frag.goal=word(b+5);frag.cid=word(b+7);frag.got=0;at=9;
        }
        if(frag.cid!=4){
            if(at==9)OUT("OTHER_L2CAP cid=%04x len=%u opcode=%02x ms=%u",frag.cid,frag.goal,e.n>9 ? b[9] : 0,(unsigned)(ms()-connected_ms));
            continue;
        }
        if(!frag.goal || frag.goal>MTU || frag.got+e.n-at>frag.goal)return -45;
        memcpy(frag.data+frag.got,b+at,e.n-at);frag.got+=e.n-at;
        if(frag.got<frag.goal)continue;
        unsigned n=frag.goal;frag.goal=0;
        memcpy(r,frag.data,n);rx++;dump("ATT<",r,n);
        if(r[0]==2 && n==3){if(answer_mtu(r))return -46;continue;}
        if((r[0]==27 || r[0]==29) && n>=3){
            if(r[0]==29){uint8_t ack=30;attout(&ack,1);}
            notified(word(r+1),r+3,n-3);return 0;
        }
        return n;
    }
    return ended?-44:-47;
}
static int transact(const uint8_t *q,int qlen,uint8_t *r){
    if(encrypted!=1 || attout(q,qlen))return -43;
    int64_t until=ms()+2600;
    while(ms()<until){
        int n=next_att(until,r);
        if(n<0)return n;
        if(!n)continue;
        if(r[0]==1 && n==5 && r[1]==q[0])return -256-r[4];
        if(r[0]==q[0]+1)return n;
    }
    return -47;
}
static int service(uint16_t uuid,uint16_t *lo,uint16_t *hi){
    uint8_t q[]={6,1,0,255,255,0,40,0,0},r[MTU];wr(q+7,uuid);
    int n=transact(q,9,r);
    if(n!=5 || !word(r+1) || word(r+3)<word(r+1)){OUT("SERVICE uuid=%04x result=%d",uuid,n);return -51;}
    *lo=word(r+1);*hi=word(r+3);OUT("RANGE uuid=%04x lo=%u hi=%u",uuid,*lo,*hi);
    return 0;
}
static unsigned values,failures,ases,pacs;
static int read_value(uint16_t h,uint16_t uuid){
    uint8_t bytes[512],r[MTU],q[5]={10};
    wr(q+1,h);
    unsigned pos=0;
    while(pos<512){
        wr(q+3,pos);q[0]=pos?12:10;
        int n=transact(q,pos?5:3,r);
        if(pos && (n==-263||n==-267))break;
        if(n<1 || pos+n-1>512){OUT("READERR uuid=%04x handle=%u status=%d",uuid,h,n);failures++;return n<=-256?0:-55;}
        memcpy(bytes+pos,r+1,n-1);pos+=n-1;
        if(n<mtu)break;
    }
    if(!pos){failures++;return 0;}
    char line[129];static const char hx[]="0123456789abcdef";
    for(unsigned j=0;j<pos;j+=64){
        unsigned k=pos-j>64?64:pos-j;
        for(unsigned i=0;i<k;i++){line[2*i]=hx[bytes[j+i]>>4];line[2*i+1]=hx[bytes[j+i]&15];}
        line[2*k]=0;OUT("VALUE uuid=%04x handle=%u total=%u offset=%u data=%s",uuid,h,pos,j,line);
    }
    if(uuid==0x2bca && pos==4)audio.location=(word(bytes)|(word(bytes+2)<<16));
    if(uuid==0x2bc9 && pos>7){
        for(unsigned i=0,off=1;i<bytes[0] && off+6<=pos;i++){
            unsigned codec=bytes[off],end=off+6+bytes[off+5];
            if(end>=pos)break;
            unsigned freq=0,dur=0,oct=0;
            for(unsigned j=off+6;j<end && bytes[j] && j+1+bytes[j]<=end;j+=1+bytes[j]){
                const uint8_t *v=bytes+j+2;
                if(bytes[j+1]==1 && bytes[j]>=3)freq=word(v);
                if(bytes[j+1]==2 && bytes[j]>=2)dur=v[0];
                if(bytes[j+1]==4 && bytes[j]>=5)oct=word(v)<=40 && word(v+2)>=40;
            }
            if(codec==6 && (freq&4) && (dur&2) && oct)audio.lc3=1;
            off=end+1+bytes[end];
        }
    }
    if(uuid==0x2bc4 && pos>=2 && ases<2){
        audio.sink[ases]=h;audio.id[ases]=bytes[0];audio.state[ases]=bytes[1];
    }
    values++;ases+=uuid==0x2bc4;pacs+=uuid==0x2bc9;return 0;
}
static int discover(uint16_t svc,uint16_t lo,uint16_t hi){
    uint8_t q[]={8,0,0,0,0,3,40},r[MTU];wr(q+3,hi);
    for(int turn=0;turn<40 && lo<=hi;turn++){
        wr(q+1,lo);int n=transact(q,7,r);
        if(n==-266)return 0;
        if(n<9 || (r[1]!=7 && r[1]!=21) || (n-2)%r[1]){OUT("DISCERR svc=%04x status=%d",svc,n);return -53;}
        for(int j=2;j<n;j+=r[1]){
            unsigned at=word(r+j),props=r[j+2],h=word(r+j+3);
            if(at<lo || h<=at || h>hi)return -54;
            if(svc==0x184e){
                uint16_t handles[]={audio.cp,audio.sink[0],audio.sink[1]};
                for(int k=0;k<3;k++)if(handles[k] && !audio.end[k])audio.end[k]=at-1;
            }
            lo=at+1;if(r[1]!=7)continue;
            uint16_t u=word(r+j+5);
            if(!((svc==0x1850 && u>=0x2bc9 && u<=0x2bce) || (svc==0x184e && u>=0x2bc4 && u<=0x2bc6)))continue;
            OUT("CHAR svc=%04x uuid=%04x handle=%u properties=%02x",svc,u,h,props);
            if(u==0x2bc6)audio.cp=h;
            if(u!=0x2bc6 && (props&2) && read_value(h,u))return -55;
        }
    }
    return lo>hi?0:-56;
}
static int write_value(uint16_t h,const uint8_t *data,unsigned len){
    uint8_t q[MTU]={0x12},r[MTU];
    if(len+3>mtu){
        // Queue the complete Config Codec value if the server only accepts MTU 23.
        unsigned pos=0;
        if(mtu<23 || len>MTU)return -101;
        while(pos<len){
            unsigned k=len-pos<mtu-5?len-pos:mtu-5;
            q[0]=0x16;wr(q+1,h);wr(q+3,pos);memcpy(q+5,data+pos,k);
            int n=transact(q,5+k,r);
            if(n!=(int)(5+k) || memcmp(q+1,r+1,4+k)){
                uint8_t cancel[]={0x18,0};transact(cancel,2,r);
                return n<0?n:-102;
            }
            pos+=k;
        }
        uint8_t exec[]={0x18,1};
        int n=transact(exec,2,r);
        return n==1?0:(n<0?n:-102);
    }
    wr(q+1,h);memcpy(q+3,data,len);
    int n=transact(q,len+3,r);
    return n==1?0:(n<0?n:-102);
}
static int subscribe(uint16_t h,uint16_t hi){
    uint8_t q[5]={4},r[MTU],on[]={1,0};
    wr(q+3,hi);
    for(unsigned lo=h+1;lo<=hi;){
        wr(q+1,lo);
        int n=transact(q,5,r);
        if(n<6 || (r[1]!=1 && r[1]!=2))return -103;
        unsigned step=r[1]==1?4:18;
        if((n-2)%step)return -103;
        for(int j=2;j<n;j+=step){
            unsigned d=word(r+j);
            if(d<lo || d>hi)return -104;
            if(step==4 && word(r+j+2)==0x2902){
                int rc=write_value(d,on,2);
                OUT("CCCD value=%u h=%u rc=%d",h,d,rc);return rc;
            }
            lo=d+1;
        }
    }
    return -105;
}
static int control(const uint8_t *data,unsigned len,unsigned state,uint8_t *r){
    audio.op=data[0];audio.reply=255;audio.notice=0;
    int rc=write_value(audio.cp,data,len);
    if(rc)return rc;
    int64_t until=ms()+3500;
    while(ms()<until && (audio.reply==255 || !(audio.notice&1) || audio.state[0]!=state)){
        if(audio.reply!=255 && audio.reply)return -110;
        rc=next_att(until,r);if(rc<0)return rc;
    }
    if(audio.reply || !(audio.notice&1) || audio.state[0]!=state)return -111;
    if(data[0]==3 && state==3){
        OUT("CONFIRMED op=3 id=%u state=3 source=notify",audio.id[0]);
        return 0;
    }
    uint8_t q[]={10,0,0};wr(q+1,audio.sink[0]);
    int n=transact(q,3,r);
    if(n<3 || r[1]!=audio.id[0] || r[2]!=state)return -112;
    OUT("CONFIRMED op=%u id=%u state=%u bytes=%d",data[0],r[1],r[2],n-1);
    return n-1;
}
// A: no LLCP injection and no ATT request after the Enabling notification.
static int idle_trial(uint8_t *r,char trial,unsigned duration){
    unsigned expected=audio.state[0];
    int64_t t=ms(),stop=t+duration;
    unsigned start=radio_watch_begin();
    OUT("%c BEGIN idle=%u no_req=1 resumed=%u state=%u",trial,duration,resumed,expected);
    while(!ended && ms()<stop){
        int x=next_att(stop,r);
        if(x<0 && x!=-47 && x!=-44){OUT("%c ATT status=%d",trial,x);break;}
    }
    unsigned live=radio_watch_end(start);
    OUT("%c WINDOW ms=%u live=%u ended=%u reason=%02x state=%u",trial,
        (unsigned)(ms()-t),live,ended,reason,audio.state[0]);
    if(!live && !ended){
        while(!ended && ms()<t+6200){
            int x=next_att(t+6200,r);
            if(x<0 && x!=-47)break;
        }
    }
    if(live && !ended && expected==2){
        uint8_t q[]={10,0,0};wr(q+1,audio.sink[0]);
        int n=transact(q,3,r);
        live=n==18 && r[1]==audio.id[0] && r[2]==expected && !r[3] && !r[4];
        OUT("%c POST read=%d state=%u ok=%u",trial,n,n>=3 ? r[2] : 255,live);
    }
    OUT("%c END ms=%u ended=%u reason=%02x state=%u",trial,(unsigned)(ms()-t),ended,reason,audio.state[0]);
    return live && !ended && audio.state[0]==expected ? 0 : -161;
}

static int configure(unsigned hi){
    if(!audio.lc3 || !audio.cp || !audio.sink[0])return -107;
    unsigned h[]={audio.cp,audio.sink[0],audio.sink[1]};
    for(unsigned k=0;k<3;k++)if(h[k]){
        int rc=subscribe(h[k],audio.end[k]?audio.end[k]:hi);
        if(rc)return rc;
    }
    unsigned id=audio.id[0],loc=audio.location & -audio.location;
    uint8_t codec[]={1,1,id, 1,2, 6,0,0,0,0, 16,
                     2,1,3, 2,2,1, 5,3,loc,loc>>8,loc>>16,loc>>24, 3,4,40,0};
    uint8_t r[MTU];
    int n=control(codec,sizeof codec,1,r);
    if(n<25)return n<0?n:-113;
    const uint8_t *v=r+1;
    unsigned low=rd24(v+7),high=rd24(v+10),pd=40000;
    OUT("CODEC framing=%u phy=%u rtn=%u mtl=%u delay=%u..%u",v[2],v[3],v[4],word(v+5),low,high);
    if(low>high || v[19]!=6 || n<25+v[24])return -114;
    if(pd<low)pd=low;
    if(pd>high)pd=high;
    uint8_t qos[]={2,1,id, 0,0, 0x10,0x27,0, 0,2, 40,0, 2,10,0, 0,0,0};
    wr24(qos+15,pd);
    n=control(qos,sizeof qos,2,r);
    if(n!=17 || memcmp(r+3,qos+3,15))return n<0?n:-116;
    OUT("QOS confirmed cig=0 cis=0 sdu_us=10000 phy=2 max_sdu=40 rtn=2 mtl=10 pd=%u",pd);
    OUT("AT QoS ms=%u test=%c",(unsigned)(ms()-connected_ms),trial);
    if(trial=='B'){
        int b=idle_trial(r,trial,3000);
        radio_report_window();
        if(b)return b;
        OUT("B PASSED, C on same ACL");
    }
    uint8_t enable[]={3,1,id,4,3,2,4,0};
    limit=ms()+60000;
    if(trial=='D' || trial=='A'){
        n=control(enable,sizeof enable,3,r);
        if(n<0)return n;
        OUT("AT Enable ms=%u test=%c",(unsigned)(ms()-connected_ms),trial);
        return idle_trial(r,trial,2000);
    }
    OUT("C BEGIN no_enable=1 state=%u resumed=%u ms=%u",audio.state[0],resumed,(unsigned)(ms()-connected_ms));
    radio_drain();
    if(!remote || !peerrole || !peer_host || !peer_2m)return -135;
    int rc=radio_cis(interval_units);
    OUT("CIS procedure rc=%d",rc);
    if(rc)return rc;
    // Only after RSP and IND CFM. Process ASE notifications alongside ISO.
    stream_seen=0;audio.op=3;audio.reply=255;audio.notice=0;
    int enable_rc=write_value(audio.cp,enable,sizeof enable);
    OUT("POST_IND Enable rc=%d",enable_rc);
    if(enable_rc)return enable_rc;
    int64_t end=limit;
    while(!ended && ms()<end){
        radio_drain();
        if(audio.reply!=255 && audio.reply!=0)return -110;
        int status=radio_status();
        if(status)return status;
        int step=iso_service();
        if(step<0)return step;
        if(step>0){
            OUT("CIS after IND state=%u ack=%u",audio.state[0],iso_acks());
            OUT("STREAM summary transition=%u state=%u cp=%u events=%u ack=%u run=%u",stream_seen,audio.state[0],audio.reply,iso_events(),iso_acks(),iso_ack_run());
            return stream_seen && audio.state[0]==4 && audio.reply==0 && iso_acks()>=1000 ? 0 : -142;
        }
        int x=next_att(ms()+1,r);
        if(x<0 && x!=-47)return x;
    }
    return -143;
}

static void negotiate_length(void){
    uint8_t p[6];wr(p,link);wr(p+2,251);wr(p+4,2120);
    unsigned before=dle_count;
    int rc=command(0x2022,p,sizeof p);
    int64_t until=ms()+1200;
    event e;
    while(!rc && !ended && dle_count==before && ms()<until){
        if(take(&e,until))observe(&e);
    }
    OUT("DLE request=251/2120 rc=%d changes=%u effective_tx=%u/%u effective_rx=%u/%u",rc,dle_count,tx_oct,tx_time,rx_oct,rx_time);
    if(!ended)command(0x2030,p,2);
    radio_drain();
}
static int secure_link(void){
    int i=ear_index(target);
    resumed=0;
    if(i<0)return -96;
    if(known[i]){
        bond_record b={0};
        int rc=read_bond(i,&b);
        if(!rc)rc=start_encryption(b.ltk_le);
        zero_secret(&b,sizeof b);
        OUT("BOND resume ear=%d rc=%d status=%02x encrypted=%d",i,rc,enc_error,encrypted);
        if(!rc){resumed=1;return 0;}
        // Only key-missing permits fresh SMP. Never discard a bond on a radio timeout.
        if(ended || enc_error!=0x06)return rc;
        OUT("BOND missing on peer; renegotiate ear=%d",i);
    }
    OUT("BOND pair ear=%d auth=%02x",i,SC_AUTH);
    return establish_sc();
}
static int session(void){
    peer_host=peer_2m=interval_units=0;
    dle_count=tx_oct=tx_time=rx_oct=rx_time=0;
    int rc=connect_one();if(rc)return rc;
    uint8_t p[2];wr(p,link);
    limit=ms()+13000;
    int feature=command(0x2016,p,2);
    if(!feature){event e;int64_t until=ms()+1600;while(!remote && !ended && ms()<until)if(take(&e,until))observe(&e);}
    radio_drain();
    if(ended)return -35;
    if(trial=='D'){
        version_seen=0;
        int ver=command(0x041d,p,2);
        event e;int64_t until=ms()+1000;
        while(!ver && !version_seen && !ended && ms()<until)if(take(&e,until))observe(&e);
        OUT("VERSION request=%d complete=%u",ver,version_seen);
        radio_drain();if(ended)return -35;
    }
    command(0x1405,p,2);
    encrypted=0;
    rc=secure_link();zero_secret(&sc,sizeof(sc));
    OUT("SECURE result=%d encrypted=%d resumed=%u ms=%u",rc,encrypted,resumed,(unsigned)(ms()-connected_ms));
    if(rc || encrypted!=1 || ended)return -62;
    limit=ms()+25000;
    memset(&audio,0,sizeof audio);
    if(mtu==23){
        uint8_t q[]={2,MTU,0},r[MTU];
        int n=transact(q,3,r);
        if(n!=3 || word(r+1)<23)return -106;
        mtu=word(r+1)<MTU?word(r+1):MTU;
    }
    OUT("MTU=%u",mtu);
    negotiate_length();if(ended)return -36;
    uint16_t plo=0,phi=0,alo=0,ahi=0;
    int a=service(0x1850,&plo,&phi),b=service(0x184e,&alo,&ahi);
    if(!a)a=discover(0x1850,plo,phi);
    if(!b)b=discover(0x184e,alo,ahi);
    OUT("READ pacs=%d ascs=%d read=%u errors=%u sink_pac=%u sink_ase=%u smp=%u",a,b,values,failures,pacs,ases,requestSMP);
    if(a||b||!pacs||!ases)return -60;
    limit=ms()+25000;
    return configure(ahi);
}
void app_main(void){
    esp_chip_info_t chip;esp_chip_info(&chip);
    esp_bt_controller_config_t cfg=BT_CONTROLLER_INIT_CONFIG_DEFAULT();
    if(chip.model!=CHIP_ESP32C3||chip.revision!=3||!cfg.ble_50_feat_supp)return;
    vTaskDelay(pdMS_TO_TICKS(450));
    int nv=flash_bonds_init();
    OUT("FLASH init=%d free=%u",nv,(unsigned)heap_caps_get_free_size(MALLOC_CAP_8BIT));
    if(nv){OUT("FLASH error init");return;}
    queue=xQueueCreate(20,sizeof(event));if(!queue)return;
    int rc=esp_bt_controller_init(&cfg);if(rc){OUT("INIT %d",rc);return;}
    int on=esp_bt_controller_enable(ESP_BT_MODE_BLE);
    if(!on && !esp_vhci_host_register_callback(&cb)){rc=radio_init();OUT("RADIO rc=%d",rc);if(!rc)rc=scan(1);}else rc=-9;
    unsigned attempts=0,links=0,full=0,closed=0;
    int start_rc=rc;
    unsigned finished=0;
    for(unsigned round=0;!start_rc && round<2;round++){
      trial="CB"[round];
      for(unsigned i=0;i<npeers;i++){
        if(finished & (1u<<i))continue;
        if(dropped)OUT("QUEUE backlog dropped=%u",dropped);
        memcpy(target,peers[i],7);init_phy=peer_phy[i];
        link=0xffff;connected=ended=reason=remote=peerrole=requestSMP=rx=tx=0;
        radio_reset();mtu=23;memset(&frag,0,sizeof frag);values=failures=ases=pacs=0;
        OUT("BEGIN id=%u test=%c ear=%d",i,trial,ear_index(target));attempts++;
        rc=session();
        if(!rc || rc==-142)finished|=1u<<i;
        iso_stop();
        if(connected && !ended){
            uint8_t disc[]={link,link>>8,0x13};command(0x0406,disc,3);
            int64_t until=ms()+2100;event e;while(!ended && ms()<until)if(take(&e,until))observe(&e);
        }
        radio_summary();
        OUT("DONE id=%u result=%d link=%u features=%u tx=%u rx=%u ended=%u reason=%u",i,rc,connected,remote,tx,rx,ended,reason);
        links+=connected;closed+=ended;full+=rc==0;
        if(connected && !ended){start_rc=-144;break;}
        vTaskDelay(pdMS_TO_TICKS(250));
      }
      if(!links && !start_rc && attempts<20){
          start_rc=scan(0);
          if(!start_rc)round=(unsigned)-1;
      }else if(!links)break;
    }
    if(start_rc)rc=start_rc;
    if(!rc && full!=npeers)rc=-144;
    zero_secret(peer_irk,sizeof peer_irk);
    if(!on)radio_shutdown();
    int down=on?0:esp_bt_controller_disable();
    int deinit=esp_bt_controller_deinit();
    OUT("END result=%d attempts=%u links=%u completed=%u closed=%u dropped=%u down=%d deinit=%d",rc,attempts,links,full,closed,dropped,down,deinit);
}

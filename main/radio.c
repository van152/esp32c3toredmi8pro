/* ESP32-C3 Rev 3 ROM BLE controller hooks. */
#include <stdint.h>

#include <stddef.h>
#include <string.h>
#include "sdkconfig.h"
#include "esp_attr.h"
#include "esp_random.h"
#include "tinycrypt/aes.h"
#include "tinycrypt/constants.h"
#include "esp_timer.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "radio.h"
#if CONFIG_BT_CTRL_MODEM_SLEEP || CONFIG_BT_CTRL_SLEEP_MODE_EFF
#error Requires awake C3 v0.3, USB H4
#endif
extern const uint32_t *const volatile r_ip_funcs_p;
extern const volatile uint8_t *const volatile lld_con_env[],*const volatile llc_env[];
extern void *r_emi_get_mem_addr_by_offset(uint32_t);
extern void __real_r_lld_con_tx_prog_new_packet_hack(unsigned,unsigned);
extern unsigned __real_r_lld_llcp_rx_ind_handler_hack(unsigned,const uint8_t*,unsigned,unsigned);
extern void __real_r_sch_prog_ble_push_hack(const uint8_t*,unsigned);
extern int btdm_vnd_offload_task_register(unsigned,void (*)(void*));
extern int btdm_vnd_offload_task_deregister(unsigned);
extern int r_btdm_vnd_offload_post(unsigned,void*);
extern volatile uintptr_t btdm_ol_task_env[];

extern const uint32_t *const volatile r_modules_funcs_p;
typedef struct {uint32_t next;uint16_t off;uint8_t len,pad;} em_node;
typedef struct {
    uint32_t next;
    void (*cfm)(unsigned,unsigned);
    uint8_t len,pdu[36];
} llc_node;
_Static_assert(offsetof(llc_node,pdu)==9 && sizeof(em_node)==8,"Rev3 ABI");
#define IP(off,fn) ((fn)(uintptr_t)r_ip_funcs_p[(off)/4])
#define MOD(off,fn) ((fn)(uintptr_t)r_modules_funcs_p[(off)/4])
static volatile uint16_t *cs;
enum phase { FREE, REQ, RSP, IND, LIVE, TERM, CANCEL };
typedef struct {
    enum phase phase;
    cis_cfg cfg;
    em_node node;
    program_t anchor;
    unsigned len,ref,offset,hi,local_loss;
    uint8_t tx[36],rsp[9],aa[4];
    volatile unsigned held,retired,ack,received,reason,completed;
    volatile int submit_rc;
    bool waiting;
    int64_t deadline;
} procedure;
static procedure links[STREAMS];
static uint8_t iso_token[STREAMS];
typedef struct {program_t cmd;unsigned evt;volatile unsigned seq;} sample;
static sample clocks[ACL_COUNT];
static struct {
    volatile unsigned tx,rx,apto,last_op;
} health[ACL_COUNT];
// Only the current link's pending LE Start Encryption and native LL_ENC exchange.
// Never forward key material to diagnostics or persist it in controller flash.
static struct {
    uint8_t ltk[16],skd[16],iv[8],session[16];
    volatile bool pending,central,peripheral,derived;
} crypto[ACL_COUNT];
static volatile uint16_t *descs;
extern void __real_r_lld_con_tx_prog_new_packet_hack(unsigned,unsigned);

void radio_forget(unsigned h){
    wipe(crypto+h,sizeof crypto[h]);
}
void radio_encrypt(unsigned h,const uint8_t *ltk_le){
    radio_forget(h);
    for(unsigned j=0;j<16;j++)crypto[h].ltk[j]=ltk_le[15-j];
    __sync_synchronize();crypto[h].pending=true;
}
void IRAM_ATTR __wrap_r_lld_con_tx_prog_new_packet_hack(unsigned id,unsigned op){
    const volatile uint8_t *c=id<ACL_COUNT?lld_con_env[id]:NULL;
    unsigned slot=c?c[145]:255;
    __real_r_lld_con_tx_prog_new_packet_hack(id,op);
    if(id<ACL_COUNT && op==0x12)health[id].tx++;
    if(!descs || slot>1 || op!=3 || !crypto[id].pending)return;
    const volatile uint16_t *d=descs+7*(9*id+slot);
    if((d[1]&0xff03)!=0x1703 || !d[2])return;
    const volatile uint8_t *p=r_emi_get_mem_addr_by_offset(d[2]);
    if(p[0]!=3)return;
    for(unsigned j=0;j<8;j++)crypto[id].skd[15-j]=p[11+j];
    for(unsigned j=0;j<4;j++)crypto[id].iv[j]=p[19+j];
    __sync_synchronize();crypto[id].central=true;
}
void radio_encrypted(unsigned h,bool ok){
    if(!ok){radio_forget(h);return;}
    __sync_synchronize();
    if(crypto[h].pending && crypto[h].central && crypto[h].peripheral){
        struct tc_aes_key_sched_struct k;
        crypto[h].derived=tc_aes128_set_encrypt_key(&k,crypto[h].ltk)==TC_CRYPTO_SUCCESS &&
            tc_aes_encrypt(crypto[h].session,crypto[h].skd,&k)==TC_CRYPTO_SUCCESS;
        wipe(&k,sizeof k);
    }
    crypto[h].pending=false;
    wipe(crypto[h].ltk,16);wipe(crypto[h].skd,16);
}
void radio_session(unsigned h,uint8_t *key,uint8_t *iv){
    const volatile uint8_t *r=(const volatile uint8_t*)(cs+45*h);
    if(crypto[h].derived){
        memcpy(key,crypto[h].session,16);
        memcpy(iv,crypto[h].iv,8);
    }else{
        // Some ECO paths do not expose both halves of SKD to the hooks.
        for(unsigned j=0;j<16;j++)key[j]=r[44+j];
        for(unsigned j=0;j<8;j++)iv[j]=r[60+j];
    }
}

extern void __real_r_ble_util_buf_llcp_tx_free(unsigned);
extern const uint8_t *__real_r_llm_le_features_get_hack(void);
static uint8_t software_features[8] __attribute__((aligned(4)));
static volatile unsigned use_software_features;

// LLID=3 retires through +248. Only each matching REQ is backed by ACL EM.
void IRAM_ATTR __wrap_r_ble_util_buf_llcp_tx_free(unsigned off){
    for(unsigned i=0;i<STREAMS;i++){
        procedure *p=links+i;
        if(p->held && p->node.off==off){p->retired=1;return;}
    }
    __real_r_ble_util_buf_llcp_tx_free(off);
}
static void release_capture(procedure *p){
    if(p->held && p->retired){
        p->held=0;
        IP(204,void(*)(unsigned))(p->node.off);
    }
}
static em_node *acl_request(procedure *p){
    if(p->held)return NULL;
    unsigned off=IP(196,unsigned(*)(unsigned))(64);
    if(!off)return NULL;
    p->retired=0;p->node.off=off;
    __sync_synchronize();p->held=1;
    return &p->node;
}
const uint8_t *IRAM_ATTR __wrap_r_llm_le_features_get_hack(void){
    if(use_software_features)return software_features;
    return __real_r_llm_le_features_get_hack();
}
// The custom CIS implementation extends only the RAM feature set, before ACL creation.
void radio_host_cis(void){
    const uint8_t *native=__real_r_llm_le_features_get_hack();
    memcpy(software_features,native,sizeof software_features);
    software_features[3]|=0x10;
    software_features[4]|=0x01;
    __sync_synchronize();
    use_software_features=1;
}
void IRAM_ATTR __wrap_r_sch_prog_ble_push_hack(const uint8_t *cmd,unsigned flags){
    __real_r_sch_prog_ble_push_hack(cmd,flags);
    unsigned id=cmd[24];
    if(id>=4 || cmd[25] || !cs || !lld_con_env[id])return;
    sample *s=clocks+id;
    s->seq++;
    __sync_synchronize();
    memcpy(&s->cmd,cmd,sizeof s->cmd);
    s->evt=cs[45*id+40];
    __sync_synchronize();s->seq++;
}
static bool read_clock(unsigned id,sample *copy){
    sample *s=clocks+id;
    unsigned seq=s->seq;
    if(!seq || (seq&1))return false;
    __sync_synchronize();*copy=*s;__sync_synchronize();
    return seq==s->seq;
}
unsigned IRAM_ATTR __wrap_r_lld_llcp_rx_ind_handler_hack(unsigned msg,const uint8_t *m,unsigned dst,unsigned src){
    if(msg==0x20b && m && m[2]){
        unsigned id=dst>>8,n=m[2];
        const uint8_t *b=*(const uint8_t *const *)(m+8);
        unsigned op=b[0];
        if(id<ACL_COUNT){
            if(op==0x13)health[id].rx++;
            health[id].last_op=op;
        }
        if(id<ACL_COUNT && op==4 && n==13 && crypto[id].pending){
            for(unsigned j=0;j<8;j++)crypto[id].skd[7-j]=b[1+j];
            memcpy(crypto[id].iv+4,b+9,4);
            __sync_synchronize();crypto[id].peripheral=true;
        }
        for(unsigned i=0;i<STREAMS;i++){
            procedure *p=links+i;
            if(p->phase==FREE || p->phase==CANCEL || p->cfg.acl!=id)continue;
            if(op==0x22 && n==4 && b[1]==p->cfg.cig && b[2]==p->cfg.cis){
                p->reason=b[3]?b[3]:0x13;
            }else if((p->phase==REQ || p->phase==RSP || p->phase==IND) &&
                  ((op==32 && n==9 && p->phase!=IND) ||
                   (op==7 && n==2 && b[1]==p->tx[0]) ||
                   (op==17 && n==3 && b[1]==p->tx[0]) || (op==13 && n==2))){
                memcpy(p->rsp,b,n);
                __sync_synchronize();p->received=n;
            }else continue;
            IP(260,void(*)(unsigned,const uint8_t*))(get16(m+4),b);
            return 0;
        }
    }
    return __real_r_lld_llcp_rx_ind_handler_hack(msg,m,dst,src);
}
static void confirmed(unsigned id,unsigned op){
    for(unsigned i=0;i<STREAMS;i++){
        procedure *p=links+i;
        if(p->phase!=FREE && p->cfg.acl==id && p->tx[0]==op)p->ack=op;
    }
}
static int enqueue(procedure *p){
    unsigned id=p->cfg.acl;
    uint8_t *txbuf=p->tx;unsigned txlen=p->len;
    if(id>=6)return -120;
    const volatile uint8_t *c=lld_con_env[id];
    volatile uint8_t *l=(volatile uint8_t*)llc_env[id];
    if(!c || !l || (get16(c+132)&0x60)!=0x60)return -121;
    volatile uint16_t *flags=(volatile uint16_t*)(l+66);
    void *queue=(void*)(l+40);
    if(*(volatile uint32_t*)queue || *(const volatile uint32_t*)(c+36) ||
       c[146] || (*flags&0x42))return -122;
    em_node *em=txbuf[0]==0x1f ? acl_request(p) : IP(244,em_node*(*)(void))();
    if(!em)return -123;
    // On an encrypted streaming ACL, ISO data is not an authenticated ACL
    // payload. Use the native per-link APTO timer (HCI 0x0c7c handler)
    // before the peer's 30 s idle window. Never relax a shorter host setting.
    if(txbuf[0]==0x1f){
        memset(&health[id],0,sizeof health[id]);
        if(get16(l+62)>1000)IP(1556,unsigned(*)(unsigned,unsigned))(id,1000);
        health[id].apto=get16(l+62);
    }
    llc_node *node=MOD(288,llc_node*(*)(unsigned,unsigned))(sizeof(llc_node),2);
    int rc=-124;
    if(node){
        node->next=0;node->cfm=confirmed;node->len=txlen;
        memcpy(node->pdu,txbuf,txlen);
        memcpy(r_emi_get_mem_addr_by_offset(em->off),txbuf,txlen);
        em->len=txlen;
        MOD(68,void(*)(void*,void*))(queue,node);
        *flags|=2;
        __sync_synchronize();
        rc=IP(872,unsigned(*)(unsigned,em_node*))(id,em);
        if(!rc)return 0;
        *flags&=~2u;
        MOD(28,void(*)(void*,void*))(queue,node);
        MOD(272,void(*)(void*))(node);
    }
    if(em==&p->node)p->retired=1;
    else IP(248,void(*)(unsigned))(em->off);
    return rc;
}
unsigned radio_reserve_iso(void){return IP(196,unsigned(*)(unsigned))(256);}
void radio_release_iso(unsigned off){IP(204,void(*)(unsigned))(off);}
int radio_post_iso(unsigned i){return r_btdm_vnd_offload_post(1,&iso_token[i]);}
static void (*prior)(void *);
static void submit(void *arg){
    for(unsigned i=0;i<STREAMS;i++){
        if(arg==iso_token+i){iso_push(i);return;}
        procedure *p=links+i;
        if(arg==p){
            p->submit_rc=(p->phase==REQ || p->phase==IND || p->phase==TERM)?enqueue(p):-121;
            __sync_synchronize();p->completed=1;
            return;
        }
    }
    if(prior)prior(arg);
}
int radio_init(void){
    cs=r_emi_get_mem_addr_by_offset(0x400);
    descs=r_emi_get_mem_addr_by_offset(0x1400);
    if(!cs || r_ip_funcs_p[248/4]!=(uintptr_t)__wrap_r_ble_util_buf_llcp_tx_free ||
       r_ip_funcs_p[1872/4]!=(uintptr_t)__wrap_r_lld_llcp_rx_ind_handler_hack ||
       r_ip_funcs_p[1960/4]!=(uintptr_t)__wrap_r_sch_prog_ble_push_hack)return -1;
    prior=(void(*)(void*))btdm_ol_task_env[1];
    return btdm_vnd_offload_task_register(1,submit);
}
void radio_reset(void){
    // Only after native Reset Command Complete: controller pools were rebuilt.
    wipe(crypto,sizeof crypto);
    memset(links,0,sizeof links);
    memset(clocks,0,sizeof clocks);
    if(btdm_ol_task_env[1]!=(uintptr_t)submit){
        prior=(void(*)(void*))btdm_ol_task_env[1];
        btdm_vnd_offload_task_register(1,submit);
    }
}
static uint32_t new_aa(unsigned id){
    uint32_t acl=cs[45*id+6]|((uint32_t)cs[45*id+7]<<16);
    for(;;){
        uint32_t x=esp_random();
        if(__builtin_popcount(x^0x8e89bed6u)<2 || __builtin_popcount(x^acl)<2)continue;
        if((uint16_t)x==(x>>16) && (uint8_t)x==(uint8_t)(x>>8))continue;
        uint32_t flips=(x^(x>>1))&0x7fffffffu;
        if(__builtin_popcount(flips)>24 || __builtin_popcount(flips>>26)<2)continue;
        unsigned k=0;
        for(;k<26;k++)if(!((flips>>k)&63))break;
        if(k==26)return x;
    }
}

// Absolute CIG synchronization point; the two ACL clocks need not have
// coincident anchors. All times here are half-microseconds.
static int mod_time(int v,int period){
    int r=v%period;
    return r<0?r+period:r;
}
bool radio_iso_conflict(const program_t *job){
    for(unsigned i=0;i<STREAMS;i++){
        const procedure *p=links+i;
        if(p->phase==FREE || !p->cfg.interval)continue;
        unsigned id=p->cfg.acl;
        if(!lld_con_env[id])continue;
        sample clk;
        if(!read_clock(id,&clk))return true;
        int period=p->cfg.interval*2500;
        int gap=mod_time(time_diff(job->hs,job->hus,clk.cmd.hs,clk.cmd.hus),period);
        // Reserve 800 us from the native ACL anchor, including its response.
        if(gap<1600 || period-gap<(int)job->duration)return true;
    }
    return false;
}
static void start_tx(procedure *p,unsigned op,unsigned len,enum phase state){
    p->tx[0]=op;p->len=len;p->waiting=false;
    p->submit_rc=0;p->ack=p->received=p->completed=0;
    p->deadline=esp_timer_get_time()+40000000;
    __sync_synchronize();p->phase=state;
}
static void request(procedure *p){
    const cis_cfg *c=&p->cfg;
    uint8_t *b=p->tx;
    memset(b,0,sizeof p->tx);
    b[1]=c->cig;b[2]=c->cis;b[3]=c->phy;b[4]=c->rx_phy;
    put16(b+5,c->sdu);put24(b+9,10000);put24(b+12,c->reverse_us);
    put16(b+15,c->sdu);b[19]=c->nse;put24(b+20,c->sub);
    b[23]=1;b[24]=c->ft;b[25]=c->rx_ft;put16(b+26,8);
    put24(b+28,p->offset);put24(b+31,p->hi);put16(b+34,p->ref);
    start_tx(p,31,36,REQ);
}
int radio_begin(unsigned mask,const cis_cfg cfg[STREAMS]){
    sample clk[STREAMS]={0};
    unsigned first=__builtin_ctz(mask),longest=0;
    for(unsigned i=0;i<STREAMS;i++)if(mask&(1u<<i)){
        unsigned id=cfg[i].acl;
        if(id>=4 || !lld_con_env[id])return 0x3e;
        if(links[i].phase!=FREE || !read_clock(id,&clk[i]))return 1;
        if(cfg[i].interval>longest)longest=cfg[i].interval;
        for(unsigned j=0;j<STREAMS;j++)if(links[j].phase!=FREE && links[j].cfg.acl==id)return 12;
    }
    const program_t *base=&clk[first].cmd;
    int rel[STREAMS]={0};
    int best=-1000000,when=0,locked=-1;
    for(unsigned i=0;i<STREAMS;i++){
        if(mask&(1u<<i))
            rel[i]=time_diff(clk[i].cmd.hs,clk[i].cmd.hus,base->hs,base->hus);
        if(links[i].phase==LIVE){
            procedure *other=links+i;
            int origin=time_diff(other->anchor.hs,other->anchor.hus,base->hs,base->hus);
            rel[i]=origin;
            locked=mod_time(origin+2*(int)(other->offset+other->cfg.sync_us),20000);
        }
    }
    // Try all ISO phases on a 125 us grid; equal min/max pins a dual request.
    // For NSE=3, protect the first two exchanges. The last retry is
    // opportunistic: only the actual ACL event, not every 10 ms, owns it.
    // Leave both responders time for the round trip plus the eight-event
    // IND lead, without shifting one ear alone by an ACL interval.
    int lead=((mask&(mask-1))?18:11)*longest*2500;
    for(int t=lead+1000;t<lead+longest*2500;t+=250){
        int score=20000;
        bool valid=true;
        int sync=t+2*(int)cfg[first].sync_us;
        if(locked>=0)sync+=mod_time(locked-sync,20000);
        for(unsigned i=0;i<STREAMS;i++)if(mask&(1u<<i)){
            int start=sync-2*(int)cfg[i].sync_us;
            int period=cfg[i].interval*2500;
            int delay=mod_time(start-rel[i],period);
            if(delay<1000 || delay+800>=period){valid=false;break;}
            for(unsigned j=0;j<STREAMS;j++)if((mask&(1u<<j)) || links[j].phase==LIVE){
                int gap=mod_time(start-rel[j],20000);
                int busy_us=(cfg[i].nse>1?cfg[i].sub:0)+iso_duration(cfg[i].sdu+4);
                int free_hus=gap-1600;
                int after=20000-gap-2*busy_us;
                if(after<free_hus)free_hus=after;
                if(free_hus<score)score=free_hus;
            }
        }
        if(valid && score>best){best=score;when=sync;}
    }
    if(best<-2000)return 0x3b;
    for(unsigned i=0;i<STREAMS;i++)if(mask&(1u<<i)){
        procedure *p=links+i;
        p->cfg=cfg[i];
        int period=p->cfg.interval*2500;
        int d=when-2*(int)p->cfg.sync_us-rel[i];
        unsigned step=d/period;
        p->anchor=clk[i].cmd;
        p->anchor.hs=(p->anchor.hs+step*4*p->cfg.interval)&0xfffffff;
        p->ref=(uint16_t)(clk[i].evt+step);
        p->offset=(mod_time(d,period)+1)/2;
        p->hi=p->offset;
        if(locked<0 && (mask&(mask-1))==0 && p->cfg.interval>=16){
            p->offset=3500;p->hi=6000;
        }
        p->reason=0;
        request(p);
        hci_trace(i,1,p->cfg.acl,p->ref,p->offset,p->anchor.hs);
    }
    return 0;
}
int radio_disconnect(unsigned i,unsigned reason,bool local_loss){
    procedure *p=links+i;
    if(p->phase!=LIVE || p->reason || !lld_con_env[p->cfg.acl])return 1;
    p->tx[1]=p->cfg.cig;p->tx[2]=p->cfg.cis;p->tx[3]=reason;
    p->local_loss=local_loss?reason:0;
    start_tx(p,0x22,4,TERM);
    // A link already lost locally must not wait for the 40 s LLCP timeout.
    if(local_loss)p->deadline=esp_timer_get_time()+500000;
    return 0;
}
void radio_cancel(unsigned i){
    procedure *p=links+i;
    if(p->phase==TERM)
        hci_trace(i,27,p->cfg.acl,p->tx[3],p->ack,p->completed?(unsigned)p->submit_rc:0xffffffff);
    if(p->phase!=FREE)p->phase=CANCEL;
}
static void poll_one(unsigned i){
    procedure *p=links+i;
    if(p->phase==FREE)return;
    release_capture(p);
    if(p->phase==CANCEL){
        if((p->waiting && !p->completed) || p->held)return;
        if(p->waiting && !p->submit_rc && !p->ack && lld_con_env[p->cfg.acl] &&
           esp_timer_get_time()<p->deadline)return;
        memset(p,0,sizeof *p);
        return;
    }
    if(p->reason){hci_lost(i,p->reason);return;}
    if(p->phase==LIVE)return;
    unsigned id=p->cfg.acl;
    if(!lld_con_env[id] || esp_timer_get_time()>=p->deadline){
        hci_trace(i,8,p->phase,p->ack,p->received,p->submit_rc);
        hci_lost(i,p->local_loss?p->local_loss:(lld_con_env[id]?0x22:8));return;
    }
    if(p->phase!=RSP){
        if(!p->waiting){
            p->completed=0;__sync_synchronize();
            if(!r_btdm_vnd_offload_post(1,p))p->waiting=true;
            return;
        }
        if(!p->completed)return;
        if(p->submit_rc==-122){p->waiting=false;return;}
        if(p->submit_rc){
            hci_trace(i,8,p->phase,p->ack,p->received,p->submit_rc);
            hci_lost(i,p->local_loss?p->local_loss:0x3e);return;
        }
        if(!p->ack)return;
        if(p->phase==TERM){hci_lost(i,p->local_loss?p->local_loss:0x16);return;}
        if(p->phase==IND){
            if(p->received && p->rsp[0]!=32){hci_lost(i,p->rsp[p->received-1]);return;}
            int rc=iso_start(i,&p->cfg,&p->anchor,p->offset,p->aa);
            hci_trace(i,3,id,p->ref,p->offset,rc);
            if(rc){hci_lost(i,0x3e);return;}
            p->phase=LIVE;return;
        }
        p->phase=RSP;
    }
    if(!p->received)return;
    __sync_synchronize();
    const uint8_t *r=p->rsp;
    if(r[0]!=32){hci_lost(i,r[0]==7?0x1a:r[p->received-1]);return;}
    unsigned lo=get24(r+1),hi=get24(r+4),delta=(lo+10000-p->offset%10000)%10000;
    hci_trace(i,2,lo,hi,get16(r+7),cs[45*id+40]);
    if(lo<500 || hi<lo || delta>p->hi-p->offset || hi-lo>p->hi-p->offset-delta){
        hci_lost(i,0x1e);return;
    }
    // Keep the planned CIG epoch. A response may use another ACL reference
    // because each negotiated ACL interval is a multiple of ISO_Interval.
    p->offset+=delta;
    unsigned current=cs[45*id+40],ahead=(uint16_t)(p->ref-current);
    if(ahead<8 || ahead>=16384){
        unsigned steps=(uint16_t)(current+10-p->ref);
        p->ref=(uint16_t)(p->ref+steps);
        p->anchor.hs=(p->anchor.hs+steps*4*p->cfg.interval)&0xfffffff;
    }
    uint32_t aa=new_aa(id);
    memcpy(p->aa,&aa,4);memcpy(p->tx+1,p->aa,4);
    put24(p->tx+5,p->offset);put24(p->tx+8,p->cfg.group_us);
    put24(p->tx+11,p->cfg.sync_us);put16(p->tx+14,p->ref);
    start_tx(p,33,16,IND);
}
void radio_health(unsigned i){
    unsigned id=links[i].cfg.acl;
    if(id>=ACL_COUNT)return;
    const volatile uint8_t *c=lld_con_env[id];
    if(!c)return;
    unsigned last=*(const volatile uint32_t*)(c+88);
    unsigned age=(r_rwip_time_get().hs-last)&0xfffffff;
    hci_trace(i,12,age,health[id].apto,health[id].tx,health[id].rx);
    hci_trace(i,13,id,cs[45*id+40],get16(c+152),health[id].last_op);
}
void radio_poll(void){
    for(unsigned i=0;i<STREAMS;i++)poll_one(i);
}

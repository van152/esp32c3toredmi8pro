/* Unidirectional unframed CIS, BN=FT=1, up to three subevents. */
#include <stdint.h>
#include <stddef.h>
#include "tinycrypt/aes.h"
#include "esp_crypto_lock.h"
#include "esp_crypto_periph_clk.h"
#include "hal/aes_hal.h"

#include <string.h>
#include "esp_attr.h"
#include "esp_timer.h"
#include "tinycrypt/ccm_mode.h"
#include "tinycrypt/constants.h"
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "radio.h"
#include "esp_bt.h"

extern const uint32_t *const volatile r_ip_funcs_p;
extern const volatile uint8_t *const volatile lld_con_env[],*const volatile p_lld_env;
extern void *r_emi_get_mem_addr_by_offset(uint32_t);
_Static_assert(ISO_MTU+4<=255,"CIS length including MIC must fit the hardware descriptor");
#define IP(off,fn) ((fn)(uintptr_t)r_ip_funcs_p[(off)/4])
enum { MASK=0x0fffffff };
typedef struct {
    uint8_t data[ISO_MTU];
    uint16_t len,credits;
    uint32_t arrived;
} sdu_t;
typedef struct {
    volatile bool armed,busy;
    volatile unsigned last_rx,acks,skips,tx_irq,last_status,valid_rx,data_rx;
    unsigned sampled;
    unsigned index,central,off,slot,supervision,misses,peak_ccm,sent,empty,reported;
    unsigned read,write;
    bool established;
    uint64_t payload_counter;
    uint16_t chan_id,selector[37],bits[3],seq;
    uint8_t rank[37],map[37],hop[3];
    unsigned used,nse,sub,attempt,len,header,held;
    unsigned accepted,gap,duplicate,starved,returned,peak,age_max;
    unsigned attempts[3],success[3],expired,min_lead,failed,run,longest;
    unsigned f_rx,f_no;
    unsigned ft,sdu_seq,cur_sn,rq_left,rtx_ev,rtx_ok,rtx_drop;
    unsigned dropped,acl_skip[3],min_first,no_rsp,bad_rsp,nack;
    unsigned bad_st1,bad_st2,bad_other;
    volatile bool saw_rx;
    bool sdu_started,resending;
    unsigned total[3],miss[3],lost[3];
    bool active,in_flight;
    volatile bool data_event,acked,posted;
    volatile uint16_t *ctrl,*tx;
    uint8_t *payload,iv[8];
    struct tc_aes_key_sched_struct key;
    uint8_t session[16];
    program_t anchor,job;
    sdu_t queue[ISO_QUEUE];
    int64_t started_at,posted_at;
} channel;
static channel chans[STREAMS];
static volatile uint16_t *ring;

int iso_data(unsigned i,const uint8_t *p,unsigned n,unsigned fragments,unsigned seq){
    channel *s=chans+i;
    if(!s->armed || !s->established || s->write-s->read>=ISO_QUEUE || n>ISO_MTU)return -1;
    sdu_t *q=s->queue+(s->write%ISO_QUEUE);
    if(s->accepted){
        uint16_t delta=seq-s->seq;
        if(!delta)s->duplicate++;
        else if(delta!=1)s->gap++;
    }
    s->seq=seq;s->accepted++;
    q->arrived=(uint32_t)esp_timer_get_time();
    {
        unsigned depth=s->write-s->read;
        if(depth>=3){s->dropped++;s->returned+=fragments;hci_credit(i,fragments);return 0;}
    }
    q->len=n;q->credits=0;
    memcpy(q->data,p,n);s->write++;
    s->returned+=fragments;hci_credit(i,fragments);
    {
        unsigned depth=s->write-s->read+(s->held!=0);
        if(s->peak<depth)s->peak=depth;
    }
    return 0;
}
void iso_flush(unsigned i){
    channel *s=chans+i;
    unsigned credits=s->held;s->held=0;
    while(s->read!=s->write)credits+=s->queue[s->read++%ISO_QUEUE].credits;
    s->returned+=credits;
    hci_credit(i,credits);
}
// Only ccm_mode.c calls this primitive, inside seal() with a loaded key.
int cis_aes_block(uint8_t *out,const uint8_t *in,const TCAesKeySched_t sched){
    (void)sched;
    aes_hal_transform_block(in,out);
    return TC_CRYPTO_SUCCESS;
}
static int seal(channel *s,uint64_t count,uint8_t header,const sdu_t *q){
    uint8_t nonce[13],aad=header&0xa3;
    if(count>>39)return -1;
    for(unsigned i=0;i<5;i++)nonce[i]=count>>(8*i);
    nonce[4]|=0x80; // Central -> Peripheral.
    memcpy(nonce+5,s->iv,8);
    struct tc_ccm_mode_struct c;
    if(tc_ccm_config(&c,&s->key,nonce,13,4)!=TC_CRYPTO_SUCCESS)return -1;
    esp_crypto_sha_aes_lock_acquire();
    esp_crypto_aes_enable_periph_clk(true);
    int rc=-1;
    if(aes_hal_setkey(s->session,16,ESP_AES_ENCRYPT)==16){
        rc=tc_ccm_generation_encryption(s->payload,q->len+4,&aad,1,q->data,q->len,&c)==TC_CRYPTO_SUCCESS?0:-1;
    }
    static const uint8_t zero[16]={0};
    aes_hal_setkey(zero,16,ESP_AES_ENCRYPT);
    esp_crypto_aes_enable_periph_clk(false);
    esp_crypto_sha_aes_lock_release();
    return rc;
}
// Vol 6 Part B 4.5.8.3: reverse each byte, then multiply-add modulo 2^16.
static uint16_t step16(uint16_t x,uint16_t id){
    x=((x&0x5555)<<1)|((x>>1)&0x5555);
    x=((x&0x3333)<<2)|((x>>2)&0x3333);
    x=((x&0x0f0f)<<4)|((x>>4)&0x0f0f);
    return 17u*x+id;
}
static uint16_t first_prn(uint16_t evt,uint16_t id){
    uint16_t p=evt^id;
    for(unsigned j=0;j<3;j++)p=step16(p,id);
    return p;
}
static void plan_hops(channel *s,uint16_t evt){
    unsigned n=s->used,id=s->chan_id;
    uint16_t prn_s=first_prn(evt,id);
    unsigned e=prn_s^id,idx=s->rank[e%37];
    if(idx>=n)idx=(e*n)>>16;
    s->hop[0]=s->map[idx];
    unsigned d=n>7?3:n>6?2:1;
    if(n>17)d=n>32?11:(n-10)/2;
    for(unsigned j=1;j<s->nse;j++){
        prn_s=step16(prn_s,id);
        unsigned se=prn_s^id;
        idx=(idx+d+((se*(n+1-2*d))>>16))%n;
        s->hop[j]=s->map[idx];
    }
}
// CS+34..38 is the current link map; the high 11 bits are unrelated.
static bool refresh_map(channel *s){
    const volatile uint16_t *acl=s->ctrl+45*((int)s->central-(int)s->slot);
    uint16_t m[3]={acl[17],acl[18],acl[19]&31};
    if(s->used && !memcmp(s->bits,m,sizeof m))return true;
    unsigned n=0;
    for(unsigned j=0;j<37;j++){
        s->rank[j]=255;
        if(m[j/16]&(1u<<(j%16))){
            s->map[n]=j;s->rank[j]=n++;
        }
    }
    s->used=n;
    if(n<2)return false;
    memcpy(s->bits,m,sizeof m);
    s->ctrl[17]=m[0];s->ctrl[18]=m[1];
    s->ctrl[19]=(s->ctrl[19]&~31u)|m[2];
    return true;
}
// The isolated CS runs the Rev3 ACL CSA#2 engine. Use a counter whose
// *unmapped* channel is exactly the requested used channel for each retry.
// This selector is not the CIS payload counter, event number or SN.
static bool selectors(channel *s){
    unsigned left=37;
    uint64_t seen=0;
    for(unsigned k=0;k<=UINT16_MAX && left;k++){
        unsigned ch=(first_prn(k,s->chan_id)^s->chan_id)%37;
        if(seen&(1ULL<<ch))continue;
        seen|=1ULL<<ch;
        s->selector[ch]=k;
        left--;
    }
    return !left;
}
static void IRAM_ATTR frame(unsigned hs,unsigned context,unsigned type){
    if(context<4 || context>5)return;
    channel *s=chans+(5-context);
    if(!s->busy || s->job.hs!=hs)return;
    if(type==3)s->tx_irq++;
    if(type<=2){
        while(IP(676,unsigned(*)(unsigned))(context)){
            unsigned slot=p_lld_env[216];
            volatile uint16_t *r=ring+10*slot;
            unsigned st=r[1],h=r[2];
            s->saw_rx=true;
            s->last_status=(st<<16)|h;
            if((st==0 || st==0x20) && (h&0xffea)==0x0040){
                unsigned evt=(unsigned)s->payload_counter;
                if(s->last_rx!=evt+1){
                    s->valid_rx++;
                    if(s->data_event)s->data_rx++;
                }
                if(s->data_event && ((h>>2)&1)!=(s->cur_sn&1))s->acked=true;
                s->last_rx=evt+1;
            }
            IP(680,void(*)(void))();
        }
    }
    if(type<2 || type==4){
        if(type)s->skips++;
        __sync_synchronize();s->busy=false;
    }
}
int iso_start(unsigned i,const cis_cfg *cfg,const program_t *anchor,unsigned offset,const uint8_t *aa){
    if(i>=STREAMS || !cfg->nse || cfg->nse>3 || (cfg->nse>1 && !cfg->sub))return -1;
    unsigned id=cfg->acl,slot=5-i;
    channel *s=chans+i;
    if(id>=4 || !lld_con_env[id] || lld_con_env[slot] || s->busy || s->off)return -1;
    memset(s,0,sizeof *s);
    s->off=radio_reserve_iso();
    if(!s->off)return -2;
    s->central=id;s->index=i;s->slot=slot;
    // Projected from the real ACL command; no exact-count latch is required.
    s->anchor=*anchor;
    unsigned fine=anchor->hus+2*offset;
    s->anchor.hs=(anchor->hs+fine/625)&MASK;
    s->anchor.hus=fine%625;
    // Local RX grace only. Parent ACL loss still tears down immediately.
    s->supervision=cfg->timeout<1500 ? 1500 : cfg->timeout;
    s->payload=r_emi_get_mem_addr_by_offset(s->off);
    ring=r_emi_get_mem_addr_by_offset(0x1000);
    volatile uint16_t *all=r_emi_get_mem_addr_by_offset(0x400);
    const volatile uint16_t *acl=all+45*id;
    volatile uint16_t *c=all+45*slot;
    s->ctrl=c;
    s->tx=(volatile uint16_t*)r_emi_get_mem_addr_by_offset(0x1400)+63*slot;
    if((acl[1]&0x300)!=0x300)return -1;
    // Rev3 controller already derived the ACL session key from LTK/SKD.
    // CS+44 holds the AES-order key; IV base is at CS+60.
    radio_session(id,s->session,s->iv);
    for(unsigned j=0;j<4;j++)s->iv[j]^=aa[j];
    for(unsigned j=0;j<45;j++)c[j]=j<22?acl[j]:0;
    c[1]=0x0800|slot;c[2]=(acl[2]&~15u);
    c[6]=aa[0]|(aa[1]<<8);c[7]=aa[2]|(aa[3]<<8);
    c[11]=0xc000;c[12]=0;
    s->chan_id=c[6]^c[7];s->sub=cfg->sub;s->nse=cfg->nse;s->ft=cfg->ft?cfg->ft:1;
    if(!refresh_map(s) || !selectors(s))return -3;
    hci_trace(i,20,s->nse,s->sub,s->used,offset%10000);
    __sync_synchronize();s->armed=true;
    {
        static const esp_power_level_t lv[5]={ESP_PWR_LVL_P20,ESP_PWR_LVL_P18,ESP_PWR_LVL_P15,ESP_PWR_LVL_P12,ESP_PWR_LVL_P9};
        int r1=-1,r2=-1,used=3;
        for(int k=0;k<5;k++){
            r1=esp_ble_tx_power_set(ESP_BLE_PWR_TYPE_CONN_HDL1,lv[k]);
            r2=esp_ble_tx_power_set(ESP_BLE_PWR_TYPE_CONN_HDL2,lv[k]);
            if(r1==0 && r2==0){used=k;break;}
        }
        hci_trace(i,23,(unsigned)(used*10+r1+1),(unsigned)(r2+1),
            (unsigned)esp_ble_tx_power_get(ESP_BLE_PWR_TYPE_CONN_HDL1),(unsigned)esp_ble_tx_power_get(ESP_BLE_PWR_TYPE_CONN_HDL2));
    }
    return 0;
}
// A 1-tick sleep would consume the ~375 us turnaround after a 155 B
// exchange. Keep servicing H4 without sleeping until the train retires.
enum { POST_HUS=3600, MIN_HUS=500, RETRY_HUS=420 };
bool iso_urgent(void){
    for(unsigned i=0;i<STREAMS;i++)if(chans[i].armed && chans[i].active)return true;
    return false;
}
static int remaining(const program_t *job,bt_time now){
    return time_diff(job->hs,job->hus,now.hs,now.hus);
}
void iso_push(unsigned i){
    channel *s=chans+i;
    if(!s->busy)return;
    int lead=remaining(&s->job,r_rwip_time_get());
    if(!s->armed || !lld_con_env[s->central] || lld_con_env[s->slot] ||
       lead<(s->attempt?RETRY_HUS:MIN_HUS)){
        s->skips++;
        __sync_synchronize();s->busy=false;return;
    }
    unsigned *minimum=s->attempt?&s->min_lead:&s->min_first;
    unsigned us=lead/2;
    if(!*minimum || us<*minimum)*minimum=us;
    s->attempts[s->attempt]++;
    IP(1736,void(*)(program_t*))(&s->job);
    __sync_synchronize();s->posted=true;
}
static void release_head(channel *s){
    if(s->read==s->write)return;
    sdu_t *q=s->queue+(s->read%ISO_QUEUE);
    unsigned cr=q->credits;
    s->returned+=cr;hci_credit(s->index,cr);
    s->read++;
    s->sdu_started=false;s->resending=false;s->rq_left=0;
}
static void advance(channel *s,unsigned count){
    s->misses+=count;
    while(count--){
        if(s->read!=s->write){
            sdu_t *q=s->queue+(s->read%ISO_QUEUE);
            if(q->len && s->sdu_started && s->rq_left>0){
                s->rq_left--;s->resending=true;
            }else{
                if(q->len){s->failed++;s->lost[s->payload_counter%3]++;}
                release_head(s);
            }
        }
        s->payload_counter++;
    }
}
static void prepare(channel *s){
    if(!refresh_map(s)){hci_local_lost(s->index,0x1f);return;}
    unsigned ev=(unsigned)s->payload_counter;
    plan_hops(s,(uint16_t)ev);
    s->attempt=0;s->acked=false;s->len=0;s->header=0x41;
    if(s->read!=s->write){
        sdu_t *q=s->queue+(s->read%ISO_QUEUE);
        unsigned age=(uint32_t)esp_timer_get_time()-q->arrived;
        if(age>s->age_max)s->age_max=age;
        if(q->len){
            if(!s->sdu_started){
                s->cur_sn=s->sdu_seq&1;s->sdu_seq++;
                s->sdu_started=true;s->resending=false;
                s->rq_left=s->ft>1?s->ft-1:0;
            }
            s->header=s->cur_sn<<3;
            int64_t t=esp_timer_get_time();
            if(seal(s,ev,s->header,q)){hci_local_lost(s->index,0x1f);return;}
            unsigned elapsed=esp_timer_get_time()-t;
            if(elapsed>s->peak_ccm)s->peak_ccm=elapsed;
            s->len=q->len+4;
        }else release_head(s);
    }else if(s->sent)s->starved++;
    s->data_event=s->len!=0;
    s->active=true;
}
static void finish(channel *s){
    unsigned phase=(unsigned)(s->payload_counter%3);
    if(s->len){
        s->total[phase]++;
        if(!s->resending){
            s->sent++;
            if(s->attempt || !s->acked)s->miss[phase]++;
        }else s->rtx_ev++;
        if(s->acked){
            s->acks++;s->success[s->attempt]++;s->run=0;
            if(s->resending)s->rtx_ok++;
            release_head(s);
        }else if(s->rq_left>0){
            s->rq_left--;s->resending=true;
        }else{
            s->failed++;s->lost[phase]++;
            if(s->last_rx==s->payload_counter+1)s->f_rx++;else s->f_no++;
            if(s->resending)s->rtx_drop++;
            if(++s->run>s->longest)s->longest=s->run;
            release_head(s);
        }
    }else s->empty++;
    s->payload_counter++;
    s->active=false;
}
static void transmit(channel *s){
    unsigned n=(unsigned)s->payload_counter;
    while(s->attempt<s->nse){
        unsigned j=s->attempt;
        unsigned fine=s->anchor.hus+2*j*s->sub;
        s->job=s->anchor;
        s->job.hs=(s->anchor.hs+32*n+fine/625)&MASK;
        s->job.hus=fine%625;
        int lead=remaining(&s->job,r_rwip_time_get());
        // If an ACL consumed a subevent, the next retry can still be
        // several milliseconds away. Do not put it ahead of the ACL in ET.
        if(lead>POST_HUS)return;
        if(lead<(j?RETRY_HUS:MIN_HUS)){
            s->expired++;
            if(!j)s->misses++;
            if(!s->len)break;
            s->attempt++;continue;
        }
        s->job.duration=2*iso_duration(s->len);
        if(radio_iso_conflict(&s->job)){
            s->acl_skip[j]++;
            if(!s->len)break;
            s->attempt++;continue;
        }
        unsigned base=0x1400+126*s->slot;
        volatile uint16_t *d=s->tx,*c=s->ctrl;
        d[7]=0x8000|base;d[8]=0;d[9]=0;
        // Restore TX SN on each data attempt; leave NPI to the ACL engine.
        if(s->len)c[12]=(c[12]&~0x2000u)|((s->cur_sn&1)<<13);
        d[1]=(s->len<<8)|s->header;d[2]=s->off;
        c[14]=base;c[40]=j?s->selector[s->hop[j]]:(uint16_t)n;
        d[0]=base+14;
        s->job.cb=frame;s->job.context=s->slot;s->job.id=s->slot;
        s->posted_at=esp_timer_get_time();
        s->saw_rx=false;s->posted=false;s->in_flight=true;s->busy=true;__sync_synchronize();
        if(radio_post_iso(s->index)){
            s->busy=false;s->in_flight=false;
        }
        return;
    }
    finish(s);
}
static void stats(channel *s){
    hci_trace(s->index,5,s->sent,s->empty,s->acks,s->last_rx);
    hci_trace(s->index,6,s->misses,s->skips,s->peak_ccm,s->tx_irq);
    hci_trace(s->index,11,s->valid_rx,s->data_rx,s->last_status,s->ctrl[12]);
    hci_trace(s->index,14,s->success[0],s->success[1],s->success[2],s->failed);
    hci_trace(s->index,15,s->attempts[1],s->attempts[2],s->expired,s->min_lead);
    hci_trace(s->index,25,s->dropped,s->failed,s->sent,s->acks);
    hci_trace(s->index,28,s->no_rsp,s->bad_rsp,s->nack,s->min_first);
    hci_trace(s->index,29,s->bad_st1,s->bad_st2,s->bad_other,s->attempts[0]);
    hci_trace(s->index,26,s->acl_skip[0],s->acl_skip[1],s->acl_skip[2],s->attempts[0]);
    hci_trace(s->index,22,s->f_rx,s->f_no,s->valid_rx,s->data_rx);
    hci_trace(s->index,24,s->rtx_ev,s->rtx_ok,s->rtx_drop,s->failed);
    for(unsigned j=0;j<3;j++)
        hci_trace(s->index,16+j,s->total[j],s->miss[j],s->lost[j],s->longest);
    hci_trace(s->index,19,s->accepted,s->gap,s->duplicate,s->starved);
    hci_trace(s->index,21,s->returned,s->peak,s->age_max,s->write-s->read);
    radio_health(s->index);
}
static void retire(channel *s){
    if(s->off && !s->busy){
        radio_release_iso(s->off);s->off=0;
    }
}
void iso_service(void){
    // The Rev3 ET is FIFO. Do not post the other ear ahead of a possible
    // retry. Once the last attempt is posted, the other CS may be armed
    // immediately: no earlier ET entry can still be needed for this train.
    for(unsigned i=0;i<STREAMS;i++){
        channel *s=chans+i;
        if(!s->armed || !s->active)continue;
        if(s->busy){
            int64_t el=esp_timer_get_time()-s->posted_at;
            if(el>5000){
                s->expired++;
                s->busy=false;s->in_flight=false;s->posted=false;
            }else{
                if(s->posted && s->attempt+1==s->nse)continue;
                return;
            }
        }
        __sync_synchronize();
        if(s->in_flight){
            s->in_flight=false;
            if(!s->attempt && s->len && s->posted && !s->acked){
                if(!s->saw_rx)s->no_rsp++;
                else if(s->last_rx!=(unsigned)s->payload_counter+1){
                    s->bad_rsp++;
                    unsigned st=s->last_status>>16;
                    if(st==1)s->bad_st1++;
                    else if(st==2)s->bad_st2++;
                    else s->bad_other++;
                }
                else s->nack++;
            }
            if(!s->len || s->acked || s->attempt+1>=s->nse)finish(s);
            else s->attempt++;
        }
        if(s->active){transmit(s);return;}
    }
    channel *next=NULL;
    int soon=POST_HUS+1;
    for(unsigned i=0;i<STREAMS;i++){
        channel *s=chans+i;
        if(!s->armed){retire(s);continue;}
        if(s->active)continue;
        if(!lld_con_env[s->central] || lld_con_env[s->slot]){hci_lost(i,8);continue;}
        int64_t now=esp_timer_get_time();
        // Read only the non-key link state after the ISR released the CS.
        if(s->data_rx && s->data_rx!=s->sampled && (s->data_rx<=16 || !(s->data_rx%500))){
            s->sampled=s->data_rx;
            hci_trace(i,10,s->last_rx-1,s->last_status,
                s->ctrl[12]|((unsigned)s->ctrl[1]<<16),s->tx[0]|((unsigned)s->tx[1]<<16));
        }
        if(!s->established && s->last_rx){
            s->established=true;
            hci_trace(i,4,s->anchor.hs,s->anchor.hus,s->last_rx,s->last_status);
            hci_established(i,0);
        }
        bt_time clk=r_rwip_time_get();
        unsigned n=(unsigned)s->payload_counter;
        int left=time_diff((s->anchor.hs+32*n)&MASK,s->anchor.hus,clk.hs,clk.hus);
        if(!s->started_at && left<=POST_HUS)s->started_at=now+left/2;
        int last=left;
        if(s->read!=s->write && s->nse>1)
            last+=2*(int)s->sub*(s->nse-1)+(MIN_HUS-RETRY_HUS);
        if(last<MIN_HUS){
            unsigned late=(MIN_HUS-last+19999)/20000;
            advance(s,late);n+=late;left+=late*20000;
        }
        // Establishment is measured from the first anchor, not IND CFM.
        // Once established, only a full supervision interval without valid
        // CIS RX is loss; missing host data and a late scheduler tick are not.
        if(!s->established && s->started_at && now-s->started_at>=400000){
            hci_trace(i,9,2,n,s->last_rx,s->last_status);
            hci_local_lost(i,0x3e);continue;
        }
        if(s->established && (n-s->last_rx>=s->supervision || s->payload_counter>>39)){
            hci_trace(i,9,3,n,s->last_rx,s->last_status);
            hci_local_lost(i,8);continue;
        }
        if(n-s->reported>=200){s->reported=n;stats(s);}
        if(left<soon){next=s;soon=left;}
    }
    if(next){
        prepare(next);
        if(next->active)transmit(next);
    }
}
void iso_stop(unsigned i){
    channel *s=chans+i;
    if(!s->off)return;
    s->armed=false;
    stats(s);
    // Defer EM release to frame completion instead of blocking H4 commands.
    retire(s);
    wipe(s->session,sizeof s->session);wipe(s->iv,sizeof s->iv);
    wipe(s->queue,sizeof s->queue);
}
void iso_reset(void){
    // After native reset, even orphaned ET entries have been discarded.
    wipe(chans,sizeof chans);
}

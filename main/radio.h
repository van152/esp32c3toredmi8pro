#pragma once
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

enum { STREAMS=2, FIRST_CIS=0x40, ISO_MTU=251, ISO_CREDITS=4, ISO_QUEUE=16, ACL_COUNT=6 };
typedef struct {
    uint8_t cig,cis,nse,phy,rx_phy,ft,rx_ft;
    uint16_t acl,sdu,interval,sub,timeout;
    unsigned reverse_us, group_us, sync_us;
} cis_cfg;

static inline unsigned get16(const volatile uint8_t *p){return p[0]+256u*p[1];}
static inline unsigned get24(const volatile uint8_t *p){return get16(p)+(p[2]<<16);}
static inline void put16(uint8_t *p,unsigned v){p[0]=v;p[1]=v>>8;}
static inline void put24(uint8_t *p,unsigned v){put16(p,v);p[2]=v>>16;}
static inline void wipe(void *p,unsigned n){volatile uint8_t *v=p;while(n--)*v++=0;}

int radio_init(void);
void radio_reset(void);
void radio_host_cis(void);
void radio_encrypt(unsigned h,const uint8_t *ltk_le);
void radio_encrypted(unsigned h,bool ok);
void radio_session(unsigned h,uint8_t *key,uint8_t *iv);
void radio_forget(unsigned h);
typedef struct {
    void (*cb)(unsigned,unsigned,unsigned);
    uint32_t hs,hus,duration,context; // Rev3 duration is in half-microseconds.
    uint8_t prio[3],mode,id,opts[7];
} program_t;
_Static_assert(sizeof(program_t)==32 && offsetof(program_t,id)==24,"Rev3 event ABI");
// Timestamps use a 28-bit half-slot clock and 0..624 half-microseconds.
typedef struct { uint32_t hs,hus; } bt_time;
extern bt_time r_rwip_time_get(void);
static inline int32_t time_diff(unsigned hs,unsigned fine,unsigned origin,unsigned base){
    int32_t d=(int32_t)((hs-origin)<<4)>>4;
    return d*625+(int32_t)fine-(int32_t)base;
}
// 1M job, in microseconds. len includes the MIC for a data PDU.
static inline unsigned iso_duration(unsigned len){return 400+8*len;}
bool radio_iso_conflict(const program_t *job);
int radio_begin(unsigned mask,const cis_cfg cfg[STREAMS]);
void hci_trace(unsigned i,unsigned tag,unsigned a,unsigned b,unsigned c,unsigned d);
void radio_poll(void);
void radio_health(unsigned i);
void radio_cancel(unsigned i);
int radio_disconnect(unsigned i,unsigned reason,bool local_loss);
void hci_established(unsigned i,unsigned status);
void hci_lost(unsigned i,unsigned reason);
void hci_local_lost(unsigned i,unsigned reason);
void hci_credit(unsigned i,unsigned count);
int radio_post_iso(unsigned i);
unsigned radio_reserve_iso(void);
void radio_release_iso(unsigned off);

int iso_start(unsigned i,const cis_cfg *cfg,const program_t *anchor,unsigned offset,const uint8_t *aa);
void iso_reset(void);
void iso_service(void);
bool iso_urgent(void);
void iso_push(unsigned i);
void iso_stop(unsigned i);
void iso_flush(unsigned i);
int iso_data(unsigned i,const uint8_t *p,unsigned n,unsigned fragments,unsigned seq);

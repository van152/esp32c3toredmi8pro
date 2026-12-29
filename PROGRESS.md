# ESP32-C3 / REDMI Buds 8 Pro：真实 CIS 实验

> 公开版说明：以下为原实验记录，设备标识、地址和路径已替换。记录中的镜像大小、校验值及测量结果属于当时的构建；含原板地址的文件不再公开。当前启动方式与重编镜像见 [HANDOFF.md](HANDOFF.md)。

## 起点
- Ubuntu 项目 `~/esp_dev/project/a`，`source ~/esp_dev/activate.sh`（ESP-IDF v6.1.1）；`esp-usb --grant` 后 `esptool --chip esp32c3 -p /dev/ttyACM0 --no-stub chip-id` 确认 revision v0.3、USB Serial/JTAG。
- 旧日志 evidence/prior-encrypted-pacs-ascs.log 仅证明双耳加密 ACL 和读服务，非本轮写入。Sink PAC 0x00b4 / 0x03 / 26..155；选择 LC3 16_2_1（16 kHz、10 ms、40 octets），单声道按耳机 Location 选择，CIG=0、CIS=0。
- 本轮替换 air_exchange 和 radio 的旧逻辑。先执行 CCCD 查找、写请求、CP 和状态通知、读回确认；之后核对 rev3 ROM。

## 首次构建与 ROM 核查
- idf.py reconfigure 首次报错 bt/include/include 不存在，bt/CMakeLists.txt 读取小写 idf_target，项目内给它相同的 esp32c3 值。没有修改 IDF。
- `rom=$ESP_ROM_ELF_DIR/esp32c3_rev3_rom.elf; riscv32-esp-elf-objdump --disassemble=r_lld_con_llcp_tx "$rom"` 等，见 evidence/rev3-llcp.asm。
- 4001c228 将 LLCP 节点放到 lld_con_env[id]+36；4001c23e 通过表 +976 调用编程；4001ac86/90 取 EM offset 和 opcode，4001aca8 表 +1936。4001a99c/a9a0 取节点 +6 字节长度、+4 偏移，a9a4 设 LLID 3，a9ec..a9f6 检查 flags 0x40 加 4，aa0a..aa42 拼高 8 位长度和低位 LLID/MD；aa5c 写偏移。4001cbbe..cbe8 在 CS+2 设置 bit9、env+132 设置 bit6。这里未见 27 字节长度裁剪；实际还需核对 ECO。
- 40002fc2..2fe2 free 按 (offset-0x1c00)/27 求索引，最多 20 槽。必须真正占有相邻两槽，不能直接越界写。40011174..1194 TX CFM 会弹出 llc_env+40 的节点并调用 +4 回调、释放，裸调 LLD 必须配对 LLC 队列。

## RAM 执行
- 项目内设置小写 idf_target 后 idf.py build 成功。CLI `esptool --chip esp32c3 -p /dev/ttyACM0 --no-stub --after no-reset load-ram build/C3Air.bin` 装载成功，但重开串口使 USB_UART_CHIP_RESET 回到 Flash（ascs-01.log，仅留启动段）。改用同一个 esptool 5.7.0 串口句柄：
```python
import esptool
from esptool.targets.esp32c3 import ESP32C3ROM
esp=ESP32C3ROM('/dev/ttyACM0',115200)
esp.connect()
esptool.load_ram(esp,'build/C3Air.bin')
esp._port.timeout=0.3
while True:
    line=esp._port.readline()
    if line: print(line.decode(errors='replace').rstrip(),flush=True)
    if b'C3P END ' in line: break
esp._port.close()
```
- ascs-02.log 有 RADIO rc=0 和 SCAN；24 秒观察未匹配。不是 ASCS 验证成功。

## 真实控制面和握手入口（编译完成，实测见下）
- ascs-03.log：60 秒 reports=1157 eligible=0 dropped=0。随后改主动扫描、允许短名称、记录含 ASCS/PACS 的报告。没有连接不能把它算作写入。
- main/air.c 按 MTU 128 协商且重组 ACL，查找 0x2902，写 0100；对每耳首个 Sink ASE 单独配置，CP 成功响应 + ASE 通知 + Read Response 三者分开校验。QoS：CIG/CIS 0/0、10000 us、unframed、2M、40 B、RTN 2、10 ms、PD 取 40000 us 并限制到服务端区间。Enable Metadata 为 Media。
- main/radio.c 走真实 LLC CFM 队列 + 双槽 EM + LLD。REQ: 36 B，单向 BN=1/0、FT=1/1、NSE=3、Sub_Interval=1250 us、ISO_Interval=8，偏移 3500..6000 us。收到 9 B RSP 后回收 RX、解析范围和参考事件，发送 16 B IND。仅收到 CFM 不算 CIS 成立。
- 首次联调版 build/C3Air.elf 对应 evidence/cis-eco.asm：TX 40384f84/88 读 len/off、40384fd8/de 加密加 4、40384ff6 左移 8；403aa6c0 分配，403aa718 调 +872，403aa738 失败归还；403aa4a8 从 +260 取 RX 释放函数。不同构建 ELF 地址可能移动。命令：riscv32-esp-elf-objdump --disassemble=r_lld_con_tx_prog_new_packet_hack build/C3Air.elf 等。
- PDU 布局参照 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/pdu.h ，延迟换算参照 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/ull_central_iso.c 。

- ascs-04.log: 主动扫描 1812 报告，audio=0，eligible=0，dropped=0。cis-01.log: tx=1 rx=1 et=1 task=0，因 offload 槽 1 已占用而提前中止这版。初版 ELF 40382ee8/ea 注册 1，40399632/34 注册 0；40388534..48 将参数尾调到槽函数。改用唯一 txbuf 指针分流，其余转发原回调、退出时恢复。

## 独立 CIS 数据面首子事件：已联编，等待真实握手
- cis-02.log 实测上电 LL hooks tx=1 rx=1 et=1 task=1，证明已注册和分流，不是 TX/ACK。期间继续做数据面；其后生成的镜像并非 cis-02 正在运行的镜像。
- main/iso.c，main/CMakeLists.txt 增加 TinyCrypt ccm_mode.c。用本机 liblc3.so.1、lc3_setup_encoder(10000,16000,16000,...) 和 lc3_encode(S16) 编码 400 Hz、峰值 400、单声道 160 样本的第 6 帧。40 字节帧重复解码，实测 min=-442 max=444 RMS=312.03，仅为音源核验。非耳机播音证据。
- evidence/rev3-cs-et.asm：4001b866..890 CS 步长 90，基址 0x400；4001b968..9b0 将连接参数 0..3 装入 CS+12/+14，4001b9b4..9f8 参数 4..6 到 +16/+18；4001bad4..bb46 信道图 +34/+36/+38。4001bfd2..bff8 TX 头指针 +28 = 0x1400+126*id。4001b046..0e0 CS+4 低 4 位为两个 2 bit PHY。4001ad0c..2e CS+80 事件号；4001cc3e..7e RX 加密 CS+2 bit8，TX bit9。4001cc92..cdca 设置会话材料及计数区，未记录密钥。
- evidence/rev3-scheduler.asm：40030eec..0f3c 以 16 B 步长写 ET，+2/+4 为半时隙时间，40030f5e..9e 写 +6=624-hus，4003102e..4a 调用 +1960 后才递增索引；40030cae 写 +8 为 CS 半字偏移。数据版 ECO 在 40388324..34a 才写该字段，故 wrapper 改在 real 返回后取样。400308b2..cc RX 回调类型 2，40030b46..5a 结束回调；4001a268..2d8 用 +676 检查当前槽，0x1000+20*p_lld_env[216]，状态 +2、头 +4，4001a2f8 经 +680 回收。
- 数据版 ECO 见 evidence/cis-data-eco.asm：403850fa 取长度、4038514e/54 加 4、4038516c 左移 8，403ab09e 回收 RX。复查用 riscv32-esp-elf-objdump --disassemble=r_sch_prog_push "$rom" 等。
- 参考 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/ull_conn_iso.c 的 IV/方向、https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/nordic/lll/lll_central_iso.c 的 CRC 和计数、https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/nordic/hal/nrf5/radio/radio.c 的 AAD 掩码 0xa3。每次选新 AA，CIS 使用 ACL CRCInit、39 bit 计数、方向 1、低 32 bit IV XOR AA，4 B MIC。
- 仅在真实 RSP 与 IND CFM 后启动：以参考 ACL 的 cmd.hs/hus + offset + n*10000us 规划首子事件，独立 CS 5 关闭硬件 CCM，TX LLID=00 + 44 B，T_IFS 预计由基带切换。仍需实测：密钥字节序、CSA#2/序号行为、LLID=00 是否会被改写、ET 是否执行、RX 头与 ACK、150 us 实际间隔。当前仅首子事件，未实现其余两个重传子事件；6 次无 ACK 结束采样，不据此判硬件限制。120 个事件观察期不等于持续稳定 Streaming。

## 当前数据版复现和判据
- ssh c3air-host 后：
```sh
cd ~/esp_dev/project/a
source ~/esp_dev/activate.sh
idf.py build
# 无串口权限时执行 esp-usb --grant；按上文同句柄 esptool.load_ram 示例运行，重开串口可能复位。
```
- 当前镜像 build/C3Air.bin（280528 B）；当前联编反汇编 evidence/cis-current-eco.asm，RX 释放表读取地址 403ab1e6。控制流程 main/air.c → main/radio.c → main/iso.c。按耳依次连接，各使用其第一个 Sink ASE，未实现双耳同时同步。
- cis-03 设置 HCI LE Set Extended Scan Parameters 主动 1M+Coded，失败则退回 1M。最长等待 45 分钟，匹配 REDMI Buds 8 Pro 可连接报告后自动配对、发现、写入和尝试 CIS。未授权的其他设备不连接。检查 HCI< 命令完成的实际状态。扫描报告数量不是设备数。
- 命中后：先看 SECURE、CCCD、CP response=00、CONFIRMED state=1/2/3；再对照 LL> n=36、LLTX hdr=2803 或 2813、LL< n=9 20...、LL> n=16、CFM 和有无 22...。只有真实 RX 状态、NESN 及 ASE state=4 能支持数据面判断，不拿 TX 或 state=3 代替。当前 ACK 日志不能单独证明准确 T_IFS，仍需测量。

## 2026-12-28 16:26 CST：现场状态
- 完整 8 分钟 cis-02，最后两行：

```text
C3P FOUND reports=15964 eligible=0 weak=0 partial=0 ambiguous=0 rssi=-128
C3P END result=-21 attempts=0 links=0 completed=0 closed=0 dropped=0 down=0 deinit=0
```
- cis-03 已经在 /dev/ttyACM0 通过同句柄 esptool.load_ram 运行。收到的控制器回执：

```text
C3P LL hooks tx=1 rx=1 et=1 task=1
C3P HCI> n=17 0141200d00000501500050000150005000
C3P HCI< n=7 040e0405412000
C3P HCI< n=7 040e0405422000
```
- 截至这次写入，本轮没有新 ACL、没有对 19970 的写入、没有 REQ/RSP/IND 或 CIS ACK。不是硅片证伪。等待耳机处于 LE Audio 可发现状态；若耳机更名，需要匹配当前名称。实时日志 evidence/cis-03.log；当前扫描最长 45 分钟，命中自动执行，串口不要另开。
- 双 PHY 运行计数实测：C3P SCAN reports=2000 extended=23 connectable=1966 audio=0 matched=0。

## cis-03 完整双耳结果与 cis-04 修复
两条独立加密连接均写 19971、19974、19977 成功；19970 op=01/02/03 response=00 reason=00，19973 状态依次 1/2/3，QoS 0/0, 10000 us, 2M, 40 B, RTN=2, MTL=10 ms, PD=40000 us。Enable 通知 1b054e010300000403020400 后多读 0a054e，两次 -112，未进 REQ。改为成功 CP + 目标 ASE Enabling 通知后直接进入 radio_cis，重置 60 s 预算；保留 Codec/QoS 读回。运行同上 idf.py build + 同串口 esptool.load_ram。

- cis-04：修订版已编译、RAM 启动，60 s 监听内未见目标；无从验证新分支。cis-05：从 cis-03 两条 HCI 0x2043 解析两个 public 地址，扫描无匹配时直连两耳，两次 result=-34，links=0。cis-06 延长监听至 300 s，按名称或已验证地址识别，超时仍尝试两地址。串口原始记录在 evidence/cis-NN.log。

## cis-06 运行期间的联编修正（尚未装入该窗口）
- cis-05 两次 HCI 0x2043 Command Status 00，8.2 s 无连接完成，主机发 0x200e 并收到完成后 status=02。并非对端协议拒绝。cis-03 读回后未见 ATT 响应，旧代码把超时与格式错误合并为 -112，不能由它反推 limit 已耗尽。
- 对照 evidence/cis-rx-dispatch.asm：r_lld_con_rx_hack 40385bea..5bf8 在 RX 加密且长度>4 时减 4，40385c02 调 +916。Rev3 40019e64 对 LLID 3 走 40019e88 消息 523，40019e8e/98、40019ea8/aa 写入长度、EM、指针、事件号；此段未见按 0x20 拒绝。命令 riscv32-esp-elf-objdump --disassemble=r_lld_con_rx_llcp_check "$rom" 以及 --disassemble=r_lld_con_rx_hack build/C3Air.elf。
- ROM 4001ba00..36 参数[38]写 CS+22 bit14，bit15 常置，4001ba46..52 取反写 env+132 bit9，4001ae48..aa 后者控制传统 hop 更新。CS+22 从 8000 改 c000；这是对 CSA#2 的推断，仍需实机确认。cis-03 两耳 ACL 间隔 24 units；每 3 个 10ms 事件等待相应 ACL 编程，防止下一次 ISO 排到较早 ACL 之前。ACK 按事件去重并匹配回调时标，附 ET/原始 RX 时间字段，未经校准不是 IFS 测量。
- Enable 在通知入口校验 CIG/CIS、长度和 ASE ID，避免读回依赖；cis-03 两份 1b054e010300000403020400 的对应字段均符合。idf.py build 成功。仅在目标连接后才能验证运行分支。

- cis-06 期间构建的 281344 B 镜像：riscv32-esp-elf-objdump -d --no-show-raw-insn build/C3Air.elf。40395ba0..ac 比较 op、state 与 3，任一不相等才进入 40395c1a..2e 的 Read；都等于 3 则 40395bcc..ce 返回 0。403971c0 调 control 后检查负值，403971ca..da 刷新 limit，403971dc 调 radio_cis。静态确认不再走 -112，实际 REQ 以板端 LLTX 和对端响应为准。

- cis-06 完整结束：C3P END result=-34 attempts=2 links=0 completed=0 closed=0 dropped=0 down=0 deinit=0。未连上目标，接续 cis-07，监听 1200 s 后仍未匹配则对原两地址各发一次 0x2043。

## 2026-12-28T16:39:16 cis-07 现场快照
cis-06 共 7866 条报告，扩展 41，音频 0，直连两次均 -34。cis-07 同句柄 load_ram 4 segments @ 0x403803bc；C3P LL hooks tx=1 rx=1 et=1 task=1，HCI 2041/2042 成功，C3P SCAN reports=401 extended=2 connectable=396 audio=0 matched=0。扫描变化不代表 CIS 结果。

窗口 | ACL | Enable CP 成功 | REQ 本地 LLTX rc=0 | RSP 已解析 | IND 本地 LLTX rc=0 | state=4 通知
---|---|---|---|---|---|---
03 | 2 | 2 | 0 | 0 | 0 | 0
04 | 0 | 0 | 0 | 0 | 0 | 0
05 | 0 | 0 | 0 | 0 | 0 | 0
06 | 0 | 0 | 0 | 0 | 0 | 0
07 | 0 | 0 | 0 | 0 | 0 | 0

下一步：耳机恢复可连接后查看 CONFIRMED op=3 与 CIS start 之间是否无 ATT Read，按 LLTX、LL<、CIS_RSP、ISO ET 和 ASE 实际回执定位。若仍无连接，需现场重新进入配对并避免手机抢连，无法以此认定硅片限制。

## cis-08-live → cis-09
两耳 Enable 后无读回，事件 86/87 的 REQ 参考事件 97/98；EM 1c6c/1d29，均 hdr=2803 cs1=0b01 flags=457a sched=1 cfm=1f，均 -130。0x2016 已完成，ff7f01f7ff190000；无显式 0x2022，但旧 LE event mask 未开启 Data Length Change，无法断言未自动协商。-130 为提交成功后 1800 tick 内未命中 reply.n，后续主机主动断开。旧 RX 过滤不证明对端静默。
cis-09：在 RX 筛选前记录时间、消息、源/目的、owner、event、opcode、长度、前 16 B，任务侧打印并统计 lost；命令 2003/202f，MTU 后 2022=251/2120，打开 LE 子事件 07/0c，2030 读实际 PHY，保留原 CIS 参数，等待 6 s 或断链。构建 idf.py build，同一 ESP32C3ROM 句柄直接 esptool.load_ram，无 stub。

### cis-08-live 原始 LL_CIS_REQ（0-based，含 opcode，小端）
偏移 | 字段 | 耳 0 / 耳 1 原始字节 | 解码
---|---|---|---
0 | opcode | 1f / 1f | 0x1f
1 | CIG_ID | 00 / 00 | 0
2 | CIS_ID | 00 / 00 | 0
3 | PHY_C_To_P | 02 / 02 | 2M
4 | PHY_P_To_C | 02 / 02 | 2M
5–6 | Max_SDU_C_To_P+Framed | 2800 / 2800 | 40 B，unframed
7–8 | Max_SDU_P_To_C | 0000 / 0000 | 0
9–11 | SDU_Interval_C_To_P | 102700 / 102700 | 10000 us
12–14 | SDU_Interval_P_To_C | 102700 / 102700 | 10000 us
15–16 | Max_PDU_C_To_P | 2800 / 2800 | 40
17–18 | Max_PDU_P_To_C | 0000 / 0000 | 0
19 | NSE | 03 / 03 | 3
20–22 | Sub_Interval | e20400 / e20400 | 1250 us
23 | BN_C_To_P/BN_P_To_C | 01 / 01 | 1 / 0
24 | FT_C_To_P | 01 / 01 | 1
25 | FT_P_To_C | 01 / 01 | 1
26–27 | ISO_Interval | 0800 / 0800 | 8 × 1.25 ms = 10 ms
28–30 | CIS_Offset_Min | ac0d00 / ac0d00 | 3500 us
31–33 | CIS_Offset_Max | 701700 / 701700 | 6000 us
34–35 | connEventCount | 6100 / 6200 | 97 / 98

两条仅偏移 34 不同。参考事件比取样事件分别晚 12，比已记录的调度事件均晚 11，按 ACL 30 ms 为 330 ms。该数字是计划事件差，不是空口时延测量。
- cis-09 镜像 283232 B；ESP32C3ROM.IS_STUB=False，串口启动 tx=1 rx=1 et=1 task=1。0x2003 返回 fff9010800000000，支持 DLE/2M，未通告 CIS Central。0x202f 返回 fb009042fb009042，支持的 Tx/Rx 上限均为 251 B/17040 us，非当前协商值。0x2001 掩码 491a000000000000 成功。
- evidence/cis-09-rx-features.asm：ROM 4000f99a 从 +1252 得特性表，4000f9a8 复制 8 B，4000f9b4 清 byte3 bit3，4000f9c0 调 +1460。固件 403ae93c 的 r_llm_le_features_get_hack 依据配置取表，403ae966 指向 3ff1ef1c。HCI 特性位与实际 LL_FEATURE_REQ 要分别验证。

## Core 5.3 逐字段结论
直接读取 [Bluetooth SIG Core Specification v5.3, 2021-07-13](https://www.bluetooth.org/docman/handlers/downloaddoc.ashx?doc_id=521059)，PDF 共 3085 页。远端下载超时，本机内存解析成功。以下为规范与 cis-08-live.log 原字节的对照，不是对端接受的证明。

- Vol 6 Part B 表 2.18 (p.2703)、§2.4.2.29–31 (pp.2715–2718)：1f/20/21 无偏移错误；REQ 1 B opcode + 35 B CtrData，两个 PHY 都仅置 bit1=2M。Max_SDU 高位 Framed=0，SDU_Interval 高 4 位和其他 RFU 为 0。ACL 已是加密时，描述符长度 0x28=36+4；数据面的 Max_PDU 则不含 MIC。
- §4.5.13.2–5 (pp.2815–2818)：BN 正向 1、反向 0，反向 Max_PDU=0 与 BN=0 必须同时成立；反向不供 SDU，仍会用 CIS Null PDU 返回。两向 FT 都必须在 1..255，不能把 FT_P_To_C 改为 0。Vol 4 Part E p.2551 的 LE Set CIG Parameters 对纯 C→P 忽略 SDU_Interval_P_To_C；这是 HCI 语义。LL 字段章节未要求反向间隔清零，保留 10000 us。ISO interval=10000 >= NSE×Sub_Interval=3750 us，小于 ACL 4 s 超时的一半。NSE=3 在范围内，不表示所有实现都支持。
- §2.4.2.29、§4.5.13.1–2、§4.5.14.1：以两向 2M、两向均计入 4 B MIC 做保守的时长上界，MPT_C=220 us，MPT_P<=60 us，T_IFS=T_MSS=150 us，SE_Length<=580 us，Sub_Interval=1250 us 足够。3500>=500，6000 < 30000−(2×1250+580)=26920，且 < 30000−(3750+150)=26100。两条 connEventCount 均落在 currEvent ±2^14 的开区间内（模 65536）。
- §4.5.11 p.2813：CtrData 长于 26 B 的先决条件是本连接已成功完成 Feature Exchange，不是 DLE。0x2022 配本地 Tx 期望值；peer Rx、实际有效长度要看 LE Data Length Change/LL_LENGTH_RSP。无变化时可能无事件；changes=0 时日志里的 0/0 表示未知。ACL 2M 并非 CIS 使用 2M 的前提；不叠加 0x2032，先用 0x2030 记录。两耳 0x2016 结果均 ff7f01f7ff190000，DLE、2M、CIS Peripheral、CIS Host Support 均置位。
- 表 4.7 pp.2827–2828、§4.6.27 p.2834、§4.6.33.1 p.2836、§5.1.15 pp.2870–2871：本地 Central 在 Host Support 未置位时不应启动。原生 byte3=08、byte4=00，即 bit28/32 均未置位。对端本地无 Host Support 时应返回 11 1f 1a；不是说看到我方未声明就必然静默。实验 RAM 位图仅用于自定义控制器互通，不代表原生支持、完整合规或解决了 -130；特别是 bit26 Sleep Clock Accuracy Updates 仍未声明，勿把它当作完整 CIS 实现。
- §5.2 p.2878：标准过程响应超时为 40 s，旧 1.8 s 和第 09 版 6 s 只是应用观察窗。§5.1.15、§5.5 p.2880：RSP 窗口可平移整数个 ISO_Interval，IND 需要留出足够的 Instant 提前量。

## 2026-12-28T16:55:28 cis-10 双层接收与特性实验
- cis-09 最后采样：C3P SCAN reports=12000 extended=123 connectable=11817 audio=0 matched=0。未匹配、无 ACL，主动释放该监听换装新版；不是编译失败或耳机拒绝。
- 复现：在上文工程目录 source ~/esp_dev/activate.sh；idf.py build；使用上文 ESP32C3ROM.connect()，assert not esp.IS_STUB，再 esptool.load_ram(esp,"build/C3Air.bin")，不重开串口。等价 CLI 为 esptool --chip esp32c3 -p /dev/ttyACM0 --no-stub --after no-reset load-ram build/C3Air.bin。cis-10 镜像 284752 B，4 段，启动入口 0x403803bc。实机日志 evidence/cis-10.log：
~~~text
C3P LL dispatch lower=1 feature=1
C3P LL hooks tx=1 rx=1 et=1 task=1
C3P LOCAL dle=1 phy2m=1 cis_central=0
C3P HCI> n=6 017420022001
C3P HCI< n=7 040e0405742001
C3P NATIVE LE Set Host Feature bit32 rc=1
C3P LL_SOFTWARE_FEATURES n=8 fff9011801000000
C3P HCI< n=7 040e0405412000
C3P HCI< n=7 040e0405422000
~~~
- 0x2074 返回 01 Unknown HCI Command，证明本固件原生接口未支持这条命令，不是耳机错误、不是基带物理限制。实验 getter 在建链前选择 RAM 特性表；ROM 4000f9b4 还会清 bit27，预计 LL_FEATURE_REQ 字节为 08 fff9011001000000，须看实际 LL_FEATURE_TX。控制器钩子地址见 evidence/cis-10-dispatch.asm，复核命令 riscv32-esp-elf-objdump --disassemble=符号 build/C3Air.elf。
- 0x403810a0 在 +916 处统计 LLID=3 的下层投递；0x403813f8 在 +1872 消息处理器、任何 active/owner/opcode 筛选前记录全部收到的 LLCP 前 16 B，主任务输出 LLCP_RX。LLD_RX 不是空口抓包，发生 CRC/MIC 或更早过滤仍可能不可见。若下层有、上层无，查分发；若上层有而 reply=0，查长度和 owner；若两处都无，不据此断言耳机静默。上层 lost 非零时记录不完整。
- 只在 30 ms ACL 上以三倍 ISO 周期做窗口归一化，检查目标 Feature；等待 REQ 回包预算从提交前起计 40 s，断链单列 -134。RSP 按 10 ms 同余窗口选偏移，近期或过期参考事件重选，留出 8 个以上事件。回包后再查 IND、ISO ET、RX、ACK 和 ASE 4。

### cfm=1f 的证据边界
- evidence/cis-10-tx-cfm.asm：riscv32-esp-elf-objdump --disassemble=r_lld_con_tx_eco build/C3Air.elf；同命令对 Rev3 ROM 的 r_lld_con_tx、lld_llcp_tx_cfm_handler。4001a410..416 检查 TX 描述符 bit15，4001a472..490 分出 LLID 3，4001a49e..a2 归还首槽，4001a4b6..ba 投递 524(0x20c)。40011174..88 从 LLC 待确认队列弹出节点，以节点 +9 的操作码调用 +4 的回调。cfm=1f 是本地 TX 完成证据，不是从对端 PDU 读出的 1f，更不代表收到 20。
- 接收对照：cis-10 ELF 40385e6c 取 +916，403810a0 计数后在 40381170 跳回 40001110；403813f8 为上层 RX 包装。预期 0x2022 请求原始字节 (handle=1) 012220060100fb004808；0x2030 实读 PHY。二者以实际 HCI 回执为准。
- 2026-12-28T16:57:07 cis-10 样本： C3P SCAN reports=3600 extended=26 connectable=3556 audio=0 matched=0 连接 0 DLE 命令 0 LLCP 日志 0 REQ CFM 0 RSP 0 。

## cis-10-live → cis-11：对齐与回读
- 实际只有 id=1 进入 CIS。id=0 在 feature 阶段 0x3e 断开；id=1 feature TX=08fff9011001000000，DLE 27/328→251/2120，RX 251/17040，PHY 2/2。evt=88 ref=99 em=1ca2 hdr=2803 cfm=1f，wait_us=4379631 now_evt=234，reason=08。146×30ms=4380ms，不等于 4000ms；during_cis=0 只覆盖 LLCP，不能推知 ACL 空包及对端 MIC 判决。此前 cis-08-live 第一耳 em=1c6c 已经 4 字节对齐，也只等了 1.8s。cis-10-live 的 ATT Config Codec 请求为 30 B，加 L2CAP 4 B 为 34 B，不能称已证实 37+ B 明文。
- 本版仍是加密 LLID=3、36 B REQ，改从 +196 申请独占 128 B ACL TX EM，同时验证 EM 偏移、映射指针 mod4。+248 拦截本次精确 offset，延后到任务侧 +204 归还；不把 ACL 地址传给 LLCP 释放器。+36..47 初始化 a0..ab；快照为描述符提交、ET、ROM 归还前、CFM 后归还 ACL 前。EM 不一定被硬件回写；changed=0 不能证明未加密。抓取 CS+68/74 原始计数、env+88 与 env+152。编译与 ROM load_ram 同上。

### 2026-12-28T17:03:51 cis-11 反汇编与实机启动
- 构建：source ~/esp_dev/activate.sh；idf.py build；ESP32C3ROM 直连 /dev/ttyACM0，确认 IS_STUB=False 后 esptool.load_ram(esp,"build/C3Air.bin")，4 段、入口 0x403803bc、286480 B。为避免 USB 复位与字符分流，沿用该句柄，单一读取者写 evidence/cis-11.log。
- 命令 riscv32-esp-elf-objdump --disassemble=<下述符号> "$ESP_ROM_ELF_DIR/esp32c3_rev3_rom.elf" 或 build/C3Air.elf，归档在 evidence/cis-11-rom.asm、cis-11-elf.asm、cis-11-supervision.asm。旧版本地址不要与本版 ELF 混用。
- ROM r_ble_util_buf_acl_tx_alloc 40003322 限制申请长度 <=256，40003374..82 用 (off-0x9c00)>>10 索引；400033b8..c2 动态映射，400033f8 返回偏移，非节点。r_ble_util_buf_acl_tx_free 40003454..76 按相同页归还。LLCP free 40002fc2..e2 使用 (off-0x1c00)/27；r_lld_con_cleanup 40019760、40019806 也经 +248 释放。EM 偏移查表按 1 KiB 页，40006984、40006a1c..20、40006a68..7e 只对物理基地址做对齐并叠加页内偏移，不能据此推断无线 DMA 的实际限制。
- cis-11 ELF submit 40398056..5a 请求 128 B，40398104 拷贝至 EM，40398136 走 LLD +872。40381120 的精确偏移分流在 4038117e 调 snapshot；confirmed 在 40397dba 再快照，40397dc2 发布 cfm。回收前后都保有独占 ACL 缓冲，快照各 48 B，只读 CS 控制字段与计数候选区，不输出密钥。tail_mask 的 bit0..3 指 +36..39，bit4..11 指 +40..47；变化不自动等于密文或 MIC。
- r_lld_con_tx_prog_new_packet_hack 403855f8..5600 取 u8 长度、u16 偏移、LLID=3；4038564c..52 检查 flags 0x40 加 4；40385666..72 保留 8 位长并合入 MD/LLID，4038569c 写描述符 +2、403856b4 原样写 +4。40385730..50 的特殊分支对 opcode 0x1f 直接到 40385754；403857fc 的 c[140] 限长在 ACL 数据分支，不在 LLCP 分支。r_lld_con_tx_enc 4001cbbe..be8 控制 CS+2 bit9 和 env+132 bit6。当前未见按 27 截断、按 4 对齐 TXDATAPTR 的软件指令，未能从符号表确认独立 TXPHCE 位域。4001ccde..cd60 初始化 CS+68..78；仅记录两组 3×16 bit 原值，方向和自增需看实测，不预设哪个是 tx_pkt_cnt。
- r_lld_con_rx_hack 40386006..10 在 status bit3 不置位时更新 env+88；40386014..5e 还检查 0x66、0x10 后写 env+152，40386062 才跳过零长度。因此 last_valid_evt 比 LLCP 计数更有区分力。ACL_AFTER 是后续 ACL 编程时采样，首个 sync_changes 可能只是基线。r_lld_con_start 4001b74a..50 把 400 左移 5 存 +104，即 12800 half-slots；r_lld_con_sched_hack 403850ce 读 +88，40385168 读 +104，40385186..a4 比较时间差，按是否建立选择 08 或 3e（ROM 40019cfa..9d08）。
- [Core 5.3 原文](https://www.bluetooth.org/docman/handlers/downloaddoc.ashx?doc_id=521059) Vol 6 Part E pp.3011–3012：检测认证失败的一侧向其 Host 报 0x3D，对侧可由监督超时检出；Part B §4.5.2 pp.2793–2794 的监督时限从有效包而非 LL_CIS_REQ 发起时起算。故 08 符合该假设，但不是充分证据。
- cis-10-live: evt=88 ref=99 end_evt=234；事件差折算 4380000 us，等待计时 4379631 us，比监督超时多 379631 us，ref 与调度相差 330000 us。必须看之后有效 ACL 包，不能由这三个数字反推最后有效包。
- 启动与最新采样： C3P ACL_EM free_hook=1 alloc=40000b40 free=40000b48 C3P END result=-134 attempts=2 links=2 completed=0 closed=2 dropped=0 down=0 deinit=0

### cis-11 完整结果，取代上面的启动快照
- id=0：四份 48 B 均逐字节等于该次 REQ + a0..ab；evt=92, ref=103, last_valid=105, end=238。距发包 13 events，距 ref 2，距掉线 133。
~~~text
C3P LLTX rc=0 op=1f id=1 slot=1 em=bc00 hdr=2803 cs1=0b01 flags=457a sched=1 anchor=434784 evt=92 cfm=1f
C3P ACL_EM off=bc00 em_mod4=0 ptr_mod4=0 bytes=128 held=1 retired=1
C3P EM _ET evt=92 cs=0602/0b01/1105 d=147e/2803/bc00/0000/0000/0000/0000 cnt68=00000000001e cnt74=000000000024 changed=0 tail_mask=000
C3P EM _CFM evt=93 cs=0002/0b01/1105 d=947e/2803/bc00/0000/0000/0000/0000 cnt68=00000000001f cnt74=000000000024 changed=0 tail_mask=000
C3P CIS wait_us=4345665 now_evt=238 rx_count=6 lost=0 reply=0
C3P ACL_AFTER events=147 sync_changes=13 last_change_evt=106 last_valid_evt=105 sync_clock=436032
C3P LLD_RX total=6 during_cis=0 last_op=15 last_n=9 last_evt=28
C3P DONE id=0 result=-134 link=1 features=1 tx=28 rx=34 ended=1 reason=8
~~~
- id=1：四份 48 B 均逐字节等于该次 REQ + a0..ab；evt=81, ref=92, last_valid=94, end=227。距发包 13 events，距 ref 2，距掉线 133。
~~~text
C3P LLTX rc=0 op=1f id=1 slot=1 em=b000 hdr=2803 cs1=0b01 flags=457a sched=1 anchor=457536 evt=81 cfm=1f
C3P ACL_EM off=b000 em_mod4=0 ptr_mod4=0 bytes=128 held=1 retired=1
C3P EM _ET evt=81 cs=0602/0b01/1105 d=147e/2803/b000/0000/0000/0000/0000 cnt68=00000000001e cnt74=000000000024 changed=0 tail_mask=000
C3P EM _CFM evt=81 cs=0002/0b01/1105 d=947e/2803/b000/0000/0000/0000/0000 cnt68=00000000001f cnt74=000000000024 changed=0 tail_mask=000
C3P CIS wait_us=4375671 now_evt=227 rx_count=6 lost=0 reply=0
C3P ACL_AFTER events=147 sync_changes=15 last_change_evt=95 last_valid_evt=94 sync_clock=458784
C3P LLD_RX total=6 during_cis=0 last_op=15 last_n=9 last_evt=26
C3P DONE id=1 result=-134 link=1 features=1 tx=28 rx=34 ended=1 reason=8
~~~
同一症状在独立 ACL TX EM 下复现，原双槽和非对齐并非必要条件。cnt68 从 1e 到 1f、cnt74 不变；EM 未留下密文/MIC，不能从此推出硬件截断。两耳最后有效 ACL 均为 TX+13=ref+2，而后 133×30ms≈3990 ms。下一轮仅移动 REQ 参考事件，定位静默点依赖。

## cis-12：仍在加密 ACL 真实发送 36 B CIS 请求。保持 cis-11 的 DLE、PHY、ASCS、对齐 ACL EM 和其余字段，仅将参考事件从 count+12 改为 count+32，即推迟 600 ms。+676 RX 描述符检查返回后、按长度和状态分流之前记录本连接前 64 个事件条目的状态/包头/标记/两组计数低字。结束后打印，不在中断中打印。
cis-12 RXD hook=0：ip_funcs.o 的 0x2a4 初值被 ble_base_funcs_reset 403a8976..7a 替换为 r_lld_rxdesc_check_hack，故改包 ECO 入口（cis-13）。不能把该 0 当成无包。

### cis-13：修正观测入口
cis-12 在未连接时结束监听；cis-13 调用 --wrap=r_lld_rxdesc_check_hack，运行确认 C3P RXD hook=1，286928 B 镜像，未改变实际 RX 处理结果。evidence/cis-13-rxd.asm：40385ece 取 +676，4038119e 包装 ECO；40383a8c 调 4000124c。403860d8 写 env+88，40386126 写 env+152，40386150 才进入 +916。RXD 只涵盖进入该检查并返回成功的本连接描述符，不是外部嗅探器。

### cis-11 独立时钟核验
- id=0: 436032−434784=1248 half-slots=390 ms；last_valid_evt−TX_evt=13。ATT TX/RX=28/34，CS+68/+74 (30, 36)→(31, 36)。
- id=1: 458784−457536=1248 half-slots=390 ms；last_valid_evt−TX_evt=13。ATT TX/RX=28/34，CS+68/+74 (30, 36)→(31, 36)。
时间字段与事件号一致。+68 与发送方向相符（28 次 ATT 加加密启动和 DLE 控制流），+74 与接收相符（34 次 ATT 加控制流），本次一次递增并不能证明密文或空口 MIC 正确。+152 和同步时钟均显示仍收到有效包，排除“从 REQ 那一刻起完全无 RX”这一具体假设。

- 2026-12-28T17:10:15 cis-13 当前：C3P SCAN reports=6001 extended=75 connectable=5903 audio=0 matched=0。仍未连接，不能将 cis-11 的 +13 结果归给 cis-13。命中后检查 LLTX.evt、REQ.ref、RXD、ACL_AFTER.last_valid_evt：若最后有效事件跟随 ref 延后 20 个间隔，则优先排查 instant；若仍为 TX+13，则优先排查固定时限与 Enable 顺序。

## cis-13-live → 双耳绑定（优先）
两耳 TX=88，ref=119，last_valid=101，断链 0x08。与 cis-11 的 ref=TX+11 比较，ref 延后 20 个间隔，最后接收仍为 TX+13，不符合“等到 ref 才消失”。id=0/1 的 ACL PHY 分别 2/1；在 89/96 各有一次 st=1 后恢复，102 起所记录窗口均异常。尚不能将 390 ms 归因于 REQ。
- esptool --chip esp32c3 -p /dev/ttyACM0 --no-stub flash-id：4 MiB；read-flash 0x8000 0x1000 build/board-partitions.bin，gen_esp32part.py 核实 nvs 0x9000 长 20 KiB。关闭 PURE_RAM_APP，仍使用 RAM 应用，启用 IDF Flash 驱动与 nvs_flash。不擦 NVS、不覆盖已有 app0/app1、不改 eFuse。NVS 普通存储，非加密分区；不向串口或日志导出密钥。
- 原配对请求 08 为非绑定，已清零的往轮密钥不能恢复。请求 AuthReq 与 f6 IOcap 均改 09；协商绑定且加密成功后按本机、耳机地址分别提交 c3air_sc 的两条记录，读回比对。重启优先 2043 直连，2019 Rand/EDIV=0，复用 HCI 字节序。命中 NVS 与对端实际重加密成功是不同判据。


### 修订：实际存储方式为固定 Flash 而非 NVS
完整 NVS 版 idf.py build 链接 dram0_0_seg 溢出 27344 B，未装载。恢复 PURE_RAM_APP；板上 bootloader 截止 0x4960，0x7000..0x7fff 经 ROM 读取全 FF，表 0x8000。使用本板专用 0x7000 追加记录，64×64 B，校验本地/远端、版本和 CRC 后读回；不执行扇区擦除。仅 RAM 装载及普通复位不影响记录，整片擦除或更大 bootloader 可能覆盖；密钥未加密存储，勿公开 Flash dump。cis-14：首次绑定使用对照 A，无 REQ，Enable 后监听 2s 并检查 RXD 是否仍有效；若失去有效接收则继续等待 HCI。复位复用成功后走真实 REQ。

### cis-14 上板
source ~/esp_dev/activate.sh；idf.py build；ESP32C3ROM 连接 /dev/ttyACM0，IS_STUB=False，esptool.load_ram(esp,'build/C3Air.bin')，290224 B。evidence/cis-14-bond.asm 对应 40397642 → 4039764e 为读绑定后重加密；40397c26 首配加密，40397d2a 调 4000012c 写入；4039831e/396 控制 A 的 RX 观测，4039848a 为重连组的 radio_cis。未使用 erase。
- C3P FLASH init=0 free=80232
- C3P RXD hook=1
- C3P FLASH store=7000 used=0 capacity=64
- C3P BOND load ear=0 addr=02:00:00:00:00:02 valid=0 rc=105
- C3P BOND load ear=1 addr=02:00:00:00:00:01 valid=0 rc=105
- 首次配对完成后，以 commit verify=1、复位后的 load valid=1、无新 PAIR 的 resume encrypted=1、加密 ATT 成功逐层判定。A 控制组从 Enable 通知后不主动请求直至 2 秒，最后接收必须越过 50 个事件且距采样不超过 3 个事件；没有新 LLCP 不等于没有 ACL。

### 版本交换及 cis-13-live 逐耳复核
- id=0 ACL PHY tx=2 rx=2 RXD 范围 88 151 有效空包数 13 最后有效 101 LLCP_RX 14,09,04,05,06,15 HCI Read Remote Version 请求 0
- id=1 ACL PHY tx=1 rx=1 RXD 范围 87 150 有效空包数 14 最后有效 101 LLCP_RX 14,09,04,05,06,15 HCI Read Remote Version 请求 0
- 未观察到 HCI 041d 或收到 0c。不能据此断定未发。riscv32-esp-elf-objdump --disassemble=llc_llcp_version_ind_pdu_send "$rom"：Rev3 4001306a..6e 存 090c（opcode=0c，版本 09），40013076..84 取公司标识与子版本 22，40013092 调 +1460。详见 evidence/cis-version-rom.asm。Core 5.3 Vol 6 Part B §5.1.5 p.2848 为可选过程，每条连接最多排队一条。§4.6.27 p.2834 还要求 SCA 支持；§5.1.14 p.2869 未规定先查询才可创建 CIS。不能把这些候选原因当成已证实根因。来源 https://www.bluetooth.org/docman/handlers/downloaddoc.ashx?doc_id=521059
- 若 A 在 2 s 后仍能收到有效包，使用首次复位后的原始 REQ 组比较；若 A 也消失，检查末次有效 RX 与 Enable/连接时间差，不先改 REQ。

### 14 → 15 复位验证安排
- 2026-12-28T17:25:45 C3P SCAN reports=4801 extended=69 connectable=4708 audio=0 matched=0
- cis-14 首配 A 完整结束、至少一条绑定已回读正确时，关闭旧句柄后用相同 290224 B 镜像重新进 ROM 执行 load_ram，输出到 evidence/cis-15.log。仅有直接重加密成功的设备走 REQ，未存记录的耳机仍走初次绑定 A。每次运行均不输出 LTK。

## cis-14-live 核对、cis-16-B
真实日志为 evidence/cis-14-live.log，不是中断的 14.log。两耳 slot=0/1 verify=1；均无 REQ，Enable 后 start=88/87，last_ok=102/101，差 14×30ms=420ms，HCI 在 4409ms 报 08。无需 REQ 即能出现该现象，不能据此推断任何一包的 MIC。之前 15 未执行。下列实验均 source ~/esp_dev/activate.sh；idf.py build；ESP32C3ROM /dev/ttyACM0 同句柄 esptool.load_ram（IS_STUB=False），不擦写固件。B 组在 QoS 读回后静置 3000ms，无 Enable/REQ，采 128 条 RXD，若活跃再读 ASE 验证。

- cis-16-B：复位后 store=7000 used=2，两条 BOND load valid=1 rc=0。两地址 2043 都返回 Command Status=0，8.2 s 未连上后取消，两次 -34。无 ACL 故未执行 B。cis-17-BCD 开启普通广播捕获，已知公开地址即可连接；B 满 3 秒仍活跃且 state=2 读回符合则原连接直接进入 C。若 B 失败则新连接独立 C；D 在新连接加 041d 后 Enable，不发 REQ；记录相对建链时间。

### D 的已知参数与反例（不等于 D 实测）
- ear=0 Enable=0301010403020400 response=010300000403020400 CIG/CIS=0/0，LTV=03 02 04 00，Media=0x0004 在可用上下文 0x1fff 内，102-88=14 事件，3060 ms（从事件 0 算）。
- ear=1 Enable=0301010403020400 response=010300000403020400 CIG/CIS=0/0，LTV=03 02 04 00，Media=0x0004 在可用上下文 0x1fff 内，101-87=14 事件，3030 ms（从事件 0 算）。
- Enable 不携带 CIG/CIS，映射由 Config QoS 建立，通知中两者与请求一致。A 两耳分别 ACL 1M/2M 仍同症状，未排除其他共同原因。重点还要排除“自连接或加密起算”的固定计时。
- 参考 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/audio/ascs.c 中 ascs_iso_accept 检查 ACL/CIG/CIS 并允许 QoS Configured 和 Enabling；Sink 不应由客户端发 Receiver Start Ready，可能返回 05 Invalid ASE direction。不是 REDMI 固件实测。https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/23166-ASCS-html5/out/en/index-en.html 表 9 列 Enabling/Streaming 的状态字段。

### 2026-12-28T17:35:53 cis-18-BCAD
- 17 版编译成功，最后记录 C3P SCAN reports=1601 extended=21 connectable=1555 audio=0 matched=0，无连接，手动切换版本（旧监听 143），不是测试失败或耳机拒绝。
- 镜像 292048 B。idf.py build + 同句柄无 stub ROM load_ram。先直连两已绑定地址；均无连接时切普通扫描 70s，发现目标可连接报告则提前结束并连接，超时则再次直连，最多 20 次。B: state 2 无 Enable 无 REQ 等 3s，检查最新有效 RX 和 ASE 读回；成功则同链 C，未成功时另起 C；C: QoS 态发 36B REQ，RSP 成功并确认 IND 后才 Enable、运行 ISO。A: 同绑定、无版本查询的 Enable 对照；D: 增加 HCI Read Remote Version 041d（事件掩码 bit11）再 Enable，A/D 均不发 REQ，比较相对建链和 Enable 时间。依据实际分支判断，BEGIN 不等于进入对照。
- C3P FLASH store=7000 used=2 capacity=64
- C3P BOND load ear=0 addr=02:00:00:00:00:02 valid=1 rc=0
- C3P BOND load ear=1 addr=02:00:00:00:00:01 valid=1 rc=0
- C3P DONE id=0 result=-34 link=0 features=0 tx=0 rx=0 ended=0 reason=0
- C3P DONE id=1 result=-34 link=0 features=0 tx=0 rx=0 ended=0 reason=0
- 可只读查看日志，不要打开第二个串口读取者。
- 2026-12-28T17:36:59 cis-18-BCAD.log 累计 {'attempt': 4, 'ACL': 0, 'resume0': 0, 'resume1': 0, 'B': 0, 'C': 0, 'req_cfm': 0, 'RSP': 0, 'A': 0, 'D': 0}

## cis-18-live → cis-19（长流）
两耳在 state=2 发 REQ，收到 20ac0d001d1000ca00 / 20ac0d007017005b00，IND cfm=21 后才 Enable。均 state=3、6 个 RX、仅前 5 条打印了 0044/0040，旧逻辑 -159。两次实际成功均为重配 resumed=0，slot 2/3；0x06 是对端缺键，另一次 -80。不能用 Flash 读回代替重加密。
cis-19：idf.py build 后同句柄无 stub load_ram。直接 C，未完成的耳机再尝试 B→C；1200×10 ms，继续接收 ACL 通知。仅接纳 st=0/0020 且严格零长 NPI，检查 NESN、邻接翻转、时标和正常结束，每事件最多计一次；记录原始错误和独立 3→4。liblc3 100 帧循环 440/880 Hz，低幅值 900/32768，淡入淡出，逐帧 40 B，已对照源码字节和 liblc3 连续解码。RX 头不单独证明对端解密或用户听到声音。

## cis-20：长流与 IRK
- cis-19 编译和无 stub RAM 装载成功（296720 B），两个旧槽 valid=1，尚未获取新连接时准备更新。音频 1 s 共 4000 B，解码实测 440.0 Hz 峰值 991、880.0 Hz 峰值 987，半秒切换。峰值为数字 PCM，非声压。
- [Core 5.3](https://www.bluetooth.org/docman/handlers/downloaddoc.ashx?doc_id=521059) Vol 6 Part B §2.6.1 pp.2728–2729：CIS Null 的 LLID、SN 为 RFU，NPI=1、Length=0。不能要求 LLID=1。接收统计限定本连接预期的 40/44 或 41/45（可带 CIE），只单独接受状态 0/0020；0x20 的芯片命名仍未证实。计数还要求 NESN 与 BN=1/FT=1 事件序号匹配、相邻事件翻转、相同回调时标。空包本身不能证明用户听到声音。新增首末事件回调时间差。
- 绑定槽 v2 保持 64 B/旧 CRC 偏移；IRK 只在加密的 LE SC 首配/对端缺键重配请求 responder IdKey 后，收到 SMP 08 和 09 并核实身份才写入；不导出密钥，固定扇区仍非加密。旧槽按 v1 读，不强制换键。RPA 只匹配已知的两耳；按 Vol 3 Part H D.7 p.1653 公开向量，将 main/air.c 的 resolves 与相同 TinyCrypt AES 以 gcc 在内存中运行，正确 RPA 命中、改动 hash 和改为 public 均未命中。尚需耳机实际分发与轮换地址回连。


### cis-20 启动故障与 cis-21 修复
装载后进入 app_main 前 Instruction access fault，MEPC=577257e2，RA=403baba6（__libc_init_array 的 403baba4 jalr a5 返回点）。20 的 __init_array_start=3fccb080；Rev3 ROM nm 给出 g_shared_buffers=3fccae04。故障指针的 4 B 在 40380000 段偏移 246372，符合下载最后一块覆盖初始化表。21 将 100 帧按完全相同字节去重，26×40 + 100 B 索引，无损省 2860 B。

### 2026-12-28T17:48:29 cis-21 同一 ROM 句柄实测
- 19 版在始终未建立 ACL 时主动结束监听换装，143 为本地结束进程；20 版启动异常见上。21 版 source ~/esp_dev/activate.sh；idf.py build；ESP32C3ROM.connect()，assert not esp.IS_STUB，esptool.load_ram(esp,'build/C3Air.bin')，4 段，入口 0x403803bc。295168 B；__init_array_start=3fcca550，thread_local_data_end=3fcca64c，均在共享缓冲前。实机恢复启动：
  - C3P FLASH init=0 free=74728
  - C3P RXD hook=1
  - C3P FLASH store=7000 used=4 capacity=64
  - C3P IRK load ear=0 present=0 version=1
  - C3P BOND load ear=0 addr=02:00:00:00:00:02 valid=1 rc=0
  - C3P IRK load ear=1 present=0 version=1
  - C3P BOND load ear=1 addr=02:00:00:00:00:01 valid=1 rc=0
- ELF 符号 sequence=3fcc4ff4，lc3=3fcc5058；直接从 load_ram 使用的 bin 读出 100 条索引和 1040 B 帧池，按实际索引连续 liblc3_decode 1200 次均成功，192000 样本，范围 -991..991。24 段分别复核了 440/880 Hz 交替，无输出声压或听感推断。frame=40381920、iso_start=4039a29c、iso_service=4039a52e、resolves=40394fac。
- 重点观测：STREAM notify 3->4、STREAM summary、ISO stats、ISO span_us（首末回调理论相差 11990000 us），与 BOND resume、IRK received 分列。开始数、期望值、音源验证不能替代接收与听感。
- 18-live 实测 id=0 test=B ear=0 打印的 (event,status,hdr)= [('0', '0020', '0044'), ('1', '0020', '0040'), ('2', '0020', '0044'), ('3', '0020', '0040'), ('4', '0020', '0044')]
  - C3P SECURE result=0 encrypted=1 resumed=0 ms=913
  - C3P CIS wait_us=25971 now_evt=197 rx_count=9 lost=0 reply=9
  - C3P LL< n=9 20ac0d001d1000ca00
  - C3P LL> n=16 21a7593730ac0d00a60e00a60e00cf00
  - C3P ASE notify h=19973 id=1 state=3
  - C3P ISO anchor=1 end=6 skip=0 rx=6 ack=0 busy=0
- 18-live 实测 id=1 test=C ear=1 打印的 (event,status,hdr)= [('0', '0020', '0044'), ('1', '0020', '0040'), ('2', '0020', '0044'), ('3', '0020', '0040'), ('4', '0020', '0044')]
  - C3P SECURE result=0 encrypted=1 resumed=0 ms=819
  - C3P CIS wait_us=25993 now_evt=86 rx_count=9 lost=0 reply=9
  - C3P LL< n=9 20ac0d007017005b00
  - C3P LL> n=16 216a4b14d4ac0d00a60e00a60e006000
  - C3P ASE notify h=19973 id=1 state=3
  - C3P ISO anchor=1 end=6 skip=0 rx=6 ack=0 busy=0

### cis-21 运行记录（原始数据 evidence/cis-21.log）
- 2026-12-28T17:49:30 已结束尝试 4 ACL 0 RSP 0 3→4 0 完整 1200 事件 0
- 对 18-live 两耳各 5 条显式 ISO RXD 行只复核状态、包头和 NESN：旧判据每耳 0/5，新判据每耳 5/5。原记录不足以复核回调时标及第 6 个包头；该数字不计作新版实测。
- 2026-12-28T17:50:33 已结束尝试 5 ACL 0 RSP 0 3→4 0 完整 1200 事件 0
- 2026-12-28T17:50:39 已结束尝试 6 ACL 0 RSP 0 3→4 0 完整 1200 事件 0

## 2026-12-28T18:51:26 BlueCaster 3.1.6 H4 迁移 / RAM
- Windows 实际入口 bluecaster-core.exe --cli --help（单独 --help 没有输出）。Ubuntu 192.0.2.10，客户端 192.0.2.20。source ~/esp_dev/activate.sh；idf.py reconfigure；idf.py build；python3 -u bridge_h4_tcp.py --ram build/C3Air.bin。单句柄 ROM load_ram，监听 0.0.0.0:9000，限制直连 PC 和本机，不记录负载/密钥。
- 主组件切换到 main/h4.c、radio.c、iso.c，air.c 旧主机不链接，无内置音频。关闭两路 console、默认日志和 panic 输出。VHCI 透传普通 CMD/ACL/EVT；虚拟 CIG 一个，最多两条 CIS，当前限输出、unframed、10 ms、CIS 2M，ACL 间隔 10 ms 整数倍。0x2019 仍由原生控制器派生会话，按 handle 暂存后清零；ISO 从对应 CS 取会话材料，软件 CCM。标准事件只在真实 CIS RX 后成功，不按 CIG 创建或 IND CFM 伪造成功。
- Windows --cli --hci-tcp 192.0.2.10:9000 --le-scan 5：exit=0，company 0x02E5, HCI version 11；controller: LE Audio isochronous channels supported；LE Audio: ready (controller ISO buffers: 8 x 251 bytes)。桥接 evidence/h4-bridge.log 2060=fb000cfb0008，2041/2042 status 00，220 条广播，BlueCaster 匹配 LE Audio 设备 0。powering off HCI 后出现 HCI transport failed: the virtual controller closed the connection。服务仍可重连。--le-audio --le-preset 16_2_1 -d 02:00:00:00:00:02 --duration 10：2043 状态 00，26s 内没连接，测试端结束该进程。不存在播放成功证据。
- 从 Windows 分两次 TCP 会话测试 H4 拆分、合并；1001/1002/2003/2060/2074，2062 单路和双路 0040/0041，2065、2063 均成功。无 ACL Create CIS 返回 02，未连接 Setup/Remove Path 返回 0c，错误 CIG 长度 12。上次会话未移除的 CIG 在 Reset 后再移除返回 02。位图和布局参照 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/hci/hci.c 和 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/include/zephyr/bluetooth/hci_types.h 。

## 2026-12-28T19:01:14 Flash OTA1 + Windows 一键联调（最终部署）
- 读出 4 MiB Flash 全部 OTA1 的 20 个 64 KiB 块均为 FF，现有分区表前 3072 B 与 build-h4/partition_table/partition-table.bin 一致。初始 OTA 记录 seq=1/0。原始 8 KiB 启动选择在 build-h4/pre-h4-otadata.bin；只写 0x150000 的 app1、0xf000 的第二份 OTA 选择（seq=2），不覆盖 0xe000、app0、bootloader、0x7000、分区表或 NVS。未操作 eFuse。切换 RAM 桥时原进程按计划终止为 143。
- 构建：source ~/esp_dev/activate.sh；idf.py -B build-h4 -D SDKCONFIG="$PWD/sdkconfig.h4" -D SDKCONFIG_DEFAULTS="$PWD/sdkconfig.h4.defaults" build。仅对当前已切换的此板更新：停止占用串口的本项目桥后 esptool --chip esp32c3 -p /dev/ttyACM0 --after no-reset write-flash 0x150000 build-h4/C3Air.bin；esptool --chip esp32c3 -p /dev/ttyACM0 --after hard-reset verify-flash 0x150000 build-h4/C3Air.bin。终版 282496 B，独立校验通过。常规 idf.py build 仍生成可 load_ram 的 build/C3Air.bin 255744 B，不能混用。不要直接 idf.py flash 覆盖原 bootloader。若需切回原应用，限此板、确认 OTA 布局未改变并关闭本项目桥后，将原 pre-h4-otadata.bin 用 esptool write-flash 写回 0xe000；未执行回退。
- Windows pwsh -NoProfile -File .\BlueCaster-C3.ps1 -Mode Scan -Seconds 8 能从无服务状态经 ssh c3air-host 启动桥，默认 --port /dev/ttyACM0，直接从 Flash 运行。后台为 nohup python3 -u bridge_h4_tcp.py >>evidence/h4-bridge.log 2>&1，脚本在 Ubuntu 重启后可重新拉起；没有设为系统服务。TCP H4 本身未加密，仅限可信直连网络，默认接受 192.0.2.20、127.0.0.1。不再读取旧固件 LTK；BlueCaster 的绑定库独立。
- 实机：evidence/flash-scan.log，Windows 3.1.6 输出 HCI version 11，controller: LE Audio isochronous channels supported，LE Audio: ready (controller ISO buffers: 8 x 251 bytes)。2041/2042 回执 00，8 秒内 398 条广播报告，0 个匹配 LE Audio 设备。--cli --hci-tcp 192.0.2.10:9000 --le-probe 在 Windows 返回 17 advertiser(s) found，未匹配 REDMI。扫描、重连及双 CIG 句柄/无连接负测试已在最终 Flash 版重跑。BTstack 的 2074 bit32 成功，另一个 bit38 (subrating host) 返回 11，非 CIS 失败。关机时经典蓝牙 0c1a 返回 01；BlueCaster 在 powering off HCI 后报 HCI transport failed: the virtual controller closed the connection，桥记录 client sent EOF 后才关闭，后续连接正常。保留该现象，不隐去。
- 播放入口：同脚本 -Mode Left / Right / Stereo，使用 -m loopback --le-audio --le-preset 16_2_1，Stereo 走 -d 02:00:00:00:00:01 --le-device 02:00:00:00:00:02。实测 Stereo 首耳和 Right 各自 2043 interval=8..24 Status=00，30 s 无应答后主机 200e 取消，连接完成状态 02。日志 evidence/flash-stereo.log、flash-right.log。没有建立 ACL，未实际走到本版的耳机配对、CIS Established、路径建立、LC3 空口发送、Streaming 或听感。旧 cis-18-live 不能代替新版验证。
- 终版 main/h4.c、radio.c、iso.c 无 printf；Flash ELF app_main=420064e0，radio_encrypt=42007332，radio_encrypted=42007384，radio_session=42007436，radio_poll=4200793a，iso_start=42007db4，iso_service=4200801c。主机 2019 的临时密钥和原生 LL_ENC_REQ/RSP 的 SKD/IV 按 ACL 在 RAM 汇合，AES 派生，缺少捕获时取原生 CS；释放密钥材料，不写日志。参考 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/subsys/bluetooth/controller/ll_sw/ull_llcp_enc.c 。仅支持实验性 Central→Sink 的 10 ms、2M、非分帧 ISOAL、每事件首子事件；两路调度未实测，不是完整蓝牙 5.2 控制器或认证声明。下一步让耳机可连接后观察 2062/2064、3e/19、206e、05 与 13 计数、ASE=4 和听感。

## 2026-12-28 BlueCaster 3.1.6 桌面版 USB/IP 实板验收

**结果：GUI 已选择并打开 C3，LE Audio 能力缓存为 true。** 本轮未用 --hci-tcp CLI 代替 GUI，未改写 BlueCaster 的日志、缓存或设置文件。没有重新烧录固件、没有操作 eFuse。Windows 运行的是 bluecaster.exe 和 bluecaster-core.exe --background。初始缓存只有 Intel 8087:0026，原适配器驱动未更改。GUI 通过“适配器 → ESP32-C3 LE Audio HCI → 使用此适配器”保存了选择。

### 驱动与路径
- Windows 管理员，x64。官方 https://github.com/vadimgrn/usbip-win2/releases/tag/v.0.9.8.1 的 USBip-0.9.8.1-x64.exe，Authenticode Valid，SHA-256 与发布 API 匹配。安装 /VERYSILENT /SUPPRESSMSGBOXES /NORESTART。系统还原服务不可用，未创建还原点。外层安装命令超时；安装日志中 VC 运行库 1638、filter 3010（提示重启）、UDE 0。未关闭签名强制，未切测试模式，未重启 Windows。实查 oem42.inf (usbip2_filter) 和 oem43.inf (usbip2_ude) 均 Microsoft Windows Hardware Compatibility Publisher 签名，两项驱动运行中，主控 CM_PROB_NONE。
- USB/IP 1.1.1 路径：Windows usbip.exe port 01 High Speed → 192.0.2.10:3240 / 1-3 → Ubuntu usbip_h4.py → 127.0.0.1:9000 bridge_h4_tcp.py → /dev/ttyACM0 → ESP32-C3。3240 仅接受 192.0.2.20；协议无加密，仅限可信直连网络。GUI 挂载期间 H4 桥独占，不同时运行旧 TCP CLI。
- 虚拟设备开发 VID:PID 303A:F0C3（非正式分配的产品 ID），USB\VID_303A&PID_F0C3\C3AIR020000000005，对应实板蓝牙地址 02:00:00:00:00:03。MS OS 1.0 描述符自动加载微软签名 winusb.inf，设备 WINUSB 状态 OK。bluecaster-driver.exe list 实测 usb_class=E0/01/01、hci_endpoints=true、bluetooth_interface=standard；仅对目标实例 assign 返回 already_winusb=true。bluecaster_interface=false 是工具自定义 GUID 标志，不妨碍此版核心打开系统 WinUSB。参考 https://learn.microsoft.com/en-us/windows-hardware/drivers/usbcon/automatic-installation-of-winusb 和 https://docs.kernel.org/usb/usbip_protocol.html 。
- USB EP0 类请求→H4 01，81 中断←04，02/82 Bulk↔02。按本版 ISO 中断接口和 bulk 回退诊断，提供接口 2 alt 1 04/84 中断↔05；Bulk 按 2062/2063 成功回执分配的 CIS handle 分流。额外 alt 2 的 05/85 为可选等时扩展，处理分包偏移及实际长度；传统接口 1 的 03/83 是 SCO，并非 LE ISO，当前 LE-only 固件不实现 SCO。离线字节检查通过：Bulk ACL 跨片、Bulk ISO、中断填充、等时 IN/OUT、事件交付。未以这些检查代替音频实测。

### 操作
- 双击 .\启动 BlueCaster USB.lnk，或 pwsh -NoProfile -File .\BlueCaster-USB.ps1 。脚本通过 ssh c3air-host 按需启动两个 Ubuntu 服务，调用 usbip.exe attach -r 192.0.2.10 -b 1-3 --once，等待目标 WinUSB，打开桌面版。重复执行不会重复挂载。便携应用路径若被系统清理，需恢复程序或指定 -Gui 新路径。
- 只卸载此设备：先停止播放，再运行 pwsh -NoProfile -File .\BlueCaster-USB.ps1 -Detach 。不要 detach --all。实测热拔插使旧进程出现 device disconnected；经 GUI “重启蓝牙”清理旧句柄后再次成功。已将该恢复流程加入启动器，仅新挂载且 C3 已选中、后台近期最后打开的是 C3 且明确掉线时调用。无法自动定位控件时，手工进入“适配器 → 重启蓝牙”。常规重启后不是系统自启动，双击入口即可。

### 实证
- 原始 %APPDATA%\BlueCaster\logs\2026-12-28\core.log:2686 UI 连接；2714、2721、2729–2730 首次打开虚拟设备、Espressif、HCI 11、ISO supported、8 x 251；2764、2772、2779–2780 重挂后复现。%APPDATA%\BlueCaster\adapters\adapter_caps.json 按 303A:F0C3 和 02:00:00:00:00:03 均为 le_audio=true, hci_version=11, company=741。证据节选在 evidence/gui-core.log 和 evidence/gui-adapter-caps.json。
- 桌面“添加设备 → 扫描设备”：USB/IP 和实板均记录 2041、2042，H4 状态 00；两端会话统计均 478 条报告。core.log:2788 显示 15.3 s 内 17 个 BLE 广播设备、0 LE Audio。另有经典 inquiry timed out，C3 不支持 BR/EDR。未验证耳机连接、GUI 下 CIS 创建/ISO 音频、双耳同步或出声。下次应让耳机发出可连接 LE Audio 广播后再验证。
- 以下为最终自动恢复的原始行号和日志：
~~~text
2792: 2026-12-28 19:31:28.275 ERROR hci: HCI transport failed: HCI event read: device disconnected
2793: 2026-12-28 19:31:36.059  INFO bluecaster_core::service: restarting Bluetooth (Adapters page): session running false, nothing to reconnect
2797: 2026-12-28 19:31:37.071  WARN hci: USB: HCI Reset on close failed: device disconnected
2806: 2026-12-28 19:31:41.642  INFO bluecaster_core::adapter: adapter: 303A:F0C3 (chosen) is opened first
2821: 2026-12-28 19:31:41.648  INFO hci: USB: opened 303A:F0C3 USB\VID_303A&PID_F0C3\C3AIR020000000005 (event 0x81, ACL 0x82/0x02)
2829: 2026-12-28 19:31:41.657  INFO bt_host::app: controller: company 0x02E5 (Espressif), HCI version 11, LMP subversion 0x0016
2836: 2026-12-28 19:31:41.715  INFO bt_host::app: controller: LE Audio isochronous channels supported
2837: 2026-12-28 19:31:41.715  INFO bt_host::le::core: LE Audio: ready (controller ISO buffers: 8 x 251 bytes)
2838: 2026-12-28 19:31:41.715  INFO bt_host: HCI ready after 72 ms
~~~

## 2026-12-28 19:38 GUI 双耳故障 → H4 双路修正
- 从 hci-20261228_193842-error_le_audio_stream.pklg 按大端 4 B record 长度、秒、微秒、类型逐条解析 143666/143666 B。19:38:37.979698 2062：CIG=1，2×155 B/10 ms，2M，RTN 13，MTL=100ms。19:38:38.208529 2064 参数 024000020041000100，即 CIS 40→ACL 2，41→ACL 1。38.640585 收到 CIS 40 成功；38.685636 收到 05 04 00 40 00 3e，间隔 45.051ms（应用打印参数后约 35ms）。38.687 core.log 报耳机 02:00:00:00:00:02 Streaming；41.024277 CIS 41 失败 3e，41.024364 才发 206e(40)，41.031999 CC 0c。此时没有 ISO 音频。旧实现 SDU 251 B，独立 EM 256 B，159 B 放得下，不能用 155 B 解释这次断开。
- 主机日志 39.136 记录 Remove CIG 意图，但 pklg、USB/IP、H4 三处均无 2065。19:39:10.966 2062 新 ID=2 反而因旧空组返回 07。此前收到 2065 时已有 CC；不能假装收到未发的命令。改为只在全空闲时允许替换遗留 CIG，在线时仍返回 disallowed。
- 原 Flash ELF iso_service 420081a8..ac 用 ends/ratio 和 epoch 比较，落后转 42008144 设置 62 (3e)，420082b6..c6 offload 失败也直接发 3e。已 OPEN 35ms 不会触发旧 100-event 计时；旧包不能区分上述两个分支和远端 LL_TERMINATE。第二路失败时长与原 2s+16×30ms 等待精确匹配 ref 的超时吻合，但没有旧版逐事件 trace 可证实。Rev3 r_rwip_time_get 4002ee5c..eeb2 返回 28 位 half-slot + 624-计时器；调度 ECO 在 40388c46..56 读取 +708 并留 350 half-us。
- 新版每条 ACL 独立 LLCP 节点、回包、CFM、EM、超时和取消；共用绝对 CIG 同步点，按各自 ACL 时间投影，155 B 配置首子事件间隔 3750 us。CS 5/4（本控制器只有 0..5）。不再等待精确单个 ref 回调；按真实时钟在近端提交，迟到跳过并推进 payloadCounter，offload 忙重试。首次有效 RX 才报 Established，建立期从首锚点计 60ms，已建立使用 ACL supervision timeout，未配置数据路径先送 CIS Null。固件数值诊断由桥拦截，不转发给 GUI；FLOW / TIME / ISO_LOSS 记录有效收包、迟到和峰值 CCM 时间。仍仅首子事件，不声称 RTN 13 已实现。


### 19:46–19:56 OTA1 与真实双耳复测
- Ubuntu：source ~/esp_dev/activate.sh；idf.py -B build-h4 -D SDKCONFIG="$PWD/sdkconfig.h4" -D SDKCONFIG_DEFAULTS="$PWD/sdkconfig.h4.defaults" build。Windows：pwsh -NoProfile -File .\BlueCaster-USB.ps1 -Detach，确认无客户端后只停工程下的两个 Python 服务。首轮先 verify-flash 核对 0x8000 分区表、0xf000 选槽及 0x150000 原版 282496 B，三处匹配；旧版在 build-h4/pre-dual-ota1.bin。每轮仅 esptool --chip esp32c3 -p /dev/ttyACM0 --after no-reset write-flash 0x150000 build-h4/C3Air.bin；esptool --chip esp32c3 -p /dev/ttyACM0 --after hard-reset verify-flash 0x150000 build-h4/C3Air.bin。均回读匹配，未写 eFuse 或其它分区。nohup python3 -u bridge_h4_tcp.py >>evidence/h4-bridge.log 2>&1 </dev/null &；Windows 同上脚本不加 -Detach 启动 USB/IP、挂载，BlueCaster 重新打开。
- 19:46:20 284320 B。对实板使用原 pklg 中 2062、2064：无 ACL 的 2064 按预期拒绝 02，不计作建链。保留 ID 1 空闲组直接发 ID 2 的 2062 成功分配 40/41，不再 07。四次 2065 的 Command Complete 状态 00、02、12、00，Windows-H4 往返 0.537、0.539、0.547、0.541 ms。19:48:29 真耳机两路 REQ/RSP/IND 成功，ACL 1/2，offset 4125/6625，两个 206e 都成功，双 ASE Streaming。约 120 秒直到主动停流，但板端 sdu=0；23994 个 H4 ISO 只归还额度。19:50:29.957 真实 GUI 的 CMD 2065 和 CC 2065 status=00 同毫秒。
- 19:50:50 284384 B。HCI ISO PB 正确次序 FIRST=0 CONT=1 SINGLE=2 LAST=3，原来把 2 当续片；对照 https://raw.githubusercontent.com/torvalds/linux/master/include/net/bluetooth/hci.h 和 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/main/include/zephyr/bluetooth/hci_types.h 。19:51:29.590 实际 HCI_len=159 pb=2 sdu_len=155（此处 159 是 SDU 头+155，不是空口 155+MIC）。两路 SDU 入队，软件 CCM 峰值 1703/1592 µs，0041 在事件 1107 已跳过 1078 次，距 last_rx=607 刚好 500×10ms，ISO_LOSS cause=3 08。
- 19:53:27 284768 B，保留 TinyCrypt CCM、仅分组调用 IDF AES HAL，使用 esp_crypto_sha_aes_lock_acquire 与 AES 外设时钟，密钥不进日志。四次 2065 回归 1.089–1.377 ms。19:54:08 两路均打开，HCI/ASE 状态由 hci-20261228_195540-reconnecting_status_connection_lost.pklg 复核：19:54:07.984/08.018 CIS 40/41 成功，08.002/08.090 两个 1b054e0104。19:55:12 板端事件 6400：SDU 6383/6386，late=skipped=0，CCM 峰值 116/180 µs，NESN 匹配 3107/2750，不能把 TX 提交当成音频全部被接收。19:55:13.251 左耳 41 与 ACL 1 同时报 08，CIS last_rx=6524/6525，无 ISO_LOSS。19:55:20.892 GUI CIG 1 removed。自动重连时存活右耳的 1b054e0101 从 47 B 变成 23 B（ASE 只剩 20 B），BlueCaster 报 malformed，另一耳仍 47 B。未合成或补造通知。需核对长稳和序号；两路首次同步点相差 30 ms 但 10 ms 周期内相位正确，下一版对齐首锚点。

### 19:58–20:05 同步与 SN 实测
- 双路首个参考由 11 改为 18 个 ACL 间隔预留，等实时基带样本的 PENDING 最长 1 秒。19:59:01 两路首锚点为 100333/100345，fine 均为 125 half-us，差 12×312.5 µs=3750 µs。新增 SEQ/RECEPTION：CS+24 bit13 在有效响应后与收到的 NESN 同步；19:59:35，3400 个事件两路 data_rx=3253/3268，但 ack 仅 1706/1501。旧 ACL 自动重传语义不能直接用在 FT=1 CIS。
- 20:00:23 反例：给 Null PDU 也写入按事件翻转的 SN，双耳最后 RX 状态 0081:0040，7 个空包均未得到可用确认，首锚点过 60 ms 后失败；随后 GUI 20:00:23.666 CMD 2065，.667 CC 2065 status=00。改为仅对 len>0 的数据设置 CS+24 bit13；NPI=1 继续按原生方式发，未放宽有效 RX 判据。
- 20:01:19 OTA1 285024 B，20:01:43.341 真双路 offset=2875/7875 us，ACL=2/1，参考 228/320；RSP→IND_CFM 两路成功，首锚点 80557/80569，fine=125。Windows core.log:4939–4956 记录双耳 ASE 1: Streaming、Connected: both、48_6_2 124 kbps/ch。前 5400 事件 sdu=5380/5373，ack=data_rx=5206/5160；这不是 100% 包送达，部分事件未收有效响应。20:02:49 再次出现左耳 ACL 1 超时 08，0041 的 last_rx=6542 仍在推进、无 ISO_LOSS。20:02:55.998 主机再次发 2065。
- 两次出问题的 pklg（195540 和 200315）：耳机发 02 00 02 协商 MTU，均没有收到 Windows 回应 03；之后约每 30 秒收到 080100ffff002a、080100ffff012a，仍无 Windows 相应 ATT 回复。对照 195204 抓包中 19:48:20.024 和 22.756 均有真实 030002，并连续完成 GAP/GATT 服务端事务。未擅自构造对端响应或更改配对。继续从完整断开后的 GUI 重连核对稳定性。

### 20:05–20:11 父链监督与完整排期
- 20:05:02 双耳重开，20:06:08.451 左耳 ACL 1 / 0041 再次同刻 08，CIS last_rx=6536、ack=data_rx=6251，右耳在重扫期间出现 busy 超时。不能把 ACL 断开归为 CIS 无回包。诊断基于 Rev3 lld_con_env+88（最后同步 half-slot）与 +152（有效事件），并逐路统计控制器原生认证事务。0x4001084e–5c 是 HCI Write Authenticated Payload Timeout 进入 IP+1556 的位置；0x40010b3a/48 写 llc_env+62/64，0x40010b4c–50 经 +1552 重置计时器。对实际加密 CIS 的父链采用不超过 10 s 的 APTO，不放宽更短的设置，不虚报 ACK，不改 HCI 协商的 5 s supervision。APTO 仅维护父链，不作为 CIS 成功依据。
- 20:08:29 实测 APTO 单独不足：offset 2875/7875 µs；ACL 1 evt 从 382 走到 448，valid_evt=319 不动，age_hs=6110→12510，20:08:34.748 08。自动恢复后相位变成 4125/6625，双耳均连续到手动停止（20:08:44.664–20:10:25），20:09:54 两路 ping_tx=pong_rx=6，父 ACL 的 valid_evt 均推进。原 65 s 的唯一成因尚无法从历史 pklg 确认。
- 调度改为按实际 ACL 参考时刻搜索，并扣除耳机侧保留的整个 NSE×Sub_Interval 和其他链首个 TX/RX 时长。20:10:42 新 OTA1 285408 B，0x150000 写入、0x45ae0 字节 verify-flash 成功。四次真实 2065 回复 00/02/12/00，1.607/1.901/1.648/1.666 ms；校验时使用 evidence/1938-iso-extract.log 中的原始参数。BlueCaster 已轮换掉 193842 文件，该摘录再次从 194710 滚动记录的相同微秒复核。首轮原始解析与摘录结果一致。
- Ubuntu 20:11:11.977 2064 024000020041000100（与最初故障映射一致）；0040、0041 各自收到 RSP，两个 IND_CFM iso_rc=0，两个 LE 19 first=00，两个 206e CC=00。原生 ACL 锚点 98500 和 98496，相差 1250 µs，因此各自 offset=1000/6000 µs 得到 98503/98515、fine=125 的首 CIS 锚点，即同一轮实际间隔 3750 µs。Windows 20:11:12.109 Connected: both，48_6_2。Windows 与 Ubuntu 两个时钟相差约半秒，不能跨主机直接相减。

### 最终验收：20:11:12–20:13:12 连续 120 秒
- 当前主机与实板相同版本，.\C3Air-OTA1.bin = Ubuntu build-h4/C3Air.bin，285408 B；原先 282496 B 镜像备份为 evidence/pre-dual-ota1.bin（Ubuntu build-h4/pre-dual-ota1.bin）。仅覆盖 app1。最终 ELF 420087e6 → tc_ccm_generation_encryption，42008ed2 / 42008f22 → cis_aes_block，42008424 → aes_hal_transform_block。相关代码 main/h4.c:159、180、247；main/radio.c:229、324、409、474；main/iso.c:63、198、225；main/CMakeLists.txt:6；bridge_h4_tcp.py:96。
- evidence/dual-48k.log 保存两端实际原始行节选。双耳同一会话连续 12000 个事件，无重建、无 3e、无 08、板端 late=0 skipped=0。0040：11961 个非空 SDU、39 Null、有效数据回包与 NESN 匹配均为 11328（占提交 SDU 的 94.71%），CCM 峰值 178 µs。0041：11957 个非空、43 Null、有效数据回包与匹配均 11528（96.41%），CCM 峰值 128 µs。此比例不是丢音率，不是在说 100% 音频送达。每路 APTO 原生认证事务 11/11，父链 valid_evt 4223/4311 均跟上相应 ACL 事件计数。
- GUI 共 12 个十秒健康窗口，均 0 underrun、0 jitter buffer overflow、0 send error；20:13:02 一个窗口报主机侧 7/1 late，其余 0，末次双路各 100.0 SDUs/s。与固件按调度时限统计的 late 不同。主机至少一次作过一帧的同步修正。没有独立扬声器或耳道测量；Windows CABLE Input (VB-Audio Virtual Cable) 为默认输出，电平表两秒采样为近静音，非空 155 B LC3 也能编码静音。不宣称已经听到音乐、无丢包、测得 T_IFS 或完整 RTN 13；当前每个 CIS 仅发首子事件。
- 继续使用现有 GUI 双耳组；必要时双击 .\启动 BlueCaster USB.lnk。选显示“LC3（LE Audio）”的 REDMI 条目，音源输出到 CABLE Input，低音量试听。若持续断续，优先对照 ACK/RECEPTION、主机 late 与实际音源，并评估额外子事件重传。

### 2026-12-28 20:25 — 真实子事件重发与 4 包水位
- 用户已确认旧版双耳实际有声但断续。dual-48k.log 是抽样累计，不含每次失败的 event ID；0040/0041 非空未确认共 633/429，不能从该日志推定 ACL 碰撞或解码丢帧率。Windows 原 core.log 在 20:11:36、11:56、12:30、12:56、13:06 分别整组剔除 3、3、3、9、3 帧，另有单耳校正。
- Rev3 ROM r_lld_con_start 4001ba36 将跳频选择写 CS+22；r_lld_con_evt_start_cbk 在 4001af7a/afa0/afd2 更新 CS+34/36/38（高段低 5 位）。逐事件取当前父 ACL 图。首发用硬件 CSA2；后续根据 AA 异或的 chan_id、prn_s、remapIndex、d 得到下个 used channel，在独立 CS4/5 的 CSA2 输入中选一个未映射信道正好等于该信道的选择值。该硬件字段不作为 CCM 计数。对照 Zephyr v3.7.0 lll_chan.c 的 10 组 37/9/2 通道向量，实际 C 函数 NSE 1/2/3 均通过，37 个硬件选择值均已回算。参考 https://raw.githubusercontent.com/zephyrproject-rtos/zephyr/v3.7.0/subsys/bluetooth/controller/ll_sw/lll_chan.c 及 https://raw.githubusercontent.com/apache/mynewt-nimble/master/nimble/controller/src/ble_ll_utils.c 。
- 固件对 BN=FT=1 每事件封装一次、EM 密文与 MIC 不变，保持 SN，ACK 即结束；末次到期或 ACK 才推进计数与归还 0x13。0x2060 总额度 8→4。USB/IP 与本地 H4 均显式 TCP_NODELAY；select 是就绪唤醒，未发现按 1 秒聚合；串口改为非阻塞读取。新增 ARQ、TRY、PHASE、INPUT、QUEUE，仅数值，不含音频或密钥。
- 旧 OTA1 285408 B 备份 evidence/pre-arq-ota1.bin（Ubuntu build-h4/pre-arq-ota1.bin）。287152 B 首版仅烧 OTA1 后 verify 通过。20:22:41–20:24:08：0040 首发/二发/三发确认 8096/345/38，失败 20；0041 为 8052/298/37，失败 47，另有板端迟到。前 39 个连续 2 s 窗口 0040 retry2 和 0041 late 逐点相等，最终 58 对 58；3750 us 间隔没有足够周转。completion 降至约 20 ms，但 20:23:05/17/25 仍整组丢 6/4/7 帧，有主机 late、HCI 输入序号间断；此轮不合格。
- 第二版 287200 B 在 CIG 组延时及首路 CIS 同步延时计入 375 us 间隔，首锚点间距 4125 us，并给 Linux USB/IP 连接加逐 URB QUICKACK 和出包间隔/额度间隔/IN 等待统计。OTA1 0x150000 写入后 verify 成功，9000/3240 与 WinUSB 已恢复。未改 eFuse、分区表、NVS、app0。

### 20:25–20:33 — 拆分板端与主机端时序
- 第二轮 20:25:17 起的 12000 事件：0040/0041 分别 11902/11915、11890/11906 确认；0041 仍有 50 次迟到。20:25:36 桥端出现 out_gap=67000 us，0x13 已到 USB/IP 但等 IN URB 43225 us。临时把当前 bluecaster-core 10980 提到 AboveNormal 未消除 late，已恢复 Normal。
- 第三轮 287280 B OTA1 复核通过，独立 CS 可在前一耳末次发送已经进入 ET 后就准备下一耳，首发窗口错过但仍有子事件时不提前整帧丢弃。20:28:33–20:30:34 双耳同步，60 个采样点/耳，全部通过入队/归还/队列、ACK 分项、相位和事件数核对。0040 11412+432+50=11894/11907 (99.891%)，0041 11487+348+38=11873/11903 (99.748%)。两路板端 late/skipped/expired 全零。
- 以 CIS 事件号 mod 3 统计：0040 首发未确认 159/3963、173/3970、163/3974；0041 149/3963、145/3971、122/3969。三相位没有集中漏掉一个相位的特征；不证明完全无干扰。原始参考 ACL 74884 与 74880，CIS 锚点 74887+125 hus、74900+250 hus，实际间距 4125 us。首发未确认包含上行 ACK 遗失。
- 同期主机 12 个健康窗口合计 23/18 late、11 次 left out、0 underrun，p50=20 ms；USB/IP 端每耳 OUT 最大间隔 85752 us，IN 等待 31870 us。控制器仍有 86/90 个流中无 SDU 事件，不能把无线确认率当作连续播放率。
- 第四轮用单条标准双句柄 Number Of Completed Packets 归还同一个 CIG 的两路已退休数据，不跨帧积攒。287680 B verify 成功。zero-copy 仍有约 40–50 ms 送包间隙；20:32 改用已安装签名客户端 attach --receive-mode low-latency，usbip port 确认模式，未安装或替换驱动。

### 2026-12-28 20:48 — 最终在板：每耳 3 包、NSE 3、独立终态回执
- 对照结论：合并双句柄完成事件会引起单耳校正，已撤销。main/h4.c:73 每耳单独归还；main/radio.h:6 全局 6 个 HCI ISO buffer，每个 251 B。main/h4.c:146、main/radio.c:365 调整 155 B 帧的 Sub_Interval 为 1325 us，计入所有子事件并保护两条 ACL。main/iso.c:118、155、235、288、308 计算 CSA#2，独立 CS 末次已投可预排另一耳，重发窗口不睡一个 tick；同一事件只加密/出队一次，收到匹配 NESN 后不再重传。FT=BN=1，最多两次重发，不宣称支持完整 RTN 13。
- 双桥 TCP_NODELAY，Linux USB/IP 另启瞬时 QUICKACK，H4 按 select 就绪非阻塞读串口，记录 SERIAL、LAT 统计。LAT out_gap 是每路连续输入间隔峰值，credit_gap 是回执到达间隔峰值，in_wait 是 0x13 等待 USB IN 请求的峰值，refill 是交付回执后等该路下一帧的时间（跨层观测，不等于网卡单向时延）。
- 4 包/20 ms 对照同为 287248 B 固件。20:37:43 起 Ubuntu 远程 USB/IP（evidence/arq-48k-direct.log），两耳 11905/11913、11892/11896，主机 late 38/45，整组丢 6 次共 32 帧/耳；串口写峰值 1496 us，refill 峰值 43899 us。20:41:36 起 Windows 回环 USB/IP + Ubuntu H4（evidence/arq-48k-loopback.log），11949/11952、11944/11946，主机 late 6/2，整组丢 6 次共 25 帧/耳。后半程临时提高过该回环进程优先级，非严格单变量；进程在卸载时已退出。4 包备份 Windows evidence/arq-20ms-4credits.bin，Ubuntu build-h4/arq-1325-4.bin。
- 20:45:12.009–20:47:12.049 Windows 同一流 12 个连续健康窗口，Ubuntu 同会话 12000 个事件/耳。evidence/arq-48k-6credits.log 保留主机、回环与板端原始行（两机时钟不同）。蓝牙 48_6_2、2M、48 kHz LC3、155 B/10 ms/耳，锚点 54919+125 hus 和 54931+575 hus，相隔 3975 us，父 ACL 参考 54916、54912，offset 1000、6225 us。每耳 60 个连续快照逐点核对：首发确认+二发确认+三发确认=ACK；ACK+失败=非空事件；相位计数守恒；本次单片 HCI 输入数=已归还+队列，均相符。
- 0040：首发 11546，二发 432，三发 3，未确认 2；11981/11983=99.9833%。0041：11570、411、3，未确认 1；11984/11985=99.9917%。首发未确认按 event mod 3 分别 149/137/151 与 116/149/150，无单相位集中解释旧版损失的证据。各 1 次子事件窗口过期，板端首发 late=0 skipped=0；Null 17/15，其中开始送数据后无 SDU 4/2；输入序号不连续 1/0，重复 0/0。ACK 口径不含 Null，不是耳道测量或无丢音保证。
- 12 个主机窗口 0 late、0 underrun、0 jitter buffer overflow、0 send error，0 次整组 left out。20:45:29.589 仅 0040 发生一次单耳 1 帧对齐，未关闭快速对齐。后续至 20:48:02 的 5 个窗口同为 0 late/underrun。峰值 3/3；稳定后 p50 30 ms、p90 31–32 ms，比原 40/41 ms 下降，未达到 15–25 ms；4 包达到 20 ms 但连续性未过，故保留 6 包版。不以提前回执、隐藏计数或更改日志追求目标。
- 交付 C3Air-OTA1.bin = Ubuntu build-h4/C3Air.bin，287312 B，esptool verify-flash 0x150000 成功。只写 OTA1，未动 eFuse、NVS、分区表、app0，未更改网卡、WLAN 或签名策略。Windows 启动 BlueCaster USB.lnk → BlueCaster-USB.ps1 默认 -LocalUsb，需本机现有 python.exe；只收 127.0.0.1 的 3240/1-3，签名客户端 low-latency，Ubuntu c3air-host 192.0.2.10:9000 独占 /dev/ttyACM0，Ubuntu 3240 仍可备用。卸载指定设备后本机服务自行退出；需要旧直连拓扑时可先 -Detach，后在 PowerShell 运行 .\BlueCaster-USB.ps1 -LocalUsb:$false。原挂载不自动切换。未对其他设备执行 detach。

### 2026-12-28 21:07 — 信用/队列对照实验：抖动根源不在 credit 归还时机
- 背景：20:43 用户截图「实际比特率」60 s 图（像素测量：前 ~55 s 柱高一致、末段 0 kbps）时正在跑 4 credit 版（287248）；该窗口 20:42:02–20:43:20 有 6 次整组裁剪（4/3/8/3/4/3 SDU/耳，含一次 −80 ms），25 SDU/耳 = 听觉上每 10–20 s 一次大跳。空口同期 failed 2–3/7557、late=0。
- 实验 A：`main/iso.c` `iso_data` 入队即还 credit（q->credits=0，s->returned+=fragments，hci_credit(i,fragments)），其余不动。287344 B，OTA1 0x150000 写入/verify 成功，20:54:14 起本地 USB/IP 拓扑跑 2.5 min。主机：completion p50 2–3 ms、p90 4–8 ms、0 late、0 裁剪、0 单耳校正；但 `ISO_CREDITS=6` 既是信用上限又是队列槽数，主机在即时回执下持续推进，板端 `pending=6 peak=6 age_max_us=60100` 顶满，20:55:57 与 20:56:24 各出现 1 次 `SDU_REJECT`。板端队列容量=信用数 → 即时回执必有溢出，不可取。
- 实验 B：`ISO_CREDITS` 保持 6，新增 `ISO_QUEUE=10`（radio.h），队列/索引用 ISO_QUEUE、0x2060 仍报 6，入队即还 credit。287344 B，21:01:35–21:02:55：主机 completion p50 2–3 ms、0 late、无裁剪；但板端固定顶到 `pending=9–10 age_max_us=100487` 且仍有 `SDU_REJECT`（21:01:52 0041、21:02:15 0040）。结论：即时回执下主机能推进到队列上限，单纯加大容量只把顶满位置后移。
- 实验 C：改为出队（prepare）还 credit（与 20:37 版相同边界，仅把 finish 时点提前）。287328 B，20:58–21:00：主机 completion p50 30 ms、20:59:29 与 21:00:55 再次裁剪（12→8、7→3 SDU/耳）；0041 `failed` 升到 56–109。与 A/B 一起说明：**BlueCaster 的“at least N SDUs stood”按 completion 延迟估算**——即时回执时它看不到板端真实排队（0 裁剪）；归还时机一推迟，裁剪就回来；而板端队列安全容量=信用数，不能用即时回执。
- 结论：回到已提交的 287312（6 credit，finish 归还，sub=1325，NSE=3）并把 3 次实验固件弃用；`git checkout -- main/iso.c main/radio.h`、重建（287312 B）、写 0x150000 并 verify 成功，21:04:43 重新起流。**同一固件 20:45–20:49 干净，21:04–21:06 又出现 4 次裁剪（8/3/3/7 SDU/耳）和 0041 `failed=109/12141`、`retry2_ack=15/132`、`no_sdu 52/54`、主机 late 5/2**，两轮 REQ/锚点数字完全相同（0040 1000 us、0041 6225 us，锚点 57511+125/57523+575 hus，ACL 30 ms、两 ACL 锚点差 1250 us）——差异不在 credit、不在偏移选择，指向 0041 的第 2/3 子事件被空中因素吃掉（PHASE0/1/2 failed 38/43/37 无单相位聚集；0040 同段 retry1 452→442、retry2 10→5）。下一步应查：①30 ms ACL 事件（ACL1 在 0041 首锚点前 2250 us，下一事件在 0041 retry2 之后 ~225 us）与 0041 子事件相互挤占；②是否让 ACL 间隔/偏移给 3×1325 µs 的 0041 训练留 ≥800 µs 余量，或对 0041 采用不同 sub/offset；③记录 0041 retry2 的 ack 失败是否随 ACL 30 ms 相位（mod 3）变化，以区分 ACL 挤占与耳机侧问题。
- 当前在板：287312 B（与 HEAD 一致）；Windows 本机 USB/IP `-LocalUsb` 拓扑（127.0.0.1:3240 → Ubuntu 192.0.2.10:9000 → /dev/ttyACM0），21:04:43 起流中。

### 2026-12-28 21:20 — 消除 BlueCaster 裁剪：credit=4 + 入队即还 + 队列解耦；剩余抖动诊断为空口整帧丢失
- 依据全天 core.log：`at least N SDUs stood ... left out (i of 3)` 在 19:52–21:12 每次起流后每 10–30 s 出现（每天数百次），即 BlueCaster 自己的“延迟预算裁剪”；A/B 实验证明它按 SDU 从提交到 completion 的年龄估算，credit 在 finish 归还时年龄=BlueCaster 队列等待+板端排队 50–80 ms → 超“needs 4”就丢整组。
- 新方案（已提交并在板 287392 B）：`ISO_CREDITS=4`（0x2060 通告 4，BlueCaster 队列 2）+ `ISO_QUEUE=16`（队列容量与信用解耦，防溢出 reject）+ `iso_data` 入队即 `hci_credit`。实测 21:15–21:20 两轮起流：主机 100 SDUs/s、0 late、completion p50 2–3 ms/p90 4–6 ms、**0 裁剪**、queued depth 2 of 2；板端 `QUEUE peak=4 pending=3–4 age_max_us=35–39 ms`、`SDU_REJECT` 0、`no_sdu=1`、`late=0`。→ 60–80 ms 整组裁剪（用户此前听到的主要跳动）在主机侧已消除，且板端缓冲仍吸收抖动。
- 仍存在的抖动来源（新诊断 tag 22 `FAILRX`，21:19:00 数据，58 s/5795 SDU/CIS）：0040 `failed=6`、0041 `failed=16`（合计 22/11590 = 0.19%，≈每耳每 2.6 s 丢 1 个 10 ms 帧）；`FAILRX with_rx=0 no_rx=6/16` 说明这些事件三个子事件（0/+1325/+2650 µs）全无有效 ACK（不是 ACK 计数假阳性）；同时 `first_miss` 4.1%（111–151/2796，均匀分布 PHASE0/1/2，非 ACL 30 ms 周期），retry1 找回 ~85%，retry2 找回大部，剩 0.19% 用尽 3 子事件。`valid_rx 5792/5795`。同一固件历史上 `failed` 波动 0.02%（20:45）→0.9%（21:04），随会话/时段变化 → 判为 2.4 GHz 空口突发干扰/链路余量（map 用满 37 信道，3 跳内全撞忙信道的事件即整帧丢），非 credit/队列/ACL 相位问题。
- 下一步候选：①NSE 3→4（RTN 仍受 REQ 约束），sub 相应下调（如 1000–1100 µs）以保持 0040/0041 两列训练+ACL 30 ms 不重叠；②信道分类避开拥挤信道（当前 map 全 37 转发）；③记录失败事件所用 3 个 hop 信道号，验证是否集中到少数信道后再决定是否做 map 过滤。

### 2026-12-29 00:00 — C3-MINI 换板 + 功率实验：戴耳时链路余量不足，非功率/板子天线单点问题
- C3-MINI（ESP32-C3 QFN32 rev v0.4，4MB，MAC 02:00:00:00:00:04）：放宽 `chip.revision<3` 判据；整片烧 bootloader 0x0 / board-ota.csv 0x8000 / app 0x10000，擦 nvs 0x9000 / bond 0x7000 / otadata 0xe000 后 verify 通过。首次连接“no answer”：耳机只认已绑定主机地址；`esp_iface_mac_addr_set({60,55,F9,7C,19,52}, ESP_MAC_BT)` 复用旧板蓝牙地址后连接成功（22:52:32 双耳 Streaming，+9 dBm，RSSI −27，33 s 后 CIS 0x0041/0040 Supervision Timeout 0x08，valid_rx 冻结，failed 6.8%/8.9%）。
- 功率实验：h4.c 启动时 DEFAULT/ADV/SCAN/INIT(enhanced)=P20，iso.c 连接句柄 P20→回退 P9；实测回读 conn=15（+20 dBm）。23:00:56 双耳 Streaming（RSSI −24，贴近）：主机每 6 s 裁剪（stood 11→7），late 13–19/10 s，板端 failed 26%/29%；戴上耳机（约 23:01:28）后耳机停止回包，23:01:40 CIS 0040 Connection Timeout 0x08。→ +20 dBm 近距离饱和更差，戴耳仍掉。
- +9 dBm 同样的戴耳掉线（22:52 那轮）。随后做了自动扫功率固件（iso_service 每 200 事件轮换 CONN_HDL1/2 功率 P20/P18/P15/P12/P9，tag25 PWRSCAN=level, failed, sent, acks；bridge 加 25 字段）并烧入；但戴耳状态下连建链都过不了：23:08:56 两 CIS REQ/RSP/IND 全通后 60 ms 内 `ISO_LOSS cause=2 last_rx=0`（两耳 0x3e），ACL 正常 → CIS 空口在戴耳位置无法建立，扫功率数据没采到。
- 结论：两块 C3 板（合宙核心板 / C3-MINI）同样表现——只有耳机几乎贴板（RSSI −1…−5 dBm）时 CIS 才稳（旧板 +9 dBm adjacent failed 0.05–0.16%，22:13）；−24 dBm 时 7–29% 丢，戴耳（更远/遮挡）连建链都失败。功率 9/20 dBm 均不解决；剩余怀疑：环境 2.4G 干扰、耳机侧 CIS 发射/接收余量、或两块板子共享的测试摆放。待做：手机戴耳对照（手机→耳机 2–3 m 是否正常）；把测试点搬离 WiFi/PC 干扰源；或换带 IPEX/外置天线的板/焊 3.1 cm 线天线；CIS 1M PHY 需要 NSE=2（约 1.9 ms 子间隔）与时序重排，尚未实现。

### 2026-12-28 23:32 — 重大突破：CIS 切 1M PHY（NSE=2, sub=2000µs）空口失败率从 40–97% 降到 0.03–1.9%
- 23:16 第一版 1M（span 1900/duration 800+8len=2104）：双耳建立并流 13 s，板端 0040 failed 1/833、0041 9/832（此前 2M 同位置 26–97%）；随后 `ISO_LOSS cause=1`（posted job 回调丢失，duration 2104 > sub 1900 重叠）→ 13 s 后 0x08 断链；主机 83 SDUs/s、149 late。
- 23:31 修正版：span=2000µs、NSE=2、PHY 1M、job.duration=400+8*len（1704µs）、radio_begin busy_us=(nse-1)*sub+400+8*(sdu+4)、best 初值 −1e6/接受阈值 −2000（原 best=-1 导致 23:30 的 0x3b，两路全拒）。烧 0x10000（C3-MINI，289152 B）verify 通过。
- 23:31:42 起流双耳 Streaming：板端持续 50 s+ 无 0x08；`0040 failed 4/4696 (0.09%)`、`0041 failed 87/4679 (1.9%)`，first_ack ~95–97%，retry1 找回收余；`valid_rx 4765/4679`，`skipped=5/0`。
- 仍存在：主机每 ~6–10 s 裁剪一次（`stood 9–12 → 5–8 SDU left out`），late 17–48/10 s，SDUs/s 95–97 —— 主机侧延迟/完成估算触发的丢帧还在；0041 失败率比 0040 高 20 倍待查（信道/相位/耳机位置）。
- 结论：2M PHY 是今晚抖动的真正主因（灵敏度差不能解释 30–40 dB，疑似 2M 收发配置或耳机 2M 性能），1M 后空气质量已可用；下一步消除主机裁剪（credit/完成估计或 pacing）并查 0041。

### 2026-12-29 00:00 — 1M/NSE2 定型继续调：建立超时 400 ms、瞬时还 credit+队列≥3 丢新帧、job 回调 5 ms 看门狗
- 23:46 起：`establish` 超时 60→400 ms（`!established && now-started_at>=400000`）后，弱耳（F8:F7 RSSI −64）也能建立；23:46:18–23:47:40 双耳流 82 s 稳定：主机 99.8 SDUs/s、0 late、completion 20 ms、queue 2/2，但每 ~10–16 s 仍出现 `stood 8–9 → 4–5 left out`；板端 failed 0040 82/8167 (1.0%)、0041 163/8161 (2.0%)。
- 试验 `ISO_CREDITS=2`：主机 `queue 1 of 1`、completion p50 10 ms，但 `late 84–101/10s`、SDUs/s 90–95、裁剪更密（stood 12→8 ×3）→ 放弃，回到 4。
- 试验“混合还 credit”（深度≤2 瞬时还，>2 推迟）：completion p50 22 ms、pending 峰值 4，仍裁剪 2 次/40 s → 放弃。
- 最终改为：入队即还 credit（`q->credits=0; returned+=fragments; hci_credit`），队列深度≥3 时丢弃新到 SDU（`dropped++`，无损伤地还 credit）、队列上限 16；另加 `iso_service` 看门狗：`busy` 超过 5 ms 未回调视为 posted job 丢失（`expired++`，清 busy/in_flight，继续下一 attempt），不再拖到 `hci_lost(8)`（之前 23:52:26 的 `ISO_LOSS cause=1` 丢回调导致 30 s 后 0x08 掉线）。
- 实测 23:53:46–23:54:19（当时只扫到一只 9B:D1:00，F8:F7 未广播）：主机 **0 late、completion p50 2 ms、queue 4/4、stood/裁剪 0**（裁剪问题消失）；板端 queue 丢帧 `dropped 5/788 (0.6%)`、`pending≤2`；之后 23:54:0x 耳机停止回包（valid_rx 冻在 376）而 23:54:19 F8:F7 的 ACL 以 0x08 超时断开，像是耳机被收回盒/关机。
- 待办：两只耳机常态在近场时复测 1M 版（预期：建立一次成功、0 裁剪、空口 failed ~0.1–2%、dropped ~0.5%/min 级）；若仍需更好，可在 1M 下试 NSE=2 的 retry 余量/相位或调 `dropped` 阈值。

### 2026-12-29 01:05 — 交班给 mcode(gpt-6.3-astra) 继续修复
- 现行固件：1M PHY NSE=2 sub=2000us duration=400+8*len，`ISO_CREDITS=4` 入队即还 credit + 队列深度≥3 丢新帧(dropped++)，建立超时 400 ms，busy 5 ms 看门狗(expired++)；build 289216 B（git 38ceb7c 状态，工作区另有 radio.h/h4.c/iso.c 与本地 head 一致）。烧录 0x10000 + verify。
- **36 分钟稳定流**（00:19:02–00:55:30 桌面 10 cm 双耳）：主机 0 late / 0 裁剪 / completion 2–3 ms / queue 2/2 / 100.0 SDUs/s；板端 failed 0040 1.7% (3612/214k)、0041 2.9% (6343/218k)，最长连续失帧 ≤2；空口失败全是 `with_rx=0 no_rx`（attempt0 命中率 ~85–88%，retry1 救回大部分；`f_no` 主导）。
- 对调耳机位置实验：对调前 0040 0.9% / 0041 7.5%，对调后两路 0.9–1.5% / 1.4–1.8% → 不对称来自摆放/朝向而非某只耳机或某路 CIS；对调过程流未断。
- **Bug A（戴上耳机就断链，ACL 活着）**：00:55:1x 用户戴上耳机 → CIS 0041 first_ack 冻在 201109 之后 5 s 零 CIS RX，但同一只耳机 ACL keepalive 仍在回（pong_rx 217→218，PARENT valid_evt 7652/7652）→ 5 s 后 `ISO_LOSS cause=3`（supervision timeout）→ disconnect 0041 0x08；随后 BlueCaster ASE Disable/Release 耳机不回（多行 `ASE 1 still Streaming in Disable/Release`）。00:11:1x 一次也是戴上时两路同时 5 s 黑掉（0041 cause=3，0040 83–100% failed）。推测：戴上/手持瞬间短暂失联或入耳检测触发导致耳机 CIS 停止接收/失步且不恢复（ACL 正常）。待办：加大 CIS supervision timeout（现 `s->supervision=cfg->timeout?cfg->timeout:400`，实际 500×10ms=5 s）或失联恢复策略；验证方法：桌面流时用手掌盖住一只耳机 2–3 s 看是否同样断。
- **Bug B（板端 HCI 卡死，需 USB 重新枚举）**：00:55:30–34：断链后 BlueCaster 发 0x2041/0x2042 有 CC status=00，随后 `CMD 1405`(LE Set Event Mask) 无 CC，此后 HCI 完全无响应；00:58:39 起 BlueCaster 每 ~200 ms 重发 0c03 (HCI Reset) 全无 CC；00:59 杀栈 + USB 重新枚举后恢复（esptool 读 MAC 正常），01:00:01 重新起流成功。第二次板端挂起：此前 sub=2300/duration+250 试验在 00:16:55 流 5 s 后挂（bridge 见 `unexpected H4 type 45`，即 ESP 报错 E 开头），已回滚 span 2000/duration 400+8*len。需排查 hci_lost(teardown) + 后续 HCI 命令路径的卡死/崩溃。
- 运行方式：Windows `pwsh -File .\BlueCaster-USB.ps1 -Detach` 然后隐藏窗口重启；日志：`%USERPROFILE%\AppData\Roaming\BlueCaster\logs\<date>\core.log` 与 Ubuntu `evidence/h4-bridge.log`（诊断映射：22 FAILRX, 23 TXPOWER, 24 RTX, 25 PWRSCAN(第1字段现为 dropped)）。

### 2026-12-29 Disallow starting native scans during private CIS scheduling
Hypothesis B: 00:55:32 Read RSSI succeeded after loss; 2042 CC then surviving CIS stats and HCI stopped. Reject concurrent scan enable, not disable. Reconnect scanning must wait for remaining CIS teardown. Not proven; test pending.

### 2026-12-29 Allow 15s local CIS RX recovery while parent ACL survives
A: 218767-218267=500 events. Keep anchored events running through transient fades; no change to peer timeout or establishment. Wear test pending.

d5eac11 build 289328 B verified at 0x10000 on 02:00:00:00:00:04. Both Streaming 01:07:07; first 10s 100.2/100.1 SDUs/s late 0 p50 3 ms queue 2/2. 01:07:28 failed 3/1990 and 30/1989 all no_rx, pending 2/1, 1405 CC OK. No induced blackout or concurrent scan test yet. Backup build-h4/baseline-38ceb7c.bin.

### 2026-12-29 01:25 — 15 s 窗口实测：戴上不再断链（但 12–17% 丢帧仍卡）；lower preset + NSE=3 试验导致板子崩
- 01:12–01:17 用户戴上耳机：**不再断链**（15 s 恢复窗口生效，blackout 1.8–2.3 s 后自恢复，longest_run 179/227）。戴上期间增量：0040 failed +2824/22387 (12.6%)、0041 +3739/~22400 (16.7%)；retry1 分别 +2159/+3068（单次约 22–25% 失败），0040/0041 各一次 ~2 s 全静默段。脱下放桌后立即回到 ~0.1–2%。
- BlueCaster **CLI 模式可用**（无 GUI）：`bluecaster-core.exe --cli --le-audio -d 02:00:00:00:00:01 --le-device 02:00:00:00:00:02 --le-preset <name> --duration <s>`；注意 `-u` 的 USB instance 带 `&` 必须用 PowerShell 传参。实测：`48_4_2` = 120 octets (96 kbps/ch)、`48_2_2` = 100 octets (80 kbps/ch)，两者在当前 1M NSE=2 固件上都能跑（0.2% 丢帧、0 late）。
- 试验 h4.c：SDU≤104 时强制 NSE=3、span=1500 → PLAN 显示 `nse=3 sub_us=1500` 成功；但流起来 ~1 s 后板子再次崩溃（`session ended: unexpected H4 type 45`，同 sub=2300 那次；板子重启、earbuds ASE 卡 Streaming → CLI 无法重起）。规律：**total = sum(nse×sub) 达到 9000/9200 µs 就崩（8000 正常）**，疑似 ET/调度内部约束或断言，需抓 panic 文本（改 bridge 在未知 H4 type 时把原始字节打出来）。
- 当前状态：已重启 GUI（默认 48_6_2=155 B → NSE=2，行为同 289328），01:22:32 起流正常（100 SDUs/s、0 late）；板内固件 289376（含 NSE=3 放宽，对 sdu>104 不生效）。

### 2026-12-29 归档 — 双耳已能收听，保留 65f97b9；佩戴稳定性未解决

- Ubuntu 代码 `65f97b9`，实测 C3-MINI 应用 `firmware/h4/C3Air.bin`（290048 B，SHA-256 `1f95cde19c807011753ceb8d26928c11b09ccb258b954d6f52d518f3da03a8e5`），已在此前测试中写入 app0 `0x10000` 并回读一致。本次整理不重新烧写、不改变发射功率、预设或 credit。
- 01:29 原版双耳 NSE=3 复现复位。01:34 诊断版报 CPU0 中断看门狗，Rev3 ROM 地址落在 `r_assert_param`。修正无效相位参与评分、末次重发撞 ACL 时让行、ET 时长单位；复测同为 9000 µs 不再立即重启。01:37 故障注入中，0041 的接收时间戳冻结 1500 个事件后，本地 TERM 得到 0x22 确认，主机收到 0x08，随后两耳重新 Streaming。正式版无故障注入。单耳仍播放时并发扫描限制仍在。
- 01:44:18–01:45:49，WinUSB / `48_2_2`（100 B，80 kbps/耳，1M，NSE=3，1500 µs）90 s，位置未确认。主机每耳 9025 个 SDU，9 个窗口均 0 late、0 underrun，收尾另有 1 次 underrun。板端 0040：9025 = 72 排队丢弃 + 8953 发出，其中 12 未确认；0041：9025 = 96 + 8929，其中 47 未确认。ACK 不等于听感，不能外推为佩戴达标。
- 01:47:12 GUI 恢复 `48_6_2`（155 B，124 kbps/耳，NSE=2）。约 01:51:53–01:52:33 板端每耳 4000 个事件，分别 748/756 次无音频包，已发 3252/3244 个仅 2/33 个未确认。Windows 回环 OUT 间隔峰值约 309 ms。这一段主要问题在供包不连续，不能把队列丢弃和空包简单相加。
- 01:53:27 再跑 100 B / NSE=3，0041 的有效 CIS 接收停在 3056，01:54:12 事件 4556 触发 15 s 超时。01:54:03–09 仍发出 584 个 SDU，无一确认，父 ACL 仍有活动；01:54:13 TERM 得到确认。后续多次建立失败（0x3e）。这次长静默与上一段缺包不同，瓶颈在 CIS 无线收发或同步，未证实具体硬件原因。到此保留实验成果，不继续调参。
- 对照路径：`evidence/2026-12-29/` 下 `h4-bridge.log`（Ubuntu）、`usb-latency.log` / `usb-latency-b.log`（Windows 回环）、`core-le-extract.log`（GUI 相关行）。两机时钟约差 0.6 s。`firmware/history/` 里 Windows 原 `build-h4/C3Air.bin` 和 `C3Air-OTA1.bin` 按实际大小区分为 `C3Air-H4-287392.bin` 与 `C3Air-OTA1-288848.bin`。

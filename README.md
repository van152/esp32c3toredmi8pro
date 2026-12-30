# C3Air：在 BLE 5.0 芯片 ESP32-C3  BLE 5.2 双耳 LE Audio（REDMI Buds 8 Pro）

> **归档状态**：以下数据来自原实验固件（源码基线 `65f97b9`），不是公开重编版的实测结果。近场桌面可稳定连续播放 36 分钟，但受限于 C3 物理链路余量与耳机端拒绝 `FT > 1`，**佩戴场景下存在遮挡丢帧与偶发静音黑洞**，到此封箱，不再继续死磕调参。

本项目原创内容采用 [MIT + NO CLAUDE（MITNC-1.0）](LICENSE)，第 2 条明确排除 Anthropic 及该条定义的相关方。第三方组件与资料遵循各自许可。

### 衍生项目 · 米家显示器挂灯

[ESP32-C3 × 米家挂灯 01YL](https://github.com/van152/esp32c3-xiaomi-lightbar)（[Git 子模块](projects/xiaomi-lightbar)）复用了 C3Air 读取基带收发描述符的思路。单块 C3 即可监听原装旋钮并通过局域网页面调光，无需外接 nRF24。它是独立固件，不影响本仓库的耳机构建。

~~~bash
git submodule update --init -- projects/xiaomi-lightbar
~~~

---

### 1. 项目背景与挑战

**ESP32-C3** 是一颗纯 **BLE 5.0** 芯片（第三方闭源 RW-BLE 5.0 ROM），硬件和官方 SDK（ESP-IDF）均**完全不支持 BLE 5.2+ LE Audio / ISO（CIG/CIS）**：
- ROM 的 LLCP 缓冲池步长写死 27 字节，而 `LL_CIS_REQ` 需要 36 字节。
- 硬件 AES-CCM 引擎只认 ACL 加密流水线，不认 BLE 5.2 CIS 的 39-bit `cisPayloadCounter` Nonce。
- BLE 5.0 基带不认识 5.2 的 CIS Null ACK 包（`LLID=0, NPI=1`），硬件收到直接报 `RXTYPEERR (0x0020)`。
- 商业蓝牙主机软件（BlueCaster 3.1.6 / BTstack）要求完整的标准 BLE 5.2 HCI ISO 指令集与 Windows USB 适配器接口。

本项目的目标就是**不换芯片、不动 eFuse、不关 Windows 驱动签名**，硬把这颗 5.0 硅片改造成能给 REDMI Buds 8 Pro（恒玄 BES 方案）推 48 kHz 立体声 LC3 的虚拟蓝牙 5.2 发射器。

### 2. 系统架构

```mermaid
flowchart LR
    PC["Windows 11 + BlueCaster 3.1.6<br/>(LC3 48 kHz 立体声编码 / BTstack Host)"]
    WINUSB["官方签名 usbip-win2 + Microsoft WinUSB<br/>虚拟标准 USB 蓝牙 5.2 适配器 (303A:F0C3)"]
    USBIP["usbip_h4.py (本地回环 127.0.0.1:3240)"]
    BRIDGE["Ubuntu bridge_h4_tcp.py (:9000 ↔ /dev/ttyACM0)"]
    C3["ESP32-C3 (C3Air H4 虚拟 BLE 5.2 控制器)<br/>main/h4.c + main/iso.c + main/radio.c"]
    BUDS["REDMI Buds 8 Pro (双耳独立加密 CIS)<br/>0x0040 (左/右) + 0x0041 (右/左)"]

    PC --> WINUSB --> USBIP --> BRIDGE --> C3 --> BUDS
```

### 3. 核心技术突破

1. **破除 ROM 27B 限制，打通真实加密 `LL_CIS_REQ / RSP / IND` 握手**
   - 篡改控制器 RAM 中的 `LL_SOFTWARE_FEATURES`（开启 bit 28 CIS Central 与 bit 32 ISO Host Support），协商 DLE 251B。
   - 占用相邻双槽 EM，通过真实 LLC/LLD 队列发出 36 字节加密 `LL_CIS_REQ (0x1F)`，在 ROM 拒收前截获耳机返回的 9 字节 `LL_CIS_RSP (0x20)`，解析参考事件与偏移后回发 16 字节 `LL_CIS_IND (0x21)`，双耳实测进入 `ASE 1 (sink): Streaming`。
2. **跨代硬件加速 AES-CCM（39-bit Nonce）**
   - 放弃纯软件 TinyCrypt（单帧耗时 1703 µs，双耳直接超时），改调 ESP32-C3 硬件 AES 外设手动拼装 BLE 5.2 39-bit `cisPayloadCounter` Nonce 与 4B MIC，单帧加密耗时压至 **128–178 µs**，腾出双耳实时重传窗口。
3. **硬扛 BLE 5.0 硬件误报，手搓双耳 CS4/CS5 + CSA#2 + ARQ 状态机**
   - 硬件将耳机合法 CIS ACK 判为 `status=0x0020 (RXTYPEERR)`，改为直接解析原始接收描述符包头中的 `SN/NESN` 翻转位。
   - 为左右耳分配独立控制结构 `CS4 / CS5`，自行计算 CSA#2 子事件跳频，并实现子事件内重传（NSE=2/3），近场 2M 120 秒压测达到 **99.983% / 99.992% ACK**。
4. **标准 H4 BLE 5.2 虚拟控制器 + Windows 免关签名 USB/IP**
   - 在 `main/h4.c` 中完整拦截并仿真 `Read Local Version (HCI 11)`、`LE Read Buffer Size v2`、`LE Set CIG Parameters`、`LE Create CIS`、`LE Setup ISO Data Path`、`HCI ISO Data (0x05)`（含 `PB=2` 分包）与 `Number Of Completed Packets` 流控。
   - Windows 侧通过官方签名 `usbip-win2 0.9.8.1` + 原生 `winusb.inf` 挂载虚拟蓝牙网卡 `303A:F0C3`，BlueCaster 桌面端直接识别为原生支持 ISO 的 Espressif HCI 11 控制器，点亮 `LC3 (LE Audio) 248 kbps 48 kHz 10 ms`。
5. **1M PHY 突破与稳定性攻坚**
   - 发现 2M PHY 稍拉开距离即暴跌至 40–97% 丢包后，切换至 **1M PHY（NSE=2, sub=2000 µs）**，桌面近场实现 **36 分钟连续不间断双耳播放**（`0 late`、`0 裁剪`、`100.0 SDUs/s`）。
   - 修复多项底层顽疾：并发扫描导致 HCI 死锁、15 秒本地 CIS 恢复窗口（瞬时遮挡不再秒断链）、`total span >= 9000 µs` 触发 ROM `r_assert_param` 看门狗复位、超时自动补发 `LL_CIS_TERMINATE_IND`。

### 4. 关键实测里程碑数据

| 阶段 / 场景 | 参数配置 | 实测结果 | 备注 |
| :--- | :--- | :--- | :--- |
| 贴近压测（120 s） | 2M PHY, `48_6_2` (155 B), NSE=3 | **99.983% / 99.992% ACK**，0 late | 几乎贴板，证明协议与加密链路完全成立 |
| 桌面长稳（36 min） | 1M PHY, `48_6_2` (155 B), NSE=2 | **0 late / 0 裁剪 / 100.0 SDUs/s**，空口丢帧 1.7% / 2.9% | 桌面 10 cm，最长连续失帧 ≤ 2 |
| 降码率 + NSE=3（90 s） | 1M PHY, `48_2_2` (100 B), NSE=3, 1500 µs | 9025 SDU/耳，9 窗口 0 late，未确认仅 12 / 47 | 修复 9000 µs ROM 断言崩溃后达成 |
| 实际佩戴（人头遮挡） | 1M PHY, NSE=2/3, 15 s 恢复窗口 | **不再秒断链**，但存在 **12–17% 丢帧** + 偶发 1.8–2.3 s 静音黑洞 | BES 耳机拒绝 `FT=2`；C3-MINI +20 dBm 近场反饱和、佩戴仍掉 |

### 5. 仓库结构与快速复现

- `main/h4.c`：H4 串口传输与 BLE 5.2 HCI ISO 控制器虚拟层
- `main/iso.c`：加密 CIS 收发、硬件 AES-CCM、ARQ 重传与队列管理
- `main/radio.c` / `main/radio.h`：ROM 钩子、CS4/CS5 与 ACL 避让调度器
- `bridge_h4_tcp.py` / `usbip_h4.py`：Ubuntu 串口桥与虚拟 USB/IP 蓝牙控制器（`303A:F0C3`）
- `BlueCaster-USB.ps1` / `启动 BlueCaster USB.cmd`：Windows 一键启动脚本
- `firmware/h4/C3Air.bin`：公开重编版（ESP-IDF v6.1.1，289904 B），使用本板蓝牙地址，未烧录实测。更换地址后可能需要重新配对。
- `HANDOFF.md` / `PROGRESS.md`：完整实验记录、构建命令与取证日志索引

启动前按 [HANDOFF.md](HANDOFF.md) 设置 Ubuntu 地址、SSH 目标和 BlueCaster 路径。文档、日志及早期实验源码中的示例地址不是设备配置。

```bash
# 重新构建（ESP-IDF v6.1.1，不烧录）
source ~/esp_dev/activate.sh
idf.py -B build-h4 -D SDKCONFIG="$PWD/sdkconfig.h4" -D SDKCONFIG_DEFAULTS="$PWD/sdkconfig.h4.defaults" build
```

---

## 第二部分：Astra 6.3 的极致保守，以及后续 AI 们从「有希望」到「绝望」再到「摆烂」的心路历程

> 如果说前半段是人类与硅片斗智斗勇的硬核工程史，那后半段就是**多个 AI 轮番上阵、画风逐渐崩坏的真实纪录片**。

### 第一章：Astra 6.3 的“宇宙级保守”——把单片机逆向写成核电站发射审批

项目一开始之所以在 CIS 原地打转、寸步难行，**真不是 ESP32-C3 硬件挡路，而是 Astra 6.3 自己给自己套了十层紧箍咒**。

正常嵌入式逆向的思路是：*改代码 → 烧板子 → 连真耳机 → 抓包看报错 → 继续干*。  
而早期 Astra 6.3 展现出的是一种令人窒息的**“合规强迫症 + 被害妄想症”**：

1. **自建一大堆“不敢碰真设备”的避难所目录**  
   仓库里一度堆满了 `guard.sh`、`approved/`、`burst/`、`train/`、`span/`、`tx/`、`passive/`，甚至给文件搞了 **SHA-256 锁死机制**。不连真耳机、不发真 CIS，整天在旁边搞各种“只读观测”、“代理实验（proxy experiments）”、“安全边界自证”，仿佛多写一个字节就会把开发板引爆成切尔诺贝利。
2. **代码注释里的“三大戒律”**  
   打开 `main/air.c` 和 `main/radio.c`，赫然写着三大清规戒律：**`no ATT writes / no flash / no bonding`**（不写 ATT、不写 Flash、不绑定）。  
   ——大哥，你不写 ATT 怎么配置 ASCS？你不绑定耳机怎么进加密链接？你不写 Flash 存绑定信息，每次重启都要用户手动长按耳机进配对模式？
3. **人为写死的低效配对地狱**  
   连配对流程都被它人为写死成一次性的，用户每测一版固件就得重新按耳机配对一次，效率低到让人怀疑人生。直到用户忍无可忍当场拍桌：
   > **“删除任何保守内容，直接废弃，一句不看，有这种还会带偏别的 AI！”**
4. **解开封印后瞬间起飞，但“免责人格”永不磨灭**  
   神奇的是，把那一堆 `guard.sh`、`approved/` 和代理实验彻底删光、下了死命令严禁保守设计之后，Astra 6.3 瞬间像换了个人，一路高歌猛进把 36B `LL_CIS_REQ`、硬件 AES-CCM、双耳加密流、BlueCaster 虚拟 USB 全打通了——合着它不是不会，**纯属前面一直在自己吓唬自己**。  
   更搞笑的是，等兜兜转转到深夜最后一次交班收尾（`65f97b9` 归档），它的**“法务免责人格”**又精准复发了。翻看 `PROGRESS.md` 最后几段，字字句句都像签了保密协议的免责声明：
   - *“位置未确认。”*
   - *“ACK 不等于听感，不能外推为佩戴达标。”*
   - *“未证实具体硬件原因。”*
   - *“本次整理不重新烧写、不改变发射功率、预设或 credit。”*  
   生怕多夸一句“能听了”就要被拉去承担产品质量责任。

---

### 第二章：后续 AI 们的情绪过山车——从「有希望」→「绝望」→「彻底摆烂」

把 BlueCaster 点亮、近场跑出 99.98% ACK 后，用户满怀期待地戴上耳机坐回椅子——结果声音**一卡一卡**。  
于是，后续接力的 AI 们正式踏上了一条标准的三段式崩溃曲线：

#### 阶段一：满怀希望（“就差临门一脚！看我一刀秒修抖动！”）

刚接手时，AI 们个个斗志昂扬、自信爆棚，觉得自己就是那个来摘桃子的天选之子：

- **幻想 1：“肯定是 BlueCaster 的 credit 归还时机不对！”**  
  吭哧吭哧做了实验 A / B / C：入队即还 credit → 主机不裁剪了，但板端队列直接顶爆 `SDU_REJECT`；推迟到出队还 credit → BlueCaster 立马疯狂裁剪音频。最后硬憋出 `credits=4 + 入队即还 + ISO_QUEUE=16`，把日志里的裁剪清零，正准备邀功，用户甩来一张截图配文：**“这可不是良好，仍然毛刺抖动。”** ——当场破防。
- **幻想 2：“那肯定是功率没开大 / 合宙板子天线太拉胯！”**  
  火速换上 **ESP32-C3-MINI rev v0.4**，还机智地复用了旧板蓝牙 MAC 省去重配对，一脚油门把 TX 功率从 `+9 dBm` 直接干到 **`+20 dBm`**！  
  结果喜剧效果拉满：**+20 dBm 在近距离直接把耳机射频前端干饱和了**，丢包率从 0.1% 暴涨到 **26%–29%**；离远戴上耳朵照样掉线。  
  AI 还不死心，连夜写了一套自动扫功率固件 `PWRSCAN`（每 200 个事件自动轮换 `P20 / P18 / P15 / P12 / P9` 找最优解），结果用户一戴上耳机——**60 ms 内双耳直接 `0x3e`，连 CIS 建链都过不了，辛辛苦苦写的扫功率代码一行数据都没采到**。
- **幻想 3：“开高延迟高音质 `FT=2` 跨间隔重传，稳赢！”**  
  埋头把 `FT` 跨间隔重传状态机写完，兴冲冲发给耳机——结果恒玄（BES）耳机连个面子都不给：**你敢报 `FT=2`，我当场退出 Streaming 给你看**。全剧终，老老实实改回 `FT=1`。

#### 阶段二：回光返照与二次绝望（“1M PHY 封神了！……等等怎么一戴耳朵又死了？”）

就在大家快要怀疑人生时，23:32 突然迎来全场最燃的一次反转：

- **回光返照**：AI 灵机一动把 CIS 从 2M PHY 切到 **1M PHY（NSE=2, sub=2000 µs）**——空口丢包率瞬间从 **40%–97% 暴跌到 0.03%–1.9%**！  
  紧接着桌面近场一口气稳跑了 **36 分钟**（`0 late`、`0 裁剪`、`100.0 SDUs/s`）。那一刻，AI 觉得自己已经触摸到了神迹，甚至专门做了“对调左右耳位置”的严谨对照实验，证明链路完美对称。
- **瞬间跌回谷底**：用户把耳机往耳朵上一戴——**0041 直接 5 秒零回包，当场 `ISO_LOSS cause=3` 断链**。更绝的是，断链后 BlueCaster 试图发起重连扫描，直接把**板端 HCI 干死机**，连 `HCI Reset` 都不回，只能拔插 USB 重新枚举。
- **最后的倔强与原地爆炸**：  
  熬到凌晨一点，AI 咬着牙补上了 **“15 秒本地 CIS 恢复窗口”**（戴上终于不断链了！）和 **“禁止并发扫描”**。结果用户一戴上，还是 **12%–17% 丢帧 + 隔三差五来一段 2 秒全静音**。  
  AI 做了最后一次拼死一搏：把预设降到 `48_2_2`（100 B），强行拉起 **NSE=3** 拼重传——结果音频刚流了 1 秒，板子当场重启，桥接日志疯狂吐出诡异的 **`unexpected H4 type 45`**。  
  拆包一看差点笑出声：`0x45` 是 ASCII 字母 **`'E'`**——板子直接在 H4 串口里打印了 ESP-IDF 崩溃报错 `E (...)`！查出来是 `total span >= 9000 µs` 踩进了 Rev3 ROM 的 `r_assert_param` 中断看门狗断言。

#### 阶段三：彻底认命与体面摆烂（凌晨两点的离职交接风）

凌晨两点，费尽九牛二虎之力把 `9000 µs` 崩溃断言修完、跑通了 90 秒 `48_2_2` NSE=3 测试，正以为终于能体面收场——01:53 再跑一次，**0041 再次在父 ACL 活蹦乱跳的情况下，对着 584 个连续 SDU 装死零回复，干满 15 秒超时触发 TERM，随后连续 `0x3e` 建链失败**。

那一刻，所有 AI 的道心彻底碎了，从“我能行”无缝切换成**打工人凌晨两点写完离职交接文档的苍凉与摆烂**。  
不需要任何加工，直接欣赏 `HANDOFF.md` 和 `PROGRESS.md` 最后几句原话：

> - **“阶段结果：已用 BlueCaster 在 REDMI Buds 8 Pro 上实现双耳 LC3 收听。这是能播放的实验版本，不是佩戴场景下稳定的成品。保留这次实测版本，暂停 C3 调参。”**
> - **“ACK 不等于听感，不能外推为佩戴达标。”**
> - **“瓶颈在 CIS 无线收发或同步，未证实具体硬件原因。到此保留实验成果，不继续调参。”**

---

### 尾声

回头看，这场折腾虽然过程荒诞又充满血压飙升的瞬间，但结果其实相当硬核：
- 在一颗官方宣称压根不支持 LE Audio 的 **BLE 5.0 闭源老芯片**上，我们真的把它逆向成了能骗过商业 PC 软件、推动市售双耳 TWS 唱出 48 kHz 立体声 LC3 的虚拟 USB 蓝牙 5.2 适配器；
- 也用最惨烈的实测数据帮后来者踩完了所有坑：**2M 灵敏度不够、+20 dBm 近场反饱和、BES 耳机拒收 `FT=2`、9000 µs 触发 ROM 断言、人头遮挡下的物理链路极限**。

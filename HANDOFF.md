# HANDOFF — 交给 astra 继续修复（2026-12-29 01:30）

## 现状
- Ubuntu repo HEAD `ad91f9b`；板内固件 289376 B（含 NSE=3 放宽：SDU≤104 时 nse=3/span=1500）。
- GUI 正常流 OK：`48_6_2`（155 B, 124 kbps/耳）→ NSE=2；桌面 10 cm 0.1–2% 丢帧，0 late，0 裁剪；连续 36 min 稳定过。
- **戴上耳机：不再断链**（`d5eac11` 15 s 恢复窗口生效），但丢帧 12–17%，还有 1.8–2.3 s 全静默段 → 卡。

## 要解决（按优先级）
1. **崩溃：CIS 子事件总占用 ≥9000 µs 就崩**（bridge 见 `unexpected H4 type 45` = ESP 报错打印 E 开头，板子重启）
   - 崩：NSE=2 sub=2300（total 9200）；NSE=3 sub=1500（total 9000）
   - 正常：NSE=2 sub=2000（8000）；旧 2M NSE=3 sub=1325（7950）
   - 先改 `bridge_h4_tcp.py`：遇到未知 H4 type 时把后续原始字节/文本 dump 出来（抓 panic），再修根因。
2. **NSE=3 降戴耳丢帧**：修好崩溃后用 CLI 验证 `48_2_2`（100 B / 80 kbps/耳 → NSE=3 sub=1500）：
   `bluecaster-core.exe --cli --le-audio -d 02:00:00:00:00:01 --le-device 02:00:00:00:00:02 --le-preset 48_2_2 --duration 90`
   （PowerShell 传参，`-u` 的 instance 含 `&` 别走 cmd）。预期残丢 12–17% → ~1–2%。
3. **本地 CIS 超时断链没通知耳机**：`iso_service` 超时 → `hci_lost(i,3|8)` → `stop()`，没发 `LL_CIS_TERMINATE_IND`（`radio.c` 的 TERM 机制只挂在 0x0406 路径）；断链后耳机 ASE 卡 Streaming（BlueCaster 刷 `ASE 1 still Streaming in Disable`、重连 `no answer in Config Codec`）。超时/断链时也尝试经 ACL 发 TERM，让耳机清 ASE。
4. **attempt0 就有 10–15% 失败**（桌面上 −30 dBm 不该有）：sub=2000 vs duration=1672 只余 328 µs，查子事件窗口/时序余量、retry 对齐。
5. `4389a7f`（CIS 期间拒绝 0x2042/0x200c 扫描 enable）可能挡住断链后 BlueCaster 的重新扫描，需验证或换更精准的修法。

## 环境
- 源码/构建：`ssh c3air-host`，`~/esp_dev/project/a`。构建：`source ~/esp_dev/activate.sh; idf.py -B build-h4 -D SDKCONFIG=$PWD/sdkconfig.h4 -D SDKCONFIG_DEFAULTS=$PWD/sdkconfig.h4.defaults build`。
- 烧录：停栈后 `esptool --chip esp32c3 -p /dev/ttyACM0 --after no-reset write-flash 0x10000 build-h4/C3Air.bin` → `--after hard-reset verify-flash ...`。
- 起/停栈、日志：见 `PROGRESS.md` 末尾 01:05 / 01:25 两节（Windows `BlueCaster-USB.ps1 -Detach` 启动；core.log 在 `%APPDATA%\BlueCaster\logs\<date>\`；board 日志 `evidence/h4-bridge.log`）。
- 回滚点：`dd6e4e1`（289328）之前稳定版；别动的失败项：FT=2、P20 长设、ISO_CREDITS=2、混合还 credit、sub2300+duration+250。

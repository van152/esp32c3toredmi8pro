# C3Air · ESP32-C3 双耳 LE Audio 归档（2026-12-29）

**阶段结果：已用 BlueCaster 在 REDMI Buds 8 Pro 上实现双耳 LC3 收听。** 这是能播放的实验版本，不是佩戴场景下稳定的成品。原始实测镜像仅在本地保留，公开版本不包含原板地址。历史记录中“当前在板”仅指各次实验当时的状态。

## 从这里接手

- 当前源码基线：Ubuntu `65f97b9`。`main/h4.c` 处理 HCI，`main/iso.c` 处理 ISO 收发与重传，`main/radio.c` 负责控制器调度。`main/air.c` 是早期实验，不在当前 H4 构建目标内。
- 公开应用：[firmware/h4/C3Air.bin](firmware/h4/C3Air.bin)，**289904 B**，ESP-IDF v6.1.1 重编，使用本板蓝牙地址，未上板实测。历史实验使用 290048 B 的原件，环境为 ESP32-C3-MINI rev 0.4、4 MB、[board-ota.csv](board-ota.csv) 的 app0（`0x10000`）。更换地址后可能需要重新配对。带设备标识的旧应用和含本机路径的 ELF 不随仓库分发。不要把旧的 OTA1、RAM 镜像或本板镜像用于其他发射器。
- 归档校验：在仓库根目录运行 `(cd firmware && sha256sum -c SHA256SUMS)`。历史对照与回退候选放在 [firmware/history/](firmware/history/)，不是批量烧录清单。`old-layout/` 仅存旧板布局与选择信息。
- Windows 启动：在 Windows 检出本仓库，双击 `启动 BlueCaster USB.cmd` 或运行 `pwsh -NoProfile -File .\BlueCaster-USB.ps1`。需先设置下方环境变量，并安装 Python、签名 USB/IP 客户端及 BlueCaster 3.1.6。停挂用 `-Detach`。`启动BlueCaster-C3单耳.cmd` / `启动BlueCaster-C3双耳.cmd` 为旧的 H4 TCP 直连入口（`16_2_1`），不要与 USB/IP 同时占用串口。
- Ubuntu 服务：`bridge_h4_tcp.py` 独占 `/dev/ttyACM0`，H4 TCP 端口 9000；`usbip_h4.py` 提供 USB/IP，默认由 Windows 本机回环 3240 转发。仅在可信直连网络中使用。依赖的 ESP-IDF、BlueCaster 及运行时配对资料不属于源码。

## 启动配置

在 Windows 本机设置环境变量，重开终端或启动器后生效。不要将个人配置提交到仓库。

| 变量 | 含义 |
| --- | --- |
| `C3AIR_HOST` | Ubuntu 直连网卡的 IPv4 地址，必填 |
| `C3AIR_SSH` | 可选的 SSH 别名或 `user@host`；默认使用上述地址，需支持免交互登录 |
| `C3AIR_DIR` | Ubuntu 项目绝对路径；留空时为 `$HOME/esp_dev/project/a` |
| `C3AIR_GUI` | `bluecaster.exe` 的完整路径，也可用 `-Gui` 指定 |
| `C3AIR_CORE` | 旧 H4 入口使用的 `bluecaster-core.exe` 路径，也可用 `-Core` 指定 |
| `C3AIR_LEFT` / `C3AIR_RIGHT` | 旧 H4 入口所需的左、右耳地址，格式 `XX:XX:XX:XX:XX:XX`；扫描模式不需要 |

启动器从直连 SSH 会话取得两端地址。手动启动 Ubuntu 服务时，用 `--allow` 指定 Windows 客户端 IPv4，USB/IP 另用 `--listen` 指定 Ubuntu 地址；未指定客户端时只接受本机连接。旧实验文件 `main/air.c` 中的两耳地址仅作示例。

## 重新构建（不烧录）

```bash
cd "${C3AIR_DIR:-$HOME/esp_dev/project/a}"
source ~/esp_dev/activate.sh
idf.py -B build-h4 -D SDKCONFIG="$PWD/sdkconfig.h4" -D SDKCONFIG_DEFAULTS="$PWD/sdkconfig.h4.defaults" build
```

使用 ESP-IDF v6.1.1。构建生成物在 `build-h4/`，不会更新 `firmware/h4/` 中的公开文件。`build-h4-diag/` 最后一次用于故障注入，勿当作正式固件。

## 证据和历史

- [PROGRESS.md](PROGRESS.md) 末节给出最后一轮测试和故障时间线。[evidence/2026-12-29/](evidence/2026-12-29/) 保存 Ubuntu 桥日志、Windows 回环日志、BlueCaster 的 C3 状态/健康摘录、诊断配置和 `da16cb7 → 65f97b9` 源码补丁（已包含，勿重复应用）。`diag.config` 是诊断输入，`sdkconfig.diag` 是 IDF 展开后的配置。
- [evidence/windows/](evidence/windows/) 保存旧 Windows 工程独有的 USB 安装、绑定及扫描记录。原来的 `evidence/h4-bridge.log`、`evidence/usbip-h4.log` 和 `evidence/local-usb.log` 仍供运行时追加，不再作为实时文件提交。快照中的地址和设备标识已替换为示例值；新采集的日志仍需单独脱敏。
- Ubuntu 为主线；Windows 工程的 8 次提交以 `3ba63f0` 为末端并入历史。用 `git log 3ba63f0 --oneline` 查看，或 `git archive -o windows-3ba63f0.zip 3ba63f0` 取回脱敏版本（已移除固定路径快捷方式，保留厂商 USBip 安装包）。旧源码没有覆盖现行固件，原 Windows 工作目录未删除。

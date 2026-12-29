#!/usr/bin/env python3
"""Single-client H4 transport. No ACL, ISO payloads or key material in logs."""
import argparse
import collections
import logging
import os
import re
import select
import socket
import struct
import time
import serial

RESET = bytes.fromhex("01030c00")
HEADER = {1: 4, 2: 5, 4: 3, 5: 5}


def frames(buf, types):
    while buf:
        kind = buf[0]
        if kind not in types:
            raise ValueError(f"unexpected H4 type {kind:02x}")
        h = HEADER[kind]
        if len(buf) < h:
            break
        n = buf[h-1] if kind in (1, 4) else int.from_bytes(buf[3:5], "little")
        if kind == 5:
            n &= 0x3fff
        if (kind == 2 and n > 255) or (kind == 5 and n > 251):
            raise ValueError("H4 data packet over transport limit")
        if len(buf) < h+n:
            break
        packet = bytes(buf[:h+n])
        del buf[:h+n]
        yield packet


def capture_fault(port, buf):
    # Only the controller->host stream can contain ROM diagnostics. Stop at
    # the first binary byte; never dump HCI frames, general registers or stack data.
    raw = bytearray(buf[:4096])
    end = time.monotonic() + 0.6
    try:
        while len(raw) < 4096:
            left = end - time.monotonic()
            if left <= 0 or not select.select([port], [], [], left)[0]:
                break
            chunk = port.read(min(4096-len(raw), max(1, port.in_waiting)))
            if not chunk:
                break
            raw.extend(chunk)
    except (OSError, serial.SerialException):
        pass  # USB may already have re-enumerated.
    lines = re.split(rb'[^\x09\x0a\x0d\x20-\x7e]', raw, maxsplit=1)[0].splitlines()
    for line in lines:
        if line.startswith((b'MEPC', b'MCAUSE')):
            for label, value in re.findall(rb'\b(MEPC|RA|MCAUSE)\s*:\s*(0x[0-9a-fA-F]{8})\b', line):
                logging.warning("board fault %s=%s", label.decode(), value.decode())
        if re.match(rb'(ESP-ROM:|Build:|rst:|Saved PC:|Guru Meditation Error|'
                    rb'assert failed:|ASSERT_(?:ERR|PARAM|WARN)|abort\(\)|[EW] \(\d+\) (?:task_wdt|BT|BLE)|'
                    rb'Rebooting|Brownout|Backtrace:|ELF file SHA256:)', line):
            safe = line[:240]
            logging.warning("board fault text=%r hex=%s", safe, safe.hex())
    logging.warning("board fault type=%02x captured=%d", raw[0], len(raw))


def sync(port):
    # ROM boot messages are possible before the application takes over USB.
    port.reset_input_buffer()
    for _ in range(3):
        port.write(RESET)
        deadline = time.monotonic() + 1.4
        buf = bytearray()
        while time.monotonic() < deadline:
            if select.select([port], [], [], 0.1)[0]:
                buf.extend(port.read(max(1, port.in_waiting)))
                for i in range(len(buf)-6):
                    if buf[i:i+3] == b"\x04\x0e\x04" and buf[i+4:i+7] == b"\x03\x0c\x00":
                        return
                del buf[:-512]
    raise TimeoutError("controller did not complete HCI Reset")


def describe(packet, stats):
    k = packet[0]
    stats[k] += 1
    if k == 1:
        op = int.from_bytes(packet[1:3], "little")
        detail = ""
        if op in (0x2062, 0x2063, 0x2064, 0x2065, 0x206f, 0x2074):
            detail = packet[4:].hex()
        elif op in (0x200b, 0x200c, 0x2041, 0x2042):
            detail = packet[4:].hex()
        elif op == 0x2043 and len(packet) >= 22:
            detail = "interval=" + str(int.from_bytes(packet[18:20], "little")) + ".." + str(int.from_bytes(packet[20:22], "little"))
        elif op == 0x206e:
            detail = packet[4:8].hex()
        logging.info("CMD %04x n=%d %s", op, len(packet)-4, detail)
    if k == 5 and (stats[k] == 1 or stats[k] % 500 == 0):
        hf = int.from_bytes(packet[1:3], "little")
        at = 11 if hf & 0x4000 else 7
        pb = (hf >> 12) & 3
        sdu = (int.from_bytes(packet[at:at+2], "little") & 4095
               if pb in (0, 2) and len(packet) >= at+2 else None)
        logging.info("ISO packets=%d handle=%04x HCI_len=%d pb=%d sdu_len=%s",
                     stats[k], hf & 4095, len(packet)-5, pb, sdu)
    if k != 4:
        return
    ev = packet[1]
    if ev == 14 and len(packet) >= 7:
        op = int.from_bytes(packet[4:6], "little")
        payload = packet[7:].hex() if op in (0x1001, 0x1002, 0x2003, 0x2002, 0x2060, 0x2062, 0x2063) else ""
        logging.info("CC %04x status=%02x %s", op, packet[6], payload)
    elif ev == 15 and len(packet) >= 7:
        logging.info("CS %04x status=%02x", int.from_bytes(packet[5:7],"little"), packet[3])
    elif ev == 62 and len(packet) >= 5:
        sub = packet[3]
        if sub in (2, 13):
            stats["reports"] += packet[4]
        else:
            logging.info("LE %02x first=%02x%s", sub, packet[4],
                         (" cis=%04x" % int.from_bytes(packet[5:7], "little")) if sub == 25 else "")
    elif ev == 19:
        stats["completed"] += 1
    elif ev == 5 and len(packet) >= 7:
        logging.info("disconnect %04x reason=%02x", int.from_bytes(packet[4:6],"little"), packet[6])


def telemetry(packet):
    if len(packet) != 25 or packet[:7] != b'\x04\xff\x16C3IS':
        return False
    tag, handle, *values = struct.unpack_from('<BB4I', packet, 7)
    fields = {
        1: 'REQ acl ref offset_us anchor_hs',
        2: 'RSP min_us max_us ref now',
        3: 'IND_CFM acl ref offset_us iso_rc',
        4: 'RX anchor_hs fine_hus last_rx status_hdr',
        5: 'FLOW sdu null ack last_rx',
        6: 'TIME late skipped max_ccm_us tx_irq',
        7: 'SDU_REJECT pb bytes expected count',
        8: 'LL_FAIL phase ack received submit_rc',
        9: 'ISO_LOSS cause event last_rx status_hdr',
        10: 'SEQ event status_hdr link_state tx_desc',
        11: 'RECEPTION valid data_rx status_hdr state',
        12: 'ACL age_hs apto_10ms ping_tx pong_rx',
        13: 'PARENT acl evt valid_evt ll_rx_opcode',
        14: 'ARQ first_ack retry1_ack retry2_ack failed',
        15: 'TRY retry1 retry2 expired min_lead_us',
        16: 'PHASE0 sent first_miss failed longest_run',
        17: 'PHASE1 sent first_miss failed longest_run',
        18: 'PHASE2 sent first_miss failed longest_run',
        19: 'INPUT accepted seq_gap duplicate no_sdu',
        20: 'PLAN nse sub_us channels acl_phase_us',
        21: 'QUEUE returned peak age_max_us pending',
        22: 'FAILRX with_rx no_rx valid_rx data_rx',
        23: 'TXPOWER before after conn0 x',
        24: 'RTX resend_ev recovered dropped failed',
        25: 'QUEUE_DROP dropped failed sent acks',
        26: 'GUARD first retry1 retry2 posted_first',
        27: 'TERM acl reason ack_opcode submit_rc',
        28: 'ATT0 no_rsp bad_rsp nack min_lead_us',
        29: 'FST status1 status2 other posted_first',
    }.get(tag, 'OTHER a b c d').split()
    logging.info('CIS %04x %s %s', handle, fields[0],
                 ' '.join(f'{k}={v}' for k, v in zip(fields[1:], values)))
    return True


def serve(conn, port):
    conn.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
    conn.settimeout(2)
    x, y = bytearray(), bytearray()
    stats = collections.Counter()
    sync(port)
    try:
        while True:
            ready, _, _ = select.select([conn, port], [], [], 1)
            if conn in ready:
                data = conn.recv(8192)
                if not data:
                    logging.info("client sent EOF")
                    return
                x.extend(data)
                for packet in frames(x, (1, 2, 5)):
                    describe(packet, stats)
                    start = time.monotonic_ns()
                    if port.write(packet) != len(packet):
                        raise OSError("short USB write")
                    if packet[0] == 5:
                        elapsed = (time.monotonic_ns()-start)//1000
                        stats["serial_us"] = max(stats["serial_us"], elapsed)
                        if stats[5] % 400 == 0:
                            logging.info("SERIAL max_write_us=%d", stats["serial_us"])
                            stats["serial_us"] = 0
            if port in ready:
                y.extend(port.read(max(1, port.in_waiting)))
                try:
                    for packet in frames(y, (2, 4, 5)):
                        if telemetry(packet):
                            continue
                        describe(packet, stats)
                        conn.sendall(packet)
                except ValueError:
                    if y and y[0] not in (2, 4, 5):
                        capture_fault(port, y)
                    raise
    finally:
        logging.info("session stats %s", dict(stats))
        try:
            sync(port)
        except (OSError, serial.SerialException) as exc:
            logging.warning("post-session reset failed: %s", exc)
            port.close()


def open_board(args):
    if args.ram:
        import esptool
        from esptool.targets.esp32c3 import ESP32C3ROM
        chip = ESP32C3ROM(args.port, 115200)
        chip.connect()
        esptool.load_ram(chip, args.ram)
        port = chip._port
    else:
        port = serial.Serial(baudrate=115200)
        port.dtr = port.rts = False
        port.port = args.port
        port.open()
    # select() supplies readiness; never wait for another serial byte.
    port.timeout = 0
    port.write_timeout = 1
    port.exclusive = True
    try:
        time.sleep(0.8)
        sync(port)
        return port
    except Exception:
        port.close()
        raise


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--port", default="/dev/ttyACM0")
    p.add_argument("--listen", default="0.0.0.0")
    p.add_argument("--tcp", type=int, default=9000)
    p.add_argument("--allow", default=os.environ.get("C3AIR_CLIENT", "127.0.0.1"))
    p.add_argument("--ram", help="load a RAM image on the same serial handle")
    args = p.parse_args()
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(message)s")
    with socket.socket() as srv:
        srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        srv.bind((args.listen, args.tcp))
        board = open_board(args)
        srv.listen(2)
        logging.info("ready %s:%d USB=%s", args.listen, args.tcp, args.port)
        while True:
            conn, addr = srv.accept()
            with conn:
                if addr[0] not in ("127.0.0.1", args.allow):
                    continue
                logging.info("client %s", addr[0])
                try:
                    if not board.is_open:
                        board = open_board(args)
                    serve(conn, board)
                except (ValueError, OSError, serial.SerialException) as exc:
                    logging.warning("session ended: %s", exc)
                    if not isinstance(exc, (ValueError, ConnectionError)):
                        board.close()


if __name__ == "__main__":
    main()

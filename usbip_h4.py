#!/usr/bin/env python3
"""USB/IP 1.1.1 Bluetooth HCI transport for the C3Air H4 bridge."""
import argparse
import asyncio as aio
import collections
import contextlib
import logging
import os
import socket
import struct
import time

VERSION = 0x0111
BUSID = b"1-3"
# Local development PID, not an assigned product ID. Do not use the real USB/JTAG PID.
VID, PID = 0x303A, 0xF0C3
BT = bytes((0xE0, 1, 1))
DEVICE = struct.pack("<BBH3sBHHHBBBB", 18, 1, 0x0200, BT, 64, VID, PID, 0x0101, 1, 2, 3, 1)
QUALIFIER = struct.pack("<BBH3sBBB", 10, 6, 0x0200, BT, 64, 1, 0)
GUID = "{1C3A4200-C47D-4C22-B222-A9BFF1E99FA1}"
STRINGS = {1: "C3Air", 2: "ESP32-C3 LE Audio HCI", 3: "C3AIR020000000005"}
DEV = struct.pack("!256s32sIIIHHH3sBBB", b"/sys/devices/virtual/c3air/1-3",
                  BUSID, 1, 3, 3, VID, PID, 0x0101, BT, 1, 1, 3)
# MS OS 1.0 compatible ID and extended property for the Windows inbox driver.
COMPAT = struct.pack("<IHHB7xBB8s14x", 40, 0x100, 4, 1, 0, 1, b"WINUSB")
NAME = "DeviceInterfaceGUID\0".encode("utf-16-le")
VALUE = (GUID + "\0").encode("utf-16-le")
PROP = (struct.pack("<IIH", 14+len(NAME)+len(VALUE), 1, len(NAME)) + NAME
        + struct.pack("<I", len(VALUE)) + VALUE)
PROPS = struct.pack("<IHHH", len(PROP)+10, 0x100, 5, 1) + PROP
HEADER = struct.Struct("!IIIII")
SUBMIT = struct.Struct("!Iiiii8s")
ISO = struct.Struct("!IIIi")


def config(other=False):
    def interface(num, alt, count):
        return bytes((9, 4, num, alt, count)) + BT + b"\0"

    def endpoint(addr, kind, mtu, period):
        return struct.pack("<BBBBHB", 7, 5, addr, kind, mtu, period)

    bulk = 64 if other else 512
    period = 1 if other else 4
    desc = (interface(0, 0, 3) + endpoint(0x81, 3, 64, period)
            + endpoint(2, 2, bulk, 0) + endpoint(0x82, 2, bulk, 0)
            + interface(1, 0, 0)
            + interface(1, 1, 2) + endpoint(3, 1, 48, period) + endpoint(0x83, 1, 48, period)
            + interface(2, 0, 0)
            + interface(2, 1, 2) + endpoint(4, 3, bulk, period) + endpoint(0x84, 3, bulk, period)
            # Optional isochronous alternative for HCI ISO-aware clients.
            + interface(2, 2, 2) + endpoint(5, 1, 256, period) + endpoint(0x85, 1, 256, period))
    return struct.pack("<BBHBBBBB", 9, 7 if other else 2, len(desc)+9, 3, 1, 0, 0x80, 50) + desc


def descriptor(kind, index):
    if kind == 3:
        if index == 0:
            return b"\x04\x03\x09\x04"
        if index == 0xee:
            return b"\x12\x03" + "MSFT100".encode("utf-16-le") + b"\x20\x00"
        if index in STRINGS:
            body = STRINGS[index].encode("utf-16-le")
            return bytes((len(body)+2, 3)) + body
    return {1: DEVICE, 2: config(), 6: QUALIFIER, 7: config(True)}.get(kind)


class Adapter:
    def __init__(self, usb, h4):
        self.usb, self.h4 = usb, h4
        self.alt = [0, 0, 0]
        self.configuration = 1
        self.pending = {ep: collections.OrderedDict() for ep in (1, 2, 4)}
        self.data = {ep: collections.deque() for ep in self.pending}
        self.out = {ep: bytearray() for ep in (2, 4, 5)}
        self.iso_in = bytearray()
        self.stats = collections.Counter()
        self.iso_handles = set()
        self.last_out = {}
        self.last_credit = {}
        self.credit_wait = collections.deque()
        self.replenish = {}
        self.peaks = collections.Counter()
        self.sock = usb.get_extra_info("socket")

    def reply(self, seq, status=0, data=b"", length=None, packets=0, frame=0, tail=b""):
        n = len(data) if length is None else length
        self.usb.write(HEADER.pack(3, seq, 0, 0, 0) +
                       struct.pack("!iiiii8x", status, n, frame, packets, 0) + data + tail)

    def deliver(self, ep):
        q, wait = self.data[ep], self.pending[ep]
        while q and wait:
            seq, cap = wait.popitem(last=False)
            data = q.popleft()
            if ep == 1 and data[:1] == b"\x13" and self.credit_wait:
                now = time.monotonic_ns()
                delay = (now-self.credit_wait.popleft())//1000
                for at in range(3, len(data)-3, 4):
                    h = int.from_bytes(data[at:at+2], "little") & 4095
                    if h in self.iso_handles:
                        self.replenish.setdefault(h, now)
                self.peaks["wait"] = max(self.peaks["wait"], delay)
            self.reply(seq, data=data[:cap])
            if len(data) > cap:
                q.appendleft(data[cap:])

    def command(self, data):
        if len(data) < 3 or len(data) != 3+data[2]:
            return -32
        op = int.from_bytes(data[:2], "little")
        if op == 0x0c03:
            for q in self.data.values():
                q.clear()
            for buf in self.out.values():
                buf.clear()
            self.iso_handles.clear()
            self.iso_in.clear()
            self.credit_wait.clear()
            self.replenish.clear()
            self.last_out.clear()
            self.last_credit.clear()
            self.peaks.clear()
        logging.info("CMD %04x len=%d", op, len(data)-3)
        self.h4.write(b"\x01"+data)
        return 0

    def control(self, seq, setup, data, size):
        bm, req, val, index, length = struct.unpack("<BBHHH", setup)
        ret = None
        if bm in (0x20, 0x21) and req == 0 and length == len(data):
            rc = self.command(data)
            self.reply(seq, rc, length=0 if rc else len(data))
            return
        if bm == 0x80 and req == 6:
            ret = descriptor(val >> 8, val & 255)
        elif bm in (0xc0, 0xc1) and req == 0x20:
            ret = {4: COMPAT, 5: PROPS}.get(index)
        elif bm in (0x80, 0x81, 0x82) and req == 0:
            ret = b"\0\0"
        elif bm == 0x80 and req == 8:
            ret = bytes([self.configuration])
        elif bm == 0 and req == 9 and val <= 1:
            self.configuration = val
            self.alt = [0, 0, 0]
            ret = b""
        elif bm == 0x81 and req == 10 and index < 3:
            ret = bytes([self.alt[index]])
        elif bm == 1 and req == 11 and index < 3 and val <= index:
            if index == 2 and val != self.alt[index]:
                self.out[4].clear()
                self.out[5].clear()
                self.iso_in.clear()
                self.data[4].clear()
            self.alt[index] = val
            logging.info("SET_INTERFACE %d alt=%d", index, val)
            ret = b""
        elif (bm, req) in ((0, 5), (2, 1), (0, 1), (0, 3)):
            ret = b""
        logging.debug("EP0 %02x/%02x val=%04x index=%04x len=%d ok=%s",
                      bm, req, val, index, length, ret is not None)
        if ret is None:
            self.reply(seq, -32)
        else:
            self.reply(seq, data=ret[:min(size, length)])

    def send_data(self, ep, payload):
        # USB HCI does not include a UART packet type. BlueCaster can also
        # use bulk OUT for ISO; route allocated CIS handles independently.
        b = self.out[ep]
        b.extend(payload)
        while len(b) >= 4:
            handle, n = struct.unpack_from("<HH", b)
            if ep != 2 and not any(b):
                b.clear()
                break
            iso = ep != 2 or (handle & 4095) in self.iso_handles
            if iso:
                n &= 0x3fff
            if n > 251:
                b.clear()
                return -32
            if len(b) < 4+n:
                break
            self.h4.write((b"\x05" if iso else b"\x02") + b[:4+n])
            self.stats["iso_tx" if iso else "acl_tx"] += 1
            if iso:
                h = handle & 4095
                now = time.monotonic_ns()
                gap = (now-self.last_out.get(h, now))//1000
                self.last_out[h] = now
                refill = (now-self.replenish.pop(h, now))//1000
                self.peaks["refill"] = max(self.peaks["refill"], refill)
                self.peaks["slow"] += refill > 10000
                self.peaks["out"] = max(self.peaks["out"], gap)
                self.peaks["stalls"] += gap > 15000
                if self.stats["iso_tx"] % 400 == 0:
                    logging.info("LAT us out_gap=%d credit_gap=%d in_wait=%d stalls=%d refill=%d slow=%d",
                                 self.peaks["out"], self.peaks["credit"],
                                 self.peaks["wait"], self.peaks["stalls"],
                                 self.peaks["refill"], self.peaks["slow"])
                    self.peaks.clear()
            del b[:4+n]
            if ep != 2 and not any(b):
                b.clear()
        return 0

    def isoc(self, seq, direction, frame, size, desc, data):
        # OUT offsets refer to the full URB. IN carries just actual_length
        # bytes per packet, concatenated ahead of the result descriptors.
        packets = list(ISO.iter_unpack(desc))
        result = bytearray()
        packed = bytearray()
        end = actual = errors = 0
        for off, length, _, _ in packets:
            if off < end or length > 256 or off+length > size:
                raise ValueError("invalid isochronous packet range")
            end = off+length
        for off, length, _, _ in packets:
            if direction:
                n = min(length, len(self.iso_in))
                packed.extend(self.iso_in[:n])
                del self.iso_in[:n]
                status = 0
            else:
                status = self.send_data(5, data[off:off+length])
                n = length if not status else 0
            actual += n
            errors += bool(status)
            result.extend(ISO.pack(off, length, n, status))
        self.usb.write(HEADER.pack(3, seq, 0, 0, 0) +
                       struct.pack("!iiiii8x", 0, actual, frame, len(packets), errors)
                       + packed + result)

    async def controller(self, reader):
        while True:
            k = (await reader.readexactly(1))[0]
            if k not in (2, 4, 5):
                raise ValueError("bad controller packet type")
            hdr = await reader.readexactly(2 if k == 4 else 4)
            n = hdr[1] if k == 4 else int.from_bytes(hdr[2:], "little") & 0x3fff
            data = hdr + await reader.readexactly(n)
            ep = 1 if k == 4 else 4 if k == 5 and self.alt[2] else 2
            if k == 5 and self.alt[2] == 2:
                if len(self.iso_in)+len(data) > 65536:
                    raise BufferError("isochronous IN queue stalled")
                self.iso_in.extend(data)
                continue
            if k == 4:
                if data[0] == 19:
                    now = time.monotonic_ns()
                    self.credit_wait.append(now)
                    for at in range(3, len(data)-3, 4):
                        h = int.from_bytes(data[at:at+2], "little") & 4095
                        if h in self.iso_handles:
                            gap = (now-self.last_credit.get(h, now))//1000
                            self.last_credit[h] = now
                            self.peaks["credit"] = max(self.peaks["credit"], gap)
                if data[0] == 14 and n >= 4:
                    op = int.from_bytes(data[3:5], "little")
                    if op in (0x1001, 0x2003, 0x2060, 0x2062, 0x2063):
                        logging.info("CC %04x %s", op, data[5:].hex())
                    if op in (0x2062, 0x2063) and not data[5] and n >= 6:
                        self.replenish.clear()
                        self.last_out.clear()
                        self.last_credit.clear()
                        self.peaks.clear()
                        self.iso_handles = set(struct.unpack_from("<"+"H"*data[7],data,8))
                    elif op == 0x2065 and not data[5]:
                        self.iso_handles.clear()
                if data[0] == 62 and n >= 2 and data[2] in (2,13):
                    self.stats["reports"] += data[3]
            self.stats["ep%d_in" % ep] += 1
            if len(self.data[ep]) >= 512:
                raise BufferError("USB IN queue stalled")
            self.data[ep].append(data)
            self.deliver(ep)
            await self.usb.drain()

    async def client(self, reader):
        while True:
            packet = await reader.readexactly(48)
            cmd, seq, dev, direction, ep = HEADER.unpack_from(packet)
            if cmd == 2:
                target = struct.unpack_from("!I", packet,20)[0]
                cancelled = any(q.pop(target, None) is not None for q in self.pending.values())
                self.usb.write(HEADER.pack(4,seq,0,0,0)+struct.pack("!i24x",-104 if cancelled else 0))
                await self.usb.drain()
                continue
            if cmd != 1 or direction > 1:
                raise ValueError("bad USB/IP operation")
            flags, size, frame, count, interval, setup = SUBMIT.unpack_from(packet,20)
            if not 0 <= size <= 1048576 or not -1 <= count <= 1024:
                raise ValueError("invalid URB size")
            data = b"" if direction else await reader.readexactly(size)
            desc = await reader.readexactly(max(0,count)*16)
            # Linux QUICKACK is transient. Promptly acknowledge short Windows
            # submissions even when no interrupt IN response is due yet.
            if self.iso_handles and hasattr(socket, "TCP_QUICKACK"):
                self.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_QUICKACK, 1)
            if ep == 0:
                self.control(seq,setup,data,size)
            elif ep == 5 and count > 0 and self.alt[2] == 2:
                self.isoc(seq, direction, frame, size, desc, data)
            elif ep == 3 and count > 0:
                # Interface 1 is legacy SCO, not LE ISO. No SCO link on this LE-only controller.
                tail = b"".join(ISO.pack(off, length, 0, -32) for off,length,_,_ in ISO.iter_unpack(desc))
                self.reply(seq,-32,packets=count,frame=frame,tail=tail)
            elif count > 0:
                self.reply(seq,-32)
            elif direction and ep in self.pending and size:
                if len(self.pending[ep]) >= 512:
                    raise BufferError("too many pending URBs")
                self.pending[ep][seq] = size
                self.deliver(ep)
            elif not direction and ep in (2, 4):
                rc = self.send_data(ep,data)
                self.reply(seq,rc,length=0 if rc else size)
            else:
                self.reply(seq,0 if not size else -32)
            await self.h4.drain()
            await self.usb.drain()


async def close(writer):
    writer.close()
    with contextlib.suppress(OSError):
        await writer.wait_closed()


async def main(args):
    busy = False
    released = aio.Event()
    host = os.environ.get("C3AIR_HOST", "127.0.0.1") if args.local_usb else "127.0.0.1"

    async def accept(reader, writer):
        nonlocal busy
        peer = writer.get_extra_info("peername")[0]
        h4 = adapter = None
        tasks = []
        claimed = False
        try:
            if peer != args.allow:
                return
            writer.get_extra_info("socket").setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            ver, op, status = struct.unpack("!HHI", await aio.wait_for(reader.readexactly(8),5))
            if ver != VERSION or status:
                return
            if op == 0x8005:
                writer.write(struct.pack("!HHII",ver,5,0,1)+DEV+(BT+b"\0")*3)
                await writer.drain()
                return
            if op != 0x8003:
                return
            bus = (await aio.wait_for(reader.readexactly(32),5)).rstrip(b"\0")
            if busy or bus != BUSID:
                writer.write(struct.pack("!HHI",ver,3,2 if busy else 4))
                await writer.drain()
                return
            busy = claimed = True
            source,h4 = await aio.wait_for(aio.open_connection(host,9000),3)
            h4.get_extra_info("socket").setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            # A different client may already hold the exclusive H4 transport.
            h4.write(b"\x01\x03\x0c\x00")
            await h4.drain()
            reset = await aio.wait_for(source.readexactly(7), 4)
            if reset[:3] != b"\x04\x0e\x04" or reset[4:] != b"\x03\x0c\x00":
                raise ValueError("no HCI Reset complete")
            logging.info("H4 reset complete")
            adapter = Adapter(writer,h4)
            writer.write(struct.pack("!HHI",ver,3,0)+DEV)
            await writer.drain()
            logging.info("import %s from %s",BUSID.decode(),peer)
            tasks = [aio.create_task(adapter.client(reader)),aio.create_task(adapter.controller(source))]
            done,_ = await aio.wait(tasks,return_when=aio.FIRST_COMPLETED)
            for task in done:
                task.result()
        except (OSError,aio.IncompleteReadError,ValueError,BufferError,struct.error) as exc:
            logging.info("client exit %s",type(exc).__name__)
        finally:
            for task in tasks:
                task.cancel()
            if tasks:
                await aio.gather(*tasks,return_exceptions=True)
            if h4:
                await close(h4)
            if claimed:
                busy = False
                logging.info("released %s",dict(adapter.stats) if adapter else {})
            await close(writer)
            if args.local_usb and claimed:
                released.set()

    server = await aio.start_server(accept,args.listen,3240)
    logging.info("ready %s:3240 busid=1-3 H4=%s:9000",args.listen,host)
    async with server:
        if args.local_usb:
            await released.wait()
        else:
            await server.serve_forever()


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--listen", default=os.environ.get("C3AIR_HOST", "127.0.0.1"))
    parser.add_argument("--allow", default=os.environ.get("C3AIR_CLIENT", "127.0.0.1"))
    parser.add_argument("--debug",action="store_true")
    parser.add_argument("--local-usb", action="store_true",
                        help="One Windows loopback import, using the dedicated Ubuntu H4 link")
    args = parser.parse_args()
    if args.local_usb:
        args.listen = args.allow = "127.0.0.1"
    logging.basicConfig(level=logging.DEBUG if args.debug else logging.INFO,
                        format="%(asctime)s %(message)s")
    aio.run(main(args))

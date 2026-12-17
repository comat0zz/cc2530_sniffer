#!/usr/bin/env python3
"""
Фильтр/декодер дампа cc2530_sniffer (https://github.com/comat0zz/cc2530_sniffer).

Форматы строк сниффера (авто-определение по числу полей):
    v1: LEN|SEQ|DST|SRC|XX:XX:...
        LEN - сырой байт длины из FIFO (ВКЛЮЧАЕТ 2 байта статуса AUTOCRC),
        хвост blob'а = [RSSI][CRC_OK|LQI].
    v2: LEN|SEQ|DST|SRC|CRCOK|RSSI|XX:XX:...
        LEN - длина MPDU БЕЗ статуса; CRCOK - бит корректности CRC;
        RSSI - сырой байт, dBm = RSSI - 73. Blob = только MPDU.

Использование:
    python3 sniffer_filter.py <порт|файл> <PAN_ID> [PAN_ID2 ...]
    python3 sniffer_filter.py /dev/ttyUSB0 547e
    python3 sniffer_filter.py dump.log 547e

В live-режиме сам ставит канал 20 и (если PAN ровно один) фильтр p<pan>
в прошивке v2. Фильтрует кадры по PAN ID (берётся из заголовка по FCF)
и аннотирует известные адреса стенда.
"""
import sys

# Адреса стенда (big-endian, как в документации Zigbee)
KNOWN_IEEE = {
    "04:01:98:fe:ff:16:a3:98": "SERVER/coordinator IEEE 98:a3:16:ff:fe:98:01:04",
    "ec:e0:f5:fe:ff:2c:01:fc": "CLIENT IEEE fc:01:2c:ff:fe:f5:e0:ec",
}
FRAME_TYPES = {0: "Beacon", 1: "Data", 2: "ACK", 3: "MAC-cmd"}
RSSI_OFFSET = 73  # dBm = raw - 73 (калибровка CC2530)


def be(bs):
    """little-endian bytes -> big-endian hex string"""
    return ":".join(f"{b:02x}" for b in reversed(bs))


def parse_line(line):
    """Разбор строки дампа (v1 или v2). Возвращает dict или None для битых строк."""
    parts = [p.strip() for p in line.strip().split("|")]
    # v2: 7 полей, v1: 5 полей. Хвост всегда - blob из hex-байтов через ':'.
    if len(parts) < 5:
        return None
    v2 = len(parts) == 7

    # blob = последнее поле
    blob = parts[-1]
    try:
        b = [int(x, 16) for x in blob.split(":") if x]
    except ValueError:
        return None  # строка побита UART-ом
    if len(b) < 3:
        return None

    f = {"raw": b, "line": line.strip(), "v2": v2}
    try:
        f["len"] = int(parts[0], 16)   # v1: с статусом, v2: только MPDU
        f["seq"] = int(parts[1], 16)
    except ValueError:
        return None
    if v2:
        try:
            f["crcok"] = parts[4] == "1"
            f["rssi_raw"] = int(parts[5], 16)
        except ValueError:
            return None
    return f


def decode(f):
    """Достаём PAN ID и адреса из сырых байт кадра по FCF."""
    b = f["raw"]
    if len(b) < 5:
        return None
    fcf = b[0] | (b[1] << 8)
    seq = b[2]
    ftype = fcf & 0x07
    sec = bool(fcf & 0x40)
    dst_mode = (fcf >> 10) & 0x03
    src_mode = (fcf >> 14) & 0x03
    pan_comp = (fcf >> 6) & 0x01
    pan_id = None
    o = 3
    if dst_mode:
        if o + 2 > len(b):
            return None
        pan_id = b[o] | (b[o + 1] << 8)  # PAN ID получателя, LE
        o += 2
        o += 2 if dst_mode == 2 else 8   # short / extended addr
    if src_mode and not (dst_mode and pan_comp):
        o += 2  # PAN ID отправителя (несжатый)
    # security header (frame counter 4..8 байт) у security-кадров
    if sec and ftype != 2:
        FLC = b[o]
        o += 4 + (FLC & 0x07)
    return {"fcf": fcf, "type": ftype, "sec": sec, "seq": seq,
            "pan": pan_id, "payload_off": o}


def annotate(f):
    """Дополнительные подписи: известные IEEE в теле кадра."""
    notes = []
    raw = ":".join(f"{x:02x}" for x in f["raw"])
    for ieee, name in KNOWN_IEEE.items():
        if ieee.replace(":", "") in raw.replace(":", ""):
            notes.append(name)
    return "; ".join(notes)


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(1)
    src = sys.argv[1]
    pans = {int(p, 16) for p in sys.argv[2:]}

    fh = open(src, "r", errors="replace") if not src.startswith("/dev") else None
    if fh is None:
        import serial  # pip install pyserial — для live-режима
        fh = serial.Serial(src, 115200, timeout=1)
        fh.write(b"c20\r\n")
        # v2: ставим фильтр PAN в прошивке, если задан ровно один PAN
        if len(pans) == 1:
            fh.write(("p%04x\r\n" % next(iter(pans))).encode())

    total = kept = 0
    for line in fh:
        if "|" not in line:
            continue
        f = parse_line(line)
        if f is None:
            continue
        total += 1
        d = decode(f)
        if d is None or d["pan"] is None or d["pan"] not in pans:
            continue
        kept += 1
        t = FRAME_TYPES.get(d["type"], f"type{d['type']}")
        sec = " [SEC]" if d["sec"] else ""

        extra = ""
        if f["v2"]:
            crc = "OK " if f["crcok"] else "BAD"
            dbm = f["rssi_raw"] - RSSI_OFFSET
            extra = f" | CRC {crc} | RSSI {dbm:+d} dBm"

        len_lbl = f"len 0x{f['len']:02x}" + (" (MPDU)" if f["v2"] else "")
        print(f"PAN 0x{d['pan']:04x} | {t}{sec} | seq 0x{d['seq']:02x} | "
              f"{len_lbl}{extra} | {annotate(f) or '-'}")
        print(f"    {line.strip()}")
    print(f"\n-- показано {kept} из {total} кадров (PAN: "
          + ", ".join(f"0x{p:04x}" for p in pans) + ")", file=sys.stderr)


if __name__ == "__main__":
    main()

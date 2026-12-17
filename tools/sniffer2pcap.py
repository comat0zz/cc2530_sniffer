#!/usr/bin/env python3
"""
Конвертер raw-дампа сниффера CC2530 (прошивка v2, команда r) в pcap
DLT 283 (LINKTYPE_IEEE802_15_4_TAP, TLV-метаданные) для Wireshark.

Формат raw-строки сниффера (команда r):
    [len][MPDU][RSSI][CRC_OK|LQI] одним hex-блоком (верхний регистр),
    где len = длина MPDU + 2 (статусные байты AUTOCRC).
Всё, что не является чистым hex-блоком (служебные ответы CH SET/PAN SET/
RAW ON/FLD ON/i), пропускается.

Использование:
    # live: канал и режим r ставятся сами, PAN-фильтр опционально
    python3 sniffer2pcap.py /dev/ttyUSB0 -o dump.pcap --pan 547e
    python3 sniffer2pcap.py /dev/ttyUSB0 -o dump.pcap            # promiscuous

    # из файла (лог, сохранённый вручную в raw-режиме):
    python3 sniffer2pcap.py raw.log -o dump.pcap --channel 20

Pcap: DLT 283 — IEEE 802.15.4 TAP (спека exegin/ieee802-15-4-tap):
    TAP-заголовок 4 байта (version=0, reserved=0, length=header+TLVs,
    кратно 4), затем TLV (type u16 LE, length u16 LE, value + zero-pad
    до 32 бит), затем PSDU (MPDU, без FCS - AUTOCRC его отбрасывает).
    Используемые TLV: FCS_TYPE(0)=0, RSS(1)=float dBm (raw-73),
    CHANNEL_ASSIGNMENT(3)=[channel, page=0, pad], LQI(10).
Временные метки - время приёма на хосте.

Остановка live-захвата: Ctrl-C (pcap закрывается, прошивка возвращается
в полевой режим командой f).
"""
import argparse
import signal
import struct
import sys
import time

RSSI_OFFSET = 73
DLT_IEEE802_15_4_TAP = 283
HEXDIGITS = set("0123456789abcdefABCDEF")


def tlv(t, value):
    """TLV: type u16 LE, length u16 LE, value, zero-pad до кратности 4."""
    pad = (-len(value)) % 4
    return struct.pack("<HH", t, len(value)) + value + b"\x00" * pad


def parse_raw_line(line):
    """Разбор raw-строки. Возвращает (len, frame_bytes) или None."""
    s = line.strip()
    if not s or len(s) % 2 or not all(ch in HEXDIGITS for ch in s):
        return None
    b = bytes.fromhex(s)
    if len(b) < 3:
        return None
    ln = b[0]
    if ln + 1 != len(b):          # len должен равняться числу байт - 1
        return None
    return ln, b


def tap_packet(channel, rssi_raw, crc_lqi, mpdu):
    """TAP-пакет: заголовок + TLV + PSDU."""
    tlvs = (tlv(0, bytes([0]))                        # FCS_TYPE = none
            + tlv(1, struct.pack("<f", rssi_raw - RSSI_OFFSET))  # RSS, dBm
            + tlv(3, bytes([channel, 0, 0]))          # CHANNEL_ASSIGNMENT
            + tlv(10, bytes([crc_lqi & 0x7F])))       # LQI
    hdr = struct.pack("<BBH", 0, 0, 4 + len(tlvs))
    return hdr + tlvs + mpdu


def main():
    # SIGTERM (timeout/kill) обрабатываем как Ctrl-C: pcap должен закрыться
    def _on_sigterm(*_):
        raise KeyboardInterrupt()
    signal.signal(signal.SIGTERM, _on_sigterm)

    ap = argparse.ArgumentParser(description=__doc__.split("\n")[1])
    ap.add_argument("source", help="порт (/dev/...) или файл с raw-логами")
    ap.add_argument("-o", "--output", default="capture.pcap")
    ap.add_argument("--channel", type=int, default=None,
                    help="канал для pcap (live: берётся из команды i; "
                         "файл: по умолчанию 11)")
    ap.add_argument("--pan", default=None,
                    help="PAN-фильтр в прошивке (hex, 1-4 цифры), только live")
    args = ap.parse_args()

    live = args.source.startswith("/dev")
    total = bad_crc = skipped = 0

    if live:
        import serial
        ser = serial.Serial(args.source, 115200, timeout=0.5)
        time.sleep(0.3)                    # дать порту устаканиться
        ser.reset_input_buffer()
        # канал: i с ретраями — байты теряются, пока чип печатает кадры
        resp = ""
        for _ in range(8):
            ser.write(b"i\r")
            time.sleep(0.2)
            resp = ser.read_all().decode(errors="replace")
            if "CH:" in resp:
                break
        channel = args.channel
        for tok in resp.split():
            if tok.startswith("CH:"):
                try:
                    channel = int(tok[3:], 16)
                except ValueError:
                    pass
        if channel is None:
            print("Не удалось определить канал (нет ответа 'i'). "
                  "Укажите --channel N", file=sys.stderr)
            sys.exit(1)
        # PAN-фильтр ставим явно: с --pan или promiscuous (pFFFF), чтобы
        # остаточный фильтр от прошлой сессии не глушил захват
        ser.write((("p%s\r" % args.pan) if args.pan else "pFFFF\r").encode())
        time.sleep(0.2)
        ser.read_all()
        # raw-режим: r с ретраями, ждём подтверждение "RAW ON"
        ok = False
        for _ in range(8):
            ser.write(b"r\r")
            time.sleep(0.2)
            if "RAW ON" in ser.read_all().decode(errors="replace"):
                ok = True
                break
        if not ok:
            print("ВНИМАНИЕ: не получен ответ 'RAW ON', "
                  "продолжаю (в логе могут быть полевые строки)",
                  file=sys.stderr)
        fh_in, close = ser, None
        print(f"live {args.source}: канал {channel}"
              + (f", PAN {args.pan}" if args.pan else ", promiscuous"),
              file=sys.stderr)
    else:
        if args.channel is None:
            args.channel = 11
        channel = args.channel
        fh_in = open(args.source, "r", errors="replace")
        close = fh_in
        print(f"файл {args.source}: канал {channel}", file=sys.stderr)

    with open(args.output, "wb") as out:
        # глобальный заголовок pcap
        out.write(struct.pack("<IHHiIII", 0xa1b2c3d4, 2, 4, 0, 0, 65535,
                              DLT_IEEE802_15_4_TAP))
        try:
            while True:
                line = fh_in.readline()
                if not line:
                    if live:
                        continue
                    break
                if isinstance(line, bytes):      # live: pyserial даёт bytes
                    line = line.decode(errors="replace")
                parsed = parse_raw_line(line)
                if parsed is None:
                    if line.strip() and "|" not in line:
                        skipped += 1
                    continue
                ln, b = parsed
                mpdu = b[1:ln - 1]          # без len и 2 статусных байт
                rssi_raw, crc_lqi = b[ln - 1], b[ln]
                # RSSI CC2530 - доп. код (int8): dBm = (int8)raw - 73
                if rssi_raw > 127:
                    rssi_raw -= 256
                if not (crc_lqi & 0x80):
                    bad_crc += 1
                total += 1
                pkt = tap_packet(channel, rssi_raw, crc_lqi, mpdu)
                ts = time.time()
                out.write(struct.pack("<IIII", int(ts),
                                      int(ts * 1e6) % 1000000,
                                      len(pkt), len(pkt)))
                out.write(pkt)
        except KeyboardInterrupt:
            print("\nостановка...", file=sys.stderr)
        finally:
            if live:
                ser.write(b"f\r")           # вернуть полевой режим
            if close:
                close.close()

    print(f"кадров: {total}, из них с битой CRC: {bad_crc}, "
          f"пропущено не-hex строк: {skipped} -> {args.output}",
          file=sys.stderr)


if __name__ == "__main__":
    main()

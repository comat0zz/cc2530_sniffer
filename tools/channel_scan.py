#!/usr/bin/env python3
"""Сканирует каналы 11-26 сниффером cc2530 и считает чужой трафик.
Наш PAN стенда (0x9530) в подсчёт чужого не входит."""
import sys

import serial
import time

PORT = "/dev/ttyUSB0"
OUR_PAN = b"30:95"  # 0x9530 little-endian
DUR = 5             # секунд на канал

# опционально: список каналов и длительность из аргументов
channels = [int(a) for a in sys.argv[1:]] if len(sys.argv) > 1 else range(11, 27)
if len(sys.argv) > 2:
    DUR = int(sys.argv[2])

ser = serial.Serial(PORT, 115200, timeout=0.2)
results = []
try:
    for ch in channels:
        ser.reset_input_buffer()
        ser.write(f"c{ch}\r\n".encode())
        time.sleep(0.4)          # даём командам примениться и "CH SET" выйти
        ser.reset_input_buffer()
        t0 = time.time()
        total = 0
        ours = 0
        while time.time() - t0 < DUR:
            line = ser.readline()
            if b"|" not in line:
                continue
            total += 1
            if OUR_PAN in line:
                ours += 1
        foreign = total - ours
        results.append((ch, total, ours, foreign))
        print(f"канал {ch:2d}: всего {total:3d}, наш стенд {ours:2d}, чужих {foreign:3d}",
              flush=True)
finally:
    ser.close()

print("\n=== рейтинг по чужому трафику (меньше = лучше) ===")
for ch, total, ours, foreign in sorted(results, key=lambda r: r[3]):
    print(f"канал {ch:2d}: чужих {foreign:3d} (всего {total}, наш {ours})")

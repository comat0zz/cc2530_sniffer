#!/usr/bin/env python3
"""
Генератор frames.h для host-тестов сниффера.

Берёт реальные дампы v1 (формат LEN|SEQ|DST|SRC|XX:XX:...) из логов,
проверяет целостность (число байт == LEN; LEN включает 2 байта статуса
AUTOCRC) и считает ожидаемый результат PAN-фильтра (PAN 0x547e).

Битые строки (UART-глитчи, '|' внутри hex) пропускаются.

Использование:
    python3 gen_frames.py <лог1> [лог2 ...] > frames.h
"""
import re
import sys

FILTER_PAN = 0x547E
LINE_RE = re.compile(
    r"^([0-9A-F]{2})\|([0-9A-F]{2})\|([0-9A-F]{4})\|([0-9A-F]{4})\|"
    r"((?:[0-9A-F]{2}:)*[0-9A-F]{2})\s*$"
)


def expected_pass(b, mpdu_len):
    """Точная копия pan_pass_filter() из sniffer_fixed.c."""
    if mpdu_len < 10:
        return 1  # короткие кадры не атрибутируем - печатаем
    fcf = b[0] | (b[1] << 8)
    dm = (fcf >> 10) & 3
    sm = (fcf >> 14) & 3
    pc = (fcf >> 6) & 1
    if dm == 0 and sm == 0:
        return 0
    o = 3
    if dm:
        if o + 1 >= len(b):
            return None  # обрезанный кадр - тест не детерминирован
        pan = b[o] | (b[o + 1] << 8)
        if pan == FILTER_PAN:
            return 1
        o += 2 + (2 if dm == 2 else 8)
    if sm and not (dm and pc):
        if o + 1 >= len(b):
            return None
        span = b[o] | (b[o + 1] << 8)
        if span == FILTER_PAN:
            return 1
    return 0


def main():
    frames = []
    skipped = 0
    for path in sys.argv[1:]:
        with open(path, errors="replace") as fh:
            for line in fh:
                m = LINE_RE.match(line)
                if not m:
                    if "|" in line and ":" in line:
                        skipped += 1
                    continue
                ln = int(m.group(1), 16)
                blob = bytes(int(x, 16) for x in m.group(5).split(":"))
                if len(blob) != ln:
                    skipped += 1
                    continue
                mpdu_len = ln - 2
                if mpdu_len < 3:
                    skipped += 1
                    continue
                exp = expected_pass(blob, mpdu_len)
                if exp is None:
                    skipped += 1
                    continue
                frames.append((blob, mpdu_len, exp))

    print("/* Автогенерация: test/gen_frames.py. Не редактировать. */")
    print("#ifndef FRAMES_H")
    print("#define FRAMES_H")
    print(f"#define NFRAMES {len(frames)}u")
    print("typedef struct { unsigned char len_total; unsigned char mpdu_len;")
    print("                  unsigned char expect_pass; unsigned char bytes[128]; } frame_t;")
    print("static const frame_t FRAMES[NFRAMES] = {")
    for blob, mpdu_len, exp in frames:
        body = ",".join(f"0x{b:02X}" for b in blob)
        print(f"  {{ {len(blob)}u, {mpdu_len}u, {exp}u, {{{body}}} }},")
    print("};")
    print("#endif")
    print(f"/* кадров: {len(frames)}, пропущено битых: {skipped} */",
          file=sys.stderr)


if __name__ == "__main__":
    main()
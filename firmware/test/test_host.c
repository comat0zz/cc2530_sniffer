/*
 * Host-тесты логики прошивки сниффера CC2530 (компилируется нативным gcc).
 *
 * Сборка и запуск:
 *   gcc -Wall -Wextra -O1 -o test_host test_host.c && ./test_host
 *
 * Что тестируется (реальный код из ../sniffer_fixed.c через
 * SNIFFER_HOST_TEST-заглушки периферии):
 *   1. PAN-фильтр на РЕАЛЬНЫХ captured-кадрах из логов сниффера
 *      (frames.h, генератор gen_frames.py; эталон - независимая
 *      python-копия фильтра);
 *   2. promiscuous-режим (pFFFF);
 *   3. разбор команд UART (c/p/i/r/f, включая ошибочные);
 *   4. обработка переполнения RX FIFO (rferr_check);
 *   5. защита от мусора/неполных кадров в handle_packet;
 *   6. raw-режим вывода (команды r/f): hex-блок всего FIFO-кадра.
 *
 * Формат кадра в FIFO: [len][MPDU][RSSI][CRC_OK|LQI], где len ВКЛЮЧАЕТ
 * 2 байта статуса (проверено по реальным дампам v1).
 */
#include <stdio.h>
#include <stdarg.h>
#include <stdint.h>
#include <string.h>

/* Заглушки периферии (определения для sniffer_fixed.c) */
uint8_t  host_rfd_buf[512];
uint8_t  host_rfd_pos = 0;
char     host_uart_buf[16384];
unsigned host_uart_pos = 0;

#define SNIFFER_HOST_TEST
#include "../sniffer_fixed.c"
#include "frames.h"

static int failures = 0;
static int checks = 0;

static void check(int cond, const char *fmt, ...) {
    checks++;
    if (!cond) {
        failures++;
        va_list ap;
        va_start(ap, fmt);
        fprintf(stderr, "  FAIL: ");
        vfprintf(stderr, fmt, ap);
        va_end(ap);
        fprintf(stderr, "\n");
    }
}

/* Подать кадр в фиктивный FIFO и обработать.
 * В FIFO радио лежит: [len][MPDU][RSSI][CRC|LQI], len включает статус. */
static void feed(const frame_t *f) {
    host_rfd_buf[0] = f->len_total;              /* байт длины */
    memcpy(&host_rfd_buf[1], f->bytes, f->len_total);
    host_rfd_pos = 0;                            /* первое чтение RFD = длина */
    xreg[0x9B] = f->len_total;   /* RXFIFOCNT */
    host_uart_pos = 0;
    RFIRQF0 = 0x40;              /* RXPKTDONE */
    handle_packet();
}

/* Отправить строку как поток байт UART */
static void send_cmd(const char *s) {
    for (; *s; s++) {
        U0CSR = 0x04;            /* RX_BYTE */
        U0DBUF = (uint8_t)*s;
        uart_check_cmd();
        U0CSR = 0;               /* чтение U0DBUF сбрасывает флаг в железе */
    }
}

static const char *uart_out(void) {
    if (host_uart_pos < sizeof(host_uart_buf))
        host_uart_buf[host_uart_pos] = '\0';
    return host_uart_buf;
}

/* ------------------------------------------------------------- */
static void test_pan_filter_real_frames(void) {
    unsigned i, printed = 0, expect_printed = 0;
    printf("[1] PAN-фильтр 0x547e на %u реальных кадрах\n", NFRAMES);
    g_pan_filter = 0x547E;
    for (i = 0; i < NFRAMES; i++) expect_printed += FRAMES[i].expect_pass;
    for (i = 0; i < NFRAMES; i++) {
        feed(&FRAMES[i]);
        int did = (host_uart_pos > 0);
        printed += (unsigned)did;
        if (did != FRAMES[i].expect_pass) {
            check(0, "кадр #%u: ожидали %s, получили %s (PAN в заголовке)",
                  i, FRAMES[i].expect_pass ? "ПЕЧАТЬ" : "тишина",
                  did ? "печать" : "тишина");
            continue;
        }
        if (did) {
            /* первая колонка = длина MPDU в hex, строка заканчивается CRLF */
            char want[8];
            snprintf(want, sizeof(want), "%02X|", FRAMES[i].mpdu_len);
            check(strncmp(host_uart_buf, want, 3) == 0,
                  "кадр #%u: LEN '%.3s' != '%s'", i, host_uart_buf, want);
            size_t n = strlen(host_uart_buf);
            check(n >= 2 && host_uart_buf[n-2] == '\r' && host_uart_buf[n-1] == '\n',
                  "кадр #%u: нет CRLF в конце", i);
        }
    }
    printf("    напечатано %u из %u (эталон: %u)\n", printed, NFRAMES,
           expect_printed);
    check(printed == expect_printed, "итого напечатано %u, эталон %u",
          printed, expect_printed);
}

static void test_promiscuous(void) {
    unsigned i;
    printf("[2] promiscuous (PAN=FFFF): печатаются все кадры\n");
    g_pan_filter = PAN_BROADCAST;
    for (i = 0; i < NFRAMES; i++) {
        feed(&FRAMES[i]);
        check(host_uart_pos > 0, "кадр #%u: не напечатан в promiscuous", i);
    }
}

static void test_commands(void) {
    printf("[3] команды UART\n");
    g_pan_filter = PAN_BROADCAST;
    g_channel = 11;

    host_uart_pos = 0; send_cmd("i\r");
    check(strcmp(uart_out(), "CH:0B PAN:FFFF FLD\r\n") == 0, "i: '%s'", uart_out());

    host_uart_pos = 0; send_cmd("c20\r");
    check(strcmp(uart_out(), "CH SET:14\r\n") == 0, "c20: '%s'", uart_out());
    check(xreg[0x8F] == 11 + 5 * (20 - 11), "c20: FREQCTRL=0x%02X", xreg[0x8F]);

    host_uart_pos = 0; send_cmd("c9\r");
    check(strcmp(uart_out(), "ERR CH (11-26)\r\n") == 0, "c9: '%s'", uart_out());

    host_uart_pos = 0; send_cmd("p547e\r");
    check(strcmp(uart_out(), "PAN SET:547E\r\n") == 0, "p547e: '%s'", uart_out());
    check(g_pan_filter == 0x547E, "p547e: фильтр=0x%04X", g_pan_filter);

    host_uart_pos = 0; send_cmd("p\r");
    check(strcmp(uart_out(), "ERR PAN (1-4 hex)\r\n") == 0, "p: '%s'", uart_out());
    check(g_pan_filter == 0x547E, "p: фильтр изменён на 0x%04X", g_pan_filter);

    host_uart_pos = 0; send_cmd("p12345\r");
    check(strstr(uart_out(), "ERR PAN") != NULL, "p12345: '%s'", uart_out());
    check(g_pan_filter == 0x547E, "p12345: фильтр изменён на 0x%04X", g_pan_filter);

    host_uart_pos = 0; send_cmd("pFFFF\r");
    check(g_pan_filter == 0xFFFF, "pFFFF: фильтр=0x%04X", g_pan_filter);

    /* регресс: 'f' внутри hex-PAN не должен срабатывать как команда */
    host_uart_pos = 0; send_cmd("p547f\r");
    check(g_pan_filter == 0x547F, "p547f: фильтр=0x%04X", g_pan_filter);
    check(strstr(uart_out(), "FLD ON") == NULL, "p547f: 'f' внутри PAN сработал как команда");

    host_uart_pos = 0; send_cmd("c20\r"); send_cmd("p547e\r");
    host_uart_pos = 0; send_cmd("i\r");
    check(strcmp(uart_out(), "CH:14 PAN:547E FLD\r\n") == 0, "i после SET: '%s'",
          uart_out());
}

static void test_raw_mode(void) {
    unsigned i;
    printf("[5] raw-режим (команды r/f)\n");
    g_pan_filter = PAN_BROADCAST;
    g_channel = 11;
    g_raw_mode = 0;

    host_uart_pos = 0; send_cmd("r\r");
    check(strcmp(uart_out(), "RAW ON\r\n") == 0, "r: '%s'", uart_out());
    check(g_raw_mode == 1, "r: флаг не установлен");

    host_uart_pos = 0; send_cmd("i\r");
    check(strcmp(uart_out(), "CH:0B PAN:FFFF RAW\r\n") == 0, "i в raw: '%s'",
          uart_out());

    /* кадр в raw: [len][MPDU][RSSI][CRC|LQI] одним hex-блоком + CRLF */
    for (i = 0; i < NFRAMES; i++) {
        char want[512];
        unsigned n = 0, k;
        want[n++] = "0123456789ABCDEF"[FRAMES[i].len_total >> 4];
        want[n++] = "0123456789ABCDEF"[FRAMES[i].len_total & 0xF];
        for (k = 0; k < FRAMES[i].len_total; k++) {
            want[n++] = "0123456789ABCDEF"[FRAMES[i].bytes[k] >> 4];
            want[n++] = "0123456789ABCDEF"[FRAMES[i].bytes[k] & 0xF];
        }
        want[n++] = '\r'; want[n++] = '\n'; want[n] = '\0';

        feed(&FRAMES[i]);
        check(strcmp(uart_out(), want) == 0,
              "кадр #%u raw: '%.24s...' != '%.24s...'", i, uart_out(), want);
    }

    host_uart_pos = 0; send_cmd("f\r");
    check(strcmp(uart_out(), "FLD ON\r\n") == 0, "f: '%s'", uart_out());
    check(g_raw_mode == 0, "f: флаг не сброшен");

    /* обратно полевой: строка начинается с LEN| */
    feed(&FRAMES[0]);
    check(strstr(uart_out(), "|") != NULL && uart_out()[0] != '\0',
          "после f: полевой лог не восстановлен: '%s'", uart_out());
}

static void test_overflow_and_garbage(void) {
    printf("[4] переполнение FIFO и мусор\n");
    RFERRF = 0x04;               /* RXOVERF */
    RFST = 0;
    rferr_check();
    check(RFST == ISRXON, "overflow: последний строб=0x%02X, ждали ISRXON(0xE3)",
          RFST);

    RFERRF = 0x00;
    RFST = 0;
    rferr_check();
    check(RFST == 0, "clean: строб не должен писаться, got 0x%02X", RFST);

    /* мусор: длина < 5 -> молча вычитано */
    host_uart_pos = 0;
    host_rfd_buf[0] = 0x03;      /* len=3 */
    host_rfd_pos = 0;
    xreg[0x9B] = 3;
    handle_packet();
    check(host_uart_pos == 0, "мусор len=3: что-то напечатано");
    check(host_rfd_pos == 3, "мусор len=3: FIFO не вычитан (%u/3)",
          host_rfd_pos);

    /* неполный кадр: RXFIFOCNT мал */
    host_uart_pos = 0;
    host_rfd_buf[0] = 0x20;      /* len=32 */
    host_rfd_pos = 0;
    xreg[0x9B] = 5;
    handle_packet();
    check(host_uart_pos == 0, "неполный кадр: что-то напечатано");
}

int main(void) {
    test_pan_filter_real_frames();
    test_promiscuous();
    test_commands();
    test_overflow_and_garbage();
    test_raw_mode();

    printf("\nпроверок: %d, провалов: %d\n", checks, failures);
    if (failures == 0) printf("ВСЕ ТЕСТЫ ПРОШЛИ\n");
    return failures ? 1 : 0;
}
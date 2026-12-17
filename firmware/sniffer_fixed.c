/*
 * cc2530_sniffer v2 (исправленная версия для Zigbee-стенда)
 * База: https://github.com/comat0zz/cc2530_sniffer (sniffer.c)
 *
 * Сборка (SDCC):
 *   sdcc -mmcs51 --model-large --xram-loc 0x0200 --xram-size 0x1E00 \
 *       sniffer_fixed.c -o sniffer_fixed.ihx
 *   packihx sniffer_fixed.ihx > sniffer_fixed.hex
 *
 * ВАЖНО - --xram-loc 0x0200 обязателен на CC2530! По умолчанию SDCC
 * начинает XDATA с 0x0001, но у CC2530 XDATA 0x0000-0x00FF - это
 * отображение (алиас) внутренней DATA/SFR-памяти (SWRU191, рис. 2-1:
 * "parts of SFR and the DATA memory space are mapped into the XDATA
 * memory space"). Переменные в этой зоне физически лежат в internal RAM
 * 0x00-0xFF = регистровые банки + СТЕК (0x11-0xFF). Без --xram-loc
 * pkt_buf[128] перекрывает стек, handle_packet() его затирает при первом
 * же принятом кадре -> чип уходит в boot-loop (~480 перезагрузок/сек,
 * на UART сыплется "SNIFFER v2 READY"). С --xram-loc 0x0200 XDATA
 * начинается в чистой SRAM (0x0200-0x1FFF), вдали от алиас-зоны и
 * от XREG (0x6000-0x63FF).
 *
 * UART: P0_2 (RX), P0_3 (TX), 115200 8N1
 *
 * Команды:
 *   c<NN>\r   смена канала 11..26 (например c20)
 *   p<HHHH>\r фильтр по PAN ID в hex (например p547e); pFFFF = promiscuous
 *   i\r       инфо: текущий канал и PAN-фильтр
 *
 * Отличия от текущей версии (v1):
 *  1. PAN-фильтр в прошивке: чужие PAN не печатаются в UART (не тратим
 *     ~13 мс на печать мусора => свои кадры не теряются из-за переполнения).
 *  2. Обработка переполнения RX FIFO: регистр RFERRF (бит RXOVERF, 0xBF)
 *     опрашивается в главном цикле - overflow возможен и БЕЗ RXPKTDONE
 *     (отклонённый кадр переполняет FIFO до фильтрации, даташит 19.10.2);
 *     recovery = ISFLUSHRX + ISRXON (в v1 флаг игнорировался - отсюда
 *     «залипание» сниффера при плотном эфире).
 *  3. Байты статуса AUTOCRC (RSSI + crc_ok|LQI) отделены от кадра: они
 *     ВХОДЯТ в байт длины (проверено по реальным дампам: хвосты всех
 *     кадров = [RSSI][CRC_OK|LQI]), но в дамп v2 печатаются только
 *     байты MPDU, а статус вынесен в поля CRCOK и RSSI.
 *  4. FRMCTRL0 = 0x40 (только AUTOCRC). В v1 0x60: с APPEND_DATA_MODE=1
 *     последний байт статуса - SRCRESINDEX, а не crc_ok.
 *  5. Фильтр PAN применяется ДО печати; в строке дампа добавлены поля
 *     CRCOK и RSSI.
 *
 * Формат строки дампа:
 *   LEN|SEQ|DST|SRC|CRCOK|RSSI|XX:XX:...   (LEN = MPDU без статуса;
 *   адреса little-endian, как в оригинале; RSSI - сырой байт, dBm = RSSI-73)
 *
 * Разбор кадра по FCF сделан по IEEE 802.15.4 / даташиту CC2530 (SWRU191):
 *   FCF[2:0]  - тип кадра (0=beacon,1=data,2=ack,3=mac_cmd)
 *   FCF[6]    - security enabled
 *   FCF[11:10]- режим адреса получателя (0/2=short/3=ext)
 *   FCF[15:14]- режим адреса отправителя
 *   FCF[7]    - PAN ID compression
 */
#include <stdint.h>

#ifdef SNIFFER_HOST_TEST
/* ===== Host-тесты (gcc -DSNIFFER_HOST_TEST, см. test/test_host.c) =====
 * Периферия 8051 подменяется: SFR -> обычные переменные, XREG -> массив
 * (адрес 0x6180 -> xreg[0x80]), чтение RFD -> из буфера host_rfd_buf,
 * печать в UART -> в буфер host_uart_buf. */
#define __sfr   static volatile uint8_t
#define __at(a)
#define __xdata

static uint8_t xreg[0x100];

extern uint8_t  host_rfd_buf[512];      /* байты, "подложенные" в RFD */
extern uint8_t  host_rfd_pos;
extern char     host_uart_buf[16384];   /* буфер захвата UART */
extern unsigned host_uart_pos;

static uint8_t host_rfd_read(void) {
    /* как в железе: чтение RFD уменьшает RXFIFOCNT */
    uint8_t b = host_rfd_buf[host_rfd_pos++];
    if (xreg[0x9B]) xreg[0x9B]--;
    return b;
}
#define RFD host_rfd_read()
#endif

__sfr __at(0x80) P0;
__sfr __at(0x86) U0CSR;
__sfr __at(0xBF) RFERRF;    /* бит 2: RXOVERF, бит 3: RXUNDERF, бит 6: STROBEERR */
__sfr __at(0x9B) S1CON;
__sfr __at(0xA8) IEN0;
__sfr __at(0x9E) CLKCONSTA;
__sfr __at(0xC1) U0DBUF;
__sfr __at(0xC2) U0BAUD;
__sfr __at(0xC4) U0UCR;
__sfr __at(0xC5) U0GCR;
__sfr __at(0xC6) CLKCONCMD;
#ifndef SNIFFER_HOST_TEST
__sfr __at(0xD9) RFD;       /* в host-тестах RFD -> host_rfd_read() */
#endif
__sfr __at(0xE1) RFST;
__sfr __at(0xE9) RFIRQF0;   /* бит 6: RXPKTDONE */
__sfr __at(0xF1) PERCFG;
__sfr __at(0xF3) P0SEL;
__sfr __at(0xFD) P0DIR;

#ifdef SNIFFER_HOST_TEST
#define FRMFILT0    xreg[0x80]
#define FRMFILT1    xreg[0x81]
#define FRMCTRL0    xreg[0x89]
#define FREQCTRL    xreg[0x8F]
#define RXFIFOCNT   xreg[0x9B]
#define AGCCTRL1    xreg[0xB2]
#define FSCAL1      xreg[0xAE]
#else
#define FRMFILT0    (*(__xdata volatile uint8_t *)0x6180)
#define FRMFILT1    (*(__xdata volatile uint8_t *)0x6181)
#define FRMCTRL0    (*(__xdata volatile uint8_t *)0x6189)
#define FREQCTRL    (*(__xdata volatile uint8_t *)0x618F)
#define RXFIFOCNT   (*(__xdata volatile uint8_t *)0x619B)
#define AGCCTRL1    (*(__xdata volatile uint8_t *)0x61B2)
#define FSCAL1      (*(__xdata volatile uint8_t *)0x61AE)
#endif

#define ISRXON      0xE3
#define ISRFOFF     0xEF
#define ISFLUSHRX   0xED

#define PAN_BROADCAST 0xFFFF

/* ВАЖНО: без инициализаторов в объявлении! Иначе SDCC кладёт их
 * в сегмент XISEG, а код genXINIT копирует значения через
 * MOVX @R0,A, который на 8051 использует только 8 бит адреса -
 * байты оседают в XDATA 0x00A6 (алиас IRAM на CC2530, SWRU191
 * рис. 2-1), а не в XISEG. Итог: g_channel оставался 0xFF после
 * сброса, guard в radio_set_channel() отказывал, радио не
 * включалось (проверено на железе, CH:FF). Дефолты задаём явно
 * в main() - см. там же. */
static uint8_t  g_channel;
static uint16_t g_pan_filter;
static uint8_t  g_raw_mode;   /* 0 = полевой лог (LEN|SEQ|...), 1 = raw hex */

void radio_set_channel(uint8_t ch);

/* ---------------------------------------------------------- */
void clock_init(void) {
    CLKCONCMD &= ~0x40;              /* 32 MHz XOSC */
    while (CLKCONSTA & 0x40);
    CLKCONCMD &= ~0x47;              /* делитель 1 */
}

void uart_init(void) {
    PERCFG &= ~0x01;                 /* UART0 alt 1: P0.2 RX, P0.3 TX */
    P0SEL |= (1 << 2) | (1 << 3);
    P0DIR |= (1 << 3);
    P0DIR &= ~(1 << 2);

    U0CSR |= 0x80;                   /* UART mode */
    U0GCR = (U0GCR & ~0x1F) | 11;
    U0BAUD = 216;                    /* 115200 @ 32 MHz */
    U0UCR = 0x02;                    /* 8N1 */
    U0CSR |= 0x40;                   /* RX enable */
}

#ifdef SNIFFER_HOST_TEST
static void uart_send_byte(uint8_t b) {
    if (host_uart_pos < sizeof(host_uart_buf))
        host_uart_buf[host_uart_pos++] = (char)b;
}
#else
void uart_send_byte(uint8_t b) {
    U0DBUF = b;
    while (!(U0CSR & 0x02));
    U0CSR &= ~0x02;
}
#endif

void uart_send_hex(uint8_t b) {
    const char hex[] = "0123456789ABCDEF";
    uart_send_byte(hex[(b >> 4) & 0x0F]);
    uart_send_byte(hex[b & 0x0F]);
}

void uart_send_hex16(uint16_t v) {
    uart_send_hex((uint8_t)(v >> 8));
    uart_send_hex((uint8_t)v);
}

void uart_puts(const char *s) {
    while (*s) uart_send_byte(*s++);
}

/* ---------------------------------------------------------- */
/* Команды: c<ch>, p<pan>, i, r (raw-вывод), f (полевой вывод)  */
void uart_check_cmd(void) {
    static uint8_t state = 0;        /* 0=нет, 1=канал, 2=pan */
    static uint8_t ch_val = 0;
    static uint8_t pan_nibbles = 0;
    static uint16_t pan_val = 0;

    if (!(U0CSR & 0x04)) return;     /* RX_BYTE (сбрасывается чтением U0DBUF) */
    char c = U0DBUF;

    if (c == 'c' || c == 'C') { state = 1; ch_val = 0; return; }
    if (c == 'p' || c == 'P') { state = 2; pan_val = 0; pan_nibbles = 0; return; }
    /* ВАЖНО: r/f - только при state==0! Иначе 'F' внутри команды
     * pFFFF (hex-цифра) сработал бы как команда и сбросил state */
    if (state == 0 && (c == 'r' || c == 'R')) {
        g_raw_mode = 1;
        uart_puts("RAW ON\r\n");
        return;
    }
    if (state == 0 && (c == 'f' || c == 'F')) {
        g_raw_mode = 0;
        uart_puts("FLD ON\r\n");
        return;
    }
    if (c == 'i' || c == 'I') {
        state = 0;
        uart_puts("CH:");
        uart_send_hex(g_channel);
        uart_puts(" PAN:");
        uart_send_hex16(g_pan_filter);
        uart_puts(g_raw_mode ? " RAW\r\n" : " FLD\r\n");
        return;
    }

    if (state == 1 && c >= '0' && c <= '9') {
        ch_val = ch_val * 10 + (uint8_t)(c - '0');
        return;
    }
    /* ВАЖНО: '\r'/'\n' пропускаем ниже, к обработчику завершения команды -
     * иначе CR попадёт сюда как "не-hex-символ" и молча сбросит команду */
    if (state == 2 && c != '\r' && c != '\n') {
        uint8_t d;
        if (c >= '0' && c <= '9')      d = (uint8_t)(c - '0');
        else if (c >= 'a' && c <= 'f') d = (uint8_t)(c - 'a' + 10);
        else if (c >= 'A' && c <= 'F') d = (uint8_t)(c - 'A' + 10);
        else { state = 0; return; }
        if (pan_nibbles >= 4) { state = 0; uart_puts("ERR PAN (1-4 hex)\r\n"); return; }
        pan_nibbles++;
        pan_val = (pan_val << 4) | d;
        return;
    }

    if (state == 1 && (c == '\r' || c == '\n')) {
        state = 0;
        if (ch_val >= 11 && ch_val <= 26) {
            radio_set_channel(ch_val);
            uart_puts("CH SET:");
            uart_send_hex(ch_val);
            uart_puts("\r\n");
        } else {
            uart_puts("ERR CH (11-26)\r\n");
        }
        return;
    }
    if (state == 2 && (c == '\r' || c == '\n')) {
        state = 0;
        if (pan_nibbles == 0) {
            uart_puts("ERR PAN (1-4 hex)\r\n");
            return;
        }
        g_pan_filter = pan_val;
        uart_puts("PAN SET:");
        uart_send_hex16(pan_val);
        uart_puts("\r\n");
        return;
    }
    state = 0;
}

/* ---------------------------------------------------------- */
void radio_set_channel(uint8_t ch) {
    if (ch < 11 || ch > 26) return;
    g_channel = ch;
    RFST = ISRFOFF;
    /* Даташит CC2530: fC = 2394 + FREQ; канал k: FREQ = 11 + 5*(k-11) */
    FREQCTRL = 11 + 5 * (ch - 11);
    RFST = ISFLUSHRX;
    RFST = ISRXON;
}

void radio_sniffer_init(void) {
    FRMCTRL0 = 0x40;   /* только AUTOCRC: в FIFO после кадра RSSI + crc_ok|LQI */
    AGCCTRL1 = 0x15;
    FSCAL1 = 0x00;
    /* Promiscuous на уровне радио: аппаратный фильтр не включаем,
     * LOCAL_PAN_ID живёт в RAM по недокументированным адресам.
     * Фильтр по PAN делаем в софте до печати. */
    FRMFILT0 = 0x00;
    FRMFILT1 = 0x00;
    RFST = ISFLUSHRX;
    radio_set_channel(g_channel);
}

/* ---------------------------------------------------------- */
/* PAN-фильтр по заголовку кадра. Возвращает 1 = печатать.     */
static uint8_t pan_pass_filter(const uint8_t *b, uint8_t len) {
    if (g_pan_filter == PAN_BROADCAST) return 1; /* promiscuous */
    if (len < 10) return 1;                      /* короткий/ACK - не атрибутируем */

    uint16_t fcf = (uint16_t)b[0] | ((uint16_t)b[1] << 8);
    uint8_t dst_mode   = (fcf >> 10) & 0x03;
    uint8_t src_mode   = (fcf >> 14) & 0x03;
    uint8_t pan_comp   = (fcf >> 6) & 0x01;

    if (dst_mode == 0 && src_mode == 0) return 0; /* без адресов - чужой ACK и т.п. */

    uint8_t o = 3;
    if (dst_mode) {
        uint16_t dst_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
        if (dst_pan == g_pan_filter) return 1;
        o += 2;
        o += (dst_mode == 2) ? 2 : 8;
    }
    if (src_mode && !(dst_mode && pan_comp)) {
        uint16_t src_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
        if (src_pan == g_pan_filter) return 1;
    }
    return 0;
}

/* ---------------------------------------------------------- */
/* Переполнение RX FIFO (RFERRF.RXOVERF). Важно: overflow может
 * возникнуть БЕЗ RXPKTDONE (отклонённый кадр переполняет FIFO до
 * фильтрации - см. даташит 19.10.2), поэтому проверяем в главном
 * цикле, а не только при обработке кадра. ISFLUSHRX сам сбрасывает
 * sticky error conditions (даташит 19.10). */
void rferr_check(void) {
    if (RFERRF & 0x0C) {             /* RXOVERF | RXUNDERF */
        RFST = ISFLUSHRX;
        RFST = ISRXON;
    }
}

/* ---------------------------------------------------------- */
void handle_packet(void) {
    uint8_t pkt_len, i, mpdu_len;
    /* не на стеке: 128 байт - предел IRAM. Лежит в XDATA >= 0x0200
     * (--xram-loc 0x0200 при сборке): по умолчанию SDCC сажает XDATA
     * с 0x0001, а там на CC2530 алиас внутренней RAM (см. шапку файла)
     * - буфер перекрывал бы стек и ронял чип в boot-loop. */
    static __xdata uint8_t pkt_buf[128];
    uint8_t rssi = 0, crc_lqi = 0;

    /* ВАЖНО: байт длины ВКЛЮЧАЕТ 2 байта статуса AUTOCRC
     * (проверено по реальным дампам v1: конец каждого кадра =
     *  [RSSI][CRC_OK|LQI]).MPDU = pkt_len - 2 байт. */
    pkt_len = RFD & 0x7F;         /* бит 7 длины - don't care */
    if (pkt_len < 5) {
        /* мусор в FIFO - вычитываем что есть */
        while (RXFIFOCNT > 0) (void)RFD;
        return;
    }
    mpdu_len = (uint8_t)(pkt_len - 2);

    /* RXFIFOCNT может считаться с байтом длины или без - допуск ±1 */
    if ((uint8_t)(RXFIFOCNT + 1) < pkt_len) {
        /* кадр неполный - вычитываем и ждём следующий RXPKTDONE */
        while (RXFIFOCNT > 0) (void)RFD;
        return;
    }

    for (i = 0; i < pkt_len; i++) pkt_buf[i] = RFD;
    rssi    = pkt_buf[mpdu_len];      /* статус-байт 1 */
    crc_lqi = pkt_buf[mpdu_len + 1];  /* статус-байт 2: bit7 = CRC_OK, 6:0 = LQI */

    if (!pan_pass_filter(pkt_buf, mpdu_len)) {
        /* чужой PAN - молчим, но FIFO уже чист */
        return;
    }

    /* RAW-режим (команда r): весь FIFO-кадр одним hex-блоком
     * [len][MPDU][RSSI][CRC_OK|LQI] без полей-разделителей, + CRLF.
     * Предназначен для машинной обработки (sniffer2pcap.py -> pcap
     * DLT 230); len = pkt_len = mpdu_len + 2 (статусные байты). */
    if (g_raw_mode) {
        uart_send_hex(pkt_len);
        for (i = 0; i < pkt_len; i++) uart_send_hex(pkt_buf[i]);
        uart_puts("\r\n");
        return;
    }

    uint16_t fcf = (uint16_t)pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
    uint8_t seq = pkt_buf[2];
    uint8_t dst_mode = (fcf >> 10) & 0x03;
    uint8_t src_mode = (fcf >> 14) & 0x03;
    uint8_t pan_comp = (fcf >> 6) & 0x01;

    uart_send_hex(mpdu_len);      /* длина = MPDU без статуса */
    uart_send_byte('|');
    uart_send_hex(seq);
    uart_send_byte('|');

    /* --- DST (как в оригинале: short или первые 2 байта) --- */
    uint8_t dst_offset = 4;
    if (dst_mode) {
        dst_offset += 2;
        if (dst_mode == 2) {
            uart_send_hex(pkt_buf[dst_offset]);
            uart_send_hex(pkt_buf[dst_offset + 1]);
            dst_offset += 2;
        } else if (dst_mode == 3) {
            uart_send_hex(pkt_buf[dst_offset]);
            uart_send_hex(pkt_buf[dst_offset + 1]);
            dst_offset += 8;
        }
    } else {
        uart_puts("no_dst");
    }
    uart_send_byte('|');

    /* --- SRC --- */
    if (src_mode) {
        if (!(dst_mode && pan_comp)) dst_offset += 2;
        if (src_mode == 2) {
            uart_send_hex(pkt_buf[dst_offset]);
            uart_send_hex(pkt_buf[dst_offset + 1]);
        } else {
            uart_send_hex(pkt_buf[dst_offset]);
            uart_send_hex(pkt_buf[dst_offset + 1]);
        }
    } else {
        uart_puts("no_src");
    }
    uart_send_byte('|');

    uart_send_byte(crc_lqi & 0x80 ? '1' : '0');   /* CRC OK */
    uart_send_byte('|');
    uart_send_hex(rssi);
    uart_send_byte('|');

    for (i = 0; i < mpdu_len; i++) {
        uart_send_hex(pkt_buf[i]);
        if (i < mpdu_len - 1) uart_send_byte(':');
    }
    uart_puts("\r\n");
}

#ifndef SNIFFER_HOST_TEST
void main(void) {
    /* дефолты явно, до radio_sniffer_init() - см. комментарий
     * у объявлений g_channel/g_pan_filter */
    g_channel = 11;
    g_pan_filter = PAN_BROADCAST;   /* promiscuous по умолчанию */
    g_raw_mode = 0;                 /* по умолчанию полевой лог */

    clock_init();
    uart_init();
    radio_sniffer_init();
    uart_puts("SNIFFER v2 READY\r\n");

    while (1) {
        uart_check_cmd();
        rferr_check();

        if (RFIRQF0 & 0x40) {      /* RXPKTDONE */
            RFIRQF0 &= ~0x40;
            S1CON = 0x00;
            handle_packet();
        }
    }
}
#endif

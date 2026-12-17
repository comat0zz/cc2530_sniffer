/*
* Сниффер на чипе CC2530
* Захватывает эфир и пихает в UART
*
* sdcc -mmcs51 --model-large sniffer.c -o sniffer.ihx 
* packihx sniffer.ihx > sniffer.hex
*
* Подключитесь по UART: P0_2 (RX) и P0_3 (TX) на скорости 115200 8N1
*/
#include <stdint.h>

// Базовые регистры SFR и XDATA для CC2530
__sfr __at(0x80) P0;
__sfr __at(0x86) U0CSR;
__sfr __at(0x88) TCON;
__sfr __at(0x9B) S1CON;
__sfr __at(0x9A) IEN2;
__sfr __at(0xA8) IEN0;
__sfr __at(0x9E) CLKCONSTA;
__sfr __at(0xC1) U0DBUF;
__sfr __at(0xC2) U0BAUD;
__sfr __at(0xC4) U0UCR;
__sfr __at(0xC5) U0GCR;
__sfr __at(0xC6) CLKCONCMD;
__sfr __at(0xD9) RFD;
__sfr __at(0xE1) RFST;
__sfr __at(0xE9) RFIRQF0;
__sfr __at(0xF1) PERCFG;
__sfr __at(0xF3) P0SEL;
__sfr __at(0xFD) P0DIR;

// Регистры радиомодуля (XREG) отображаются в XDATA по адресу 0x6000–0x61FF
// Table 19-5
#define FRMFILT0    (*(__xdata volatile uint8_t *)0x6180)
#define FRMFILT1    (*(__xdata volatile uint8_t *)0x6181)
#define FRMCTRL0    (*(__xdata volatile uint8_t *)0x6189)
#define FREQCTRL    (*(__xdata volatile uint8_t *)0x618F)
#define RXFIFOCNT   (*(__xdata volatile uint8_t *)0x619B)
//#define FSMSTAT1  (*(__xdata volatile uint8_t *)0x6193) // non used
#define TXPOWER     (*(__xdata volatile uint8_t *)0x6190)
//#define TXFILTCFG (*(__xdata volatile uint8_t *)0x61CA) // non used
#define AGCCTRL1    (*(__xdata volatile uint8_t *)0x61B2)
#define FSCAL1      (*(__xdata volatile uint8_t *)0x61AE)
#define RXFIRST     (*(__xdata volatile uint8_t *)0x619D)

// Команды RF Strobe Processor (CSP)
#define ISRXON      0xE3
#define ISRFOFF     0xEF
#define ISFLUSHRX   0xED

void radio_set_channel(uint8_t ch);

// Переключение на внешний кварц 32 МГц
void clock_init(void) {
    CLKCONCMD &= ~0x40; // Выбор 32 MHz XOSC
    while (CLKCONSTA & 0x40); // Ожидание стабилизации
    CLKCONCMD &= ~0x47;  // Делитель 1 (32 МГц)
}

/*******************************************/

void uart_init(void) {
    // UART0 Alt 1: P0_2 (RX), P0_3 (TX)
    PERCFG &= ~0x01; // UART0 на Alt. 1 (P0_2, P0_3)
    P0SEL |= (1 << 2) | (1 << 3);    // Настроить P0.2 и P0.3 как периферию
    P0DIR |= (1 << 3);               // P0.3 (TX) на выход
    P0DIR &= ~(1 << 2);              // P0.2 (RX) на вход

    // 115200 бод при 32 МГц (BAUD_M = 216, BAUD_E = 11 )
    U0CSR |= 0x80; // Режим UART (вместо SPI)
    U0GCR = (U0GCR & ~0x1F) | 11;    // Младший бит первый (LSB), экспонента = 11

    U0BAUD = 216;
    U0UCR = 0x02; // 8 бит данных, без чётности, 1 стоп-бит, высокий уровень стопа
    U0CSR |= 0x40;   // Разрешить прием (RE = 1)
}

void uart_send_byte(uint8_t b) {
    U0DBUF = b;
    while (!(U0CSR & 0x02)); // Ждем TX_BYTE
    U0CSR &= ~0x02;
}

void uart_send_hex(uint8_t b) {
    const char hex[] = "0123456789ABCDEF";
    uart_send_byte(hex[(b >> 4) & 0x0F]);
    uart_send_byte(hex[b & 0x0F]);
}

void uart_puts(const char *s) {
    while (*s) uart_send_byte(*s++);
}

// --- Обработка команд UART (формат: "c15\n" или "c26\r") ---
void uart_check_cmd(void) {
    static uint8_t state = 0;
    static uint8_t ch_val = 0;

    if (U0CSR & 0x04) { // RX_BYTE готов
        char c = U0DBUF;
        if (c == 'c' || c == 'C') {
            state = 1;
            ch_val = 0;
        } else if (state == 1 && c >= '0' && c <= '9') {
            ch_val = ch_val * 10 + (c - '0');
        } else if (state == 1 && (c == '\r' || c == '\n')) {
            if (ch_val >= 11 && ch_val <= 26) {
                radio_set_channel(ch_val);
                uart_puts("CH SET: ");
                uart_send_hex(ch_val);
                uart_puts("\r\n");
            } else {
                uart_puts("ERR CH (11-26)\r\n");
            }
            state = 0;
        } else {
            state = 0;
        }
    }
}

/*******************************************/

// --- Настройка радио и смена канала (11 - 26) ---
void radio_set_channel(uint8_t ch) {
    if (ch < 11 || ch > 26) return;
    RFST = ISRFOFF;
    
    // Установка канала (11..26 для 2.4 ГГц)
    // Частота = 2405 + 5 * (channel - 11) МГц
    FREQCTRL = 11 + 5 * (ch - 11);

    // Очистка буфера приема и включение приемника
    RFST = ISFLUSHRX;
    RFST = ISRXON;
}

void radio_sniffer_init(uint8_t channel) {
    // Калибровка радио из Datasheet CC2530
    FRMCTRL0 |= 0x60; // AUTOCRC = 1 (аппаратная проверка CRC, в буфере заменяется на RSSI/LQI)
    AGCCTRL1 = 0x15;
    FSCAL1 = 0x00;

    // Отключаем фильтрацию кадров (Promiscuous mode) и авто-ACK
    FRMFILT0 = 0x00; // Отключить фильтрацию пакетов (режим сниффера)
    FRMFILT1 = 0x00;
    FRMCTRL0 &= ~0x20; // AUTOACK = 0

    radio_set_channel(channel);
}

void main(void) {
  uint8_t pkt_len, i;
  uint8_t pkt_buf[128]; // Буфер для кадра (макс. 127 байт + статус)

  clock_init();
  uart_init();  
  // Настройка на 11-й канал Zigbee (2405 МГц)
  radio_sniffer_init(11);

  while (1) {
    uart_check_cmd();

    // Проверяем флаг завершения приема кадра (RXPKTDONE, бит 6 в RFIRQF0)
    if (RFIRQF0 & 0x40) {  // RXPKTDONE (bit 6)
      RFIRQF0 &= ~0x40;
      S1CON = 0x00; // Сбрасываем RFIF_1 и RFIF_0

      if (RXFIFOCNT > 0) { // Проверка, что в буфере что-то есть
        pkt_len = RFD; // Первый байт в FIFO — длина пакета

        for (i = 0; i < pkt_len; i++) {
          // Дополнительная проверка, что в буфере что-то осталось
          if (RXFIFOCNT > 0) pkt_buf[i] = RFD;
        }

        /* 
          Последние 2 байта при AUTOCRC=1: 
            pkt_buf[pkt_len-2] = RSSI, 
            pkt_buf[pkt_len-1] = CRC_OK(bit7) + LQI
        */
        // TODO: Сделать через опцию в юарте проверку црц
        // uint8_t crc_ok = (pkt_buf[pkt_len - 1] & 0x80) ? 1 : 0;
        // if(!(crc_ok)) return;

        uart_send_hex(pkt_len);
        uart_send_byte('|');
        
        // Проверяем, достаточно ли длинный пакет, чтобы в нем были адреса
        if (pkt_len >= 10) { 
          uint16_t fcf = pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
          uint8_t seq_num  = pkt_buf[2];
          // Извлекаем режимы адресации из FCF
          uint8_t pan_id_comp   = (fcf >> 6) & 0x01;  // Бит 6: PAN ID Compression
          uint8_t dest_addr_mode = (fcf >> 10) & 0x03; // Биты 10-11: Dest Addr Mode
          uint8_t src_addr_mode  = (fcf >> 14) & 0x03; // Биты 14-15: Src Addr Mode

          uint8_t offset = 3; // Начинаем сразу после FCF (2 байта) и seq_num (1 байт)

          /*
            Sequence Number

            Можно добавить проверку, был ли уже такой SN с адресом отправителя, 
            чтобы откидывать дубли и повторы пакетов, но я пока не буду. 
            С выводом SN можно искать флуд пакетами и различные коллизии. 
            И я пока не знаю, какой вариант лучше всеж :)

            Кому интересно, проверка будет выглядит типа такой:
            static uint16_t last_src_addr = 0xFFFF;
            static uint8_t last_src_sn = 0xFF;
                
            if (src_addr != last_src_addr || seq_num != last_src_sn) {
              last_src_addr = src_addr;
              last_src_sn = seq_num;
              ...
            Но она не дает гарантии, ибо пакеты могут идти не по порядку, и,
            по хорошему иметь буфер с массивом пар, что на текущем чипе 
            слишком накладно, потому нахер.
          */
          uart_send_hex(seq_num);
          uart_send_byte('|');

          uint16_t dst_short = 0;
          uint8_t dst_offset = 4; // Начинаем сразу после seq_num

          if (dest_addr_mode != 0) {
            // Пропускаем PAN ID получателя (он всегда есть, если есть адрес)
            dst_offset += 2; 
                
            if (dest_addr_mode == 2) { // Short Address
              dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
              dst_offset += 2;
            } else if (dest_addr_mode == 3) { // Extended Address
              // Для расширенного адреса выведем первые 2 байта для краткости или можно весь цикл
              dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
              dst_offset += 8;
            }
          }

          if (dest_addr_mode == 0) {
            uart_puts("no_dst");
          } else {
            uart_send_hex(dst_short >> 8); 
            uart_send_hex(dst_short & 0xFF);
          }

          uart_send_byte('|');

          uint16_t src_short = 0;
          uint8_t src_offset = dst_offset; // Начинаем там, где закончили с DST

          if (src_addr_mode != 0) {
            // Если PAN ID отправителя не сжат, его нужно пропустить
            // Сжатие происходит, если: (Dest_mode != 0) И (pan_id_comp == 1)
            if (!(dest_addr_mode != 0 && pan_id_comp == 1)) {
              src_offset += 2; // Пропускаем Src PAN ID
            }

            if (src_addr_mode == 2) { // Short Address
              src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
              src_offset += 2;
            } else if (src_addr_mode == 3) { // Extended Address
              src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
              src_offset += 8;
            }
          }

          if (src_addr_mode == 0) {
            uart_puts("no_src");
          } else {
            uart_send_hex(src_short >> 8); 
            uart_send_hex(src_short & 0xFF);
          }

          uart_send_byte('|');

          // Выводим весь пакет, так проще для отладки, но можно i=0 заменить на src offset 
          for (i = 0; i < pkt_len; i++) {
            uart_send_hex(pkt_buf[i]);
            if (i < pkt_len - 1) uart_send_byte(':');
          }
        } else {
          // Если пакет слишком короткий для адресов, просто выводим его целиком
          for (i = 0; i < pkt_len; i++) {
            uart_send_hex(pkt_buf[i]);
            if (i < pkt_len - 1) uart_send_byte(':');
          }
        }

        uart_puts("\r\n");

        // Защита от переполнения RX FIFO
        if (RXFIFOCNT > 0) { // Чтобы не очищать пустой буфер
          RFST = ISFLUSHRX;
          // Это не опечатка, это повторное присвоение
          // Это быстрая операция, чем долгий цикл с проверкой заполнения буфера
          RFST = ISFLUSHRX; 
        }
      }
    }
  }
}

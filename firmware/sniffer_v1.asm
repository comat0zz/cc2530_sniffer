;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (Linux)
;--------------------------------------------------------
	.module sniffer_v1
	
	.optsdcc -mmcs51 --model-large
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _radio_sniffer_init
	.globl _uart_check_cmd
	.globl _uart_puts
	.globl _uart_send_hex
	.globl _uart_send_byte
	.globl _uart_init
	.globl _clock_init
	.globl _P0DIR
	.globl _P0SEL
	.globl _PERCFG
	.globl _RFIRQF0
	.globl _RFST
	.globl _RFD
	.globl _CLKCONCMD
	.globl _U0GCR
	.globl _U0UCR
	.globl _U0BAUD
	.globl _U0DBUF
	.globl _CLKCONSTA
	.globl _IEN0
	.globl _IEN2
	.globl _S1CON
	.globl _TCON
	.globl _U0CSR
	.globl _P0
	.globl _radio_set_channel
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
_P0	=	0x0080
_U0CSR	=	0x0086
_TCON	=	0x0088
_S1CON	=	0x009b
_IEN2	=	0x009a
_IEN0	=	0x00a8
_CLKCONSTA	=	0x009e
_U0DBUF	=	0x00c1
_U0BAUD	=	0x00c2
_U0UCR	=	0x00c4
_U0GCR	=	0x00c5
_CLKCONCMD	=	0x00c6
_RFD	=	0x00d9
_RFST	=	0x00e1
_RFIRQF0	=	0x00e9
_PERCFG	=	0x00f1
_P0SEL	=	0x00f3
_P0DIR	=	0x00fd
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	.area ISEG    (DATA)
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	.area IABS    (ABS,DATA)
	.area IABS    (ABS,DATA)
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	.area BSEG    (BIT)
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	.area PSEG    (PAG,XDATA)
;--------------------------------------------------------
; uninitialized external ram data
;--------------------------------------------------------
	.area XSEG    (XDATA)
_uart_send_byte_b_10000_6:
	.ds 1
_uart_send_hex_b_10000_8:
	.ds 1
_uart_send_hex_hex_10000_9:
	.ds 17
_uart_puts_s_10000_10:
	.ds 3
_uart_check_cmd_state_10000_13:
	.ds 1
_uart_check_cmd_ch_val_10000_13:
	.ds 1
_uart_check_cmd_c_20000_14:
	.ds 1
_radio_set_channel_ch_10000_21:
	.ds 1
_radio_sniffer_init_channel_10000_23:
	.ds 1
_main_pkt_len_10000_26:
	.ds 1
_main_pkt_buf_10000_26:
	.ds 128
_main_dst_short_50001_33:
	.ds 2
_main_dst_offset_50001_33:
	.ds 1
_main_src_short_50002_39:
	.ds 2
_main_src_offset_50002_39:
	.ds 1
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area XABS    (ABS,XDATA)
;--------------------------------------------------------
; initialized external ram data
;--------------------------------------------------------
	.area XISEG   (XDATA)
	.area HOME    (CODE)
	.area GSINIT0 (CODE)
	.area GSINIT1 (CODE)
	.area GSINIT2 (CODE)
	.area GSINIT3 (CODE)
	.area GSINIT4 (CODE)
	.area GSINIT5 (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area CSEG    (CODE)
;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME    (CODE)
__interrupt_vect:
	ljmp	__sdcc_gsinit_startup
; restartable atomic support routines
	.ds	5
sdcc_atomic_exchange_rollback_start::
	nop
	nop
sdcc_atomic_exchange_pdata_impl:
	movx	a, @r0
	mov	r3, a
	mov	a, r2
	movx	@r0, a
	sjmp	sdcc_atomic_exchange_exit
	nop
	nop
sdcc_atomic_exchange_xdata_impl:
	movx	a, @dptr
	mov	r3, a
	mov	a, r2
	movx	@dptr, a
	sjmp	sdcc_atomic_exchange_exit
sdcc_atomic_compare_exchange_idata_impl:
	mov	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	mov	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_pdata_impl:
	movx	a, @r0
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@r0, a
	ret
	nop
sdcc_atomic_compare_exchange_xdata_impl:
	movx	a, @dptr
	cjne	a, ar2, .+#5
	mov	a, r3
	movx	@dptr, a
	ret
sdcc_atomic_exchange_rollback_end::

sdcc_atomic_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_exchange_pdata_impl
sdcc_atomic_exchange_idata_impl:
	mov	a, r2
	xch	a, @r0
	mov	dpl, a
	ret
sdcc_atomic_exchange_exit:
	mov	dpl, r3
	ret
sdcc_atomic_compare_exchange_gptr_impl::
	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
	mov	r0, dpl
	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
	sjmp	sdcc_atomic_compare_exchange_idata_impl
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME    (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area GSINIT  (CODE)
	.globl __sdcc_gsinit_startup
	.globl __sdcc_program_startup
	.globl __start__stack
	.globl __mcs51_genXINIT
	.globl __mcs51_genXRAMCLEAR
	.globl __mcs51_genRAMCLEAR
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_check_cmd'
;------------------------------------------------------------
;state         Allocated with name '_uart_check_cmd_state_10000_13'
;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_13'
;c             Allocated with name '_uart_check_cmd_c_20000_14'
;------------------------------------------------------------
;	sniffer_v1.c:96: static uint8_t state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_13
	clr	a
	movx	@dptr,a
;	sniffer_v1.c:97: static uint8_t ch_val = 0;
	mov	dptr,#_uart_check_cmd_ch_val_10000_13
	movx	@dptr,a
	.area GSFINAL (CODE)
	ljmp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME    (CODE)
	.area HOME    (CODE)
__sdcc_program_startup:
	ljmp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CSEG    (CODE)
;------------------------------------------------------------
;Allocation info for local variables in function 'clock_init'
;------------------------------------------------------------
;	sniffer_v1.c:54: void clock_init(void) {
;	-----------------------------------------
;	 function clock_init
;	-----------------------------------------
_clock_init:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
;	sniffer_v1.c:55: CLKCONCMD &= ~0x40; // Выбор 32 MHz XOSC
	anl	_CLKCONCMD,#0xbf
;	sniffer_v1.c:56: while (CLKCONSTA & 0x40); // Ожидание стабилизации
00101$:
	mov	a,_CLKCONSTA
	jb	acc.6,00101$
;	sniffer_v1.c:57: CLKCONCMD &= ~0x47;  // Делитель 1 (32 МГц)
	anl	_CLKCONCMD,#0xb8
;	sniffer_v1.c:58: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_init'
;------------------------------------------------------------
;	sniffer_v1.c:62: void uart_init(void) {
;	-----------------------------------------
;	 function uart_init
;	-----------------------------------------
_uart_init:
;	sniffer_v1.c:64: PERCFG &= ~0x01; // UART0 на Alt. 1 (P0_2, P0_3)
	anl	_PERCFG,#0xfe
;	sniffer_v1.c:65: P0SEL |= (1 << 2) | (1 << 3);    // Настроить P0.2 и P0.3 как периферию
	orl	_P0SEL,#0x0c
;	sniffer_v1.c:66: P0DIR |= (1 << 3);               // P0.3 (TX) на выход
	orl	_P0DIR,#0x08
;	sniffer_v1.c:67: P0DIR &= ~(1 << 2);              // P0.2 (RX) на вход
	anl	_P0DIR,#0xfb
;	sniffer_v1.c:70: U0CSR |= 0x80; // Режим UART (вместо SPI)
	orl	_U0CSR,#0x80
;	sniffer_v1.c:71: U0GCR = (U0GCR & ~0x1F) | 11;    // Младший бит первый (LSB), экспонента = 11
	mov	a,#0xe0
	anl	a,_U0GCR
	orl	a,#0x0b
	mov	_U0GCR,a
;	sniffer_v1.c:73: U0BAUD = 216;
	mov	_U0BAUD,#0xd8
;	sniffer_v1.c:74: U0UCR = 0x02; // 8 бит данных, без чётности, 1 стоп-бит, высокий уровень стопа
	mov	_U0UCR,#0x02
;	sniffer_v1.c:75: U0CSR |= 0x40;   // Разрешить прием (RE = 1)
	orl	_U0CSR,#0x40
;	sniffer_v1.c:76: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_send_byte'
;------------------------------------------------------------
;b             Allocated with name '_uart_send_byte_b_10000_6'
;------------------------------------------------------------
;	sniffer_v1.c:78: void uart_send_byte(uint8_t b) {
;	-----------------------------------------
;	 function uart_send_byte
;	-----------------------------------------
_uart_send_byte:
	mov	a,dpl
	mov	dptr,#_uart_send_byte_b_10000_6
	movx	@dptr,a
;	sniffer_v1.c:79: U0DBUF = b;
	movx	a,@dptr
	mov	_U0DBUF,a
;	sniffer_v1.c:80: while (!(U0CSR & 0x02)); // Ждем TX_BYTE
00101$:
	mov	a,_U0CSR
	jnb	acc.1,00101$
;	sniffer_v1.c:81: U0CSR &= ~0x02;
	anl	_U0CSR,#0xfd
;	sniffer_v1.c:82: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_send_hex'
;------------------------------------------------------------
;b             Allocated with name '_uart_send_hex_b_10000_8'
;hex           Allocated with name '_uart_send_hex_hex_10000_9'
;------------------------------------------------------------
;	sniffer_v1.c:84: void uart_send_hex(uint8_t b) {
;	-----------------------------------------
;	 function uart_send_hex
;	-----------------------------------------
_uart_send_hex:
	mov	a,dpl
	mov	dptr,#_uart_send_hex_b_10000_8
	movx	@dptr,a
;	sniffer_v1.c:85: const char hex[] = "0123456789ABCDEF";
	mov	dptr,#_uart_send_hex_hex_10000_9
	mov	a,#0x30
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0001)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0002)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0003)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0004)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0005)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0006)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0007)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0008)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0009)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000a)
	mov	a,#0x41
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000b)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000c)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000d)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000e)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000f)
	inc	a
	movx	@dptr,a
	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0010)
	clr	a
	movx	@dptr,a
;	sniffer_v1.c:86: uart_send_byte(hex[(b >> 4) & 0x0F]);
	mov	dptr,#_uart_send_hex_b_10000_8
	movx	a,@dptr
	mov	r7,a
	swap	a
	anl	a,#0x0f
	add	a, #_uart_send_hex_hex_10000_9
	mov	dpl,a
	clr	a
	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar7
	lcall	_uart_send_byte
	pop	ar7
;	sniffer_v1.c:87: uart_send_byte(hex[b & 0x0F]);
	mov	a,#0x0f
	anl	a,r7
	add	a, #_uart_send_hex_hex_10000_9
	mov	dpl,a
	clr	a
	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
;	sniffer_v1.c:88: }
	ljmp	_uart_send_byte
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_puts'
;------------------------------------------------------------
;s             Allocated with name '_uart_puts_s_10000_10'
;------------------------------------------------------------
;	sniffer_v1.c:90: void uart_puts(const char *s) {
;	-----------------------------------------
;	 function uart_puts
;	-----------------------------------------
_uart_puts:
	mov	r7,b
	mov	r6,dph
	mov	a,dpl
	mov	dptr,#_uart_puts_s_10000_10
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:91: while (*s) uart_send_byte(*s++);
	mov	dptr,#_uart_puts_s_10000_10
	movx	a,@dptr
	mov	r5,a
	inc	dptr
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
00101$:
	mov	dpl,r5
	mov	dph,r6
	mov	b,r7
	lcall	__gptrget
	mov	r4,a
	jz	00108$
	inc	r5
	cjne	r5,#0x00,00120$
	inc	r6
00120$:
	mov	dptr,#_uart_puts_s_10000_10
	mov	a,r5
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	mov	dpl, r4
	push	ar7
	push	ar6
	push	ar5
	lcall	_uart_send_byte
	pop	ar5
	pop	ar6
	pop	ar7
	sjmp	00101$
00108$:
	mov	dptr,#_uart_puts_s_10000_10
	mov	a,r5
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:92: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_check_cmd'
;------------------------------------------------------------
;state         Allocated with name '_uart_check_cmd_state_10000_13'
;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_13'
;c             Allocated with name '_uart_check_cmd_c_20000_14'
;------------------------------------------------------------
;	sniffer_v1.c:95: void uart_check_cmd(void) {
;	-----------------------------------------
;	 function uart_check_cmd
;	-----------------------------------------
_uart_check_cmd:
;	sniffer_v1.c:99: if (U0CSR & 0x04) { // RX_BYTE готов
	mov	a,_U0CSR
	jb	acc.2,00177$
	ret
00177$:
;	sniffer_v1.c:100: char c = U0DBUF;
	mov	dptr,#_uart_check_cmd_c_20000_14
	mov	a,_U0DBUF
	movx	@dptr,a
;	sniffer_v1.c:101: if (c == 'c' || c == 'C') {
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x63,00178$
	sjmp	00115$
00178$:
	cjne	r7,#0x43,00116$
00115$:
;	sniffer_v1.c:102: state = 1;
	mov	dptr,#_uart_check_cmd_state_10000_13
	mov	a,#0x01
	movx	@dptr,a
;	sniffer_v1.c:103: ch_val = 0;
	mov	dptr,#_uart_check_cmd_ch_val_10000_13
	clr	a
	movx	@dptr,a
	ret
00116$:
;	sniffer_v1.c:104: } else if (state == 1 && c >= '0' && c <= '9') {
	mov	dptr,#_uart_check_cmd_state_10000_13
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x01,00181$
	mov	a,r6
	sjmp	00182$
00181$:
	clr	a
00182$:
	mov	r6,a
	jz	00111$
	cjne	r7,#0x30,00184$
00184$:
	jc	00111$
	mov	a,r7
	add	a,#0xff - 0x39
	jc	00111$
;	sniffer_v1.c:105: ch_val = ch_val * 10 + (c - '0');
	mov	dptr,#_uart_check_cmd_ch_val_10000_13
	movx	a,@dptr
	mov	b,#0x0a
	mul	ab
	mov	r5,a
	mov	a,r7
	add	a,#0xd0
	add	a, r5
	movx	@dptr,a
	ret
00111$:
;	sniffer_v1.c:106: } else if (state == 1 && (c == '\r' || c == '\n')) {
	mov	a,r6
	jz	00106$
	mov	dptr,#_uart_check_cmd_c_20000_14
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x0d,00188$
	sjmp	00105$
00188$:
	cjne	r7,#0x0a,00106$
00105$:
;	sniffer_v1.c:107: if (ch_val >= 11 && ch_val <= 26) {
	mov	dptr,#_uart_check_cmd_ch_val_10000_13
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x0b,00191$
00191$:
	jc	00102$
	mov	a,r7
	add	a,#0xff - 0x1a
	jc	00102$
;	sniffer_v1.c:108: radio_set_channel(ch_val);
	mov	dpl, r7
	lcall	_radio_set_channel
;	sniffer_v1.c:109: uart_puts("CH SET: ");
	mov	dptr,#___str_1
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_v1.c:110: uart_send_hex(ch_val);
	mov	dptr,#_uart_check_cmd_ch_val_10000_13
	movx	a,@dptr
	mov	dpl,a
	lcall	_uart_send_hex
;	sniffer_v1.c:111: uart_puts("\r\n");
	mov	dptr,#___str_2
	mov	b, #0x80
	lcall	_uart_puts
	sjmp	00103$
00102$:
;	sniffer_v1.c:113: uart_puts("ERR CH (11-26)\r\n");
	mov	dptr,#___str_3
	mov	b, #0x80
	lcall	_uart_puts
00103$:
;	sniffer_v1.c:115: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_13
	clr	a
	movx	@dptr,a
	ret
00106$:
;	sniffer_v1.c:117: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_13
	clr	a
	movx	@dptr,a
;	sniffer_v1.c:120: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'radio_set_channel'
;------------------------------------------------------------
;ch            Allocated with name '_radio_set_channel_ch_10000_21'
;------------------------------------------------------------
;	sniffer_v1.c:125: void radio_set_channel(uint8_t ch) {
;	-----------------------------------------
;	 function radio_set_channel
;	-----------------------------------------
_radio_set_channel:
	mov	a,dpl
	mov	dptr,#_radio_set_channel_ch_10000_21
	movx	@dptr,a
;	sniffer_v1.c:126: if (ch < 11 || ch > 26) return;
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x0b,00112$
00112$:
	jc	00101$
	mov	a,r7
	add	a,#0xff - 0x1a
	jnc	00102$
00101$:
	ret
00102$:
;	sniffer_v1.c:127: RFST = ISRFOFF;
	mov	_RFST,#0xef
;	sniffer_v1.c:131: FREQCTRL = 11 + 5 * (ch - 11);
	mov	a,r7
	add	a,#0xf5
	mov	b,#0x05
	mul	ab
	add	a, #0x0b
	mov	dptr,#0x618f
	movx	@dptr,a
;	sniffer_v1.c:134: RFST = ISFLUSHRX;
	mov	_RFST,#0xed
;	sniffer_v1.c:135: RFST = ISRXON;
	mov	_RFST,#0xe3
;	sniffer_v1.c:136: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'radio_sniffer_init'
;------------------------------------------------------------
;channel       Allocated with name '_radio_sniffer_init_channel_10000_23'
;------------------------------------------------------------
;	sniffer_v1.c:138: void radio_sniffer_init(uint8_t channel) {
;	-----------------------------------------
;	 function radio_sniffer_init
;	-----------------------------------------
_radio_sniffer_init:
	mov	a,dpl
	mov	dptr,#_radio_sniffer_init_channel_10000_23
	movx	@dptr,a
;	sniffer_v1.c:140: FRMCTRL0 |= 0x60; // AUTOCRC = 1 (аппаратная проверка CRC, в буфере заменяется на RSSI/LQI)
	mov	dptr,#0x6189
	movx	a,@dptr
	orl	a,#0x60
	movx	@dptr,a
;	sniffer_v1.c:141: AGCCTRL1 = 0x15;
	mov	dptr,#0x61b2
	mov	a,#0x15
	movx	@dptr,a
;	sniffer_v1.c:142: FSCAL1 = 0x00;
	mov	dptr,#0x61ae
	clr	a
	movx	@dptr,a
;	sniffer_v1.c:145: FRMFILT0 = 0x00; // Отключить фильтрацию пакетов (режим сниффера)
	mov	dptr,#0x6180
	movx	@dptr,a
;	sniffer_v1.c:146: FRMFILT1 = 0x00;
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:147: FRMCTRL0 &= ~0x20; // AUTOACK = 0
	mov	dptr,#0x6189
	movx	a,@dptr
	anl	a,#0xdf
	movx	@dptr,a
;	sniffer_v1.c:149: radio_set_channel(channel);
	mov	dptr,#_radio_sniffer_init_channel_10000_23
	movx	a,@dptr
	mov	dpl,a
;	sniffer_v1.c:150: }
	ljmp	_radio_set_channel
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;pkt_len       Allocated with name '_main_pkt_len_10000_26'
;i             Allocated with name '_main_i_10000_26'
;pkt_buf       Allocated with name '_main_pkt_buf_10000_26'
;fcf           Allocated with name '_main_fcf_50000_32'
;seq_num       Allocated with name '_main_seq_num_50000_32'
;pan_id_comp   Allocated with name '_main_pan_id_comp_50000_32'
;dest_addr_mode Allocated with name '_main_dest_addr_mode_50000_32'
;src_addr_mode Allocated with name '_main_src_addr_mode_50000_32'
;offset        Allocated with name '_main_offset_50000_32'
;dst_short     Allocated with name '_main_dst_short_50001_33'
;dst_offset    Allocated with name '_main_dst_offset_50001_33'
;src_short     Allocated with name '_main_src_short_50002_39'
;src_offset    Allocated with name '_main_src_offset_50002_39'
;------------------------------------------------------------
;	sniffer_v1.c:152: void main(void) {
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	sniffer_v1.c:156: clock_init();
	lcall	_clock_init
;	sniffer_v1.c:157: uart_init();  
	lcall	_uart_init
;	sniffer_v1.c:159: radio_sniffer_init(11);
	mov	dpl, #0x0b
	lcall	_radio_sniffer_init
;	sniffer_v1.c:161: while (1) {
00143$:
;	sniffer_v1.c:162: uart_check_cmd();
	lcall	_uart_check_cmd
;	sniffer_v1.c:165: if (RFIRQF0 & 0x40) {  // RXPKTDONE (bit 6)
	mov	a,_RFIRQF0
	jnb	acc.6,00143$
;	sniffer_v1.c:166: RFIRQF0 &= ~0x40;
	anl	_RFIRQF0,#0xbf
;	sniffer_v1.c:167: S1CON = 0x00; // Сбрасываем RFIF_1 и RFIF_0
	mov	_S1CON,#0x00
;	sniffer_v1.c:169: if (RXFIFOCNT > 0) { // Проверка, что в буфере что-то есть
	mov	dptr,#0x619b
	movx	a,@dptr
	jz	00143$
;	sniffer_v1.c:170: pkt_len = RFD; // Первый байт в FIFO — длина пакета
	mov	dptr,#_main_pkt_len_10000_26
	mov	a,_RFD
	movx	@dptr,a
;	sniffer_v1.c:172: for (i = 0; i < pkt_len; i++) {
	movx	a,@dptr
	mov	r7,a
	mov	r6,#0x00
00146$:
	clr	c
	mov	a,r6
	subb	a,r7
	jnc	00103$
;	sniffer_v1.c:174: if (RXFIFOCNT > 0) pkt_buf[i] = RFD;
	mov	dptr,#0x619b
	movx	a,@dptr
	jz	00147$
	mov	a,r6
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	clr	a
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	mov	a,_RFD
	movx	@dptr,a
00147$:
;	sniffer_v1.c:172: for (i = 0; i < pkt_len; i++) {
	inc	r6
	sjmp	00146$
00103$:
;	sniffer_v1.c:186: uart_send_hex(pkt_len);
	mov	dpl, r7
	push	ar7
	lcall	_uart_send_hex
;	sniffer_v1.c:187: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar7
;	sniffer_v1.c:190: if (pkt_len >= 10) { 
	cjne	r7,#0x0a,00301$
00301$:
	jnc	00302$
	ljmp	00177$
00302$:
;	sniffer_v1.c:191: uint16_t fcf = pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
	mov	dptr,#_main_pkt_buf_10000_26
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0001)
	movx	a,@dptr
	mov	r5,a
	clr	a
	mov	r6,a
	mov	r4,a
	mov	a,r7
	orl	ar6,a
	mov	a,r4
	orl	ar5,a
;	sniffer_v1.c:192: uint8_t seq_num  = pkt_buf[2];
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0002)
	movx	a,@dptr
	mov	r7,a
;	sniffer_v1.c:194: uint8_t pan_id_comp   = (fcf >> 6) & 0x01;  // Бит 6: PAN ID Compression
	mov	a,r6
	rl	a
	rl	a
	anl	a,#0x01
	mov	r4,a
;	sniffer_v1.c:195: uint8_t dest_addr_mode = (fcf >> 10) & 0x03; // Биты 10-11: Dest Addr Mode
	mov	a,r5
	rr	a
	rr	a
	anl	a,#0x3f
	mov	r2,a
	mov	a,#0x03
	anl	a,r2
	mov	r3,a
;	sniffer_v1.c:196: uint8_t src_addr_mode  = (fcf >> 14) & 0x03; // Биты 14-15: Src Addr Mode
	mov	a,r5
	rl	a
	rl	a
	anl	a,#0x03
	mov	r6,a
	anl	ar6,#0x03
;	sniffer_v1.c:220: uart_send_hex(seq_num);
	mov	dpl, r7
	push	ar6
	push	ar4
	push	ar3
	lcall	_uart_send_hex
;	sniffer_v1.c:221: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar3
	pop	ar4
	pop	ar6
;	sniffer_v1.c:223: uint16_t dst_short = 0;
	mov	dptr,#_main_dst_short_50001_33
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:224: uint8_t dst_offset = 4; // Начинаем сразу после seq_num
	mov	dptr,#_main_dst_offset_50001_33
	mov	a,#0x04
	movx	@dptr,a
;	sniffer_v1.c:226: if (dest_addr_mode != 0) {
	mov	a,r3
	jz	00110$
;	sniffer_v1.c:228: dst_offset += 2; 
	mov	dptr,#_main_dst_offset_50001_33
	mov	a,#0x06
	movx	@dptr,a
;	sniffer_v1.c:230: if (dest_addr_mode == 2) { // Short Address
	cjne	r3,#0x02,00107$
;	sniffer_v1.c:231: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0006)
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0007)
	movx	a,@dptr
	mov	r2,a
	mov	r5,#0x00
	mov	ar1,r7
	mov	r7,#0x00
	mov	dptr,#_main_dst_short_50001_33
	mov	a,r5
	orl	a,r1
	movx	@dptr,a
	mov	a,r2
	orl	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:232: dst_offset += 2;
	mov	dptr,#_main_dst_offset_50001_33
	mov	a,#0x08
	movx	@dptr,a
	sjmp	00110$
00107$:
;	sniffer_v1.c:233: } else if (dest_addr_mode == 3) { // Extended Address
	cjne	r3,#0x03,00110$
;	sniffer_v1.c:235: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0006)
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0007)
	movx	a,@dptr
	mov	r2,a
	mov	r5,#0x00
	mov	ar1,r7
	mov	r7,#0x00
	mov	dptr,#_main_dst_short_50001_33
	mov	a,r5
	orl	a,r1
	movx	@dptr,a
	mov	a,r2
	orl	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:236: dst_offset += 8;
	mov	dptr,#_main_dst_offset_50001_33
	mov	a,#0x0e
	movx	@dptr,a
00110$:
;	sniffer_v1.c:240: if (dest_addr_mode == 0) {
	mov	a,r3
	jnz	00112$
;	sniffer_v1.c:241: uart_puts("no_dst");
	mov	dptr,#___str_4
	mov	b, #0x80
	push	ar6
	push	ar4
	push	ar3
	lcall	_uart_puts
	pop	ar3
	pop	ar4
	pop	ar6
	sjmp	00113$
00112$:
;	sniffer_v1.c:243: uart_send_hex(dst_short >> 8); 
	mov	dptr,#_main_dst_short_50001_33
	movx	a,@dptr
	mov	r5,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dpl,a
	push	ar7
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
	pop	ar7
;	sniffer_v1.c:244: uart_send_hex(dst_short & 0xFF);
	mov	dpl, r5
	push	ar6
	push	ar4
	push	ar3
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar6
00113$:
;	sniffer_v1.c:247: uart_send_byte('|');
	mov	dpl, #0x7c
	push	ar6
	push	ar4
	push	ar3
	lcall	_uart_send_byte
	pop	ar3
	pop	ar4
	pop	ar6
;	sniffer_v1.c:249: uint16_t src_short = 0;
	mov	dptr,#_main_src_short_50002_39
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:250: uint8_t src_offset = dst_offset; // Начинаем там, где закончили с DST
	mov	dptr,#_main_dst_offset_50001_33
	movx	a,@dptr
	mov	dptr,#_main_src_offset_50002_39
	movx	@dptr,a
;	sniffer_v1.c:252: if (src_addr_mode != 0) {
	mov	a,r6
	jz	00123$
;	sniffer_v1.c:255: if (!(dest_addr_mode != 0 && pan_id_comp == 1)) {
	mov	a,r3
	jz	00114$
	cjne	r4,#0x01,00311$
	sjmp	00115$
00311$:
00114$:
;	sniffer_v1.c:256: src_offset += 2; // Пропускаем Src PAN ID
	mov	dptr,#_main_src_offset_50002_39
	movx	a,@dptr
	add	a,#0x02
	movx	@dptr,a
00115$:
;	sniffer_v1.c:259: if (src_addr_mode == 2) { // Short Address
	cjne	r6,#0x02,00120$
;	sniffer_v1.c:260: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
	mov	dptr,#_main_src_offset_50002_39
	movx	a,@dptr
	mov	r7,a
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	clr	a
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r5,a
	mov	r4,#0x00
	inc	r7
	cjne	r7,#0x00,00314$
	inc	r4
00314$:
	mov	a,r7
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	mov	a,r4
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r4,a
	mov	r7,#0x00
	mov	r3,#0x00
	mov	dptr,#_main_src_short_50002_39
	mov	a,r7
	orl	a,r5
	movx	@dptr,a
	mov	a,r4
	orl	a,r3
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:261: src_offset += 2;
	sjmp	00123$
00120$:
;	sniffer_v1.c:262: } else if (src_addr_mode == 3) { // Extended Address
	cjne	r6,#0x03,00123$
;	sniffer_v1.c:263: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
	mov	dptr,#_main_src_offset_50002_39
	movx	a,@dptr
	mov	r7,a
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	clr	a
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r5,a
	mov	r4,#0x00
	inc	r7
	cjne	r7,#0x00,00317$
	inc	r4
00317$:
	mov	a,r7
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	mov	a,r4
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r4,a
	mov	r7,#0x00
	mov	r3,#0x00
	mov	dptr,#_main_src_short_50002_39
	mov	a,r7
	orl	a,r5
	movx	@dptr,a
	mov	a,r4
	orl	a,r3
	inc	dptr
	movx	@dptr,a
;	sniffer_v1.c:264: src_offset += 8;
00123$:
;	sniffer_v1.c:268: if (src_addr_mode == 0) {
	mov	a,r6
	jnz	00125$
;	sniffer_v1.c:269: uart_puts("no_src");
	mov	dptr,#___str_5
	mov	b, #0x80
	lcall	_uart_puts
	sjmp	00126$
00125$:
;	sniffer_v1.c:271: uart_send_hex(src_short >> 8); 
	mov	dptr,#_main_src_short_50002_39
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dpl,a
	push	ar7
	push	ar6
	lcall	_uart_send_hex
	pop	ar6
	pop	ar7
;	sniffer_v1.c:272: uart_send_hex(src_short & 0xFF);
	mov	dpl, r6
	lcall	_uart_send_hex
00126$:
;	sniffer_v1.c:275: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
;	sniffer_v1.c:278: for (i = 0; i < pkt_len; i++) {
	mov	dptr,#_main_pkt_len_10000_26
	movx	a,@dptr
	mov	r7,a
	mov	r6,#0x00
00149$:
	clr	c
	mov	a,r6
	subb	a,r7
	jc	00319$
	ljmp	00135$
00319$:
;	sniffer_v1.c:279: uart_send_hex(pkt_buf[i]);
	mov	a,r6
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	clr	a
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar7
	push	ar6
	lcall	_uart_send_hex
	pop	ar6
	pop	ar7
;	sniffer_v1.c:280: if (i < pkt_len - 1) uart_send_byte(':');
	mov	ar4,r7
	mov	r5,#0x00
	dec	r4
	cjne	r4,#0xff,00320$
	dec	r5
00320$:
	mov	ar2,r6
	mov	r3,#0x00
	clr	c
	mov	a,r2
	subb	a,r4
	mov	a,r3
	xrl	a,#0x80
	mov	b,r5
	xrl	b,#0x80
	subb	a,b
	jnc	00150$
	mov	dpl, #0x3a
	push	ar7
	push	ar6
	lcall	_uart_send_byte
	pop	ar6
	pop	ar7
00150$:
;	sniffer_v1.c:278: for (i = 0; i < pkt_len; i++) {
	inc	r6
;	sniffer_v1.c:284: for (i = 0; i < pkt_len; i++) {
	sjmp	00149$
00177$:
	mov	dptr,#_main_pkt_len_10000_26
	movx	a,@dptr
	mov	r7,a
	mov	r6,#0x00
00152$:
	clr	c
	mov	a,r6
	subb	a,r7
	jnc	00135$
;	sniffer_v1.c:285: uart_send_hex(pkt_buf[i]);
	mov	a,r6
	add	a, #_main_pkt_buf_10000_26
	mov	dpl,a
	clr	a
	addc	a, #(_main_pkt_buf_10000_26 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar7
	push	ar6
	lcall	_uart_send_hex
	pop	ar6
	pop	ar7
;	sniffer_v1.c:286: if (i < pkt_len - 1) uart_send_byte(':');
	mov	ar4,r7
	mov	r5,#0x00
	dec	r4
	cjne	r4,#0xff,00323$
	dec	r5
00323$:
	mov	ar2,r6
	mov	r3,#0x00
	clr	c
	mov	a,r2
	subb	a,r4
	mov	a,r3
	xrl	a,#0x80
	mov	b,r5
	xrl	b,#0x80
	subb	a,b
	jnc	00153$
	mov	dpl, #0x3a
	push	ar7
	push	ar6
	lcall	_uart_send_byte
	pop	ar6
	pop	ar7
00153$:
;	sniffer_v1.c:284: for (i = 0; i < pkt_len; i++) {
	inc	r6
	sjmp	00152$
00135$:
;	sniffer_v1.c:290: uart_puts("\r\n");
	mov	dptr,#___str_2
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_v1.c:293: if (RXFIFOCNT > 0) { // Чтобы не очищать пустой буфер
	mov	dptr,#0x619b
	movx	a,@dptr
	jnz	00325$
	ljmp	00143$
00325$:
;	sniffer_v1.c:294: RFST = ISFLUSHRX;
	mov	_RFST,#0xed
;	sniffer_v1.c:297: RFST = ISFLUSHRX; 
	mov	_RFST,#0xed
;	sniffer_v1.c:302: }
	ljmp	00143$
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area CONST   (CODE)
___str_1:
	.ascii "CH SET: "
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_2:
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_3:
	.ascii "ERR CH (11-26)"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_4:
	.ascii "no_dst"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_5:
	.ascii "no_src"
	.db 0x00
	.area CSEG    (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)

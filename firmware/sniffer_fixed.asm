;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.0 #15242 (Linux)
;--------------------------------------------------------
	.module sniffer_fixed
	
	.optsdcc -mmcs51 --model-large
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _handle_packet
	.globl _rferr_check
	.globl _radio_sniffer_init
	.globl _uart_check_cmd
	.globl _uart_puts
	.globl _uart_send_hex16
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
	.globl _S1CON
	.globl _RFERRF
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
_RFERRF	=	0x00bf
_S1CON	=	0x009b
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
_handle_packet_sloc0_1_0:
	.ds 1
_handle_packet_sloc1_1_0:
	.ds 1
_handle_packet_sloc2_1_0:
	.ds 1
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
_pan_pass_filter_sloc0_1_0:
	.ds 1
_pan_pass_filter_sloc1_1_0:
	.ds 3
_pan_pass_filter_sloc2_1_0:
	.ds 2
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
_g_channel:
	.ds 1
_g_pan_filter:
	.ds 2
_g_raw_mode:
	.ds 1
_uart_send_byte_b_10000_6:
	.ds 1
_uart_send_hex_b_10000_8:
	.ds 1
_uart_send_hex_hex_10000_9:
	.ds 17
_uart_send_hex16_v_10000_10:
	.ds 2
_uart_puts_s_10000_12:
	.ds 3
_uart_check_cmd_state_10000_15:
	.ds 1
_uart_check_cmd_ch_val_10000_15:
	.ds 1
_uart_check_cmd_pan_nibbles_10000_15:
	.ds 1
_uart_check_cmd_pan_val_10000_15:
	.ds 2
_uart_check_cmd_c_10001_16:
	.ds 1
_uart_check_cmd_d_20001_23:
	.ds 1
_radio_set_channel_ch_10000_31:
	.ds 1
_pan_pass_filter_PARM_2:
	.ds 1
_pan_pass_filter_b_10000_35:
	.ds 3
_pan_pass_filter_o_10002_38:
	.ds 1
_handle_packet_pkt_buf_10000_45:
	.ds 128
_handle_packet_dst_offset_10002_53:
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
;state         Allocated with name '_uart_check_cmd_state_10000_15'
;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_15'
;pan_nibbles   Allocated with name '_uart_check_cmd_pan_nibbles_10000_15'
;pan_val       Allocated with name '_uart_check_cmd_pan_val_10000_15'
;c             Allocated with name '_uart_check_cmd_c_10001_16'
;d             Allocated with name '_uart_check_cmd_d_20001_23'
;------------------------------------------------------------
;	sniffer_fixed.c:193: static uint8_t state = 0;        /* 0=нет, 1=канал, 2=pan */
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:194: static uint8_t ch_val = 0;
	mov	dptr,#_uart_check_cmd_ch_val_10000_15
	movx	@dptr,a
;	sniffer_fixed.c:195: static uint8_t pan_nibbles = 0;
	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
	movx	@dptr,a
;	sniffer_fixed.c:196: static uint16_t pan_val = 0;
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	movx	@dptr,a
	inc	dptr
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
;	sniffer_fixed.c:143: void clock_init(void) {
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
;	sniffer_fixed.c:144: CLKCONCMD &= ~0x40;              /* 32 MHz XOSC */
	anl	_CLKCONCMD,#0xbf
;	sniffer_fixed.c:145: while (CLKCONSTA & 0x40);
00101$:
	mov	a,_CLKCONSTA
	jb	acc.6,00101$
;	sniffer_fixed.c:146: CLKCONCMD &= ~0x47;              /* делитель 1 */
	anl	_CLKCONCMD,#0xb8
;	sniffer_fixed.c:147: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_init'
;------------------------------------------------------------
;	sniffer_fixed.c:149: void uart_init(void) {
;	-----------------------------------------
;	 function uart_init
;	-----------------------------------------
_uart_init:
;	sniffer_fixed.c:150: PERCFG &= ~0x01;                 /* UART0 alt 1: P0.2 RX, P0.3 TX */
	anl	_PERCFG,#0xfe
;	sniffer_fixed.c:151: P0SEL |= (1 << 2) | (1 << 3);
	orl	_P0SEL,#0x0c
;	sniffer_fixed.c:152: P0DIR |= (1 << 3);
	orl	_P0DIR,#0x08
;	sniffer_fixed.c:153: P0DIR &= ~(1 << 2);
	anl	_P0DIR,#0xfb
;	sniffer_fixed.c:155: U0CSR |= 0x80;                   /* UART mode */
	orl	_U0CSR,#0x80
;	sniffer_fixed.c:156: U0GCR = (U0GCR & ~0x1F) | 11;
	mov	a,#0xe0
	anl	a,_U0GCR
	orl	a,#0x0b
	mov	_U0GCR,a
;	sniffer_fixed.c:157: U0BAUD = 216;                    /* 115200 @ 32 MHz */
	mov	_U0BAUD,#0xd8
;	sniffer_fixed.c:158: U0UCR = 0x02;                    /* 8N1 */
	mov	_U0UCR,#0x02
;	sniffer_fixed.c:159: U0CSR |= 0x40;                   /* RX enable */
	orl	_U0CSR,#0x40
;	sniffer_fixed.c:160: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_send_byte'
;------------------------------------------------------------
;b             Allocated with name '_uart_send_byte_b_10000_6'
;------------------------------------------------------------
;	sniffer_fixed.c:168: void uart_send_byte(uint8_t b) {
;	-----------------------------------------
;	 function uart_send_byte
;	-----------------------------------------
_uart_send_byte:
	mov	a,dpl
	mov	dptr,#_uart_send_byte_b_10000_6
	movx	@dptr,a
;	sniffer_fixed.c:169: U0DBUF = b;
	movx	a,@dptr
	mov	_U0DBUF,a
;	sniffer_fixed.c:170: while (!(U0CSR & 0x02));
00101$:
	mov	a,_U0CSR
	jnb	acc.1,00101$
;	sniffer_fixed.c:171: U0CSR &= ~0x02;
	anl	_U0CSR,#0xfd
;	sniffer_fixed.c:172: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_send_hex'
;------------------------------------------------------------
;b             Allocated with name '_uart_send_hex_b_10000_8'
;hex           Allocated with name '_uart_send_hex_hex_10000_9'
;------------------------------------------------------------
;	sniffer_fixed.c:175: void uart_send_hex(uint8_t b) {
;	-----------------------------------------
;	 function uart_send_hex
;	-----------------------------------------
_uart_send_hex:
	mov	a,dpl
	mov	dptr,#_uart_send_hex_b_10000_8
	movx	@dptr,a
;	sniffer_fixed.c:176: const char hex[] = "0123456789ABCDEF";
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
;	sniffer_fixed.c:177: uart_send_byte(hex[(b >> 4) & 0x0F]);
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
;	sniffer_fixed.c:178: uart_send_byte(hex[b & 0x0F]);
	mov	a,#0x0f
	anl	a,r7
	add	a, #_uart_send_hex_hex_10000_9
	mov	dpl,a
	clr	a
	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
;	sniffer_fixed.c:179: }
	ljmp	_uart_send_byte
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_send_hex16'
;------------------------------------------------------------
;v             Allocated with name '_uart_send_hex16_v_10000_10'
;------------------------------------------------------------
;	sniffer_fixed.c:181: void uart_send_hex16(uint16_t v) {
;	-----------------------------------------
;	 function uart_send_hex16
;	-----------------------------------------
_uart_send_hex16:
	mov	r7,dph
	mov	a,dpl
	mov	dptr,#_uart_send_hex16_v_10000_10
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:182: uart_send_hex((uint8_t)(v >> 8));
	mov	dptr,#_uart_send_hex16_v_10000_10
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
;	sniffer_fixed.c:183: uart_send_hex((uint8_t)v);
	mov	dpl, r6
;	sniffer_fixed.c:184: }
	ljmp	_uart_send_hex
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_puts'
;------------------------------------------------------------
;s             Allocated with name '_uart_puts_s_10000_12'
;------------------------------------------------------------
;	sniffer_fixed.c:186: void uart_puts(const char *s) {
;	-----------------------------------------
;	 function uart_puts
;	-----------------------------------------
_uart_puts:
	mov	r7,b
	mov	r6,dph
	mov	a,dpl
	mov	dptr,#_uart_puts_s_10000_12
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:187: while (*s) uart_send_byte(*s++);
	mov	dptr,#_uart_puts_s_10000_12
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
	mov	dptr,#_uart_puts_s_10000_12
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
	mov	dptr,#_uart_puts_s_10000_12
	mov	a,r5
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:188: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_check_cmd'
;------------------------------------------------------------
;state         Allocated with name '_uart_check_cmd_state_10000_15'
;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_15'
;pan_nibbles   Allocated with name '_uart_check_cmd_pan_nibbles_10000_15'
;pan_val       Allocated with name '_uart_check_cmd_pan_val_10000_15'
;c             Allocated with name '_uart_check_cmd_c_10001_16'
;d             Allocated with name '_uart_check_cmd_d_20001_23'
;------------------------------------------------------------
;	sniffer_fixed.c:192: void uart_check_cmd(void) {
;	-----------------------------------------
;	 function uart_check_cmd
;	-----------------------------------------
_uart_check_cmd:
;	sniffer_fixed.c:198: if (!(U0CSR & 0x04)) return;     /* RX_BYTE (сбрасывается чтением U0DBUF) */
	mov	a,_U0CSR
	jb	acc.2,00102$
	ret
00102$:
;	sniffer_fixed.c:199: char c = U0DBUF;
	mov	dptr,#_uart_check_cmd_c_10001_16
	mov	a,_U0DBUF
	movx	@dptr,a
;	sniffer_fixed.c:201: if (c == 'c' || c == 'C') { state = 1; ch_val = 0; return; }
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x63,00335$
	sjmp	00103$
00335$:
	cjne	r7,#0x43,00104$
00103$:
	mov	dptr,#_uart_check_cmd_state_10000_15
	mov	a,#0x01
	movx	@dptr,a
	mov	dptr,#_uart_check_cmd_ch_val_10000_15
	clr	a
	movx	@dptr,a
	ret
00104$:
;	sniffer_fixed.c:202: if (c == 'p' || c == 'P') { state = 2; pan_val = 0; pan_nibbles = 0; return; }
	cjne	r7,#0x70,00338$
	sjmp	00106$
00338$:
	cjne	r7,#0x50,00107$
00106$:
	mov	dptr,#_uart_check_cmd_state_10000_15
	mov	a,#0x02
	movx	@dptr,a
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
	movx	@dptr,a
	ret
00107$:
;	sniffer_fixed.c:205: if (state == 0 && (c == 'r' || c == 'R')) {
	mov	dptr,#_uart_check_cmd_state_10000_15
	movx	a,@dptr
	mov	r6,a
	jnz	00110$
	cjne	r7,#0x72,00342$
	sjmp	00109$
00342$:
	cjne	r7,#0x52,00110$
00109$:
;	sniffer_fixed.c:206: g_raw_mode = 1;
	mov	dptr,#_g_raw_mode
	mov	a,#0x01
	movx	@dptr,a
;	sniffer_fixed.c:207: uart_puts("RAW ON\r\n");
	mov	dptr,#___str_1
	mov	b, #0x80
;	sniffer_fixed.c:208: return;
	ljmp	_uart_puts
00110$:
;	sniffer_fixed.c:210: if (state == 0 && (c == 'f' || c == 'F')) {
	mov	a,r6
	jnz	00114$
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x66,00346$
	sjmp	00113$
00346$:
	cjne	r7,#0x46,00114$
00113$:
;	sniffer_fixed.c:211: g_raw_mode = 0;
	mov	dptr,#_g_raw_mode
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:212: uart_puts("FLD ON\r\n");
	mov	dptr,#___str_2
	mov	b, #0x80
;	sniffer_fixed.c:213: return;
	ljmp	_uart_puts
00114$:
;	sniffer_fixed.c:215: if (c == 'i' || c == 'I') {
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x69,00349$
	sjmp	00117$
00349$:
	cjne	r7,#0x49,00118$
00117$:
;	sniffer_fixed.c:216: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:217: uart_puts("CH:");
	mov	dptr,#___str_3
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_fixed.c:218: uart_send_hex(g_channel);
	mov	dptr,#_g_channel
	movx	a,@dptr
	mov	dpl,a
	lcall	_uart_send_hex
;	sniffer_fixed.c:219: uart_puts(" PAN:");
	mov	dptr,#___str_4
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_fixed.c:220: uart_send_hex16(g_pan_filter);
	mov	dptr,#_g_pan_filter
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r5,a
	mov	dpl, r4
	mov	dph, r5
	lcall	_uart_send_hex16
;	sniffer_fixed.c:221: uart_puts(g_raw_mode ? " RAW\r\n" : " FLD\r\n");
	mov	dptr,#_g_raw_mode
	movx	a,@dptr
	jz	00158$
	mov	r4,#___str_5
	mov	r5,#(___str_5 >> 8)
	sjmp	00159$
00158$:
	mov	r4,#___str_6
	mov	r5,#(___str_6 >> 8)
00159$:
	mov	r3,#0x80
	mov	dpl, r4
	mov	dph, r5
	mov	b, r3
;	sniffer_fixed.c:222: return;
	ljmp	_uart_puts
00118$:
;	sniffer_fixed.c:225: if (state == 1 && c >= '0' && c <= '9') {
	cjne	r6,#0x01,00353$
	mov	a,r6
	sjmp	00354$
00353$:
	clr	a
00354$:
	mov	r5,a
	jz	00121$
	cjne	r7,#0x30,00356$
00356$:
	jc	00121$
	mov	a,r7
	add	a,#0xff - 0x39
	jc	00121$
;	sniffer_fixed.c:226: ch_val = ch_val * 10 + (uint8_t)(c - '0');
	mov	dptr,#_uart_check_cmd_ch_val_10000_15
	movx	a,@dptr
	mov	b,#0x0a
	mul	ab
	mov	r4,a
	mov	a,r7
	add	a,#0xd0
	add	a, r4
	movx	@dptr,a
;	sniffer_fixed.c:227: return;
	ret
00121$:
;	sniffer_fixed.c:231: if (state == 2 && c != '\r' && c != '\n') {
	clr	a
	cjne	r6,#0x02,00359$
	inc	a
00359$:
	mov	r7,a
	jnz	00361$
	ljmp	00139$
00361$:
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x0d,00362$
	ljmp	00139$
00362$:
	cjne	r6,#0x0a,00363$
	ljmp	00139$
00363$:
;	sniffer_fixed.c:233: if (c >= '0' && c <= '9')      d = (uint8_t)(c - '0');
	cjne	r6,#0x30,00364$
00364$:
	jc	00133$
	mov	a,r6
	add	a,#0xff - 0x39
	jc	00133$
	mov	a,r6
	add	a,#0xd0
	mov	dptr,#_uart_check_cmd_d_20001_23
	movx	@dptr,a
	sjmp	00134$
00133$:
;	sniffer_fixed.c:234: else if (c >= 'a' && c <= 'f') d = (uint8_t)(c - 'a' + 10);
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x61,00367$
00367$:
	jc	00129$
	mov	a,r6
	add	a,#0xff - 0x66
	jc	00129$
	mov	a,#0xa9
	add	a, r6
	mov	dptr,#_uart_check_cmd_d_20001_23
	movx	@dptr,a
	sjmp	00134$
00129$:
;	sniffer_fixed.c:235: else if (c >= 'A' && c <= 'F') d = (uint8_t)(c - 'A' + 10);
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x41,00370$
00370$:
	jc	00125$
	mov	a,r6
	add	a,#0xff - 0x46
	jc	00125$
	mov	a,#0xc9
	add	a, r6
	mov	dptr,#_uart_check_cmd_d_20001_23
	movx	@dptr,a
	sjmp	00134$
00125$:
;	sniffer_fixed.c:236: else { state = 0; return; }
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
	ret
00134$:
;	sniffer_fixed.c:237: if (pan_nibbles >= 4) { state = 0; uart_puts("ERR PAN (1-4 hex)\r\n"); return; }
	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x04,00373$
00373$:
	jc	00137$
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
	mov	dptr,#___str_7
	mov	b, #0x80
	ljmp	_uart_puts
00137$:
;	sniffer_fixed.c:238: pan_nibbles++;
	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
	mov	a,r6
	inc	a
	movx	@dptr,a
;	sniffer_fixed.c:239: pan_val = (pan_val << 4) | d;
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	swap	a
	anl	a,#0xf0
	xch	a,r4
	swap	a
	xch	a,r4
	xrl	a,r4
	xch	a,r4
	anl	a,#0xf0
	xch	a,r4
	xrl	a,r4
	mov	r6,a
	mov	dptr,#_uart_check_cmd_d_20001_23
	movx	a,@dptr
	mov	r2,a
	mov	r3,#0x00
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	mov	a,r2
	orl	a,r4
	movx	@dptr,a
	mov	a,r3
	orl	a,r6
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:240: return;
	ret
00139$:
;	sniffer_fixed.c:243: if (state == 1 && (c == '\r' || c == '\n')) {
	mov	a,r5
	jz	00147$
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x0d,00376$
	sjmp	00146$
00376$:
	cjne	r6,#0x0a,00147$
00146$:
;	sniffer_fixed.c:244: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:245: if (ch_val >= 11 && ch_val <= 26) {
	mov	dptr,#_uart_check_cmd_ch_val_10000_15
	movx	a,@dptr
	mov	r6,a
	cjne	r6,#0x0b,00379$
00379$:
	jc	00143$
	mov	a,r6
	add	a,#0xff - 0x1a
	jc	00143$
;	sniffer_fixed.c:246: radio_set_channel(ch_val);
	mov	dpl, r6
	lcall	_radio_set_channel
;	sniffer_fixed.c:247: uart_puts("CH SET:");
	mov	dptr,#___str_8
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_fixed.c:248: uart_send_hex(ch_val);
	mov	dptr,#_uart_check_cmd_ch_val_10000_15
	movx	a,@dptr
	mov	dpl,a
	lcall	_uart_send_hex
;	sniffer_fixed.c:249: uart_puts("\r\n");
	mov	dptr,#___str_9
	mov	b, #0x80
	ljmp	_uart_puts
00143$:
;	sniffer_fixed.c:251: uart_puts("ERR CH (11-26)\r\n");
	mov	dptr,#___str_10
	mov	b, #0x80
;	sniffer_fixed.c:253: return;
	ljmp	_uart_puts
00147$:
;	sniffer_fixed.c:255: if (state == 2 && (c == '\r' || c == '\n')) {
	mov	a,r7
	jz	00153$
	mov	dptr,#_uart_check_cmd_c_10001_16
	movx	a,@dptr
	mov	r7,a
	cjne	r7,#0x0d,00383$
	sjmp	00152$
00383$:
	cjne	r7,#0x0a,00153$
00152$:
;	sniffer_fixed.c:256: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:257: if (pan_nibbles == 0) {
	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
	movx	a,@dptr
	jnz	00151$
;	sniffer_fixed.c:258: uart_puts("ERR PAN (1-4 hex)\r\n");
	mov	dptr,#___str_7
	mov	b, #0x80
;	sniffer_fixed.c:259: return;
	ljmp	_uart_puts
00151$:
;	sniffer_fixed.c:261: g_pan_filter = pan_val;
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_g_pan_filter
	mov	a,r6
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:262: uart_puts("PAN SET:");
	mov	dptr,#___str_11
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_fixed.c:263: uart_send_hex16(pan_val);
	mov	dptr,#_uart_check_cmd_pan_val_10000_15
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dpl, r6
	mov	dph, r7
	lcall	_uart_send_hex16
;	sniffer_fixed.c:264: uart_puts("\r\n");
	mov	dptr,#___str_9
	mov	b, #0x80
;	sniffer_fixed.c:265: return;
	ljmp	_uart_puts
00153$:
;	sniffer_fixed.c:267: state = 0;
	mov	dptr,#_uart_check_cmd_state_10000_15
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:268: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'radio_set_channel'
;------------------------------------------------------------
;ch            Allocated with name '_radio_set_channel_ch_10000_31'
;------------------------------------------------------------
;	sniffer_fixed.c:271: void radio_set_channel(uint8_t ch) {
;	-----------------------------------------
;	 function radio_set_channel
;	-----------------------------------------
_radio_set_channel:
	mov	a,dpl
	mov	dptr,#_radio_set_channel_ch_10000_31
	movx	@dptr,a
;	sniffer_fixed.c:272: if (ch < 11 || ch > 26) return;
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
;	sniffer_fixed.c:273: g_channel = ch;
	mov	dptr,#_g_channel
	mov	a,r7
	movx	@dptr,a
;	sniffer_fixed.c:274: RFST = ISRFOFF;
	mov	_RFST,#0xef
;	sniffer_fixed.c:276: FREQCTRL = 11 + 5 * (ch - 11);
	mov	a,r7
	add	a,#0xf5
	mov	b,#0x05
	mul	ab
	add	a, #0x0b
	mov	dptr,#0x618f
	movx	@dptr,a
;	sniffer_fixed.c:277: RFST = ISFLUSHRX;
	mov	_RFST,#0xed
;	sniffer_fixed.c:278: RFST = ISRXON;
	mov	_RFST,#0xe3
;	sniffer_fixed.c:279: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'radio_sniffer_init'
;------------------------------------------------------------
;	sniffer_fixed.c:281: void radio_sniffer_init(void) {
;	-----------------------------------------
;	 function radio_sniffer_init
;	-----------------------------------------
_radio_sniffer_init:
;	sniffer_fixed.c:282: FRMCTRL0 = 0x40;   /* только AUTOCRC: в FIFO после кадра RSSI + crc_ok|LQI */
	mov	dptr,#0x6189
	mov	a,#0x40
	movx	@dptr,a
;	sniffer_fixed.c:283: AGCCTRL1 = 0x15;
	mov	dptr,#0x61b2
	mov	a,#0x15
	movx	@dptr,a
;	sniffer_fixed.c:284: FSCAL1 = 0x00;
	mov	dptr,#0x61ae
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:288: FRMFILT0 = 0x00;
	mov	dptr,#0x6180
	movx	@dptr,a
;	sniffer_fixed.c:289: FRMFILT1 = 0x00;
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:290: RFST = ISFLUSHRX;
	mov	_RFST,#0xed
;	sniffer_fixed.c:291: radio_set_channel(g_channel);
	mov	dptr,#_g_channel
	movx	a,@dptr
	mov	dpl,a
;	sniffer_fixed.c:292: }
	ljmp	_radio_set_channel
;------------------------------------------------------------
;Allocation info for local variables in function 'pan_pass_filter'
;------------------------------------------------------------
;len           Allocated with name '_pan_pass_filter_PARM_2'
;b             Allocated with name '_pan_pass_filter_b_10000_35'
;fcf           Allocated with name '_pan_pass_filter_fcf_10001_37'
;dst_mode      Allocated with name '_pan_pass_filter_dst_mode_10001_37'
;src_mode      Allocated with name '_pan_pass_filter_src_mode_10001_37'
;pan_comp      Allocated with name '_pan_pass_filter_pan_comp_10001_37'
;o             Allocated with name '_pan_pass_filter_o_10002_38'
;dst_pan       Allocated with name '_pan_pass_filter_dst_pan_20002_39'
;src_pan       Allocated with name '_pan_pass_filter_src_pan_20002_40'
;sloc0         Allocated with name '_pan_pass_filter_sloc0_1_0'
;sloc1         Allocated with name '_pan_pass_filter_sloc1_1_0'
;sloc2         Allocated with name '_pan_pass_filter_sloc2_1_0'
;------------------------------------------------------------
;	sniffer_fixed.c:296: static uint8_t pan_pass_filter(const uint8_t *b, uint8_t len) {
;	-----------------------------------------
;	 function pan_pass_filter
;	-----------------------------------------
_pan_pass_filter:
	mov	r7,b
	mov	r6,dph
	mov	a,dpl
	mov	dptr,#_pan_pass_filter_b_10000_35
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:297: if (g_pan_filter == PAN_BROADCAST) return 1; /* promiscuous */
	mov	dptr,#_g_pan_filter
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	ar4,r6
	mov	ar5,r7
	cjne	r4,#0xff,00102$
	cjne	r5,#0xff,00102$
	mov	dpl, #0x01
	ret
00102$:
;	sniffer_fixed.c:298: if (len < 10) return 1;                      /* короткий/ACK - не атрибутируем */
	mov	dptr,#_pan_pass_filter_PARM_2
	movx	a,@dptr
	mov	r5,a
	cjne	r5,#0x0a,00184$
00184$:
	jnc	00104$
	mov	dpl, #0x01
	ret
00104$:
;	sniffer_fixed.c:300: uint16_t fcf = (uint16_t)b[0] | ((uint16_t)b[1] << 8);
	mov	dptr,#_pan_pass_filter_b_10000_35
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r5,a
	mov	dpl,r3
	mov	dph,r4
	mov	b,r5
	lcall	__gptrget
	mov	r1,a
	mov	r2,#0x00
	inc	r3
	cjne	r3,#0x00,00186$
	inc	r4
00186$:
	mov	dpl,r3
	mov	dph,r4
	mov	b,r5
	lcall	__gptrget
	mov	r5,a
	clr	a
	orl	ar1,a
	mov	a,r5
	orl	ar2,a
;	sniffer_fixed.c:301: uint8_t dst_mode   = (fcf >> 10) & 0x03;
	mov	a,r2
	rr	a
	rr	a
	anl	a,#0x3f
	mov	r4,a
	mov	a,#0x03
	anl	a,r4
	mov	r5,a
;	sniffer_fixed.c:302: uint8_t src_mode   = (fcf >> 14) & 0x03;
	mov	a,r2
	rl	a
	rl	a
	anl	a,#0x03
	mov	r3,a
	mov	a,#0x03
	anl	a,r3
	mov	_pan_pass_filter_sloc0_1_0,a
;	sniffer_fixed.c:303: uint8_t pan_comp   = (fcf >> 6) & 0x01;
	mov	a,r1
	rl	a
	rl	a
	anl	a,#0x01
	mov	r3,a
;	sniffer_fixed.c:305: if (dst_mode == 0 && src_mode == 0) return 0; /* без адресов - чужой ACK и т.п. */
	mov	a,r5
	jnz	00106$
	mov	a,_pan_pass_filter_sloc0_1_0
	jnz	00106$
	mov	dpl,a
	ret
00106$:
;	sniffer_fixed.c:307: uint8_t o = 3;
	mov	dptr,#_pan_pass_filter_o_10002_38
	mov	a,#0x03
	movx	@dptr,a
;	sniffer_fixed.c:308: if (dst_mode) {
	mov	a,r5
	jz	00111$
;	sniffer_fixed.c:309: uint16_t dst_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
	push	ar3
	mov	dptr,#_pan_pass_filter_b_10000_35
	movx	a,@dptr
	mov	_pan_pass_filter_sloc1_1_0,a
	inc	dptr
	movx	a,@dptr
	mov	(_pan_pass_filter_sloc1_1_0 + 1),a
	inc	dptr
	movx	a,@dptr
	mov	(_pan_pass_filter_sloc1_1_0 + 2),a
	mov	a,#0x03
	add	a, _pan_pass_filter_sloc1_1_0
	mov	r2,a
	clr	a
	addc	a, (_pan_pass_filter_sloc1_1_0 + 1)
	mov	r3,a
	mov	r4,(_pan_pass_filter_sloc1_1_0 + 2)
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	lcall	__gptrget
	mov	r2,a
	mov	r4,#0x00
	mov	a,#0x04
	add	a, _pan_pass_filter_sloc1_1_0
	mov	r0,a
	clr	a
	addc	a, (_pan_pass_filter_sloc1_1_0 + 1)
	mov	r1,a
	mov	r3,(_pan_pass_filter_sloc1_1_0 + 2)
	mov	dpl,r0
	mov	dph,r1
	mov	b,r3
	lcall	__gptrget
	mov	r3,a
	clr	a
	orl	ar2,a
	mov	a,r3
	orl	ar4,a
;	sniffer_fixed.c:310: if (dst_pan == g_pan_filter) return 1;
	mov	a,r2
	cjne	a,ar6,00190$
	mov	a,r4
	cjne	a,ar7,00190$
	sjmp	00191$
00190$:
	pop	ar3
	sjmp	00109$
00191$:
	pop	ar3
	mov	dpl, #0x01
	ret
00109$:
;	sniffer_fixed.c:312: o += (dst_mode == 2) ? 2 : 8;
	cjne	r5,#0x02,00120$
	mov	r4,#0x02
	sjmp	00121$
00120$:
	mov	r4,#0x08
00121$:
	mov	dptr,#_pan_pass_filter_o_10002_38
	mov	a,#0x05
	add	a, r4
	movx	@dptr,a
00111$:
;	sniffer_fixed.c:314: if (src_mode && !(dst_mode && pan_comp)) {
	mov	a,_pan_pass_filter_sloc0_1_0
	jz	00115$
	mov	a,r5
	jz	00114$
	mov	a,r3
	jnz	00115$
00114$:
;	sniffer_fixed.c:315: uint16_t src_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
	mov	dptr,#_pan_pass_filter_b_10000_35
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r5,a
	mov	dptr,#_pan_pass_filter_o_10002_38
	movx	a,@dptr
	mov	_pan_pass_filter_sloc1_1_0,a
	add	a, r3
	mov	r0,a
	clr	a
	addc	a, r4
	mov	r1,a
	mov	ar2,r5
	mov	dpl,r0
	mov	dph,r1
	mov	b,r2
	lcall	__gptrget
	mov	_pan_pass_filter_sloc2_1_0, a
	mov	(_pan_pass_filter_sloc2_1_0 + 1),#0x00
	mov	r1,_pan_pass_filter_sloc1_1_0
	mov	r2,#0x00
	inc	r1
	cjne	r1,#0x00,00197$
	inc	r2
00197$:
	mov	a,r1
	add	a, r3
	mov	r3,a
	mov	a,r2
	addc	a, r4
	mov	r4,a
	mov	dpl,r3
	mov	dph,r4
	mov	b,r5
	lcall	__gptrget
	mov	r5,a
	mov	r3,#0x00
	mov	a,_pan_pass_filter_sloc2_1_0
	orl	ar3,a
;	sniffer_fixed.c:316: if (src_pan == g_pan_filter) return 1;
	mov	a,r3
	cjne	a,ar6,00115$
	mov	a,r5
	cjne	a,ar7,00115$
	mov	dpl, #0x01
	ret
00115$:
;	sniffer_fixed.c:318: return 0;
	mov	dpl, #0x00
;	sniffer_fixed.c:319: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'rferr_check'
;------------------------------------------------------------
;	sniffer_fixed.c:327: void rferr_check(void) {
;	-----------------------------------------
;	 function rferr_check
;	-----------------------------------------
_rferr_check:
;	sniffer_fixed.c:328: if (RFERRF & 0x0C) {             /* RXOVERF | RXUNDERF */
	mov	a,_RFERRF
	anl	a,#0x0c
	jz	00103$
;	sniffer_fixed.c:329: RFST = ISFLUSHRX;
	mov	_RFST,#0xed
;	sniffer_fixed.c:330: RFST = ISRXON;
	mov	_RFST,#0xe3
00103$:
;	sniffer_fixed.c:332: }
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'handle_packet'
;------------------------------------------------------------
;sloc0         Allocated with name '_handle_packet_sloc0_1_0'
;sloc1         Allocated with name '_handle_packet_sloc1_1_0'
;sloc2         Allocated with name '_handle_packet_sloc2_1_0'
;pkt_len       Allocated with name '_handle_packet_pkt_len_10000_45'
;i             Allocated with name '_handle_packet_i_10000_45'
;mpdu_len      Allocated with name '_handle_packet_mpdu_len_10000_45'
;pkt_buf       Allocated with name '_handle_packet_pkt_buf_10000_45'
;rssi          Allocated with name '_handle_packet_rssi_10000_45'
;crc_lqi       Allocated with name '_handle_packet_crc_lqi_10000_45'
;fcf           Allocated with name '_handle_packet_fcf_10001_52'
;seq           Allocated with name '_handle_packet_seq_10001_52'
;dst_mode      Allocated with name '_handle_packet_dst_mode_10001_52'
;src_mode      Allocated with name '_handle_packet_src_mode_10001_52'
;pan_comp      Allocated with name '_handle_packet_pan_comp_10001_52'
;dst_offset    Allocated with name '_handle_packet_dst_offset_10002_53'
;------------------------------------------------------------
;	sniffer_fixed.c:335: void handle_packet(void) {
;	-----------------------------------------
;	 function handle_packet
;	-----------------------------------------
_handle_packet:
;	sniffer_fixed.c:347: pkt_len = RFD & 0x7F;         /* бит 7 длины - don't care */
	mov	a,_RFD
	anl	a,#0x7f
	mov	r7,a
;	sniffer_fixed.c:348: if (pkt_len < 5) {
	cjne	r7,#0x05,00273$
00273$:
	jnc	00105$
;	sniffer_fixed.c:350: while (RXFIFOCNT > 0) (void)RFD;
00101$:
	mov	dptr,#0x619b
	movx	a,@dptr
	jz	00103$
	mov	a,_RFD
	sjmp	00101$
00103$:
;	sniffer_fixed.c:351: return;
	ret
00105$:
;	sniffer_fixed.c:353: mpdu_len = (uint8_t)(pkt_len - 2);
	mov	ar6,r7
	dec	r6
	dec	r6
;	sniffer_fixed.c:356: if ((uint8_t)(RXFIFOCNT + 1) < pkt_len) {
	mov	dptr,#0x619b
	movx	a,@dptr
	mov	r5,a
	inc	r5
	clr	c
	mov	a,r5
	subb	a,r7
	jnc	00155$
;	sniffer_fixed.c:358: while (RXFIFOCNT > 0) (void)RFD;
00106$:
	mov	dptr,#0x619b
	movx	a,@dptr
	jz	00108$
	mov	a,_RFD
	sjmp	00106$
00108$:
;	sniffer_fixed.c:359: return;
	ret
;	sniffer_fixed.c:362: for (i = 0; i < pkt_len; i++) pkt_buf[i] = RFD;
00155$:
	mov	r5,#0x00
00138$:
	clr	c
	mov	a,r5
	subb	a,r7
	jnc	00111$
	mov	a,r5
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	mov	a,_RFD
	movx	@dptr,a
	inc	r5
	sjmp	00138$
00111$:
;	sniffer_fixed.c:363: rssi    = pkt_buf[mpdu_len];      /* статус-байт 1 */
	mov	a,r6
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r5,a
;	sniffer_fixed.c:364: crc_lqi = pkt_buf[mpdu_len + 1];  /* статус-байт 2: bit7 = CRC_OK, 6:0 = LQI */
	mov	ar4,r6
	mov	a,r4
	inc	a
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a,#(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	r3,a
;	sniffer_fixed.c:366: if (!pan_pass_filter(pkt_buf, mpdu_len)) {
	mov	dptr,#_pan_pass_filter_PARM_2
	mov	a,r6
	movx	@dptr,a
	mov	dptr,#_handle_packet_pkt_buf_10000_45
	mov	b, #0x00
	push	ar7
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_pan_pass_filter
	mov	a, dpl
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
	pop	ar7
	jnz	00113$
;	sniffer_fixed.c:368: return;
	ret
00113$:
;	sniffer_fixed.c:375: if (g_raw_mode) {
	mov	dptr,#_g_raw_mode
	movx	a,@dptr
	jz	00116$
;	sniffer_fixed.c:376: uart_send_hex(pkt_len);
	mov	dpl, r7
	push	ar7
	lcall	_uart_send_hex
	pop	ar7
;	sniffer_fixed.c:377: for (i = 0; i < pkt_len; i++) uart_send_hex(pkt_buf[i]);
	mov	r2,#0x00
00141$:
	clr	c
	mov	a,r2
	subb	a,r7
	jnc	00114$
	mov	a,r2
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar7
	push	ar2
	lcall	_uart_send_hex
	pop	ar2
	pop	ar7
	inc	r2
	sjmp	00141$
00114$:
;	sniffer_fixed.c:378: uart_puts("\r\n");
	mov	dptr,#___str_9
	mov	b, #0x80
;	sniffer_fixed.c:379: return;
	ljmp	_uart_puts
00116$:
;	sniffer_fixed.c:382: uint16_t fcf = (uint16_t)pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
	push	ar3
	mov	dptr,#_handle_packet_pkt_buf_10000_45
	movx	a,@dptr
	mov	r7,a
	mov	r2,#0x00
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0001)
	movx	a,@dptr
	mov	r1,a
	clr	a
	orl	ar7,a
	mov	a,r1
	orl	ar2,a
;	sniffer_fixed.c:383: uint8_t seq = pkt_buf[2];
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0002)
	movx	a,@dptr
	mov	r1,a
;	sniffer_fixed.c:384: uint8_t dst_mode = (fcf >> 10) & 0x03;
	mov	a,r2
	rr	a
	rr	a
	anl	a,#0x3f
	mov	r0,a
	mov	r3,#0x00
	mov	a,#0x03
	anl	a,r0
	mov	_handle_packet_sloc0_1_0,a
;	sniffer_fixed.c:385: uint8_t src_mode = (fcf >> 14) & 0x03;
	mov	a,r2
	rl	a
	rl	a
	anl	a,#0x03
	mov	r0,a
	mov	a,#0x03
	anl	a,r0
	mov	_handle_packet_sloc1_1_0,a
;	sniffer_fixed.c:386: uint8_t pan_comp = (fcf >> 6) & 0x01;
	mov	a,r7
	rl	a
	rl	a
	anl	a,#0x01
	mov	_handle_packet_sloc2_1_0,a
;	sniffer_fixed.c:388: uart_send_hex(mpdu_len);      /* длина = MPDU без статуса */
	mov	dpl, r6
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	push	ar1
	lcall	_uart_send_hex
;	sniffer_fixed.c:389: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar1
;	sniffer_fixed.c:390: uart_send_hex(seq);
	mov	dpl, r1
	lcall	_uart_send_hex
;	sniffer_fixed.c:391: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
;	sniffer_fixed.c:394: uint8_t dst_offset = 4;
	mov	dptr,#_handle_packet_dst_offset_10002_53
	mov	a,#0x04
	movx	@dptr,a
;	sniffer_fixed.c:395: if (dst_mode) {
	pop	ar3
	mov	a,_handle_packet_sloc0_1_0
	jz	00123$
;	sniffer_fixed.c:396: dst_offset += 2;
	mov	dptr,#_handle_packet_dst_offset_10002_53
	mov	a,#0x06
	movx	@dptr,a
;	sniffer_fixed.c:397: if (dst_mode == 2) {
	mov	a,#0x02
	cjne	a,_handle_packet_sloc0_1_0,00120$
;	sniffer_fixed.c:398: uart_send_hex(pkt_buf[dst_offset]);
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0006)
	movx	a,@dptr
	mov	dpl,a
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_hex
;	sniffer_fixed.c:399: uart_send_hex(pkt_buf[dst_offset + 1]);
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0007)
	movx	a,@dptr
	mov	dpl,a
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
;	sniffer_fixed.c:400: dst_offset += 2;
	mov	dptr,#_handle_packet_dst_offset_10002_53
	mov	a,#0x08
	movx	@dptr,a
	sjmp	00124$
00120$:
;	sniffer_fixed.c:401: } else if (dst_mode == 3) {
	mov	a,#0x03
	cjne	a,_handle_packet_sloc0_1_0,00124$
;	sniffer_fixed.c:402: uart_send_hex(pkt_buf[dst_offset]);
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0006)
	movx	a,@dptr
	mov	dpl,a
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_hex
;	sniffer_fixed.c:403: uart_send_hex(pkt_buf[dst_offset + 1]);
	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0007)
	movx	a,@dptr
	mov	dpl,a
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
;	sniffer_fixed.c:404: dst_offset += 8;
	mov	dptr,#_handle_packet_dst_offset_10002_53
	mov	a,#0x0e
	movx	@dptr,a
	sjmp	00124$
00123$:
;	sniffer_fixed.c:407: uart_puts("no_dst");
	mov	dptr,#___str_12
	mov	b, #0x80
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_puts
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
00124$:
;	sniffer_fixed.c:409: uart_send_byte('|');
	mov	dpl, #0x7c
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_byte
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
;	sniffer_fixed.c:412: if (src_mode) {
	mov	a,_handle_packet_sloc1_1_0
	jnz	00287$
	ljmp	00132$
00287$:
;	sniffer_fixed.c:413: if (!(dst_mode && pan_comp)) dst_offset += 2;
	mov	a,_handle_packet_sloc0_1_0
	jz	00125$
	mov	a,_handle_packet_sloc2_1_0
	jnz	00126$
00125$:
	mov	dptr,#_handle_packet_dst_offset_10002_53
	movx	a,@dptr
	add	a,#0x02
	movx	@dptr,a
00126$:
;	sniffer_fixed.c:414: if (src_mode == 2) {
	mov	a,#0x02
	cjne	a,_handle_packet_sloc1_1_0,00129$
;	sniffer_fixed.c:415: uart_send_hex(pkt_buf[dst_offset]);
	mov	dptr,#_handle_packet_dst_offset_10002_53
	movx	a,@dptr
	mov	r7,a
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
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
;	sniffer_fixed.c:416: uart_send_hex(pkt_buf[dst_offset + 1]);
	mov	r2,#0x00
	inc	r7
	cjne	r7,#0x00,00292$
	inc	r2
00292$:
	mov	a,r7
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	mov	a,r2
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
	sjmp	00133$
00129$:
;	sniffer_fixed.c:418: uart_send_hex(pkt_buf[dst_offset]);
	mov	dptr,#_handle_packet_dst_offset_10002_53
	movx	a,@dptr
	mov	r7,a
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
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
;	sniffer_fixed.c:419: uart_send_hex(pkt_buf[dst_offset + 1]);
	mov	r2,#0x00
	inc	r7
	cjne	r7,#0x00,00293$
	inc	r2
00293$:
	mov	a,r7
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	mov	a,r2
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_hex
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
	sjmp	00133$
00132$:
;	sniffer_fixed.c:422: uart_puts("no_src");
	mov	dptr,#___str_13
	mov	b, #0x80
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_puts
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
00133$:
;	sniffer_fixed.c:424: uart_send_byte('|');
	mov	dpl, #0x7c
	push	ar6
	push	ar5
	push	ar4
	push	ar3
	lcall	_uart_send_byte
	pop	ar3
	pop	ar4
	pop	ar5
	pop	ar6
;	sniffer_fixed.c:426: uart_send_byte(crc_lqi & 0x80 ? '1' : '0');   /* CRC OK */
	mov	a,r3
	jnb	acc.7,00148$
	mov	r7,#0x31
	sjmp	00149$
00148$:
	mov	r7,#0x30
00149$:
	mov	dpl, r7
	push	ar6
	push	ar5
	push	ar4
	lcall	_uart_send_byte
;	sniffer_fixed.c:427: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar4
	pop	ar5
;	sniffer_fixed.c:428: uart_send_hex(rssi);
	mov	dpl, r5
	push	ar4
	lcall	_uart_send_hex
;	sniffer_fixed.c:429: uart_send_byte('|');
	mov	dpl, #0x7c
	lcall	_uart_send_byte
	pop	ar4
	pop	ar6
;	sniffer_fixed.c:431: for (i = 0; i < mpdu_len; i++) {
	mov	a,r4
	dec	a
	mov	r7,a
	mov	r5,#0x00
00144$:
	clr	c
	mov	a,r5
	subb	a,r6
	jnc	00136$
;	sniffer_fixed.c:432: uart_send_hex(pkt_buf[i]);
	mov	a,r5
	add	a, #_handle_packet_pkt_buf_10000_45
	mov	dpl,a
	clr	a
	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
	mov	dph,a
	movx	a,@dptr
	mov	dpl,a
	push	ar7
	push	ar6
	push	ar5
	lcall	_uart_send_hex
	pop	ar5
	pop	ar6
	pop	ar7
;	sniffer_fixed.c:433: if (i < mpdu_len - 1) uart_send_byte(':');
	mov	ar4,r5
	clr	c
	mov	a,r4
	subb	a,r7
	jnc	00145$
	mov	dpl, #0x3a
	push	ar7
	push	ar6
	push	ar5
	lcall	_uart_send_byte
	pop	ar5
	pop	ar6
	pop	ar7
00145$:
;	sniffer_fixed.c:431: for (i = 0; i < mpdu_len; i++) {
	inc	r5
	sjmp	00144$
00136$:
;	sniffer_fixed.c:435: uart_puts("\r\n");
	mov	dptr,#___str_9
	mov	b, #0x80
;	sniffer_fixed.c:436: }
	ljmp	_uart_puts
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;	sniffer_fixed.c:439: void main(void) {
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
;	sniffer_fixed.c:442: g_channel = 11;
	mov	dptr,#_g_channel
	mov	a,#0x0b
	movx	@dptr,a
;	sniffer_fixed.c:443: g_pan_filter = PAN_BROADCAST;   /* promiscuous по умолчанию */
	mov	dptr,#_g_pan_filter
	mov	a,#0xff
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
;	sniffer_fixed.c:444: g_raw_mode = 0;                 /* по умолчанию полевой лог */
	mov	dptr,#_g_raw_mode
	clr	a
	movx	@dptr,a
;	sniffer_fixed.c:446: clock_init();
	lcall	_clock_init
;	sniffer_fixed.c:447: uart_init();
	lcall	_uart_init
;	sniffer_fixed.c:448: radio_sniffer_init();
	lcall	_radio_sniffer_init
;	sniffer_fixed.c:449: uart_puts("SNIFFER v2 READY\r\n");
	mov	dptr,#___str_14
	mov	b, #0x80
	lcall	_uart_puts
;	sniffer_fixed.c:451: while (1) {
00104$:
;	sniffer_fixed.c:452: uart_check_cmd();
	lcall	_uart_check_cmd
;	sniffer_fixed.c:453: rferr_check();
	lcall	_rferr_check
;	sniffer_fixed.c:455: if (RFIRQF0 & 0x40) {      /* RXPKTDONE */
	mov	a,_RFIRQF0
	jnb	acc.6,00104$
;	sniffer_fixed.c:456: RFIRQF0 &= ~0x40;
	anl	_RFIRQF0,#0xbf
;	sniffer_fixed.c:457: S1CON = 0x00;
	mov	_S1CON,#0x00
;	sniffer_fixed.c:458: handle_packet();
	lcall	_handle_packet
;	sniffer_fixed.c:461: }
	sjmp	00104$
	.area CSEG    (CODE)
	.area CONST   (CODE)
	.area CONST   (CODE)
___str_1:
	.ascii "RAW ON"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_2:
	.ascii "FLD ON"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_3:
	.ascii "CH:"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_4:
	.ascii " PAN:"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_5:
	.ascii " RAW"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_6:
	.ascii " FLD"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_7:
	.ascii "ERR PAN (1-4 hex)"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_8:
	.ascii "CH SET:"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_9:
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_10:
	.ascii "ERR CH (11-26)"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_11:
	.ascii "PAN SET:"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_12:
	.ascii "no_dst"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_13:
	.ascii "no_src"
	.db 0x00
	.area CSEG    (CODE)
	.area CONST   (CODE)
___str_14:
	.ascii "SNIFFER v2 READY"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
	.area XINIT   (CODE)
	.area CABS    (ABS,CODE)

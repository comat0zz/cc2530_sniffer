                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ANSI-C Compiler
                                      3 ; Version 4.2.0 #13081 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module sniffer
                                      6 	.optsdcc -mmcs51 --model-large
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _radio_sniffer_init
                                     13 	.globl _uart_check_cmd
                                     14 	.globl _uart_puts
                                     15 	.globl _uart_send_hex
                                     16 	.globl _uart_send_byte
                                     17 	.globl _uart_init
                                     18 	.globl _clock_init
                                     19 	.globl _P0DIR
                                     20 	.globl _P0SEL
                                     21 	.globl _PERCFG
                                     22 	.globl _RFIRQF0
                                     23 	.globl _RFST
                                     24 	.globl _RFD
                                     25 	.globl _CLKCONCMD
                                     26 	.globl _U0GCR
                                     27 	.globl _U0UCR
                                     28 	.globl _U0BAUD
                                     29 	.globl _U0DBUF
                                     30 	.globl _CLKCONSTA
                                     31 	.globl _IEN0
                                     32 	.globl _IEN2
                                     33 	.globl _S1CON
                                     34 	.globl _TCON
                                     35 	.globl _U0CSR
                                     36 	.globl _P0
                                     37 	.globl _radio_set_channel
                                     38 ;--------------------------------------------------------
                                     39 ; special function registers
                                     40 ;--------------------------------------------------------
                                     41 	.area RSEG    (ABS,DATA)
      000000                         42 	.org 0x0000
                           000080    43 _P0	=	0x0080
                           000086    44 _U0CSR	=	0x0086
                           000088    45 _TCON	=	0x0088
                           00009B    46 _S1CON	=	0x009b
                           00009A    47 _IEN2	=	0x009a
                           0000A8    48 _IEN0	=	0x00a8
                           00009E    49 _CLKCONSTA	=	0x009e
                           0000C1    50 _U0DBUF	=	0x00c1
                           0000C2    51 _U0BAUD	=	0x00c2
                           0000C4    52 _U0UCR	=	0x00c4
                           0000C5    53 _U0GCR	=	0x00c5
                           0000C6    54 _CLKCONCMD	=	0x00c6
                           0000D9    55 _RFD	=	0x00d9
                           0000E1    56 _RFST	=	0x00e1
                           0000E9    57 _RFIRQF0	=	0x00e9
                           0000F1    58 _PERCFG	=	0x00f1
                           0000F3    59 _P0SEL	=	0x00f3
                           0000FD    60 _P0DIR	=	0x00fd
                                     61 ;--------------------------------------------------------
                                     62 ; special function bits
                                     63 ;--------------------------------------------------------
                                     64 	.area RSEG    (ABS,DATA)
      000000                         65 	.org 0x0000
                                     66 ;--------------------------------------------------------
                                     67 ; overlayable register banks
                                     68 ;--------------------------------------------------------
                                     69 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                         70 	.ds 8
                                     71 ;--------------------------------------------------------
                                     72 ; internal ram data
                                     73 ;--------------------------------------------------------
                                     74 	.area DSEG    (DATA)
                                     75 ;--------------------------------------------------------
                                     76 ; overlayable items in internal ram
                                     77 ;--------------------------------------------------------
                                     78 ;--------------------------------------------------------
                                     79 ; Stack segment in internal ram
                                     80 ;--------------------------------------------------------
                                     81 	.area	SSEG
      000008                         82 __start__stack:
      000008                         83 	.ds	1
                                     84 
                                     85 ;--------------------------------------------------------
                                     86 ; indirectly addressable internal ram data
                                     87 ;--------------------------------------------------------
                                     88 	.area ISEG    (DATA)
                                     89 ;--------------------------------------------------------
                                     90 ; absolute internal ram data
                                     91 ;--------------------------------------------------------
                                     92 	.area IABS    (ABS,DATA)
                                     93 	.area IABS    (ABS,DATA)
                                     94 ;--------------------------------------------------------
                                     95 ; bit data
                                     96 ;--------------------------------------------------------
                                     97 	.area BSEG    (BIT)
                                     98 ;--------------------------------------------------------
                                     99 ; paged external ram data
                                    100 ;--------------------------------------------------------
                                    101 	.area PSEG    (PAG,XDATA)
                                    102 ;--------------------------------------------------------
                                    103 ; external ram data
                                    104 ;--------------------------------------------------------
                                    105 	.area XSEG    (XDATA)
      000001                        106 _uart_send_byte_b_65536_6:
      000001                        107 	.ds 1
      000002                        108 _uart_send_hex_b_65536_8:
      000002                        109 	.ds 1
      000003                        110 _uart_send_hex_hex_65536_9:
      000003                        111 	.ds 17
      000014                        112 _uart_puts_s_65536_10:
      000014                        113 	.ds 3
      000017                        114 _uart_check_cmd_state_65536_13:
      000017                        115 	.ds 1
      000018                        116 _uart_check_cmd_ch_val_65536_13:
      000018                        117 	.ds 1
      000019                        118 _uart_check_cmd_c_131072_14:
      000019                        119 	.ds 1
      00001A                        120 _radio_set_channel_ch_65536_21:
      00001A                        121 	.ds 1
      00001B                        122 _radio_sniffer_init_channel_65536_23:
      00001B                        123 	.ds 1
      00001C                        124 _main_pkt_len_65536_26:
      00001C                        125 	.ds 1
      00001D                        126 _main_pkt_buf_65536_26:
      00001D                        127 	.ds 128
      00009D                        128 _main_dst_short_327681_33:
      00009D                        129 	.ds 2
      00009F                        130 _main_dst_offset_327681_33:
      00009F                        131 	.ds 1
      0000A0                        132 _main_src_short_327682_39:
      0000A0                        133 	.ds 2
      0000A2                        134 _main_src_offset_327682_39:
      0000A2                        135 	.ds 1
                                    136 ;--------------------------------------------------------
                                    137 ; absolute external ram data
                                    138 ;--------------------------------------------------------
                                    139 	.area XABS    (ABS,XDATA)
                                    140 ;--------------------------------------------------------
                                    141 ; external initialized ram data
                                    142 ;--------------------------------------------------------
                                    143 	.area XISEG   (XDATA)
                                    144 	.area HOME    (CODE)
                                    145 	.area GSINIT0 (CODE)
                                    146 	.area GSINIT1 (CODE)
                                    147 	.area GSINIT2 (CODE)
                                    148 	.area GSINIT3 (CODE)
                                    149 	.area GSINIT4 (CODE)
                                    150 	.area GSINIT5 (CODE)
                                    151 	.area GSINIT  (CODE)
                                    152 	.area GSFINAL (CODE)
                                    153 	.area CSEG    (CODE)
                                    154 ;--------------------------------------------------------
                                    155 ; interrupt vector
                                    156 ;--------------------------------------------------------
                                    157 	.area HOME    (CODE)
      000000                        158 __interrupt_vect:
      000000 02 00 06         [24]  159 	ljmp	__sdcc_gsinit_startup
                                    160 ;--------------------------------------------------------
                                    161 ; global & static initialisations
                                    162 ;--------------------------------------------------------
                                    163 	.area HOME    (CODE)
                                    164 	.area GSINIT  (CODE)
                                    165 	.area GSFINAL (CODE)
                                    166 	.area GSINIT  (CODE)
                                    167 	.globl __sdcc_gsinit_startup
                                    168 	.globl __sdcc_program_startup
                                    169 	.globl __start__stack
                                    170 	.globl __mcs51_genXINIT
                                    171 	.globl __mcs51_genXRAMCLEAR
                                    172 	.globl __mcs51_genRAMCLEAR
                                    173 ;------------------------------------------------------------
                                    174 ;Allocation info for local variables in function 'uart_check_cmd'
                                    175 ;------------------------------------------------------------
                                    176 ;state                     Allocated with name '_uart_check_cmd_state_65536_13'
                                    177 ;ch_val                    Allocated with name '_uart_check_cmd_ch_val_65536_13'
                                    178 ;c                         Allocated with name '_uart_check_cmd_c_131072_14'
                                    179 ;------------------------------------------------------------
                                    180 ;	sniffer.c:96: static uint8_t state = 0;
      00005F 90 00 17         [24]  181 	mov	dptr,#_uart_check_cmd_state_65536_13
      000062 E4               [12]  182 	clr	a
      000063 F0               [24]  183 	movx	@dptr,a
                                    184 ;	sniffer.c:97: static uint8_t ch_val = 0;
      000064 90 00 18         [24]  185 	mov	dptr,#_uart_check_cmd_ch_val_65536_13
      000067 F0               [24]  186 	movx	@dptr,a
                                    187 	.area GSFINAL (CODE)
      000068 02 00 03         [24]  188 	ljmp	__sdcc_program_startup
                                    189 ;--------------------------------------------------------
                                    190 ; Home
                                    191 ;--------------------------------------------------------
                                    192 	.area HOME    (CODE)
                                    193 	.area HOME    (CODE)
      000003                        194 __sdcc_program_startup:
      000003 02 02 8E         [24]  195 	ljmp	_main
                                    196 ;	return from main will return to caller
                                    197 ;--------------------------------------------------------
                                    198 ; code
                                    199 ;--------------------------------------------------------
                                    200 	.area CSEG    (CODE)
                                    201 ;------------------------------------------------------------
                                    202 ;Allocation info for local variables in function 'clock_init'
                                    203 ;------------------------------------------------------------
                                    204 ;	sniffer.c:54: void clock_init(void) {
                                    205 ;	-----------------------------------------
                                    206 ;	 function clock_init
                                    207 ;	-----------------------------------------
      00006B                        208 _clock_init:
                           000007   209 	ar7 = 0x07
                           000006   210 	ar6 = 0x06
                           000005   211 	ar5 = 0x05
                           000004   212 	ar4 = 0x04
                           000003   213 	ar3 = 0x03
                           000002   214 	ar2 = 0x02
                           000001   215 	ar1 = 0x01
                           000000   216 	ar0 = 0x00
                                    217 ;	sniffer.c:55: CLKCONCMD &= ~0x40; // Выбор 32 MHz XOSC
      00006B 53 C6 BF         [24]  218 	anl	_CLKCONCMD,#0xbf
                                    219 ;	sniffer.c:56: while (CLKCONSTA & 0x40); // Ожидание стабилизации
      00006E                        220 00101$:
      00006E E5 9E            [12]  221 	mov	a,_CLKCONSTA
      000070 20 E6 FB         [24]  222 	jb	acc.6,00101$
                                    223 ;	sniffer.c:57: CLKCONCMD &= ~0x47;  // Делитель 1 (32 МГц)
      000073 53 C6 B8         [24]  224 	anl	_CLKCONCMD,#0xb8
                                    225 ;	sniffer.c:58: }
      000076 22               [24]  226 	ret
                                    227 ;------------------------------------------------------------
                                    228 ;Allocation info for local variables in function 'uart_init'
                                    229 ;------------------------------------------------------------
                                    230 ;	sniffer.c:62: void uart_init(void) {
                                    231 ;	-----------------------------------------
                                    232 ;	 function uart_init
                                    233 ;	-----------------------------------------
      000077                        234 _uart_init:
                                    235 ;	sniffer.c:64: PERCFG &= ~0x01; // UART0 на Alt. 1 (P0_2, P0_3)
      000077 53 F1 FE         [24]  236 	anl	_PERCFG,#0xfe
                                    237 ;	sniffer.c:65: P0SEL |= (1 << 2) | (1 << 3);    // Настроить P0.2 и P0.3 как периферию
      00007A 43 F3 0C         [24]  238 	orl	_P0SEL,#0x0c
                                    239 ;	sniffer.c:66: P0DIR |= (1 << 3);               // P0.3 (TX) на выход
      00007D 43 FD 08         [24]  240 	orl	_P0DIR,#0x08
                                    241 ;	sniffer.c:67: P0DIR &= ~(1 << 2);              // P0.2 (RX) на вход
      000080 53 FD FB         [24]  242 	anl	_P0DIR,#0xfb
                                    243 ;	sniffer.c:70: U0CSR |= 0x80; // Режим UART (вместо SPI)
      000083 43 86 80         [24]  244 	orl	_U0CSR,#0x80
                                    245 ;	sniffer.c:71: U0GCR = (U0GCR & ~0x1F) | 11;    // Младший бит первый (LSB), экспонента = 11
      000086 74 E0            [12]  246 	mov	a,#0xe0
      000088 55 C5            [12]  247 	anl	a,_U0GCR
      00008A 44 0B            [12]  248 	orl	a,#0x0b
      00008C F5 C5            [12]  249 	mov	_U0GCR,a
                                    250 ;	sniffer.c:73: U0BAUD = 216;
      00008E 75 C2 D8         [24]  251 	mov	_U0BAUD,#0xd8
                                    252 ;	sniffer.c:74: U0UCR = 0x02; // 8 бит данных, без чётности, 1 стоп-бит, высокий уровень стопа
      000091 75 C4 02         [24]  253 	mov	_U0UCR,#0x02
                                    254 ;	sniffer.c:75: U0CSR |= 0x40;   // Разрешить прием (RE = 1)
      000094 43 86 40         [24]  255 	orl	_U0CSR,#0x40
                                    256 ;	sniffer.c:76: }
      000097 22               [24]  257 	ret
                                    258 ;------------------------------------------------------------
                                    259 ;Allocation info for local variables in function 'uart_send_byte'
                                    260 ;------------------------------------------------------------
                                    261 ;b                         Allocated with name '_uart_send_byte_b_65536_6'
                                    262 ;------------------------------------------------------------
                                    263 ;	sniffer.c:78: void uart_send_byte(uint8_t b) {
                                    264 ;	-----------------------------------------
                                    265 ;	 function uart_send_byte
                                    266 ;	-----------------------------------------
      000098                        267 _uart_send_byte:
      000098 E5 82            [12]  268 	mov	a,dpl
      00009A 90 00 01         [24]  269 	mov	dptr,#_uart_send_byte_b_65536_6
      00009D F0               [24]  270 	movx	@dptr,a
                                    271 ;	sniffer.c:79: U0DBUF = b;
      00009E E0               [24]  272 	movx	a,@dptr
      00009F F5 C1            [12]  273 	mov	_U0DBUF,a
                                    274 ;	sniffer.c:80: while (!(U0CSR & 0x02)); // Ждем TX_BYTE
      0000A1                        275 00101$:
      0000A1 E5 86            [12]  276 	mov	a,_U0CSR
      0000A3 30 E1 FB         [24]  277 	jnb	acc.1,00101$
                                    278 ;	sniffer.c:81: U0CSR &= ~0x02;
      0000A6 53 86 FD         [24]  279 	anl	_U0CSR,#0xfd
                                    280 ;	sniffer.c:82: }
      0000A9 22               [24]  281 	ret
                                    282 ;------------------------------------------------------------
                                    283 ;Allocation info for local variables in function 'uart_send_hex'
                                    284 ;------------------------------------------------------------
                                    285 ;b                         Allocated with name '_uart_send_hex_b_65536_8'
                                    286 ;hex                       Allocated with name '_uart_send_hex_hex_65536_9'
                                    287 ;------------------------------------------------------------
                                    288 ;	sniffer.c:84: void uart_send_hex(uint8_t b) {
                                    289 ;	-----------------------------------------
                                    290 ;	 function uart_send_hex
                                    291 ;	-----------------------------------------
      0000AA                        292 _uart_send_hex:
      0000AA E5 82            [12]  293 	mov	a,dpl
      0000AC 90 00 02         [24]  294 	mov	dptr,#_uart_send_hex_b_65536_8
      0000AF F0               [24]  295 	movx	@dptr,a
                                    296 ;	sniffer.c:85: const char hex[] = "0123456789ABCDEF";
      0000B0 90 00 03         [24]  297 	mov	dptr,#_uart_send_hex_hex_65536_9
      0000B3 74 30            [12]  298 	mov	a,#0x30
      0000B5 F0               [24]  299 	movx	@dptr,a
      0000B6 90 00 04         [24]  300 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0001)
      0000B9 04               [12]  301 	inc	a
      0000BA F0               [24]  302 	movx	@dptr,a
      0000BB 90 00 05         [24]  303 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0002)
      0000BE 04               [12]  304 	inc	a
      0000BF F0               [24]  305 	movx	@dptr,a
      0000C0 90 00 06         [24]  306 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0003)
      0000C3 04               [12]  307 	inc	a
      0000C4 F0               [24]  308 	movx	@dptr,a
      0000C5 90 00 07         [24]  309 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0004)
      0000C8 04               [12]  310 	inc	a
      0000C9 F0               [24]  311 	movx	@dptr,a
      0000CA 90 00 08         [24]  312 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0005)
      0000CD 04               [12]  313 	inc	a
      0000CE F0               [24]  314 	movx	@dptr,a
      0000CF 90 00 09         [24]  315 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0006)
      0000D2 04               [12]  316 	inc	a
      0000D3 F0               [24]  317 	movx	@dptr,a
      0000D4 90 00 0A         [24]  318 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0007)
      0000D7 04               [12]  319 	inc	a
      0000D8 F0               [24]  320 	movx	@dptr,a
      0000D9 90 00 0B         [24]  321 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0008)
      0000DC 04               [12]  322 	inc	a
      0000DD F0               [24]  323 	movx	@dptr,a
      0000DE 90 00 0C         [24]  324 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0009)
      0000E1 04               [12]  325 	inc	a
      0000E2 F0               [24]  326 	movx	@dptr,a
      0000E3 90 00 0D         [24]  327 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000a)
      0000E6 74 41            [12]  328 	mov	a,#0x41
      0000E8 F0               [24]  329 	movx	@dptr,a
      0000E9 90 00 0E         [24]  330 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000b)
      0000EC 04               [12]  331 	inc	a
      0000ED F0               [24]  332 	movx	@dptr,a
      0000EE 90 00 0F         [24]  333 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000c)
      0000F1 04               [12]  334 	inc	a
      0000F2 F0               [24]  335 	movx	@dptr,a
      0000F3 90 00 10         [24]  336 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000d)
      0000F6 04               [12]  337 	inc	a
      0000F7 F0               [24]  338 	movx	@dptr,a
      0000F8 90 00 11         [24]  339 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000e)
      0000FB 04               [12]  340 	inc	a
      0000FC F0               [24]  341 	movx	@dptr,a
      0000FD 90 00 12         [24]  342 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x000f)
      000100 04               [12]  343 	inc	a
      000101 F0               [24]  344 	movx	@dptr,a
      000102 90 00 13         [24]  345 	mov	dptr,#(_uart_send_hex_hex_65536_9 + 0x0010)
      000105 E4               [12]  346 	clr	a
      000106 F0               [24]  347 	movx	@dptr,a
                                    348 ;	sniffer.c:86: uart_send_byte(hex[(b >> 4) & 0x0F]);
      000107 90 00 02         [24]  349 	mov	dptr,#_uart_send_hex_b_65536_8
      00010A E0               [24]  350 	movx	a,@dptr
      00010B FF               [12]  351 	mov	r7,a
      00010C C4               [12]  352 	swap	a
      00010D 54 0F            [12]  353 	anl	a,#0x0f
      00010F FE               [12]  354 	mov	r6,a
      000110 53 06 0F         [24]  355 	anl	ar6,#0x0f
      000113 7D 00            [12]  356 	mov	r5,#0x00
      000115 EE               [12]  357 	mov	a,r6
      000116 24 03            [12]  358 	add	a,#_uart_send_hex_hex_65536_9
      000118 F5 82            [12]  359 	mov	dpl,a
      00011A ED               [12]  360 	mov	a,r5
      00011B 34 00            [12]  361 	addc	a,#(_uart_send_hex_hex_65536_9 >> 8)
      00011D F5 83            [12]  362 	mov	dph,a
      00011F E0               [24]  363 	movx	a,@dptr
      000120 F5 82            [12]  364 	mov	dpl,a
      000122 C0 07            [24]  365 	push	ar7
      000124 12 00 98         [24]  366 	lcall	_uart_send_byte
      000127 D0 07            [24]  367 	pop	ar7
                                    368 ;	sniffer.c:87: uart_send_byte(hex[b & 0x0F]);
      000129 53 07 0F         [24]  369 	anl	ar7,#0x0f
      00012C 7E 00            [12]  370 	mov	r6,#0x00
      00012E EF               [12]  371 	mov	a,r7
      00012F 24 03            [12]  372 	add	a,#_uart_send_hex_hex_65536_9
      000131 F5 82            [12]  373 	mov	dpl,a
      000133 EE               [12]  374 	mov	a,r6
      000134 34 00            [12]  375 	addc	a,#(_uart_send_hex_hex_65536_9 >> 8)
      000136 F5 83            [12]  376 	mov	dph,a
      000138 E0               [24]  377 	movx	a,@dptr
      000139 F5 82            [12]  378 	mov	dpl,a
                                    379 ;	sniffer.c:88: }
      00013B 02 00 98         [24]  380 	ljmp	_uart_send_byte
                                    381 ;------------------------------------------------------------
                                    382 ;Allocation info for local variables in function 'uart_puts'
                                    383 ;------------------------------------------------------------
                                    384 ;s                         Allocated with name '_uart_puts_s_65536_10'
                                    385 ;------------------------------------------------------------
                                    386 ;	sniffer.c:90: void uart_puts(const char *s) {
                                    387 ;	-----------------------------------------
                                    388 ;	 function uart_puts
                                    389 ;	-----------------------------------------
      00013E                        390 _uart_puts:
      00013E AF F0            [24]  391 	mov	r7,b
      000140 AE 83            [24]  392 	mov	r6,dph
      000142 E5 82            [12]  393 	mov	a,dpl
      000144 90 00 14         [24]  394 	mov	dptr,#_uart_puts_s_65536_10
      000147 F0               [24]  395 	movx	@dptr,a
      000148 EE               [12]  396 	mov	a,r6
      000149 A3               [24]  397 	inc	dptr
      00014A F0               [24]  398 	movx	@dptr,a
      00014B EF               [12]  399 	mov	a,r7
      00014C A3               [24]  400 	inc	dptr
      00014D F0               [24]  401 	movx	@dptr,a
                                    402 ;	sniffer.c:91: while (*s) uart_send_byte(*s++);
      00014E 90 00 14         [24]  403 	mov	dptr,#_uart_puts_s_65536_10
      000151 E0               [24]  404 	movx	a,@dptr
      000152 FD               [12]  405 	mov	r5,a
      000153 A3               [24]  406 	inc	dptr
      000154 E0               [24]  407 	movx	a,@dptr
      000155 FE               [12]  408 	mov	r6,a
      000156 A3               [24]  409 	inc	dptr
      000157 E0               [24]  410 	movx	a,@dptr
      000158 FF               [12]  411 	mov	r7,a
      000159                        412 00101$:
      000159 8D 82            [24]  413 	mov	dpl,r5
      00015B 8E 83            [24]  414 	mov	dph,r6
      00015D 8F F0            [24]  415 	mov	b,r7
      00015F 12 05 68         [24]  416 	lcall	__gptrget
      000162 FC               [12]  417 	mov	r4,a
      000163 60 23            [24]  418 	jz	00108$
      000165 0D               [12]  419 	inc	r5
      000166 BD 00 01         [24]  420 	cjne	r5,#0x00,00116$
      000169 0E               [12]  421 	inc	r6
      00016A                        422 00116$:
      00016A 90 00 14         [24]  423 	mov	dptr,#_uart_puts_s_65536_10
      00016D ED               [12]  424 	mov	a,r5
      00016E F0               [24]  425 	movx	@dptr,a
      00016F EE               [12]  426 	mov	a,r6
      000170 A3               [24]  427 	inc	dptr
      000171 F0               [24]  428 	movx	@dptr,a
      000172 EF               [12]  429 	mov	a,r7
      000173 A3               [24]  430 	inc	dptr
      000174 F0               [24]  431 	movx	@dptr,a
      000175 8C 82            [24]  432 	mov	dpl,r4
      000177 C0 07            [24]  433 	push	ar7
      000179 C0 06            [24]  434 	push	ar6
      00017B C0 05            [24]  435 	push	ar5
      00017D 12 00 98         [24]  436 	lcall	_uart_send_byte
      000180 D0 05            [24]  437 	pop	ar5
      000182 D0 06            [24]  438 	pop	ar6
      000184 D0 07            [24]  439 	pop	ar7
      000186 80 D1            [24]  440 	sjmp	00101$
      000188                        441 00108$:
      000188 90 00 14         [24]  442 	mov	dptr,#_uart_puts_s_65536_10
      00018B ED               [12]  443 	mov	a,r5
      00018C F0               [24]  444 	movx	@dptr,a
      00018D EE               [12]  445 	mov	a,r6
      00018E A3               [24]  446 	inc	dptr
      00018F F0               [24]  447 	movx	@dptr,a
      000190 EF               [12]  448 	mov	a,r7
      000191 A3               [24]  449 	inc	dptr
      000192 F0               [24]  450 	movx	@dptr,a
                                    451 ;	sniffer.c:92: }
      000193 22               [24]  452 	ret
                                    453 ;------------------------------------------------------------
                                    454 ;Allocation info for local variables in function 'uart_check_cmd'
                                    455 ;------------------------------------------------------------
                                    456 ;state                     Allocated with name '_uart_check_cmd_state_65536_13'
                                    457 ;ch_val                    Allocated with name '_uart_check_cmd_ch_val_65536_13'
                                    458 ;c                         Allocated with name '_uart_check_cmd_c_131072_14'
                                    459 ;------------------------------------------------------------
                                    460 ;	sniffer.c:95: void uart_check_cmd(void) {
                                    461 ;	-----------------------------------------
                                    462 ;	 function uart_check_cmd
                                    463 ;	-----------------------------------------
      000194                        464 _uart_check_cmd:
                                    465 ;	sniffer.c:99: if (U0CSR & 0x04) { // RX_BYTE готов
      000194 E5 86            [12]  466 	mov	a,_U0CSR
      000196 20 E2 01         [24]  467 	jb	acc.2,00159$
      000199 22               [24]  468 	ret
      00019A                        469 00159$:
                                    470 ;	sniffer.c:100: char c = U0DBUF;
      00019A 90 00 19         [24]  471 	mov	dptr,#_uart_check_cmd_c_131072_14
      00019D E5 C1            [12]  472 	mov	a,_U0DBUF
      00019F F0               [24]  473 	movx	@dptr,a
                                    474 ;	sniffer.c:101: if (c == 'c' || c == 'C') {
      0001A0 E0               [24]  475 	movx	a,@dptr
      0001A1 FF               [12]  476 	mov	r7,a
      0001A2 BF 63 02         [24]  477 	cjne	r7,#0x63,00160$
      0001A5 80 03            [24]  478 	sjmp	00115$
      0001A7                        479 00160$:
      0001A7 BF 43 0C         [24]  480 	cjne	r7,#0x43,00116$
      0001AA                        481 00115$:
                                    482 ;	sniffer.c:102: state = 1;
      0001AA 90 00 17         [24]  483 	mov	dptr,#_uart_check_cmd_state_65536_13
      0001AD 74 01            [12]  484 	mov	a,#0x01
      0001AF F0               [24]  485 	movx	@dptr,a
                                    486 ;	sniffer.c:103: ch_val = 0;
      0001B0 90 00 18         [24]  487 	mov	dptr,#_uart_check_cmd_ch_val_65536_13
      0001B3 E4               [12]  488 	clr	a
      0001B4 F0               [24]  489 	movx	@dptr,a
      0001B5 22               [24]  490 	ret
      0001B6                        491 00116$:
                                    492 ;	sniffer.c:104: } else if (state == 1 && c >= '0' && c <= '9') {
      0001B6 90 00 17         [24]  493 	mov	dptr,#_uart_check_cmd_state_65536_13
      0001B9 E0               [24]  494 	movx	a,@dptr
      0001BA FE               [12]  495 	mov	r6,a
      0001BB BE 01 03         [24]  496 	cjne	r6,#0x01,00163$
      0001BE EE               [12]  497 	mov	a,r6
      0001BF 80 01            [24]  498 	sjmp	00164$
      0001C1                        499 00163$:
      0001C1 E4               [12]  500 	clr	a
      0001C2                        501 00164$:
      0001C2 FE               [12]  502 	mov	r6,a
      0001C3 60 19            [24]  503 	jz	00111$
      0001C5 BF 30 00         [24]  504 	cjne	r7,#0x30,00166$
      0001C8                        505 00166$:
      0001C8 40 14            [24]  506 	jc	00111$
      0001CA EF               [12]  507 	mov	a,r7
      0001CB 24 C6            [12]  508 	add	a,#0xff - 0x39
      0001CD 40 0F            [24]  509 	jc	00111$
                                    510 ;	sniffer.c:105: ch_val = ch_val * 10 + (c - '0');
      0001CF 90 00 18         [24]  511 	mov	dptr,#_uart_check_cmd_ch_val_65536_13
      0001D2 E0               [24]  512 	movx	a,@dptr
      0001D3 75 F0 0A         [24]  513 	mov	b,#0x0a
      0001D6 A4               [48]  514 	mul	ab
      0001D7 FD               [12]  515 	mov	r5,a
      0001D8 EF               [12]  516 	mov	a,r7
      0001D9 24 D0            [12]  517 	add	a,#0xd0
      0001DB 2D               [12]  518 	add	a,r5
      0001DC F0               [24]  519 	movx	@dptr,a
      0001DD 22               [24]  520 	ret
      0001DE                        521 00111$:
                                    522 ;	sniffer.c:106: } else if (state == 1 && (c == '\r' || c == '\n')) {
      0001DE EE               [12]  523 	mov	a,r6
      0001DF 60 4D            [24]  524 	jz	00106$
      0001E1 90 00 19         [24]  525 	mov	dptr,#_uart_check_cmd_c_131072_14
      0001E4 E0               [24]  526 	movx	a,@dptr
      0001E5 FF               [12]  527 	mov	r7,a
      0001E6 BF 0D 02         [24]  528 	cjne	r7,#0x0d,00170$
      0001E9 80 03            [24]  529 	sjmp	00105$
      0001EB                        530 00170$:
      0001EB BF 0A 40         [24]  531 	cjne	r7,#0x0a,00106$
      0001EE                        532 00105$:
                                    533 ;	sniffer.c:107: if (ch_val >= 11 && ch_val <= 26) {
      0001EE 90 00 18         [24]  534 	mov	dptr,#_uart_check_cmd_ch_val_65536_13
      0001F1 E0               [24]  535 	movx	a,@dptr
      0001F2 FF               [12]  536 	mov	r7,a
      0001F3 BF 0B 00         [24]  537 	cjne	r7,#0x0b,00173$
      0001F6                        538 00173$:
      0001F6 40 27            [24]  539 	jc	00102$
      0001F8 EF               [12]  540 	mov	a,r7
      0001F9 24 E5            [12]  541 	add	a,#0xff - 0x1a
      0001FB 40 22            [24]  542 	jc	00102$
                                    543 ;	sniffer.c:108: radio_set_channel(ch_val);
      0001FD 8F 82            [24]  544 	mov	dpl,r7
      0001FF 12 02 34         [24]  545 	lcall	_radio_set_channel
                                    546 ;	sniffer.c:109: uart_puts("CH SET: ");
      000202 90 05 88         [24]  547 	mov	dptr,#___str_1
      000205 75 F0 80         [24]  548 	mov	b,#0x80
      000208 12 01 3E         [24]  549 	lcall	_uart_puts
                                    550 ;	sniffer.c:110: uart_send_hex(ch_val);
      00020B 90 00 18         [24]  551 	mov	dptr,#_uart_check_cmd_ch_val_65536_13
      00020E E0               [24]  552 	movx	a,@dptr
      00020F F5 82            [12]  553 	mov	dpl,a
      000211 12 00 AA         [24]  554 	lcall	_uart_send_hex
                                    555 ;	sniffer.c:111: uart_puts("\r\n");
      000214 90 05 91         [24]  556 	mov	dptr,#___str_2
      000217 75 F0 80         [24]  557 	mov	b,#0x80
      00021A 12 01 3E         [24]  558 	lcall	_uart_puts
      00021D 80 09            [24]  559 	sjmp	00103$
      00021F                        560 00102$:
                                    561 ;	sniffer.c:113: uart_puts("ERR CH (11-26)\r\n");
      00021F 90 05 94         [24]  562 	mov	dptr,#___str_3
      000222 75 F0 80         [24]  563 	mov	b,#0x80
      000225 12 01 3E         [24]  564 	lcall	_uart_puts
      000228                        565 00103$:
                                    566 ;	sniffer.c:115: state = 0;
      000228 90 00 17         [24]  567 	mov	dptr,#_uart_check_cmd_state_65536_13
      00022B E4               [12]  568 	clr	a
      00022C F0               [24]  569 	movx	@dptr,a
      00022D 22               [24]  570 	ret
      00022E                        571 00106$:
                                    572 ;	sniffer.c:117: state = 0;
      00022E 90 00 17         [24]  573 	mov	dptr,#_uart_check_cmd_state_65536_13
      000231 E4               [12]  574 	clr	a
      000232 F0               [24]  575 	movx	@dptr,a
                                    576 ;	sniffer.c:120: }
      000233 22               [24]  577 	ret
                                    578 ;------------------------------------------------------------
                                    579 ;Allocation info for local variables in function 'radio_set_channel'
                                    580 ;------------------------------------------------------------
                                    581 ;ch                        Allocated with name '_radio_set_channel_ch_65536_21'
                                    582 ;------------------------------------------------------------
                                    583 ;	sniffer.c:125: void radio_set_channel(uint8_t ch) {
                                    584 ;	-----------------------------------------
                                    585 ;	 function radio_set_channel
                                    586 ;	-----------------------------------------
      000234                        587 _radio_set_channel:
      000234 E5 82            [12]  588 	mov	a,dpl
      000236 90 00 1A         [24]  589 	mov	dptr,#_radio_set_channel_ch_65536_21
      000239 F0               [24]  590 	movx	@dptr,a
                                    591 ;	sniffer.c:126: if (ch < 11 || ch > 26) return;
      00023A E0               [24]  592 	movx	a,@dptr
      00023B FF               [12]  593 	mov	r7,a
      00023C BF 0B 00         [24]  594 	cjne	r7,#0x0b,00110$
      00023F                        595 00110$:
      00023F 40 05            [24]  596 	jc	00101$
      000241 EF               [12]  597 	mov	a,r7
      000242 24 E5            [12]  598 	add	a,#0xff - 0x1a
      000244 50 01            [24]  599 	jnc	00102$
      000246                        600 00101$:
      000246 22               [24]  601 	ret
      000247                        602 00102$:
                                    603 ;	sniffer.c:127: RFST = ISRFOFF;
      000247 75 E1 EF         [24]  604 	mov	_RFST,#0xef
                                    605 ;	sniffer.c:131: FREQCTRL = 11 + 5 * (ch - 11);
      00024A EF               [12]  606 	mov	a,r7
      00024B 24 F5            [12]  607 	add	a,#0xf5
      00024D 75 F0 05         [24]  608 	mov	b,#0x05
      000250 A4               [48]  609 	mul	ab
      000251 24 0B            [12]  610 	add	a,#0x0b
      000253 90 61 8F         [24]  611 	mov	dptr,#0x618f
      000256 F0               [24]  612 	movx	@dptr,a
                                    613 ;	sniffer.c:134: RFST = ISFLUSHRX;
      000257 75 E1 ED         [24]  614 	mov	_RFST,#0xed
                                    615 ;	sniffer.c:135: RFST = ISRXON;
      00025A 75 E1 E3         [24]  616 	mov	_RFST,#0xe3
                                    617 ;	sniffer.c:136: }
      00025D 22               [24]  618 	ret
                                    619 ;------------------------------------------------------------
                                    620 ;Allocation info for local variables in function 'radio_sniffer_init'
                                    621 ;------------------------------------------------------------
                                    622 ;channel                   Allocated with name '_radio_sniffer_init_channel_65536_23'
                                    623 ;------------------------------------------------------------
                                    624 ;	sniffer.c:138: void radio_sniffer_init(uint8_t channel) {
                                    625 ;	-----------------------------------------
                                    626 ;	 function radio_sniffer_init
                                    627 ;	-----------------------------------------
      00025E                        628 _radio_sniffer_init:
      00025E E5 82            [12]  629 	mov	a,dpl
      000260 90 00 1B         [24]  630 	mov	dptr,#_radio_sniffer_init_channel_65536_23
      000263 F0               [24]  631 	movx	@dptr,a
                                    632 ;	sniffer.c:140: FRMCTRL0 |= 0x60; // AUTOCRC = 1 (аппаратная проверка CRC, в буфере заменяется на RSSI/LQI)
      000264 90 61 89         [24]  633 	mov	dptr,#0x6189
      000267 E0               [24]  634 	movx	a,@dptr
      000268 44 60            [12]  635 	orl	a,#0x60
      00026A F0               [24]  636 	movx	@dptr,a
                                    637 ;	sniffer.c:141: AGCCTRL1 = 0x15;
      00026B 90 61 B2         [24]  638 	mov	dptr,#0x61b2
      00026E 74 15            [12]  639 	mov	a,#0x15
      000270 F0               [24]  640 	movx	@dptr,a
                                    641 ;	sniffer.c:142: FSCAL1 = 0x00;
      000271 90 61 AE         [24]  642 	mov	dptr,#0x61ae
      000274 E4               [12]  643 	clr	a
      000275 F0               [24]  644 	movx	@dptr,a
                                    645 ;	sniffer.c:145: FRMFILT0 = 0x00; // Отключить фильтрацию пакетов (режим сниффера)
      000276 90 61 80         [24]  646 	mov	dptr,#0x6180
      000279 F0               [24]  647 	movx	@dptr,a
                                    648 ;	sniffer.c:146: FRMFILT1 = 0x00;
      00027A 90 61 81         [24]  649 	mov	dptr,#0x6181
      00027D F0               [24]  650 	movx	@dptr,a
                                    651 ;	sniffer.c:147: FRMCTRL0 &= ~0x20; // AUTOACK = 0
      00027E 90 61 89         [24]  652 	mov	dptr,#0x6189
      000281 E0               [24]  653 	movx	a,@dptr
      000282 54 DF            [12]  654 	anl	a,#0xdf
      000284 F0               [24]  655 	movx	@dptr,a
                                    656 ;	sniffer.c:149: radio_set_channel(channel);
      000285 90 00 1B         [24]  657 	mov	dptr,#_radio_sniffer_init_channel_65536_23
      000288 E0               [24]  658 	movx	a,@dptr
      000289 F5 82            [12]  659 	mov	dpl,a
                                    660 ;	sniffer.c:150: }
      00028B 02 02 34         [24]  661 	ljmp	_radio_set_channel
                                    662 ;------------------------------------------------------------
                                    663 ;Allocation info for local variables in function 'main'
                                    664 ;------------------------------------------------------------
                                    665 ;pkt_len                   Allocated with name '_main_pkt_len_65536_26'
                                    666 ;i                         Allocated with name '_main_i_65536_26'
                                    667 ;pkt_buf                   Allocated with name '_main_pkt_buf_65536_26'
                                    668 ;fcf                       Allocated with name '_main_fcf_327680_32'
                                    669 ;seq_num                   Allocated with name '_main_seq_num_327680_32'
                                    670 ;pan_id_comp               Allocated with name '_main_pan_id_comp_327680_32'
                                    671 ;dest_addr_mode            Allocated with name '_main_dest_addr_mode_327680_32'
                                    672 ;src_addr_mode             Allocated with name '_main_src_addr_mode_327680_32'
                                    673 ;offset                    Allocated with name '_main_offset_327680_32'
                                    674 ;dst_short                 Allocated with name '_main_dst_short_327681_33'
                                    675 ;dst_offset                Allocated with name '_main_dst_offset_327681_33'
                                    676 ;src_short                 Allocated with name '_main_src_short_327682_39'
                                    677 ;src_offset                Allocated with name '_main_src_offset_327682_39'
                                    678 ;------------------------------------------------------------
                                    679 ;	sniffer.c:152: void main(void) {
                                    680 ;	-----------------------------------------
                                    681 ;	 function main
                                    682 ;	-----------------------------------------
      00028E                        683 _main:
                                    684 ;	sniffer.c:156: clock_init();
      00028E 12 00 6B         [24]  685 	lcall	_clock_init
                                    686 ;	sniffer.c:157: uart_init();  
      000291 12 00 77         [24]  687 	lcall	_uart_init
                                    688 ;	sniffer.c:159: radio_sniffer_init(11);
      000294 75 82 0B         [24]  689 	mov	dpl,#0x0b
      000297 12 02 5E         [24]  690 	lcall	_radio_sniffer_init
                                    691 ;	sniffer.c:161: while (1) {
      00029A                        692 00143$:
                                    693 ;	sniffer.c:162: uart_check_cmd();
      00029A 12 01 94         [24]  694 	lcall	_uart_check_cmd
                                    695 ;	sniffer.c:165: if (RFIRQF0 & 0x40) {  // RXPKTDONE (bit 6)
      00029D E5 E9            [12]  696 	mov	a,_RFIRQF0
      00029F 30 E6 F8         [24]  697 	jnb	acc.6,00143$
                                    698 ;	sniffer.c:166: RFIRQF0 &= ~0x40;
      0002A2 53 E9 BF         [24]  699 	anl	_RFIRQF0,#0xbf
                                    700 ;	sniffer.c:167: S1CON = 0x00; // Сбрасываем RFIF_1 и RFIF_0
      0002A5 75 9B 00         [24]  701 	mov	_S1CON,#0x00
                                    702 ;	sniffer.c:169: if (RXFIFOCNT > 0) { // Проверка, что в буфере что-то есть
      0002A8 90 61 9B         [24]  703 	mov	dptr,#0x619b
      0002AB E0               [24]  704 	movx	a,@dptr
      0002AC 60 EC            [24]  705 	jz	00143$
                                    706 ;	sniffer.c:170: pkt_len = RFD; // Первый байт в FIFO — длина пакета
      0002AE 90 00 1C         [24]  707 	mov	dptr,#_main_pkt_len_65536_26
      0002B1 E5 D9            [12]  708 	mov	a,_RFD
      0002B3 F0               [24]  709 	movx	@dptr,a
                                    710 ;	sniffer.c:172: for (i = 0; i < pkt_len; i++) {
      0002B4 E0               [24]  711 	movx	a,@dptr
      0002B5 FF               [12]  712 	mov	r7,a
      0002B6 7E 00            [12]  713 	mov	r6,#0x00
      0002B8                        714 00146$:
      0002B8 C3               [12]  715 	clr	c
      0002B9 EE               [12]  716 	mov	a,r6
      0002BA 9F               [12]  717 	subb	a,r7
      0002BB 50 16            [24]  718 	jnc	00103$
                                    719 ;	sniffer.c:174: if (RXFIFOCNT > 0) pkt_buf[i] = RFD;
      0002BD 90 61 9B         [24]  720 	mov	dptr,#0x619b
      0002C0 E0               [24]  721 	movx	a,@dptr
      0002C1 60 0D            [24]  722 	jz	00147$
      0002C3 EE               [12]  723 	mov	a,r6
      0002C4 24 1D            [12]  724 	add	a,#_main_pkt_buf_65536_26
      0002C6 F5 82            [12]  725 	mov	dpl,a
      0002C8 E4               [12]  726 	clr	a
      0002C9 34 00            [12]  727 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      0002CB F5 83            [12]  728 	mov	dph,a
      0002CD E5 D9            [12]  729 	mov	a,_RFD
      0002CF F0               [24]  730 	movx	@dptr,a
      0002D0                        731 00147$:
                                    732 ;	sniffer.c:172: for (i = 0; i < pkt_len; i++) {
      0002D0 0E               [12]  733 	inc	r6
      0002D1 80 E5            [24]  734 	sjmp	00146$
      0002D3                        735 00103$:
                                    736 ;	sniffer.c:186: uart_send_hex(pkt_len);
      0002D3 8F 82            [24]  737 	mov	dpl,r7
      0002D5 C0 07            [24]  738 	push	ar7
      0002D7 12 00 AA         [24]  739 	lcall	_uart_send_hex
                                    740 ;	sniffer.c:187: uart_send_byte('|');
      0002DA 75 82 7C         [24]  741 	mov	dpl,#0x7c
      0002DD 12 00 98         [24]  742 	lcall	_uart_send_byte
      0002E0 D0 07            [24]  743 	pop	ar7
                                    744 ;	sniffer.c:190: if (pkt_len >= 10) { 
      0002E2 BF 0A 00         [24]  745 	cjne	r7,#0x0a,00255$
      0002E5                        746 00255$:
      0002E5 50 03            [24]  747 	jnc	00256$
      0002E7 02 04 FC         [24]  748 	ljmp	00177$
      0002EA                        749 00256$:
                                    750 ;	sniffer.c:191: uint16_t fcf = pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
      0002EA 90 00 1D         [24]  751 	mov	dptr,#_main_pkt_buf_65536_26
      0002ED E0               [24]  752 	movx	a,@dptr
      0002EE FF               [12]  753 	mov	r7,a
      0002EF 90 00 1E         [24]  754 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0001)
      0002F2 E0               [24]  755 	movx	a,@dptr
      0002F3 FD               [12]  756 	mov	r5,a
      0002F4 E4               [12]  757 	clr	a
      0002F5 FE               [12]  758 	mov	r6,a
      0002F6 FC               [12]  759 	mov	r4,a
      0002F7 EF               [12]  760 	mov	a,r7
      0002F8 42 06            [12]  761 	orl	ar6,a
      0002FA EC               [12]  762 	mov	a,r4
      0002FB 42 05            [12]  763 	orl	ar5,a
                                    764 ;	sniffer.c:192: uint8_t seq_num  = pkt_buf[2];
      0002FD 90 00 1F         [24]  765 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0002)
      000300 E0               [24]  766 	movx	a,@dptr
      000301 FF               [12]  767 	mov	r7,a
                                    768 ;	sniffer.c:194: uint8_t pan_id_comp   = (fcf >> 6) & 0x01;  // Бит 6: PAN ID Compression
      000302 EE               [12]  769 	mov	a,r6
      000303 23               [12]  770 	rl	a
      000304 23               [12]  771 	rl	a
      000305 54 01            [12]  772 	anl	a,#0x01
      000307 FC               [12]  773 	mov	r4,a
                                    774 ;	sniffer.c:195: uint8_t dest_addr_mode = (fcf >> 10) & 0x03; // Биты 10-11: Dest Addr Mode
      000308 ED               [12]  775 	mov	a,r5
      000309 03               [12]  776 	rr	a
      00030A 03               [12]  777 	rr	a
      00030B 54 3F            [12]  778 	anl	a,#0x3f
      00030D FA               [12]  779 	mov	r2,a
      00030E 74 03            [12]  780 	mov	a,#0x03
      000310 5A               [12]  781 	anl	a,r2
      000311 FB               [12]  782 	mov	r3,a
                                    783 ;	sniffer.c:196: uint8_t src_addr_mode  = (fcf >> 14) & 0x03; // Биты 14-15: Src Addr Mode
      000312 ED               [12]  784 	mov	a,r5
      000313 23               [12]  785 	rl	a
      000314 23               [12]  786 	rl	a
      000315 54 03            [12]  787 	anl	a,#0x03
      000317 FE               [12]  788 	mov	r6,a
      000318 53 06 03         [24]  789 	anl	ar6,#0x03
                                    790 ;	sniffer.c:220: uart_send_hex(seq_num);
      00031B 8F 82            [24]  791 	mov	dpl,r7
      00031D C0 06            [24]  792 	push	ar6
      00031F C0 04            [24]  793 	push	ar4
      000321 C0 03            [24]  794 	push	ar3
      000323 12 00 AA         [24]  795 	lcall	_uart_send_hex
                                    796 ;	sniffer.c:221: uart_send_byte('|');
      000326 75 82 7C         [24]  797 	mov	dpl,#0x7c
      000329 12 00 98         [24]  798 	lcall	_uart_send_byte
      00032C D0 03            [24]  799 	pop	ar3
      00032E D0 04            [24]  800 	pop	ar4
      000330 D0 06            [24]  801 	pop	ar6
                                    802 ;	sniffer.c:223: uint16_t dst_short = 0;
      000332 90 00 9D         [24]  803 	mov	dptr,#_main_dst_short_327681_33
      000335 E4               [12]  804 	clr	a
      000336 F0               [24]  805 	movx	@dptr,a
      000337 A3               [24]  806 	inc	dptr
      000338 F0               [24]  807 	movx	@dptr,a
                                    808 ;	sniffer.c:224: uint8_t dst_offset = 4; // Начинаем сразу после seq_num
      000339 90 00 9F         [24]  809 	mov	dptr,#_main_dst_offset_327681_33
      00033C 74 04            [12]  810 	mov	a,#0x04
      00033E F0               [24]  811 	movx	@dptr,a
                                    812 ;	sniffer.c:226: if (dest_addr_mode != 0) {
      00033F EB               [12]  813 	mov	a,r3
      000340 60 4E            [24]  814 	jz	00110$
                                    815 ;	sniffer.c:228: dst_offset += 2; 
      000342 90 00 9F         [24]  816 	mov	dptr,#_main_dst_offset_327681_33
      000345 74 06            [12]  817 	mov	a,#0x06
      000347 F0               [24]  818 	movx	@dptr,a
                                    819 ;	sniffer.c:230: if (dest_addr_mode == 2) { // Short Address
      000348 BB 02 22         [24]  820 	cjne	r3,#0x02,00107$
                                    821 ;	sniffer.c:231: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
      00034B 90 00 23         [24]  822 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0006)
      00034E E0               [24]  823 	movx	a,@dptr
      00034F FF               [12]  824 	mov	r7,a
      000350 90 00 24         [24]  825 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0007)
      000353 E0               [24]  826 	movx	a,@dptr
      000354 FA               [12]  827 	mov	r2,a
      000355 7D 00            [12]  828 	mov	r5,#0x00
      000357 8F 01            [24]  829 	mov	ar1,r7
      000359 7F 00            [12]  830 	mov	r7,#0x00
      00035B 90 00 9D         [24]  831 	mov	dptr,#_main_dst_short_327681_33
      00035E ED               [12]  832 	mov	a,r5
      00035F 49               [12]  833 	orl	a,r1
      000360 F0               [24]  834 	movx	@dptr,a
      000361 EA               [12]  835 	mov	a,r2
      000362 4F               [12]  836 	orl	a,r7
      000363 A3               [24]  837 	inc	dptr
      000364 F0               [24]  838 	movx	@dptr,a
                                    839 ;	sniffer.c:232: dst_offset += 2;
      000365 90 00 9F         [24]  840 	mov	dptr,#_main_dst_offset_327681_33
      000368 74 08            [12]  841 	mov	a,#0x08
      00036A F0               [24]  842 	movx	@dptr,a
      00036B 80 23            [24]  843 	sjmp	00110$
      00036D                        844 00107$:
                                    845 ;	sniffer.c:233: } else if (dest_addr_mode == 3) { // Extended Address
      00036D BB 03 20         [24]  846 	cjne	r3,#0x03,00110$
                                    847 ;	sniffer.c:235: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
      000370 90 00 23         [24]  848 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0006)
      000373 E0               [24]  849 	movx	a,@dptr
      000374 FF               [12]  850 	mov	r7,a
      000375 90 00 24         [24]  851 	mov	dptr,#(_main_pkt_buf_65536_26 + 0x0007)
      000378 E0               [24]  852 	movx	a,@dptr
      000379 FA               [12]  853 	mov	r2,a
      00037A 7D 00            [12]  854 	mov	r5,#0x00
      00037C 8F 01            [24]  855 	mov	ar1,r7
      00037E 7F 00            [12]  856 	mov	r7,#0x00
      000380 90 00 9D         [24]  857 	mov	dptr,#_main_dst_short_327681_33
      000383 ED               [12]  858 	mov	a,r5
      000384 49               [12]  859 	orl	a,r1
      000385 F0               [24]  860 	movx	@dptr,a
      000386 EA               [12]  861 	mov	a,r2
      000387 4F               [12]  862 	orl	a,r7
      000388 A3               [24]  863 	inc	dptr
      000389 F0               [24]  864 	movx	@dptr,a
                                    865 ;	sniffer.c:236: dst_offset += 8;
      00038A 90 00 9F         [24]  866 	mov	dptr,#_main_dst_offset_327681_33
      00038D 74 0E            [12]  867 	mov	a,#0x0e
      00038F F0               [24]  868 	movx	@dptr,a
      000390                        869 00110$:
                                    870 ;	sniffer.c:240: if (dest_addr_mode == 0) {
      000390 EB               [12]  871 	mov	a,r3
      000391 70 17            [24]  872 	jnz	00112$
                                    873 ;	sniffer.c:241: uart_puts("no_dst");
      000393 90 05 A5         [24]  874 	mov	dptr,#___str_4
      000396 75 F0 80         [24]  875 	mov	b,#0x80
      000399 C0 06            [24]  876 	push	ar6
      00039B C0 04            [24]  877 	push	ar4
      00039D C0 03            [24]  878 	push	ar3
      00039F 12 01 3E         [24]  879 	lcall	_uart_puts
      0003A2 D0 03            [24]  880 	pop	ar3
      0003A4 D0 04            [24]  881 	pop	ar4
      0003A6 D0 06            [24]  882 	pop	ar6
      0003A8 80 32            [24]  883 	sjmp	00113$
      0003AA                        884 00112$:
                                    885 ;	sniffer.c:243: uart_send_hex(dst_short >> 8); 
      0003AA 90 00 9D         [24]  886 	mov	dptr,#_main_dst_short_327681_33
      0003AD E0               [24]  887 	movx	a,@dptr
      0003AE FD               [12]  888 	mov	r5,a
      0003AF A3               [24]  889 	inc	dptr
      0003B0 E0               [24]  890 	movx	a,@dptr
      0003B1 FF               [12]  891 	mov	r7,a
      0003B2 F5 82            [12]  892 	mov	dpl,a
      0003B4 C0 07            [24]  893 	push	ar7
      0003B6 C0 06            [24]  894 	push	ar6
      0003B8 C0 05            [24]  895 	push	ar5
      0003BA C0 04            [24]  896 	push	ar4
      0003BC C0 03            [24]  897 	push	ar3
      0003BE 12 00 AA         [24]  898 	lcall	_uart_send_hex
      0003C1 D0 03            [24]  899 	pop	ar3
      0003C3 D0 04            [24]  900 	pop	ar4
      0003C5 D0 05            [24]  901 	pop	ar5
      0003C7 D0 06            [24]  902 	pop	ar6
      0003C9 D0 07            [24]  903 	pop	ar7
                                    904 ;	sniffer.c:244: uart_send_hex(dst_short & 0xFF);
      0003CB 8D 82            [24]  905 	mov	dpl,r5
      0003CD C0 06            [24]  906 	push	ar6
      0003CF C0 04            [24]  907 	push	ar4
      0003D1 C0 03            [24]  908 	push	ar3
      0003D3 12 00 AA         [24]  909 	lcall	_uart_send_hex
      0003D6 D0 03            [24]  910 	pop	ar3
      0003D8 D0 04            [24]  911 	pop	ar4
      0003DA D0 06            [24]  912 	pop	ar6
      0003DC                        913 00113$:
                                    914 ;	sniffer.c:247: uart_send_byte('|');
      0003DC 75 82 7C         [24]  915 	mov	dpl,#0x7c
      0003DF C0 06            [24]  916 	push	ar6
      0003E1 C0 04            [24]  917 	push	ar4
      0003E3 C0 03            [24]  918 	push	ar3
      0003E5 12 00 98         [24]  919 	lcall	_uart_send_byte
      0003E8 D0 03            [24]  920 	pop	ar3
      0003EA D0 04            [24]  921 	pop	ar4
      0003EC D0 06            [24]  922 	pop	ar6
                                    923 ;	sniffer.c:249: uint16_t src_short = 0;
      0003EE 90 00 A0         [24]  924 	mov	dptr,#_main_src_short_327682_39
      0003F1 E4               [12]  925 	clr	a
      0003F2 F0               [24]  926 	movx	@dptr,a
      0003F3 A3               [24]  927 	inc	dptr
      0003F4 F0               [24]  928 	movx	@dptr,a
                                    929 ;	sniffer.c:250: uint8_t src_offset = dst_offset; // Начинаем там, где закончили с DST
      0003F5 90 00 9F         [24]  930 	mov	dptr,#_main_dst_offset_327681_33
      0003F8 E0               [24]  931 	movx	a,@dptr
      0003F9 90 00 A2         [24]  932 	mov	dptr,#_main_src_offset_327682_39
      0003FC F0               [24]  933 	movx	@dptr,a
                                    934 ;	sniffer.c:252: if (src_addr_mode != 0) {
      0003FD EE               [12]  935 	mov	a,r6
      0003FE 60 7A            [24]  936 	jz	00123$
                                    937 ;	sniffer.c:255: if (!(dest_addr_mode != 0 && pan_id_comp == 1)) {
      000400 EB               [12]  938 	mov	a,r3
      000401 60 05            [24]  939 	jz	00114$
      000403 BC 01 02         [24]  940 	cjne	r4,#0x01,00265$
      000406 80 08            [24]  941 	sjmp	00115$
      000408                        942 00265$:
      000408                        943 00114$:
                                    944 ;	sniffer.c:256: src_offset += 2; // Пропускаем Src PAN ID
      000408 90 00 A2         [24]  945 	mov	dptr,#_main_src_offset_327682_39
      00040B E0               [24]  946 	movx	a,@dptr
      00040C FF               [12]  947 	mov	r7,a
      00040D 24 02            [12]  948 	add	a,#0x02
      00040F F0               [24]  949 	movx	@dptr,a
      000410                        950 00115$:
                                    951 ;	sniffer.c:259: if (src_addr_mode == 2) { // Short Address
      000410 BE 02 33         [24]  952 	cjne	r6,#0x02,00120$
                                    953 ;	sniffer.c:260: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
      000413 90 00 A2         [24]  954 	mov	dptr,#_main_src_offset_327682_39
      000416 E0               [24]  955 	movx	a,@dptr
      000417 FF               [12]  956 	mov	r7,a
      000418 24 1D            [12]  957 	add	a,#_main_pkt_buf_65536_26
      00041A F5 82            [12]  958 	mov	dpl,a
      00041C E4               [12]  959 	clr	a
      00041D 34 00            [12]  960 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      00041F F5 83            [12]  961 	mov	dph,a
      000421 E0               [24]  962 	movx	a,@dptr
      000422 FD               [12]  963 	mov	r5,a
      000423 7C 00            [12]  964 	mov	r4,#0x00
      000425 0F               [12]  965 	inc	r7
      000426 BF 00 01         [24]  966 	cjne	r7,#0x00,00268$
      000429 0C               [12]  967 	inc	r4
      00042A                        968 00268$:
      00042A EF               [12]  969 	mov	a,r7
      00042B 24 1D            [12]  970 	add	a,#_main_pkt_buf_65536_26
      00042D F5 82            [12]  971 	mov	dpl,a
      00042F EC               [12]  972 	mov	a,r4
      000430 34 00            [12]  973 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      000432 F5 83            [12]  974 	mov	dph,a
      000434 E0               [24]  975 	movx	a,@dptr
      000435 FC               [12]  976 	mov	r4,a
      000436 7F 00            [12]  977 	mov	r7,#0x00
      000438 7B 00            [12]  978 	mov	r3,#0x00
      00043A 90 00 A0         [24]  979 	mov	dptr,#_main_src_short_327682_39
      00043D EF               [12]  980 	mov	a,r7
      00043E 4D               [12]  981 	orl	a,r5
      00043F F0               [24]  982 	movx	@dptr,a
      000440 EC               [12]  983 	mov	a,r4
      000441 4B               [12]  984 	orl	a,r3
      000442 A3               [24]  985 	inc	dptr
      000443 F0               [24]  986 	movx	@dptr,a
                                    987 ;	sniffer.c:261: src_offset += 2;
      000444 80 34            [24]  988 	sjmp	00123$
      000446                        989 00120$:
                                    990 ;	sniffer.c:262: } else if (src_addr_mode == 3) { // Extended Address
      000446 BE 03 31         [24]  991 	cjne	r6,#0x03,00123$
                                    992 ;	sniffer.c:263: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
      000449 90 00 A2         [24]  993 	mov	dptr,#_main_src_offset_327682_39
      00044C E0               [24]  994 	movx	a,@dptr
      00044D FF               [12]  995 	mov	r7,a
      00044E 24 1D            [12]  996 	add	a,#_main_pkt_buf_65536_26
      000450 F5 82            [12]  997 	mov	dpl,a
      000452 E4               [12]  998 	clr	a
      000453 34 00            [12]  999 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      000455 F5 83            [12] 1000 	mov	dph,a
      000457 E0               [24] 1001 	movx	a,@dptr
      000458 FD               [12] 1002 	mov	r5,a
      000459 7C 00            [12] 1003 	mov	r4,#0x00
      00045B 0F               [12] 1004 	inc	r7
      00045C BF 00 01         [24] 1005 	cjne	r7,#0x00,00271$
      00045F 0C               [12] 1006 	inc	r4
      000460                       1007 00271$:
      000460 EF               [12] 1008 	mov	a,r7
      000461 24 1D            [12] 1009 	add	a,#_main_pkt_buf_65536_26
      000463 F5 82            [12] 1010 	mov	dpl,a
      000465 EC               [12] 1011 	mov	a,r4
      000466 34 00            [12] 1012 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      000468 F5 83            [12] 1013 	mov	dph,a
      00046A E0               [24] 1014 	movx	a,@dptr
      00046B FC               [12] 1015 	mov	r4,a
      00046C 7F 00            [12] 1016 	mov	r7,#0x00
      00046E 7B 00            [12] 1017 	mov	r3,#0x00
      000470 90 00 A0         [24] 1018 	mov	dptr,#_main_src_short_327682_39
      000473 EF               [12] 1019 	mov	a,r7
      000474 4D               [12] 1020 	orl	a,r5
      000475 F0               [24] 1021 	movx	@dptr,a
      000476 EC               [12] 1022 	mov	a,r4
      000477 4B               [12] 1023 	orl	a,r3
      000478 A3               [24] 1024 	inc	dptr
      000479 F0               [24] 1025 	movx	@dptr,a
                                   1026 ;	sniffer.c:264: src_offset += 8;
      00047A                       1027 00123$:
                                   1028 ;	sniffer.c:268: if (src_addr_mode == 0) {
      00047A EE               [12] 1029 	mov	a,r6
      00047B 70 0B            [24] 1030 	jnz	00125$
                                   1031 ;	sniffer.c:269: uart_puts("no_src");
      00047D 90 05 AC         [24] 1032 	mov	dptr,#___str_5
      000480 75 F0 80         [24] 1033 	mov	b,#0x80
      000483 12 01 3E         [24] 1034 	lcall	_uart_puts
      000486 80 1A            [24] 1035 	sjmp	00126$
      000488                       1036 00125$:
                                   1037 ;	sniffer.c:271: uart_send_hex(src_short >> 8); 
      000488 90 00 A0         [24] 1038 	mov	dptr,#_main_src_short_327682_39
      00048B E0               [24] 1039 	movx	a,@dptr
      00048C FE               [12] 1040 	mov	r6,a
      00048D A3               [24] 1041 	inc	dptr
      00048E E0               [24] 1042 	movx	a,@dptr
      00048F FF               [12] 1043 	mov	r7,a
      000490 F5 82            [12] 1044 	mov	dpl,a
      000492 C0 07            [24] 1045 	push	ar7
      000494 C0 06            [24] 1046 	push	ar6
      000496 12 00 AA         [24] 1047 	lcall	_uart_send_hex
      000499 D0 06            [24] 1048 	pop	ar6
      00049B D0 07            [24] 1049 	pop	ar7
                                   1050 ;	sniffer.c:272: uart_send_hex(src_short & 0xFF);
      00049D 8E 82            [24] 1051 	mov	dpl,r6
      00049F 12 00 AA         [24] 1052 	lcall	_uart_send_hex
      0004A2                       1053 00126$:
                                   1054 ;	sniffer.c:275: uart_send_byte('|');
      0004A2 75 82 7C         [24] 1055 	mov	dpl,#0x7c
      0004A5 12 00 98         [24] 1056 	lcall	_uart_send_byte
                                   1057 ;	sniffer.c:278: for (i = 0; i < pkt_len; i++) {
      0004A8 90 00 1C         [24] 1058 	mov	dptr,#_main_pkt_len_65536_26
      0004AB E0               [24] 1059 	movx	a,@dptr
      0004AC FF               [12] 1060 	mov	r7,a
      0004AD 7E 00            [12] 1061 	mov	r6,#0x00
      0004AF                       1062 00149$:
      0004AF C3               [12] 1063 	clr	c
      0004B0 EE               [12] 1064 	mov	a,r6
      0004B1 9F               [12] 1065 	subb	a,r7
      0004B2 40 03            [24] 1066 	jc	00273$
      0004B4 02 05 4D         [24] 1067 	ljmp	00135$
      0004B7                       1068 00273$:
                                   1069 ;	sniffer.c:279: uart_send_hex(pkt_buf[i]);
      0004B7 EE               [12] 1070 	mov	a,r6
      0004B8 24 1D            [12] 1071 	add	a,#_main_pkt_buf_65536_26
      0004BA F5 82            [12] 1072 	mov	dpl,a
      0004BC E4               [12] 1073 	clr	a
      0004BD 34 00            [12] 1074 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      0004BF F5 83            [12] 1075 	mov	dph,a
      0004C1 E0               [24] 1076 	movx	a,@dptr
      0004C2 F5 82            [12] 1077 	mov	dpl,a
      0004C4 C0 07            [24] 1078 	push	ar7
      0004C6 C0 06            [24] 1079 	push	ar6
      0004C8 12 00 AA         [24] 1080 	lcall	_uart_send_hex
      0004CB D0 06            [24] 1081 	pop	ar6
      0004CD D0 07            [24] 1082 	pop	ar7
                                   1083 ;	sniffer.c:280: if (i < pkt_len - 1) uart_send_byte(':');
      0004CF 8F 04            [24] 1084 	mov	ar4,r7
      0004D1 7D 00            [12] 1085 	mov	r5,#0x00
      0004D3 1C               [12] 1086 	dec	r4
      0004D4 BC FF 01         [24] 1087 	cjne	r4,#0xff,00274$
      0004D7 1D               [12] 1088 	dec	r5
      0004D8                       1089 00274$:
      0004D8 8E 02            [24] 1090 	mov	ar2,r6
      0004DA 7B 00            [12] 1091 	mov	r3,#0x00
      0004DC C3               [12] 1092 	clr	c
      0004DD EA               [12] 1093 	mov	a,r2
      0004DE 9C               [12] 1094 	subb	a,r4
      0004DF EB               [12] 1095 	mov	a,r3
      0004E0 64 80            [12] 1096 	xrl	a,#0x80
      0004E2 8D F0            [24] 1097 	mov	b,r5
      0004E4 63 F0 80         [24] 1098 	xrl	b,#0x80
      0004E7 95 F0            [12] 1099 	subb	a,b
      0004E9 50 0E            [24] 1100 	jnc	00150$
      0004EB 75 82 3A         [24] 1101 	mov	dpl,#0x3a
      0004EE C0 07            [24] 1102 	push	ar7
      0004F0 C0 06            [24] 1103 	push	ar6
      0004F2 12 00 98         [24] 1104 	lcall	_uart_send_byte
      0004F5 D0 06            [24] 1105 	pop	ar6
      0004F7 D0 07            [24] 1106 	pop	ar7
      0004F9                       1107 00150$:
                                   1108 ;	sniffer.c:278: for (i = 0; i < pkt_len; i++) {
      0004F9 0E               [12] 1109 	inc	r6
                                   1110 ;	sniffer.c:284: for (i = 0; i < pkt_len; i++) {
      0004FA 80 B3            [24] 1111 	sjmp	00149$
      0004FC                       1112 00177$:
      0004FC 90 00 1C         [24] 1113 	mov	dptr,#_main_pkt_len_65536_26
      0004FF E0               [24] 1114 	movx	a,@dptr
      000500 FF               [12] 1115 	mov	r7,a
      000501 7E 00            [12] 1116 	mov	r6,#0x00
      000503                       1117 00152$:
      000503 C3               [12] 1118 	clr	c
      000504 EE               [12] 1119 	mov	a,r6
      000505 9F               [12] 1120 	subb	a,r7
      000506 50 45            [24] 1121 	jnc	00135$
                                   1122 ;	sniffer.c:285: uart_send_hex(pkt_buf[i]);
      000508 EE               [12] 1123 	mov	a,r6
      000509 24 1D            [12] 1124 	add	a,#_main_pkt_buf_65536_26
      00050B F5 82            [12] 1125 	mov	dpl,a
      00050D E4               [12] 1126 	clr	a
      00050E 34 00            [12] 1127 	addc	a,#(_main_pkt_buf_65536_26 >> 8)
      000510 F5 83            [12] 1128 	mov	dph,a
      000512 E0               [24] 1129 	movx	a,@dptr
      000513 F5 82            [12] 1130 	mov	dpl,a
      000515 C0 07            [24] 1131 	push	ar7
      000517 C0 06            [24] 1132 	push	ar6
      000519 12 00 AA         [24] 1133 	lcall	_uart_send_hex
      00051C D0 06            [24] 1134 	pop	ar6
      00051E D0 07            [24] 1135 	pop	ar7
                                   1136 ;	sniffer.c:286: if (i < pkt_len - 1) uart_send_byte(':');
      000520 8F 04            [24] 1137 	mov	ar4,r7
      000522 7D 00            [12] 1138 	mov	r5,#0x00
      000524 1C               [12] 1139 	dec	r4
      000525 BC FF 01         [24] 1140 	cjne	r4,#0xff,00277$
      000528 1D               [12] 1141 	dec	r5
      000529                       1142 00277$:
      000529 8E 02            [24] 1143 	mov	ar2,r6
      00052B 7B 00            [12] 1144 	mov	r3,#0x00
      00052D C3               [12] 1145 	clr	c
      00052E EA               [12] 1146 	mov	a,r2
      00052F 9C               [12] 1147 	subb	a,r4
      000530 EB               [12] 1148 	mov	a,r3
      000531 64 80            [12] 1149 	xrl	a,#0x80
      000533 8D F0            [24] 1150 	mov	b,r5
      000535 63 F0 80         [24] 1151 	xrl	b,#0x80
      000538 95 F0            [12] 1152 	subb	a,b
      00053A 50 0E            [24] 1153 	jnc	00153$
      00053C 75 82 3A         [24] 1154 	mov	dpl,#0x3a
      00053F C0 07            [24] 1155 	push	ar7
      000541 C0 06            [24] 1156 	push	ar6
      000543 12 00 98         [24] 1157 	lcall	_uart_send_byte
      000546 D0 06            [24] 1158 	pop	ar6
      000548 D0 07            [24] 1159 	pop	ar7
      00054A                       1160 00153$:
                                   1161 ;	sniffer.c:284: for (i = 0; i < pkt_len; i++) {
      00054A 0E               [12] 1162 	inc	r6
      00054B 80 B6            [24] 1163 	sjmp	00152$
      00054D                       1164 00135$:
                                   1165 ;	sniffer.c:290: uart_puts("\r\n");
      00054D 90 05 91         [24] 1166 	mov	dptr,#___str_2
      000550 75 F0 80         [24] 1167 	mov	b,#0x80
      000553 12 01 3E         [24] 1168 	lcall	_uart_puts
                                   1169 ;	sniffer.c:293: if (RXFIFOCNT > 0) { // Чтобы не очищать пустой буфер
      000556 90 61 9B         [24] 1170 	mov	dptr,#0x619b
      000559 E0               [24] 1171 	movx	a,@dptr
      00055A 70 03            [24] 1172 	jnz	00279$
      00055C 02 02 9A         [24] 1173 	ljmp	00143$
      00055F                       1174 00279$:
                                   1175 ;	sniffer.c:294: RFST = ISFLUSHRX;
      00055F 75 E1 ED         [24] 1176 	mov	_RFST,#0xed
                                   1177 ;	sniffer.c:297: RFST = ISFLUSHRX; 
      000562 75 E1 ED         [24] 1178 	mov	_RFST,#0xed
                                   1179 ;	sniffer.c:302: }
      000565 02 02 9A         [24] 1180 	ljmp	00143$
                                   1181 	.area CSEG    (CODE)
                                   1182 	.area CONST   (CODE)
                                   1183 	.area CONST   (CODE)
      000588                       1184 ___str_1:
      000588 43 48 20 53 45 54 3A  1185 	.ascii "CH SET: "
             20
      000590 00                    1186 	.db 0x00
                                   1187 	.area CSEG    (CODE)
                                   1188 	.area CONST   (CODE)
      000591                       1189 ___str_2:
      000591 0D                    1190 	.db 0x0d
      000592 0A                    1191 	.db 0x0a
      000593 00                    1192 	.db 0x00
                                   1193 	.area CSEG    (CODE)
                                   1194 	.area CONST   (CODE)
      000594                       1195 ___str_3:
      000594 45 52 52 20 43 48 20  1196 	.ascii "ERR CH (11-26)"
             28 31 31 2D 32 36 29
      0005A2 0D                    1197 	.db 0x0d
      0005A3 0A                    1198 	.db 0x0a
      0005A4 00                    1199 	.db 0x00
                                   1200 	.area CSEG    (CODE)
                                   1201 	.area CONST   (CODE)
      0005A5                       1202 ___str_4:
      0005A5 6E 6F 5F 64 73 74     1203 	.ascii "no_dst"
      0005AB 00                    1204 	.db 0x00
                                   1205 	.area CSEG    (CODE)
                                   1206 	.area CONST   (CODE)
      0005AC                       1207 ___str_5:
      0005AC 6E 6F 5F 73 72 63     1208 	.ascii "no_src"
      0005B2 00                    1209 	.db 0x00
                                   1210 	.area CSEG    (CODE)
                                   1211 	.area XINIT   (CODE)
                                   1212 	.area CABS    (ABS,CODE)

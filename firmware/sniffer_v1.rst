                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module sniffer_v1
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-large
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
                                     81 	.area SSEG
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
                                    103 ; uninitialized external ram data
                                    104 ;--------------------------------------------------------
                                    105 	.area XSEG    (XDATA)
      000001                        106 _uart_send_byte_b_10000_6:
      000001                        107 	.ds 1
      000002                        108 _uart_send_hex_b_10000_8:
      000002                        109 	.ds 1
      000003                        110 _uart_send_hex_hex_10000_9:
      000003                        111 	.ds 17
      000014                        112 _uart_puts_s_10000_10:
      000014                        113 	.ds 3
      000017                        114 _uart_check_cmd_state_10000_13:
      000017                        115 	.ds 1
      000018                        116 _uart_check_cmd_ch_val_10000_13:
      000018                        117 	.ds 1
      000019                        118 _uart_check_cmd_c_20000_14:
      000019                        119 	.ds 1
      00001A                        120 _radio_set_channel_ch_10000_21:
      00001A                        121 	.ds 1
      00001B                        122 _radio_sniffer_init_channel_10000_23:
      00001B                        123 	.ds 1
      00001C                        124 _main_pkt_len_10000_26:
      00001C                        125 	.ds 1
      00001D                        126 _main_pkt_buf_10000_26:
      00001D                        127 	.ds 128
      00009D                        128 _main_dst_short_50001_33:
      00009D                        129 	.ds 2
      00009F                        130 _main_dst_offset_50001_33:
      00009F                        131 	.ds 1
      0000A0                        132 _main_src_short_50002_39:
      0000A0                        133 	.ds 2
      0000A2                        134 _main_src_offset_50002_39:
      0000A2                        135 	.ds 1
                                    136 ;--------------------------------------------------------
                                    137 ; absolute external ram data
                                    138 ;--------------------------------------------------------
                                    139 	.area XABS    (ABS,XDATA)
                                    140 ;--------------------------------------------------------
                                    141 ; initialized external ram data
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
      000000 02 00 4C         [24]  159 	ljmp	__sdcc_gsinit_startup
                                    160 ; restartable atomic support routines
      000003                        161 	.ds	5
      000008                        162 sdcc_atomic_exchange_rollback_start::
      000008 00               [12]  163 	nop
      000009 00               [12]  164 	nop
      00000A                        165 sdcc_atomic_exchange_pdata_impl:
      00000A E2               [24]  166 	movx	a, @r0
      00000B FB               [12]  167 	mov	r3, a
      00000C EA               [12]  168 	mov	a, r2
      00000D F2               [24]  169 	movx	@r0, a
      00000E 80 2C            [24]  170 	sjmp	sdcc_atomic_exchange_exit
      000010 00               [12]  171 	nop
      000011 00               [12]  172 	nop
      000012                        173 sdcc_atomic_exchange_xdata_impl:
      000012 E0               [24]  174 	movx	a, @dptr
      000013 FB               [12]  175 	mov	r3, a
      000014 EA               [12]  176 	mov	a, r2
      000015 F0               [24]  177 	movx	@dptr, a
      000016 80 24            [24]  178 	sjmp	sdcc_atomic_exchange_exit
      000018                        179 sdcc_atomic_compare_exchange_idata_impl:
      000018 E6               [12]  180 	mov	a, @r0
      000019 B5 02 02         [24]  181 	cjne	a, ar2, .+#5
      00001C EB               [12]  182 	mov	a, r3
      00001D F6               [12]  183 	mov	@r0, a
      00001E 22               [24]  184 	ret
      00001F 00               [12]  185 	nop
      000020                        186 sdcc_atomic_compare_exchange_pdata_impl:
      000020 E2               [24]  187 	movx	a, @r0
      000021 B5 02 02         [24]  188 	cjne	a, ar2, .+#5
      000024 EB               [12]  189 	mov	a, r3
      000025 F2               [24]  190 	movx	@r0, a
      000026 22               [24]  191 	ret
      000027 00               [12]  192 	nop
      000028                        193 sdcc_atomic_compare_exchange_xdata_impl:
      000028 E0               [24]  194 	movx	a, @dptr
      000029 B5 02 02         [24]  195 	cjne	a, ar2, .+#5
      00002C EB               [12]  196 	mov	a, r3
      00002D F0               [24]  197 	movx	@dptr, a
      00002E 22               [24]  198 	ret
      00002F                        199 sdcc_atomic_exchange_rollback_end::
                                    200 
      00002F                        201 sdcc_atomic_exchange_gptr_impl::
      00002F 30 F6 E0         [24]  202 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000032 A8 82            [24]  203 	mov	r0, dpl
      000034 20 F5 D3         [24]  204 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000037                        205 sdcc_atomic_exchange_idata_impl:
      000037 EA               [12]  206 	mov	a, r2
      000038 C6               [12]  207 	xch	a, @r0
      000039 F5 82            [12]  208 	mov	dpl, a
      00003B 22               [24]  209 	ret
      00003C                        210 sdcc_atomic_exchange_exit:
      00003C 8B 82            [24]  211 	mov	dpl, r3
      00003E 22               [24]  212 	ret
      00003F                        213 sdcc_atomic_compare_exchange_gptr_impl::
      00003F 30 F6 E6         [24]  214 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000042 A8 82            [24]  215 	mov	r0, dpl
      000044 20 F5 D9         [24]  216 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000047 80 CF            [24]  217 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    218 ;--------------------------------------------------------
                                    219 ; global & static initialisations
                                    220 ;--------------------------------------------------------
                                    221 	.area HOME    (CODE)
                                    222 	.area GSINIT  (CODE)
                                    223 	.area GSFINAL (CODE)
                                    224 	.area GSINIT  (CODE)
                                    225 	.globl __sdcc_gsinit_startup
                                    226 	.globl __sdcc_program_startup
                                    227 	.globl __start__stack
                                    228 	.globl __mcs51_genXINIT
                                    229 	.globl __mcs51_genXRAMCLEAR
                                    230 	.globl __mcs51_genRAMCLEAR
                                    231 ;------------------------------------------------------------
                                    232 ;Allocation info for local variables in function 'uart_check_cmd'
                                    233 ;------------------------------------------------------------
                                    234 ;state         Allocated with name '_uart_check_cmd_state_10000_13'
                                    235 ;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_13'
                                    236 ;c             Allocated with name '_uart_check_cmd_c_20000_14'
                                    237 ;------------------------------------------------------------
                                    238 ;	sniffer_v1.c:96: static uint8_t state = 0;
      0000A5 90 00 17         [24]  239 	mov	dptr,#_uart_check_cmd_state_10000_13
      0000A8 E4               [12]  240 	clr	a
      0000A9 F0               [24]  241 	movx	@dptr,a
                                    242 ;	sniffer_v1.c:97: static uint8_t ch_val = 0;
      0000AA 90 00 18         [24]  243 	mov	dptr,#_uart_check_cmd_ch_val_10000_13
      0000AD F0               [24]  244 	movx	@dptr,a
                                    245 	.area GSFINAL (CODE)
      0000AE 02 00 49         [24]  246 	ljmp	__sdcc_program_startup
                                    247 ;--------------------------------------------------------
                                    248 ; Home
                                    249 ;--------------------------------------------------------
                                    250 	.area HOME    (CODE)
                                    251 	.area HOME    (CODE)
      000049                        252 __sdcc_program_startup:
      000049 02 02 C8         [24]  253 	ljmp	_main
                                    254 ;	return from main will return to caller
                                    255 ;--------------------------------------------------------
                                    256 ; code
                                    257 ;--------------------------------------------------------
                                    258 	.area CSEG    (CODE)
                                    259 ;------------------------------------------------------------
                                    260 ;Allocation info for local variables in function 'clock_init'
                                    261 ;------------------------------------------------------------
                                    262 ;	sniffer_v1.c:54: void clock_init(void) {
                                    263 ;	-----------------------------------------
                                    264 ;	 function clock_init
                                    265 ;	-----------------------------------------
      0000B1                        266 _clock_init:
                           000007   267 	ar7 = 0x07
                           000006   268 	ar6 = 0x06
                           000005   269 	ar5 = 0x05
                           000004   270 	ar4 = 0x04
                           000003   271 	ar3 = 0x03
                           000002   272 	ar2 = 0x02
                           000001   273 	ar1 = 0x01
                           000000   274 	ar0 = 0x00
                                    275 ;	sniffer_v1.c:55: CLKCONCMD &= ~0x40; // Выбор 32 MHz XOSC
      0000B1 53 C6 BF         [24]  276 	anl	_CLKCONCMD,#0xbf
                                    277 ;	sniffer_v1.c:56: while (CLKCONSTA & 0x40); // Ожидание стабилизации
      0000B4                        278 00101$:
      0000B4 E5 9E            [12]  279 	mov	a,_CLKCONSTA
      0000B6 20 E6 FB         [24]  280 	jb	acc.6,00101$
                                    281 ;	sniffer_v1.c:57: CLKCONCMD &= ~0x47;  // Делитель 1 (32 МГц)
      0000B9 53 C6 B8         [24]  282 	anl	_CLKCONCMD,#0xb8
                                    283 ;	sniffer_v1.c:58: }
      0000BC 22               [24]  284 	ret
                                    285 ;------------------------------------------------------------
                                    286 ;Allocation info for local variables in function 'uart_init'
                                    287 ;------------------------------------------------------------
                                    288 ;	sniffer_v1.c:62: void uart_init(void) {
                                    289 ;	-----------------------------------------
                                    290 ;	 function uart_init
                                    291 ;	-----------------------------------------
      0000BD                        292 _uart_init:
                                    293 ;	sniffer_v1.c:64: PERCFG &= ~0x01; // UART0 на Alt. 1 (P0_2, P0_3)
      0000BD 53 F1 FE         [24]  294 	anl	_PERCFG,#0xfe
                                    295 ;	sniffer_v1.c:65: P0SEL |= (1 << 2) | (1 << 3);    // Настроить P0.2 и P0.3 как периферию
      0000C0 43 F3 0C         [24]  296 	orl	_P0SEL,#0x0c
                                    297 ;	sniffer_v1.c:66: P0DIR |= (1 << 3);               // P0.3 (TX) на выход
      0000C3 43 FD 08         [24]  298 	orl	_P0DIR,#0x08
                                    299 ;	sniffer_v1.c:67: P0DIR &= ~(1 << 2);              // P0.2 (RX) на вход
      0000C6 53 FD FB         [24]  300 	anl	_P0DIR,#0xfb
                                    301 ;	sniffer_v1.c:70: U0CSR |= 0x80; // Режим UART (вместо SPI)
      0000C9 43 86 80         [24]  302 	orl	_U0CSR,#0x80
                                    303 ;	sniffer_v1.c:71: U0GCR = (U0GCR & ~0x1F) | 11;    // Младший бит первый (LSB), экспонента = 11
      0000CC 74 E0            [12]  304 	mov	a,#0xe0
      0000CE 55 C5            [12]  305 	anl	a,_U0GCR
      0000D0 44 0B            [12]  306 	orl	a,#0x0b
      0000D2 F5 C5            [12]  307 	mov	_U0GCR,a
                                    308 ;	sniffer_v1.c:73: U0BAUD = 216;
      0000D4 75 C2 D8         [24]  309 	mov	_U0BAUD,#0xd8
                                    310 ;	sniffer_v1.c:74: U0UCR = 0x02; // 8 бит данных, без чётности, 1 стоп-бит, высокий уровень стопа
      0000D7 75 C4 02         [24]  311 	mov	_U0UCR,#0x02
                                    312 ;	sniffer_v1.c:75: U0CSR |= 0x40;   // Разрешить прием (RE = 1)
      0000DA 43 86 40         [24]  313 	orl	_U0CSR,#0x40
                                    314 ;	sniffer_v1.c:76: }
      0000DD 22               [24]  315 	ret
                                    316 ;------------------------------------------------------------
                                    317 ;Allocation info for local variables in function 'uart_send_byte'
                                    318 ;------------------------------------------------------------
                                    319 ;b             Allocated with name '_uart_send_byte_b_10000_6'
                                    320 ;------------------------------------------------------------
                                    321 ;	sniffer_v1.c:78: void uart_send_byte(uint8_t b) {
                                    322 ;	-----------------------------------------
                                    323 ;	 function uart_send_byte
                                    324 ;	-----------------------------------------
      0000DE                        325 _uart_send_byte:
      0000DE E5 82            [12]  326 	mov	a,dpl
      0000E0 90 00 01         [24]  327 	mov	dptr,#_uart_send_byte_b_10000_6
      0000E3 F0               [24]  328 	movx	@dptr,a
                                    329 ;	sniffer_v1.c:79: U0DBUF = b;
      0000E4 E0               [24]  330 	movx	a,@dptr
      0000E5 F5 C1            [12]  331 	mov	_U0DBUF,a
                                    332 ;	sniffer_v1.c:80: while (!(U0CSR & 0x02)); // Ждем TX_BYTE
      0000E7                        333 00101$:
      0000E7 E5 86            [12]  334 	mov	a,_U0CSR
      0000E9 30 E1 FB         [24]  335 	jnb	acc.1,00101$
                                    336 ;	sniffer_v1.c:81: U0CSR &= ~0x02;
      0000EC 53 86 FD         [24]  337 	anl	_U0CSR,#0xfd
                                    338 ;	sniffer_v1.c:82: }
      0000EF 22               [24]  339 	ret
                                    340 ;------------------------------------------------------------
                                    341 ;Allocation info for local variables in function 'uart_send_hex'
                                    342 ;------------------------------------------------------------
                                    343 ;b             Allocated with name '_uart_send_hex_b_10000_8'
                                    344 ;hex           Allocated with name '_uart_send_hex_hex_10000_9'
                                    345 ;------------------------------------------------------------
                                    346 ;	sniffer_v1.c:84: void uart_send_hex(uint8_t b) {
                                    347 ;	-----------------------------------------
                                    348 ;	 function uart_send_hex
                                    349 ;	-----------------------------------------
      0000F0                        350 _uart_send_hex:
      0000F0 E5 82            [12]  351 	mov	a,dpl
      0000F2 90 00 02         [24]  352 	mov	dptr,#_uart_send_hex_b_10000_8
      0000F5 F0               [24]  353 	movx	@dptr,a
                                    354 ;	sniffer_v1.c:85: const char hex[] = "0123456789ABCDEF";
      0000F6 90 00 03         [24]  355 	mov	dptr,#_uart_send_hex_hex_10000_9
      0000F9 74 30            [12]  356 	mov	a,#0x30
      0000FB F0               [24]  357 	movx	@dptr,a
      0000FC 90 00 04         [24]  358 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0001)
      0000FF 04               [12]  359 	inc	a
      000100 F0               [24]  360 	movx	@dptr,a
      000101 90 00 05         [24]  361 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0002)
      000104 04               [12]  362 	inc	a
      000105 F0               [24]  363 	movx	@dptr,a
      000106 90 00 06         [24]  364 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0003)
      000109 04               [12]  365 	inc	a
      00010A F0               [24]  366 	movx	@dptr,a
      00010B 90 00 07         [24]  367 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0004)
      00010E 04               [12]  368 	inc	a
      00010F F0               [24]  369 	movx	@dptr,a
      000110 90 00 08         [24]  370 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0005)
      000113 04               [12]  371 	inc	a
      000114 F0               [24]  372 	movx	@dptr,a
      000115 90 00 09         [24]  373 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0006)
      000118 04               [12]  374 	inc	a
      000119 F0               [24]  375 	movx	@dptr,a
      00011A 90 00 0A         [24]  376 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0007)
      00011D 04               [12]  377 	inc	a
      00011E F0               [24]  378 	movx	@dptr,a
      00011F 90 00 0B         [24]  379 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0008)
      000122 04               [12]  380 	inc	a
      000123 F0               [24]  381 	movx	@dptr,a
      000124 90 00 0C         [24]  382 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0009)
      000127 04               [12]  383 	inc	a
      000128 F0               [24]  384 	movx	@dptr,a
      000129 90 00 0D         [24]  385 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000a)
      00012C 74 41            [12]  386 	mov	a,#0x41
      00012E F0               [24]  387 	movx	@dptr,a
      00012F 90 00 0E         [24]  388 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000b)
      000132 04               [12]  389 	inc	a
      000133 F0               [24]  390 	movx	@dptr,a
      000134 90 00 0F         [24]  391 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000c)
      000137 04               [12]  392 	inc	a
      000138 F0               [24]  393 	movx	@dptr,a
      000139 90 00 10         [24]  394 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000d)
      00013C 04               [12]  395 	inc	a
      00013D F0               [24]  396 	movx	@dptr,a
      00013E 90 00 11         [24]  397 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000e)
      000141 04               [12]  398 	inc	a
      000142 F0               [24]  399 	movx	@dptr,a
      000143 90 00 12         [24]  400 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000f)
      000146 04               [12]  401 	inc	a
      000147 F0               [24]  402 	movx	@dptr,a
      000148 90 00 13         [24]  403 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0010)
      00014B E4               [12]  404 	clr	a
      00014C F0               [24]  405 	movx	@dptr,a
                                    406 ;	sniffer_v1.c:86: uart_send_byte(hex[(b >> 4) & 0x0F]);
      00014D 90 00 02         [24]  407 	mov	dptr,#_uart_send_hex_b_10000_8
      000150 E0               [24]  408 	movx	a,@dptr
      000151 FF               [12]  409 	mov	r7,a
      000152 C4               [12]  410 	swap	a
      000153 54 0F            [12]  411 	anl	a,#0x0f
      000155 24 03            [12]  412 	add	a, #_uart_send_hex_hex_10000_9
      000157 F5 82            [12]  413 	mov	dpl,a
      000159 E4               [12]  414 	clr	a
      00015A 34 00            [12]  415 	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
      00015C F5 83            [12]  416 	mov	dph,a
      00015E E0               [24]  417 	movx	a,@dptr
      00015F F5 82            [12]  418 	mov	dpl,a
      000161 C0 07            [24]  419 	push	ar7
      000163 12 00 DE         [24]  420 	lcall	_uart_send_byte
      000166 D0 07            [24]  421 	pop	ar7
                                    422 ;	sniffer_v1.c:87: uart_send_byte(hex[b & 0x0F]);
      000168 74 0F            [12]  423 	mov	a,#0x0f
      00016A 5F               [12]  424 	anl	a,r7
      00016B 24 03            [12]  425 	add	a, #_uart_send_hex_hex_10000_9
      00016D F5 82            [12]  426 	mov	dpl,a
      00016F E4               [12]  427 	clr	a
      000170 34 00            [12]  428 	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
      000172 F5 83            [12]  429 	mov	dph,a
      000174 E0               [24]  430 	movx	a,@dptr
      000175 F5 82            [12]  431 	mov	dpl,a
                                    432 ;	sniffer_v1.c:88: }
      000177 02 00 DE         [24]  433 	ljmp	_uart_send_byte
                                    434 ;------------------------------------------------------------
                                    435 ;Allocation info for local variables in function 'uart_puts'
                                    436 ;------------------------------------------------------------
                                    437 ;s             Allocated with name '_uart_puts_s_10000_10'
                                    438 ;------------------------------------------------------------
                                    439 ;	sniffer_v1.c:90: void uart_puts(const char *s) {
                                    440 ;	-----------------------------------------
                                    441 ;	 function uart_puts
                                    442 ;	-----------------------------------------
      00017A                        443 _uart_puts:
      00017A AF F0            [24]  444 	mov	r7,b
      00017C AE 83            [24]  445 	mov	r6,dph
      00017E E5 82            [12]  446 	mov	a,dpl
      000180 90 00 14         [24]  447 	mov	dptr,#_uart_puts_s_10000_10
      000183 F0               [24]  448 	movx	@dptr,a
      000184 EE               [12]  449 	mov	a,r6
      000185 A3               [24]  450 	inc	dptr
      000186 F0               [24]  451 	movx	@dptr,a
      000187 EF               [12]  452 	mov	a,r7
      000188 A3               [24]  453 	inc	dptr
      000189 F0               [24]  454 	movx	@dptr,a
                                    455 ;	sniffer_v1.c:91: while (*s) uart_send_byte(*s++);
      00018A 90 00 14         [24]  456 	mov	dptr,#_uart_puts_s_10000_10
      00018D E0               [24]  457 	movx	a,@dptr
      00018E FD               [12]  458 	mov	r5,a
      00018F A3               [24]  459 	inc	dptr
      000190 E0               [24]  460 	movx	a,@dptr
      000191 FE               [12]  461 	mov	r6,a
      000192 A3               [24]  462 	inc	dptr
      000193 E0               [24]  463 	movx	a,@dptr
      000194 FF               [12]  464 	mov	r7,a
      000195                        465 00101$:
      000195 8D 82            [24]  466 	mov	dpl,r5
      000197 8E 83            [24]  467 	mov	dph,r6
      000199 8F F0            [24]  468 	mov	b,r7
      00019B 12 05 A1         [24]  469 	lcall	__gptrget
      00019E FC               [12]  470 	mov	r4,a
      00019F 60 23            [24]  471 	jz	00108$
      0001A1 0D               [12]  472 	inc	r5
      0001A2 BD 00 01         [24]  473 	cjne	r5,#0x00,00120$
      0001A5 0E               [12]  474 	inc	r6
      0001A6                        475 00120$:
      0001A6 90 00 14         [24]  476 	mov	dptr,#_uart_puts_s_10000_10
      0001A9 ED               [12]  477 	mov	a,r5
      0001AA F0               [24]  478 	movx	@dptr,a
      0001AB EE               [12]  479 	mov	a,r6
      0001AC A3               [24]  480 	inc	dptr
      0001AD F0               [24]  481 	movx	@dptr,a
      0001AE EF               [12]  482 	mov	a,r7
      0001AF A3               [24]  483 	inc	dptr
      0001B0 F0               [24]  484 	movx	@dptr,a
      0001B1 8C 82            [24]  485 	mov	dpl, r4
      0001B3 C0 07            [24]  486 	push	ar7
      0001B5 C0 06            [24]  487 	push	ar6
      0001B7 C0 05            [24]  488 	push	ar5
      0001B9 12 00 DE         [24]  489 	lcall	_uart_send_byte
      0001BC D0 05            [24]  490 	pop	ar5
      0001BE D0 06            [24]  491 	pop	ar6
      0001C0 D0 07            [24]  492 	pop	ar7
      0001C2 80 D1            [24]  493 	sjmp	00101$
      0001C4                        494 00108$:
      0001C4 90 00 14         [24]  495 	mov	dptr,#_uart_puts_s_10000_10
      0001C7 ED               [12]  496 	mov	a,r5
      0001C8 F0               [24]  497 	movx	@dptr,a
      0001C9 EE               [12]  498 	mov	a,r6
      0001CA A3               [24]  499 	inc	dptr
      0001CB F0               [24]  500 	movx	@dptr,a
      0001CC EF               [12]  501 	mov	a,r7
      0001CD A3               [24]  502 	inc	dptr
      0001CE F0               [24]  503 	movx	@dptr,a
                                    504 ;	sniffer_v1.c:92: }
      0001CF 22               [24]  505 	ret
                                    506 ;------------------------------------------------------------
                                    507 ;Allocation info for local variables in function 'uart_check_cmd'
                                    508 ;------------------------------------------------------------
                                    509 ;state         Allocated with name '_uart_check_cmd_state_10000_13'
                                    510 ;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_13'
                                    511 ;c             Allocated with name '_uart_check_cmd_c_20000_14'
                                    512 ;------------------------------------------------------------
                                    513 ;	sniffer_v1.c:95: void uart_check_cmd(void) {
                                    514 ;	-----------------------------------------
                                    515 ;	 function uart_check_cmd
                                    516 ;	-----------------------------------------
      0001D0                        517 _uart_check_cmd:
                                    518 ;	sniffer_v1.c:99: if (U0CSR & 0x04) { // RX_BYTE готов
      0001D0 E5 86            [12]  519 	mov	a,_U0CSR
      0001D2 20 E2 01         [24]  520 	jb	acc.2,00177$
      0001D5 22               [24]  521 	ret
      0001D6                        522 00177$:
                                    523 ;	sniffer_v1.c:100: char c = U0DBUF;
      0001D6 90 00 19         [24]  524 	mov	dptr,#_uart_check_cmd_c_20000_14
      0001D9 E5 C1            [12]  525 	mov	a,_U0DBUF
      0001DB F0               [24]  526 	movx	@dptr,a
                                    527 ;	sniffer_v1.c:101: if (c == 'c' || c == 'C') {
      0001DC E0               [24]  528 	movx	a,@dptr
      0001DD FF               [12]  529 	mov	r7,a
      0001DE BF 63 02         [24]  530 	cjne	r7,#0x63,00178$
      0001E1 80 03            [24]  531 	sjmp	00115$
      0001E3                        532 00178$:
      0001E3 BF 43 0C         [24]  533 	cjne	r7,#0x43,00116$
      0001E6                        534 00115$:
                                    535 ;	sniffer_v1.c:102: state = 1;
      0001E6 90 00 17         [24]  536 	mov	dptr,#_uart_check_cmd_state_10000_13
      0001E9 74 01            [12]  537 	mov	a,#0x01
      0001EB F0               [24]  538 	movx	@dptr,a
                                    539 ;	sniffer_v1.c:103: ch_val = 0;
      0001EC 90 00 18         [24]  540 	mov	dptr,#_uart_check_cmd_ch_val_10000_13
      0001EF E4               [12]  541 	clr	a
      0001F0 F0               [24]  542 	movx	@dptr,a
      0001F1 22               [24]  543 	ret
      0001F2                        544 00116$:
                                    545 ;	sniffer_v1.c:104: } else if (state == 1 && c >= '0' && c <= '9') {
      0001F2 90 00 17         [24]  546 	mov	dptr,#_uart_check_cmd_state_10000_13
      0001F5 E0               [24]  547 	movx	a,@dptr
      0001F6 FE               [12]  548 	mov	r6,a
      0001F7 BE 01 03         [24]  549 	cjne	r6,#0x01,00181$
      0001FA EE               [12]  550 	mov	a,r6
      0001FB 80 01            [24]  551 	sjmp	00182$
      0001FD                        552 00181$:
      0001FD E4               [12]  553 	clr	a
      0001FE                        554 00182$:
      0001FE FE               [12]  555 	mov	r6,a
      0001FF 60 19            [24]  556 	jz	00111$
      000201 BF 30 00         [24]  557 	cjne	r7,#0x30,00184$
      000204                        558 00184$:
      000204 40 14            [24]  559 	jc	00111$
      000206 EF               [12]  560 	mov	a,r7
      000207 24 C6            [12]  561 	add	a,#0xff - 0x39
      000209 40 0F            [24]  562 	jc	00111$
                                    563 ;	sniffer_v1.c:105: ch_val = ch_val * 10 + (c - '0');
      00020B 90 00 18         [24]  564 	mov	dptr,#_uart_check_cmd_ch_val_10000_13
      00020E E0               [24]  565 	movx	a,@dptr
      00020F 75 F0 0A         [24]  566 	mov	b,#0x0a
      000212 A4               [48]  567 	mul	ab
      000213 FD               [12]  568 	mov	r5,a
      000214 EF               [12]  569 	mov	a,r7
      000215 24 D0            [12]  570 	add	a,#0xd0
      000217 2D               [12]  571 	add	a, r5
      000218 F0               [24]  572 	movx	@dptr,a
      000219 22               [24]  573 	ret
      00021A                        574 00111$:
                                    575 ;	sniffer_v1.c:106: } else if (state == 1 && (c == '\r' || c == '\n')) {
      00021A EE               [12]  576 	mov	a,r6
      00021B 60 4D            [24]  577 	jz	00106$
      00021D 90 00 19         [24]  578 	mov	dptr,#_uart_check_cmd_c_20000_14
      000220 E0               [24]  579 	movx	a,@dptr
      000221 FF               [12]  580 	mov	r7,a
      000222 BF 0D 02         [24]  581 	cjne	r7,#0x0d,00188$
      000225 80 03            [24]  582 	sjmp	00105$
      000227                        583 00188$:
      000227 BF 0A 40         [24]  584 	cjne	r7,#0x0a,00106$
      00022A                        585 00105$:
                                    586 ;	sniffer_v1.c:107: if (ch_val >= 11 && ch_val <= 26) {
      00022A 90 00 18         [24]  587 	mov	dptr,#_uart_check_cmd_ch_val_10000_13
      00022D E0               [24]  588 	movx	a,@dptr
      00022E FF               [12]  589 	mov	r7,a
      00022F BF 0B 00         [24]  590 	cjne	r7,#0x0b,00191$
      000232                        591 00191$:
      000232 40 27            [24]  592 	jc	00102$
      000234 EF               [12]  593 	mov	a,r7
      000235 24 E5            [12]  594 	add	a,#0xff - 0x1a
      000237 40 22            [24]  595 	jc	00102$
                                    596 ;	sniffer_v1.c:108: radio_set_channel(ch_val);
      000239 8F 82            [24]  597 	mov	dpl, r7
      00023B 12 02 70         [24]  598 	lcall	_radio_set_channel
                                    599 ;	sniffer_v1.c:109: uart_puts("CH SET: ");
      00023E 90 05 C1         [24]  600 	mov	dptr,#___str_1
      000241 75 F0 80         [24]  601 	mov	b, #0x80
      000244 12 01 7A         [24]  602 	lcall	_uart_puts
                                    603 ;	sniffer_v1.c:110: uart_send_hex(ch_val);
      000247 90 00 18         [24]  604 	mov	dptr,#_uart_check_cmd_ch_val_10000_13
      00024A E0               [24]  605 	movx	a,@dptr
      00024B F5 82            [12]  606 	mov	dpl,a
      00024D 12 00 F0         [24]  607 	lcall	_uart_send_hex
                                    608 ;	sniffer_v1.c:111: uart_puts("\r\n");
      000250 90 05 CA         [24]  609 	mov	dptr,#___str_2
      000253 75 F0 80         [24]  610 	mov	b, #0x80
      000256 12 01 7A         [24]  611 	lcall	_uart_puts
      000259 80 09            [24]  612 	sjmp	00103$
      00025B                        613 00102$:
                                    614 ;	sniffer_v1.c:113: uart_puts("ERR CH (11-26)\r\n");
      00025B 90 05 CD         [24]  615 	mov	dptr,#___str_3
      00025E 75 F0 80         [24]  616 	mov	b, #0x80
      000261 12 01 7A         [24]  617 	lcall	_uart_puts
      000264                        618 00103$:
                                    619 ;	sniffer_v1.c:115: state = 0;
      000264 90 00 17         [24]  620 	mov	dptr,#_uart_check_cmd_state_10000_13
      000267 E4               [12]  621 	clr	a
      000268 F0               [24]  622 	movx	@dptr,a
      000269 22               [24]  623 	ret
      00026A                        624 00106$:
                                    625 ;	sniffer_v1.c:117: state = 0;
      00026A 90 00 17         [24]  626 	mov	dptr,#_uart_check_cmd_state_10000_13
      00026D E4               [12]  627 	clr	a
      00026E F0               [24]  628 	movx	@dptr,a
                                    629 ;	sniffer_v1.c:120: }
      00026F 22               [24]  630 	ret
                                    631 ;------------------------------------------------------------
                                    632 ;Allocation info for local variables in function 'radio_set_channel'
                                    633 ;------------------------------------------------------------
                                    634 ;ch            Allocated with name '_radio_set_channel_ch_10000_21'
                                    635 ;------------------------------------------------------------
                                    636 ;	sniffer_v1.c:125: void radio_set_channel(uint8_t ch) {
                                    637 ;	-----------------------------------------
                                    638 ;	 function radio_set_channel
                                    639 ;	-----------------------------------------
      000270                        640 _radio_set_channel:
      000270 E5 82            [12]  641 	mov	a,dpl
      000272 90 00 1A         [24]  642 	mov	dptr,#_radio_set_channel_ch_10000_21
      000275 F0               [24]  643 	movx	@dptr,a
                                    644 ;	sniffer_v1.c:126: if (ch < 11 || ch > 26) return;
      000276 E0               [24]  645 	movx	a,@dptr
      000277 FF               [12]  646 	mov	r7,a
      000278 BF 0B 00         [24]  647 	cjne	r7,#0x0b,00112$
      00027B                        648 00112$:
      00027B 40 05            [24]  649 	jc	00101$
      00027D EF               [12]  650 	mov	a,r7
      00027E 24 E5            [12]  651 	add	a,#0xff - 0x1a
      000280 50 01            [24]  652 	jnc	00102$
      000282                        653 00101$:
      000282 22               [24]  654 	ret
      000283                        655 00102$:
                                    656 ;	sniffer_v1.c:127: RFST = ISRFOFF;
      000283 75 E1 EF         [24]  657 	mov	_RFST,#0xef
                                    658 ;	sniffer_v1.c:131: FREQCTRL = 11 + 5 * (ch - 11);
      000286 EF               [12]  659 	mov	a,r7
      000287 24 F5            [12]  660 	add	a,#0xf5
      000289 75 F0 05         [24]  661 	mov	b,#0x05
      00028C A4               [48]  662 	mul	ab
      00028D 24 0B            [12]  663 	add	a, #0x0b
      00028F 90 61 8F         [24]  664 	mov	dptr,#0x618f
      000292 F0               [24]  665 	movx	@dptr,a
                                    666 ;	sniffer_v1.c:134: RFST = ISFLUSHRX;
      000293 75 E1 ED         [24]  667 	mov	_RFST,#0xed
                                    668 ;	sniffer_v1.c:135: RFST = ISRXON;
      000296 75 E1 E3         [24]  669 	mov	_RFST,#0xe3
                                    670 ;	sniffer_v1.c:136: }
      000299 22               [24]  671 	ret
                                    672 ;------------------------------------------------------------
                                    673 ;Allocation info for local variables in function 'radio_sniffer_init'
                                    674 ;------------------------------------------------------------
                                    675 ;channel       Allocated with name '_radio_sniffer_init_channel_10000_23'
                                    676 ;------------------------------------------------------------
                                    677 ;	sniffer_v1.c:138: void radio_sniffer_init(uint8_t channel) {
                                    678 ;	-----------------------------------------
                                    679 ;	 function radio_sniffer_init
                                    680 ;	-----------------------------------------
      00029A                        681 _radio_sniffer_init:
      00029A E5 82            [12]  682 	mov	a,dpl
      00029C 90 00 1B         [24]  683 	mov	dptr,#_radio_sniffer_init_channel_10000_23
      00029F F0               [24]  684 	movx	@dptr,a
                                    685 ;	sniffer_v1.c:140: FRMCTRL0 |= 0x60; // AUTOCRC = 1 (аппаратная проверка CRC, в буфере заменяется на RSSI/LQI)
      0002A0 90 61 89         [24]  686 	mov	dptr,#0x6189
      0002A3 E0               [24]  687 	movx	a,@dptr
      0002A4 44 60            [12]  688 	orl	a,#0x60
      0002A6 F0               [24]  689 	movx	@dptr,a
                                    690 ;	sniffer_v1.c:141: AGCCTRL1 = 0x15;
      0002A7 90 61 B2         [24]  691 	mov	dptr,#0x61b2
      0002AA 74 15            [12]  692 	mov	a,#0x15
      0002AC F0               [24]  693 	movx	@dptr,a
                                    694 ;	sniffer_v1.c:142: FSCAL1 = 0x00;
      0002AD 90 61 AE         [24]  695 	mov	dptr,#0x61ae
      0002B0 E4               [12]  696 	clr	a
      0002B1 F0               [24]  697 	movx	@dptr,a
                                    698 ;	sniffer_v1.c:145: FRMFILT0 = 0x00; // Отключить фильтрацию пакетов (режим сниффера)
      0002B2 90 61 80         [24]  699 	mov	dptr,#0x6180
      0002B5 F0               [24]  700 	movx	@dptr,a
                                    701 ;	sniffer_v1.c:146: FRMFILT1 = 0x00;
      0002B6 A3               [24]  702 	inc	dptr
      0002B7 F0               [24]  703 	movx	@dptr,a
                                    704 ;	sniffer_v1.c:147: FRMCTRL0 &= ~0x20; // AUTOACK = 0
      0002B8 90 61 89         [24]  705 	mov	dptr,#0x6189
      0002BB E0               [24]  706 	movx	a,@dptr
      0002BC 54 DF            [12]  707 	anl	a,#0xdf
      0002BE F0               [24]  708 	movx	@dptr,a
                                    709 ;	sniffer_v1.c:149: radio_set_channel(channel);
      0002BF 90 00 1B         [24]  710 	mov	dptr,#_radio_sniffer_init_channel_10000_23
      0002C2 E0               [24]  711 	movx	a,@dptr
      0002C3 F5 82            [12]  712 	mov	dpl,a
                                    713 ;	sniffer_v1.c:150: }
      0002C5 02 02 70         [24]  714 	ljmp	_radio_set_channel
                                    715 ;------------------------------------------------------------
                                    716 ;Allocation info for local variables in function 'main'
                                    717 ;------------------------------------------------------------
                                    718 ;pkt_len       Allocated with name '_main_pkt_len_10000_26'
                                    719 ;i             Allocated with name '_main_i_10000_26'
                                    720 ;pkt_buf       Allocated with name '_main_pkt_buf_10000_26'
                                    721 ;fcf           Allocated with name '_main_fcf_50000_32'
                                    722 ;seq_num       Allocated with name '_main_seq_num_50000_32'
                                    723 ;pan_id_comp   Allocated with name '_main_pan_id_comp_50000_32'
                                    724 ;dest_addr_mode Allocated with name '_main_dest_addr_mode_50000_32'
                                    725 ;src_addr_mode Allocated with name '_main_src_addr_mode_50000_32'
                                    726 ;offset        Allocated with name '_main_offset_50000_32'
                                    727 ;dst_short     Allocated with name '_main_dst_short_50001_33'
                                    728 ;dst_offset    Allocated with name '_main_dst_offset_50001_33'
                                    729 ;src_short     Allocated with name '_main_src_short_50002_39'
                                    730 ;src_offset    Allocated with name '_main_src_offset_50002_39'
                                    731 ;------------------------------------------------------------
                                    732 ;	sniffer_v1.c:152: void main(void) {
                                    733 ;	-----------------------------------------
                                    734 ;	 function main
                                    735 ;	-----------------------------------------
      0002C8                        736 _main:
                                    737 ;	sniffer_v1.c:156: clock_init();
      0002C8 12 00 B1         [24]  738 	lcall	_clock_init
                                    739 ;	sniffer_v1.c:157: uart_init();  
      0002CB 12 00 BD         [24]  740 	lcall	_uart_init
                                    741 ;	sniffer_v1.c:159: radio_sniffer_init(11);
      0002CE 75 82 0B         [24]  742 	mov	dpl, #0x0b
      0002D1 12 02 9A         [24]  743 	lcall	_radio_sniffer_init
                                    744 ;	sniffer_v1.c:161: while (1) {
      0002D4                        745 00143$:
                                    746 ;	sniffer_v1.c:162: uart_check_cmd();
      0002D4 12 01 D0         [24]  747 	lcall	_uart_check_cmd
                                    748 ;	sniffer_v1.c:165: if (RFIRQF0 & 0x40) {  // RXPKTDONE (bit 6)
      0002D7 E5 E9            [12]  749 	mov	a,_RFIRQF0
      0002D9 30 E6 F8         [24]  750 	jnb	acc.6,00143$
                                    751 ;	sniffer_v1.c:166: RFIRQF0 &= ~0x40;
      0002DC 53 E9 BF         [24]  752 	anl	_RFIRQF0,#0xbf
                                    753 ;	sniffer_v1.c:167: S1CON = 0x00; // Сбрасываем RFIF_1 и RFIF_0
      0002DF 75 9B 00         [24]  754 	mov	_S1CON,#0x00
                                    755 ;	sniffer_v1.c:169: if (RXFIFOCNT > 0) { // Проверка, что в буфере что-то есть
      0002E2 90 61 9B         [24]  756 	mov	dptr,#0x619b
      0002E5 E0               [24]  757 	movx	a,@dptr
      0002E6 60 EC            [24]  758 	jz	00143$
                                    759 ;	sniffer_v1.c:170: pkt_len = RFD; // Первый байт в FIFO — длина пакета
      0002E8 90 00 1C         [24]  760 	mov	dptr,#_main_pkt_len_10000_26
      0002EB E5 D9            [12]  761 	mov	a,_RFD
      0002ED F0               [24]  762 	movx	@dptr,a
                                    763 ;	sniffer_v1.c:172: for (i = 0; i < pkt_len; i++) {
      0002EE E0               [24]  764 	movx	a,@dptr
      0002EF FF               [12]  765 	mov	r7,a
      0002F0 7E 00            [12]  766 	mov	r6,#0x00
      0002F2                        767 00146$:
      0002F2 C3               [12]  768 	clr	c
      0002F3 EE               [12]  769 	mov	a,r6
      0002F4 9F               [12]  770 	subb	a,r7
      0002F5 50 16            [24]  771 	jnc	00103$
                                    772 ;	sniffer_v1.c:174: if (RXFIFOCNT > 0) pkt_buf[i] = RFD;
      0002F7 90 61 9B         [24]  773 	mov	dptr,#0x619b
      0002FA E0               [24]  774 	movx	a,@dptr
      0002FB 60 0D            [24]  775 	jz	00147$
      0002FD EE               [12]  776 	mov	a,r6
      0002FE 24 1D            [12]  777 	add	a, #_main_pkt_buf_10000_26
      000300 F5 82            [12]  778 	mov	dpl,a
      000302 E4               [12]  779 	clr	a
      000303 34 00            [12]  780 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      000305 F5 83            [12]  781 	mov	dph,a
      000307 E5 D9            [12]  782 	mov	a,_RFD
      000309 F0               [24]  783 	movx	@dptr,a
      00030A                        784 00147$:
                                    785 ;	sniffer_v1.c:172: for (i = 0; i < pkt_len; i++) {
      00030A 0E               [12]  786 	inc	r6
      00030B 80 E5            [24]  787 	sjmp	00146$
      00030D                        788 00103$:
                                    789 ;	sniffer_v1.c:186: uart_send_hex(pkt_len);
      00030D 8F 82            [24]  790 	mov	dpl, r7
      00030F C0 07            [24]  791 	push	ar7
      000311 12 00 F0         [24]  792 	lcall	_uart_send_hex
                                    793 ;	sniffer_v1.c:187: uart_send_byte('|');
      000314 75 82 7C         [24]  794 	mov	dpl, #0x7c
      000317 12 00 DE         [24]  795 	lcall	_uart_send_byte
      00031A D0 07            [24]  796 	pop	ar7
                                    797 ;	sniffer_v1.c:190: if (pkt_len >= 10) { 
      00031C BF 0A 00         [24]  798 	cjne	r7,#0x0a,00301$
      00031F                        799 00301$:
      00031F 50 03            [24]  800 	jnc	00302$
      000321 02 05 35         [24]  801 	ljmp	00177$
      000324                        802 00302$:
                                    803 ;	sniffer_v1.c:191: uint16_t fcf = pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
      000324 90 00 1D         [24]  804 	mov	dptr,#_main_pkt_buf_10000_26
      000327 E0               [24]  805 	movx	a,@dptr
      000328 FF               [12]  806 	mov	r7,a
      000329 90 00 1E         [24]  807 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0001)
      00032C E0               [24]  808 	movx	a,@dptr
      00032D FD               [12]  809 	mov	r5,a
      00032E E4               [12]  810 	clr	a
      00032F FE               [12]  811 	mov	r6,a
      000330 FC               [12]  812 	mov	r4,a
      000331 EF               [12]  813 	mov	a,r7
      000332 42 06            [12]  814 	orl	ar6,a
      000334 EC               [12]  815 	mov	a,r4
      000335 42 05            [12]  816 	orl	ar5,a
                                    817 ;	sniffer_v1.c:192: uint8_t seq_num  = pkt_buf[2];
      000337 90 00 1F         [24]  818 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0002)
      00033A E0               [24]  819 	movx	a,@dptr
      00033B FF               [12]  820 	mov	r7,a
                                    821 ;	sniffer_v1.c:194: uint8_t pan_id_comp   = (fcf >> 6) & 0x01;  // Бит 6: PAN ID Compression
      00033C EE               [12]  822 	mov	a,r6
      00033D 23               [12]  823 	rl	a
      00033E 23               [12]  824 	rl	a
      00033F 54 01            [12]  825 	anl	a,#0x01
      000341 FC               [12]  826 	mov	r4,a
                                    827 ;	sniffer_v1.c:195: uint8_t dest_addr_mode = (fcf >> 10) & 0x03; // Биты 10-11: Dest Addr Mode
      000342 ED               [12]  828 	mov	a,r5
      000343 03               [12]  829 	rr	a
      000344 03               [12]  830 	rr	a
      000345 54 3F            [12]  831 	anl	a,#0x3f
      000347 FA               [12]  832 	mov	r2,a
      000348 74 03            [12]  833 	mov	a,#0x03
      00034A 5A               [12]  834 	anl	a,r2
      00034B FB               [12]  835 	mov	r3,a
                                    836 ;	sniffer_v1.c:196: uint8_t src_addr_mode  = (fcf >> 14) & 0x03; // Биты 14-15: Src Addr Mode
      00034C ED               [12]  837 	mov	a,r5
      00034D 23               [12]  838 	rl	a
      00034E 23               [12]  839 	rl	a
      00034F 54 03            [12]  840 	anl	a,#0x03
      000351 FE               [12]  841 	mov	r6,a
      000352 53 06 03         [24]  842 	anl	ar6,#0x03
                                    843 ;	sniffer_v1.c:220: uart_send_hex(seq_num);
      000355 8F 82            [24]  844 	mov	dpl, r7
      000357 C0 06            [24]  845 	push	ar6
      000359 C0 04            [24]  846 	push	ar4
      00035B C0 03            [24]  847 	push	ar3
      00035D 12 00 F0         [24]  848 	lcall	_uart_send_hex
                                    849 ;	sniffer_v1.c:221: uart_send_byte('|');
      000360 75 82 7C         [24]  850 	mov	dpl, #0x7c
      000363 12 00 DE         [24]  851 	lcall	_uart_send_byte
      000366 D0 03            [24]  852 	pop	ar3
      000368 D0 04            [24]  853 	pop	ar4
      00036A D0 06            [24]  854 	pop	ar6
                                    855 ;	sniffer_v1.c:223: uint16_t dst_short = 0;
      00036C 90 00 9D         [24]  856 	mov	dptr,#_main_dst_short_50001_33
      00036F E4               [12]  857 	clr	a
      000370 F0               [24]  858 	movx	@dptr,a
      000371 A3               [24]  859 	inc	dptr
      000372 F0               [24]  860 	movx	@dptr,a
                                    861 ;	sniffer_v1.c:224: uint8_t dst_offset = 4; // Начинаем сразу после seq_num
      000373 90 00 9F         [24]  862 	mov	dptr,#_main_dst_offset_50001_33
      000376 74 04            [12]  863 	mov	a,#0x04
      000378 F0               [24]  864 	movx	@dptr,a
                                    865 ;	sniffer_v1.c:226: if (dest_addr_mode != 0) {
      000379 EB               [12]  866 	mov	a,r3
      00037A 60 4E            [24]  867 	jz	00110$
                                    868 ;	sniffer_v1.c:228: dst_offset += 2; 
      00037C 90 00 9F         [24]  869 	mov	dptr,#_main_dst_offset_50001_33
      00037F 74 06            [12]  870 	mov	a,#0x06
      000381 F0               [24]  871 	movx	@dptr,a
                                    872 ;	sniffer_v1.c:230: if (dest_addr_mode == 2) { // Short Address
      000382 BB 02 22         [24]  873 	cjne	r3,#0x02,00107$
                                    874 ;	sniffer_v1.c:231: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
      000385 90 00 23         [24]  875 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0006)
      000388 E0               [24]  876 	movx	a,@dptr
      000389 FF               [12]  877 	mov	r7,a
      00038A 90 00 24         [24]  878 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0007)
      00038D E0               [24]  879 	movx	a,@dptr
      00038E FA               [12]  880 	mov	r2,a
      00038F 7D 00            [12]  881 	mov	r5,#0x00
      000391 8F 01            [24]  882 	mov	ar1,r7
      000393 7F 00            [12]  883 	mov	r7,#0x00
      000395 90 00 9D         [24]  884 	mov	dptr,#_main_dst_short_50001_33
      000398 ED               [12]  885 	mov	a,r5
      000399 49               [12]  886 	orl	a,r1
      00039A F0               [24]  887 	movx	@dptr,a
      00039B EA               [12]  888 	mov	a,r2
      00039C 4F               [12]  889 	orl	a,r7
      00039D A3               [24]  890 	inc	dptr
      00039E F0               [24]  891 	movx	@dptr,a
                                    892 ;	sniffer_v1.c:232: dst_offset += 2;
      00039F 90 00 9F         [24]  893 	mov	dptr,#_main_dst_offset_50001_33
      0003A2 74 08            [12]  894 	mov	a,#0x08
      0003A4 F0               [24]  895 	movx	@dptr,a
      0003A5 80 23            [24]  896 	sjmp	00110$
      0003A7                        897 00107$:
                                    898 ;	sniffer_v1.c:233: } else if (dest_addr_mode == 3) { // Extended Address
      0003A7 BB 03 20         [24]  899 	cjne	r3,#0x03,00110$
                                    900 ;	sniffer_v1.c:235: dst_short = pkt_buf[dst_offset] | ((uint16_t)pkt_buf[dst_offset + 1] << 8);
      0003AA 90 00 23         [24]  901 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0006)
      0003AD E0               [24]  902 	movx	a,@dptr
      0003AE FF               [12]  903 	mov	r7,a
      0003AF 90 00 24         [24]  904 	mov	dptr,#(_main_pkt_buf_10000_26 + 0x0007)
      0003B2 E0               [24]  905 	movx	a,@dptr
      0003B3 FA               [12]  906 	mov	r2,a
      0003B4 7D 00            [12]  907 	mov	r5,#0x00
      0003B6 8F 01            [24]  908 	mov	ar1,r7
      0003B8 7F 00            [12]  909 	mov	r7,#0x00
      0003BA 90 00 9D         [24]  910 	mov	dptr,#_main_dst_short_50001_33
      0003BD ED               [12]  911 	mov	a,r5
      0003BE 49               [12]  912 	orl	a,r1
      0003BF F0               [24]  913 	movx	@dptr,a
      0003C0 EA               [12]  914 	mov	a,r2
      0003C1 4F               [12]  915 	orl	a,r7
      0003C2 A3               [24]  916 	inc	dptr
      0003C3 F0               [24]  917 	movx	@dptr,a
                                    918 ;	sniffer_v1.c:236: dst_offset += 8;
      0003C4 90 00 9F         [24]  919 	mov	dptr,#_main_dst_offset_50001_33
      0003C7 74 0E            [12]  920 	mov	a,#0x0e
      0003C9 F0               [24]  921 	movx	@dptr,a
      0003CA                        922 00110$:
                                    923 ;	sniffer_v1.c:240: if (dest_addr_mode == 0) {
      0003CA EB               [12]  924 	mov	a,r3
      0003CB 70 17            [24]  925 	jnz	00112$
                                    926 ;	sniffer_v1.c:241: uart_puts("no_dst");
      0003CD 90 05 DE         [24]  927 	mov	dptr,#___str_4
      0003D0 75 F0 80         [24]  928 	mov	b, #0x80
      0003D3 C0 06            [24]  929 	push	ar6
      0003D5 C0 04            [24]  930 	push	ar4
      0003D7 C0 03            [24]  931 	push	ar3
      0003D9 12 01 7A         [24]  932 	lcall	_uart_puts
      0003DC D0 03            [24]  933 	pop	ar3
      0003DE D0 04            [24]  934 	pop	ar4
      0003E0 D0 06            [24]  935 	pop	ar6
      0003E2 80 32            [24]  936 	sjmp	00113$
      0003E4                        937 00112$:
                                    938 ;	sniffer_v1.c:243: uart_send_hex(dst_short >> 8); 
      0003E4 90 00 9D         [24]  939 	mov	dptr,#_main_dst_short_50001_33
      0003E7 E0               [24]  940 	movx	a,@dptr
      0003E8 FD               [12]  941 	mov	r5,a
      0003E9 A3               [24]  942 	inc	dptr
      0003EA E0               [24]  943 	movx	a,@dptr
      0003EB FF               [12]  944 	mov	r7,a
      0003EC F5 82            [12]  945 	mov	dpl,a
      0003EE C0 07            [24]  946 	push	ar7
      0003F0 C0 06            [24]  947 	push	ar6
      0003F2 C0 05            [24]  948 	push	ar5
      0003F4 C0 04            [24]  949 	push	ar4
      0003F6 C0 03            [24]  950 	push	ar3
      0003F8 12 00 F0         [24]  951 	lcall	_uart_send_hex
      0003FB D0 03            [24]  952 	pop	ar3
      0003FD D0 04            [24]  953 	pop	ar4
      0003FF D0 05            [24]  954 	pop	ar5
      000401 D0 06            [24]  955 	pop	ar6
      000403 D0 07            [24]  956 	pop	ar7
                                    957 ;	sniffer_v1.c:244: uart_send_hex(dst_short & 0xFF);
      000405 8D 82            [24]  958 	mov	dpl, r5
      000407 C0 06            [24]  959 	push	ar6
      000409 C0 04            [24]  960 	push	ar4
      00040B C0 03            [24]  961 	push	ar3
      00040D 12 00 F0         [24]  962 	lcall	_uart_send_hex
      000410 D0 03            [24]  963 	pop	ar3
      000412 D0 04            [24]  964 	pop	ar4
      000414 D0 06            [24]  965 	pop	ar6
      000416                        966 00113$:
                                    967 ;	sniffer_v1.c:247: uart_send_byte('|');
      000416 75 82 7C         [24]  968 	mov	dpl, #0x7c
      000419 C0 06            [24]  969 	push	ar6
      00041B C0 04            [24]  970 	push	ar4
      00041D C0 03            [24]  971 	push	ar3
      00041F 12 00 DE         [24]  972 	lcall	_uart_send_byte
      000422 D0 03            [24]  973 	pop	ar3
      000424 D0 04            [24]  974 	pop	ar4
      000426 D0 06            [24]  975 	pop	ar6
                                    976 ;	sniffer_v1.c:249: uint16_t src_short = 0;
      000428 90 00 A0         [24]  977 	mov	dptr,#_main_src_short_50002_39
      00042B E4               [12]  978 	clr	a
      00042C F0               [24]  979 	movx	@dptr,a
      00042D A3               [24]  980 	inc	dptr
      00042E F0               [24]  981 	movx	@dptr,a
                                    982 ;	sniffer_v1.c:250: uint8_t src_offset = dst_offset; // Начинаем там, где закончили с DST
      00042F 90 00 9F         [24]  983 	mov	dptr,#_main_dst_offset_50001_33
      000432 E0               [24]  984 	movx	a,@dptr
      000433 90 00 A2         [24]  985 	mov	dptr,#_main_src_offset_50002_39
      000436 F0               [24]  986 	movx	@dptr,a
                                    987 ;	sniffer_v1.c:252: if (src_addr_mode != 0) {
      000437 EE               [12]  988 	mov	a,r6
      000438 60 79            [24]  989 	jz	00123$
                                    990 ;	sniffer_v1.c:255: if (!(dest_addr_mode != 0 && pan_id_comp == 1)) {
      00043A EB               [12]  991 	mov	a,r3
      00043B 60 05            [24]  992 	jz	00114$
      00043D BC 01 02         [24]  993 	cjne	r4,#0x01,00311$
      000440 80 07            [24]  994 	sjmp	00115$
      000442                        995 00311$:
      000442                        996 00114$:
                                    997 ;	sniffer_v1.c:256: src_offset += 2; // Пропускаем Src PAN ID
      000442 90 00 A2         [24]  998 	mov	dptr,#_main_src_offset_50002_39
      000445 E0               [24]  999 	movx	a,@dptr
      000446 24 02            [12] 1000 	add	a,#0x02
      000448 F0               [24] 1001 	movx	@dptr,a
      000449                       1002 00115$:
                                   1003 ;	sniffer_v1.c:259: if (src_addr_mode == 2) { // Short Address
      000449 BE 02 33         [24] 1004 	cjne	r6,#0x02,00120$
                                   1005 ;	sniffer_v1.c:260: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
      00044C 90 00 A2         [24] 1006 	mov	dptr,#_main_src_offset_50002_39
      00044F E0               [24] 1007 	movx	a,@dptr
      000450 FF               [12] 1008 	mov	r7,a
      000451 24 1D            [12] 1009 	add	a, #_main_pkt_buf_10000_26
      000453 F5 82            [12] 1010 	mov	dpl,a
      000455 E4               [12] 1011 	clr	a
      000456 34 00            [12] 1012 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      000458 F5 83            [12] 1013 	mov	dph,a
      00045A E0               [24] 1014 	movx	a,@dptr
      00045B FD               [12] 1015 	mov	r5,a
      00045C 7C 00            [12] 1016 	mov	r4,#0x00
      00045E 0F               [12] 1017 	inc	r7
      00045F BF 00 01         [24] 1018 	cjne	r7,#0x00,00314$
      000462 0C               [12] 1019 	inc	r4
      000463                       1020 00314$:
      000463 EF               [12] 1021 	mov	a,r7
      000464 24 1D            [12] 1022 	add	a, #_main_pkt_buf_10000_26
      000466 F5 82            [12] 1023 	mov	dpl,a
      000468 EC               [12] 1024 	mov	a,r4
      000469 34 00            [12] 1025 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      00046B F5 83            [12] 1026 	mov	dph,a
      00046D E0               [24] 1027 	movx	a,@dptr
      00046E FC               [12] 1028 	mov	r4,a
      00046F 7F 00            [12] 1029 	mov	r7,#0x00
      000471 7B 00            [12] 1030 	mov	r3,#0x00
      000473 90 00 A0         [24] 1031 	mov	dptr,#_main_src_short_50002_39
      000476 EF               [12] 1032 	mov	a,r7
      000477 4D               [12] 1033 	orl	a,r5
      000478 F0               [24] 1034 	movx	@dptr,a
      000479 EC               [12] 1035 	mov	a,r4
      00047A 4B               [12] 1036 	orl	a,r3
      00047B A3               [24] 1037 	inc	dptr
      00047C F0               [24] 1038 	movx	@dptr,a
                                   1039 ;	sniffer_v1.c:261: src_offset += 2;
      00047D 80 34            [24] 1040 	sjmp	00123$
      00047F                       1041 00120$:
                                   1042 ;	sniffer_v1.c:262: } else if (src_addr_mode == 3) { // Extended Address
      00047F BE 03 31         [24] 1043 	cjne	r6,#0x03,00123$
                                   1044 ;	sniffer_v1.c:263: src_short = pkt_buf[src_offset] | ((uint16_t)pkt_buf[src_offset + 1] << 8);
      000482 90 00 A2         [24] 1045 	mov	dptr,#_main_src_offset_50002_39
      000485 E0               [24] 1046 	movx	a,@dptr
      000486 FF               [12] 1047 	mov	r7,a
      000487 24 1D            [12] 1048 	add	a, #_main_pkt_buf_10000_26
      000489 F5 82            [12] 1049 	mov	dpl,a
      00048B E4               [12] 1050 	clr	a
      00048C 34 00            [12] 1051 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      00048E F5 83            [12] 1052 	mov	dph,a
      000490 E0               [24] 1053 	movx	a,@dptr
      000491 FD               [12] 1054 	mov	r5,a
      000492 7C 00            [12] 1055 	mov	r4,#0x00
      000494 0F               [12] 1056 	inc	r7
      000495 BF 00 01         [24] 1057 	cjne	r7,#0x00,00317$
      000498 0C               [12] 1058 	inc	r4
      000499                       1059 00317$:
      000499 EF               [12] 1060 	mov	a,r7
      00049A 24 1D            [12] 1061 	add	a, #_main_pkt_buf_10000_26
      00049C F5 82            [12] 1062 	mov	dpl,a
      00049E EC               [12] 1063 	mov	a,r4
      00049F 34 00            [12] 1064 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      0004A1 F5 83            [12] 1065 	mov	dph,a
      0004A3 E0               [24] 1066 	movx	a,@dptr
      0004A4 FC               [12] 1067 	mov	r4,a
      0004A5 7F 00            [12] 1068 	mov	r7,#0x00
      0004A7 7B 00            [12] 1069 	mov	r3,#0x00
      0004A9 90 00 A0         [24] 1070 	mov	dptr,#_main_src_short_50002_39
      0004AC EF               [12] 1071 	mov	a,r7
      0004AD 4D               [12] 1072 	orl	a,r5
      0004AE F0               [24] 1073 	movx	@dptr,a
      0004AF EC               [12] 1074 	mov	a,r4
      0004B0 4B               [12] 1075 	orl	a,r3
      0004B1 A3               [24] 1076 	inc	dptr
      0004B2 F0               [24] 1077 	movx	@dptr,a
                                   1078 ;	sniffer_v1.c:264: src_offset += 8;
      0004B3                       1079 00123$:
                                   1080 ;	sniffer_v1.c:268: if (src_addr_mode == 0) {
      0004B3 EE               [12] 1081 	mov	a,r6
      0004B4 70 0B            [24] 1082 	jnz	00125$
                                   1083 ;	sniffer_v1.c:269: uart_puts("no_src");
      0004B6 90 05 E5         [24] 1084 	mov	dptr,#___str_5
      0004B9 75 F0 80         [24] 1085 	mov	b, #0x80
      0004BC 12 01 7A         [24] 1086 	lcall	_uart_puts
      0004BF 80 1A            [24] 1087 	sjmp	00126$
      0004C1                       1088 00125$:
                                   1089 ;	sniffer_v1.c:271: uart_send_hex(src_short >> 8); 
      0004C1 90 00 A0         [24] 1090 	mov	dptr,#_main_src_short_50002_39
      0004C4 E0               [24] 1091 	movx	a,@dptr
      0004C5 FE               [12] 1092 	mov	r6,a
      0004C6 A3               [24] 1093 	inc	dptr
      0004C7 E0               [24] 1094 	movx	a,@dptr
      0004C8 FF               [12] 1095 	mov	r7,a
      0004C9 F5 82            [12] 1096 	mov	dpl,a
      0004CB C0 07            [24] 1097 	push	ar7
      0004CD C0 06            [24] 1098 	push	ar6
      0004CF 12 00 F0         [24] 1099 	lcall	_uart_send_hex
      0004D2 D0 06            [24] 1100 	pop	ar6
      0004D4 D0 07            [24] 1101 	pop	ar7
                                   1102 ;	sniffer_v1.c:272: uart_send_hex(src_short & 0xFF);
      0004D6 8E 82            [24] 1103 	mov	dpl, r6
      0004D8 12 00 F0         [24] 1104 	lcall	_uart_send_hex
      0004DB                       1105 00126$:
                                   1106 ;	sniffer_v1.c:275: uart_send_byte('|');
      0004DB 75 82 7C         [24] 1107 	mov	dpl, #0x7c
      0004DE 12 00 DE         [24] 1108 	lcall	_uart_send_byte
                                   1109 ;	sniffer_v1.c:278: for (i = 0; i < pkt_len; i++) {
      0004E1 90 00 1C         [24] 1110 	mov	dptr,#_main_pkt_len_10000_26
      0004E4 E0               [24] 1111 	movx	a,@dptr
      0004E5 FF               [12] 1112 	mov	r7,a
      0004E6 7E 00            [12] 1113 	mov	r6,#0x00
      0004E8                       1114 00149$:
      0004E8 C3               [12] 1115 	clr	c
      0004E9 EE               [12] 1116 	mov	a,r6
      0004EA 9F               [12] 1117 	subb	a,r7
      0004EB 40 03            [24] 1118 	jc	00319$
      0004ED 02 05 86         [24] 1119 	ljmp	00135$
      0004F0                       1120 00319$:
                                   1121 ;	sniffer_v1.c:279: uart_send_hex(pkt_buf[i]);
      0004F0 EE               [12] 1122 	mov	a,r6
      0004F1 24 1D            [12] 1123 	add	a, #_main_pkt_buf_10000_26
      0004F3 F5 82            [12] 1124 	mov	dpl,a
      0004F5 E4               [12] 1125 	clr	a
      0004F6 34 00            [12] 1126 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      0004F8 F5 83            [12] 1127 	mov	dph,a
      0004FA E0               [24] 1128 	movx	a,@dptr
      0004FB F5 82            [12] 1129 	mov	dpl,a
      0004FD C0 07            [24] 1130 	push	ar7
      0004FF C0 06            [24] 1131 	push	ar6
      000501 12 00 F0         [24] 1132 	lcall	_uart_send_hex
      000504 D0 06            [24] 1133 	pop	ar6
      000506 D0 07            [24] 1134 	pop	ar7
                                   1135 ;	sniffer_v1.c:280: if (i < pkt_len - 1) uart_send_byte(':');
      000508 8F 04            [24] 1136 	mov	ar4,r7
      00050A 7D 00            [12] 1137 	mov	r5,#0x00
      00050C 1C               [12] 1138 	dec	r4
      00050D BC FF 01         [24] 1139 	cjne	r4,#0xff,00320$
      000510 1D               [12] 1140 	dec	r5
      000511                       1141 00320$:
      000511 8E 02            [24] 1142 	mov	ar2,r6
      000513 7B 00            [12] 1143 	mov	r3,#0x00
      000515 C3               [12] 1144 	clr	c
      000516 EA               [12] 1145 	mov	a,r2
      000517 9C               [12] 1146 	subb	a,r4
      000518 EB               [12] 1147 	mov	a,r3
      000519 64 80            [12] 1148 	xrl	a,#0x80
      00051B 8D F0            [24] 1149 	mov	b,r5
      00051D 63 F0 80         [24] 1150 	xrl	b,#0x80
      000520 95 F0            [12] 1151 	subb	a,b
      000522 50 0E            [24] 1152 	jnc	00150$
      000524 75 82 3A         [24] 1153 	mov	dpl, #0x3a
      000527 C0 07            [24] 1154 	push	ar7
      000529 C0 06            [24] 1155 	push	ar6
      00052B 12 00 DE         [24] 1156 	lcall	_uart_send_byte
      00052E D0 06            [24] 1157 	pop	ar6
      000530 D0 07            [24] 1158 	pop	ar7
      000532                       1159 00150$:
                                   1160 ;	sniffer_v1.c:278: for (i = 0; i < pkt_len; i++) {
      000532 0E               [12] 1161 	inc	r6
                                   1162 ;	sniffer_v1.c:284: for (i = 0; i < pkt_len; i++) {
      000533 80 B3            [24] 1163 	sjmp	00149$
      000535                       1164 00177$:
      000535 90 00 1C         [24] 1165 	mov	dptr,#_main_pkt_len_10000_26
      000538 E0               [24] 1166 	movx	a,@dptr
      000539 FF               [12] 1167 	mov	r7,a
      00053A 7E 00            [12] 1168 	mov	r6,#0x00
      00053C                       1169 00152$:
      00053C C3               [12] 1170 	clr	c
      00053D EE               [12] 1171 	mov	a,r6
      00053E 9F               [12] 1172 	subb	a,r7
      00053F 50 45            [24] 1173 	jnc	00135$
                                   1174 ;	sniffer_v1.c:285: uart_send_hex(pkt_buf[i]);
      000541 EE               [12] 1175 	mov	a,r6
      000542 24 1D            [12] 1176 	add	a, #_main_pkt_buf_10000_26
      000544 F5 82            [12] 1177 	mov	dpl,a
      000546 E4               [12] 1178 	clr	a
      000547 34 00            [12] 1179 	addc	a, #(_main_pkt_buf_10000_26 >> 8)
      000549 F5 83            [12] 1180 	mov	dph,a
      00054B E0               [24] 1181 	movx	a,@dptr
      00054C F5 82            [12] 1182 	mov	dpl,a
      00054E C0 07            [24] 1183 	push	ar7
      000550 C0 06            [24] 1184 	push	ar6
      000552 12 00 F0         [24] 1185 	lcall	_uart_send_hex
      000555 D0 06            [24] 1186 	pop	ar6
      000557 D0 07            [24] 1187 	pop	ar7
                                   1188 ;	sniffer_v1.c:286: if (i < pkt_len - 1) uart_send_byte(':');
      000559 8F 04            [24] 1189 	mov	ar4,r7
      00055B 7D 00            [12] 1190 	mov	r5,#0x00
      00055D 1C               [12] 1191 	dec	r4
      00055E BC FF 01         [24] 1192 	cjne	r4,#0xff,00323$
      000561 1D               [12] 1193 	dec	r5
      000562                       1194 00323$:
      000562 8E 02            [24] 1195 	mov	ar2,r6
      000564 7B 00            [12] 1196 	mov	r3,#0x00
      000566 C3               [12] 1197 	clr	c
      000567 EA               [12] 1198 	mov	a,r2
      000568 9C               [12] 1199 	subb	a,r4
      000569 EB               [12] 1200 	mov	a,r3
      00056A 64 80            [12] 1201 	xrl	a,#0x80
      00056C 8D F0            [24] 1202 	mov	b,r5
      00056E 63 F0 80         [24] 1203 	xrl	b,#0x80
      000571 95 F0            [12] 1204 	subb	a,b
      000573 50 0E            [24] 1205 	jnc	00153$
      000575 75 82 3A         [24] 1206 	mov	dpl, #0x3a
      000578 C0 07            [24] 1207 	push	ar7
      00057A C0 06            [24] 1208 	push	ar6
      00057C 12 00 DE         [24] 1209 	lcall	_uart_send_byte
      00057F D0 06            [24] 1210 	pop	ar6
      000581 D0 07            [24] 1211 	pop	ar7
      000583                       1212 00153$:
                                   1213 ;	sniffer_v1.c:284: for (i = 0; i < pkt_len; i++) {
      000583 0E               [12] 1214 	inc	r6
      000584 80 B6            [24] 1215 	sjmp	00152$
      000586                       1216 00135$:
                                   1217 ;	sniffer_v1.c:290: uart_puts("\r\n");
      000586 90 05 CA         [24] 1218 	mov	dptr,#___str_2
      000589 75 F0 80         [24] 1219 	mov	b, #0x80
      00058C 12 01 7A         [24] 1220 	lcall	_uart_puts
                                   1221 ;	sniffer_v1.c:293: if (RXFIFOCNT > 0) { // Чтобы не очищать пустой буфер
      00058F 90 61 9B         [24] 1222 	mov	dptr,#0x619b
      000592 E0               [24] 1223 	movx	a,@dptr
      000593 70 03            [24] 1224 	jnz	00325$
      000595 02 02 D4         [24] 1225 	ljmp	00143$
      000598                       1226 00325$:
                                   1227 ;	sniffer_v1.c:294: RFST = ISFLUSHRX;
      000598 75 E1 ED         [24] 1228 	mov	_RFST,#0xed
                                   1229 ;	sniffer_v1.c:297: RFST = ISFLUSHRX; 
      00059B 75 E1 ED         [24] 1230 	mov	_RFST,#0xed
                                   1231 ;	sniffer_v1.c:302: }
      00059E 02 02 D4         [24] 1232 	ljmp	00143$
                                   1233 	.area CSEG    (CODE)
                                   1234 	.area CONST   (CODE)
                                   1235 	.area CONST   (CODE)
      0005C1                       1236 ___str_1:
      0005C1 43 48 20 53 45 54 3A  1237 	.ascii "CH SET: "
             20
      0005C9 00                    1238 	.db 0x00
                                   1239 	.area CSEG    (CODE)
                                   1240 	.area CONST   (CODE)
      0005CA                       1241 ___str_2:
      0005CA 0D                    1242 	.db 0x0d
      0005CB 0A                    1243 	.db 0x0a
      0005CC 00                    1244 	.db 0x00
                                   1245 	.area CSEG    (CODE)
                                   1246 	.area CONST   (CODE)
      0005CD                       1247 ___str_3:
      0005CD 45 52 52 20 43 48 20  1248 	.ascii "ERR CH (11-26)"
             28 31 31 2D 32 36 29
      0005DB 0D                    1249 	.db 0x0d
      0005DC 0A                    1250 	.db 0x0a
      0005DD 00                    1251 	.db 0x00
                                   1252 	.area CSEG    (CODE)
                                   1253 	.area CONST   (CODE)
      0005DE                       1254 ___str_4:
      0005DE 6E 6F 5F 64 73 74     1255 	.ascii "no_dst"
      0005E4 00                    1256 	.db 0x00
                                   1257 	.area CSEG    (CODE)
                                   1258 	.area CONST   (CODE)
      0005E5                       1259 ___str_5:
      0005E5 6E 6F 5F 73 72 63     1260 	.ascii "no_src"
      0005EB 00                    1261 	.db 0x00
                                   1262 	.area CSEG    (CODE)
                                   1263 	.area XINIT   (CODE)
                                   1264 	.area CABS    (ABS,CODE)

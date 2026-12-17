                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler
                                      3 ; Version 4.5.0 #15242 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module sniffer_fixed
                                      6 	
                                      7 	.optsdcc -mmcs51 --model-large
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _handle_packet
                                     13 	.globl _rferr_check
                                     14 	.globl _radio_sniffer_init
                                     15 	.globl _uart_check_cmd
                                     16 	.globl _uart_puts
                                     17 	.globl _uart_send_hex16
                                     18 	.globl _uart_send_hex
                                     19 	.globl _uart_send_byte
                                     20 	.globl _uart_init
                                     21 	.globl _clock_init
                                     22 	.globl _P0DIR
                                     23 	.globl _P0SEL
                                     24 	.globl _PERCFG
                                     25 	.globl _RFIRQF0
                                     26 	.globl _RFST
                                     27 	.globl _RFD
                                     28 	.globl _CLKCONCMD
                                     29 	.globl _U0GCR
                                     30 	.globl _U0UCR
                                     31 	.globl _U0BAUD
                                     32 	.globl _U0DBUF
                                     33 	.globl _CLKCONSTA
                                     34 	.globl _IEN0
                                     35 	.globl _S1CON
                                     36 	.globl _RFERRF
                                     37 	.globl _U0CSR
                                     38 	.globl _P0
                                     39 	.globl _radio_set_channel
                                     40 ;--------------------------------------------------------
                                     41 ; special function registers
                                     42 ;--------------------------------------------------------
                                     43 	.area RSEG    (ABS,DATA)
      000000                         44 	.org 0x0000
                           000080    45 _P0	=	0x0080
                           000086    46 _U0CSR	=	0x0086
                           0000BF    47 _RFERRF	=	0x00bf
                           00009B    48 _S1CON	=	0x009b
                           0000A8    49 _IEN0	=	0x00a8
                           00009E    50 _CLKCONSTA	=	0x009e
                           0000C1    51 _U0DBUF	=	0x00c1
                           0000C2    52 _U0BAUD	=	0x00c2
                           0000C4    53 _U0UCR	=	0x00c4
                           0000C5    54 _U0GCR	=	0x00c5
                           0000C6    55 _CLKCONCMD	=	0x00c6
                           0000D9    56 _RFD	=	0x00d9
                           0000E1    57 _RFST	=	0x00e1
                           0000E9    58 _RFIRQF0	=	0x00e9
                           0000F1    59 _PERCFG	=	0x00f1
                           0000F3    60 _P0SEL	=	0x00f3
                           0000FD    61 _P0DIR	=	0x00fd
                                     62 ;--------------------------------------------------------
                                     63 ; special function bits
                                     64 ;--------------------------------------------------------
                                     65 	.area RSEG    (ABS,DATA)
      000000                         66 	.org 0x0000
                                     67 ;--------------------------------------------------------
                                     68 ; overlayable register banks
                                     69 ;--------------------------------------------------------
                                     70 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                         71 	.ds 8
                                     72 ;--------------------------------------------------------
                                     73 ; internal ram data
                                     74 ;--------------------------------------------------------
                                     75 	.area DSEG    (DATA)
      000008                         76 _handle_packet_sloc0_1_0:
      000008                         77 	.ds 1
      000009                         78 _handle_packet_sloc1_1_0:
      000009                         79 	.ds 1
      00000A                         80 _handle_packet_sloc2_1_0:
      00000A                         81 	.ds 1
                                     82 ;--------------------------------------------------------
                                     83 ; overlayable items in internal ram
                                     84 ;--------------------------------------------------------
                                     85 	.area	OSEG    (OVR,DATA)
      00000B                         86 _pan_pass_filter_sloc0_1_0:
      00000B                         87 	.ds 1
      00000C                         88 _pan_pass_filter_sloc1_1_0:
      00000C                         89 	.ds 3
      00000F                         90 _pan_pass_filter_sloc2_1_0:
      00000F                         91 	.ds 2
                                     92 ;--------------------------------------------------------
                                     93 ; Stack segment in internal ram
                                     94 ;--------------------------------------------------------
                                     95 	.area SSEG
      000011                         96 __start__stack:
      000011                         97 	.ds	1
                                     98 
                                     99 ;--------------------------------------------------------
                                    100 ; indirectly addressable internal ram data
                                    101 ;--------------------------------------------------------
                                    102 	.area ISEG    (DATA)
                                    103 ;--------------------------------------------------------
                                    104 ; absolute internal ram data
                                    105 ;--------------------------------------------------------
                                    106 	.area IABS    (ABS,DATA)
                                    107 	.area IABS    (ABS,DATA)
                                    108 ;--------------------------------------------------------
                                    109 ; bit data
                                    110 ;--------------------------------------------------------
                                    111 	.area BSEG    (BIT)
                                    112 ;--------------------------------------------------------
                                    113 ; paged external ram data
                                    114 ;--------------------------------------------------------
                                    115 	.area PSEG    (PAG,XDATA)
                                    116 ;--------------------------------------------------------
                                    117 ; uninitialized external ram data
                                    118 ;--------------------------------------------------------
                                    119 	.area XSEG    (XDATA)
      000200                        120 _g_channel:
      000200                        121 	.ds 1
      000201                        122 _g_pan_filter:
      000201                        123 	.ds 2
      000203                        124 _g_raw_mode:
      000203                        125 	.ds 1
      000204                        126 _uart_send_byte_b_10000_6:
      000204                        127 	.ds 1
      000205                        128 _uart_send_hex_b_10000_8:
      000205                        129 	.ds 1
      000206                        130 _uart_send_hex_hex_10000_9:
      000206                        131 	.ds 17
      000217                        132 _uart_send_hex16_v_10000_10:
      000217                        133 	.ds 2
      000219                        134 _uart_puts_s_10000_12:
      000219                        135 	.ds 3
      00021C                        136 _uart_check_cmd_state_10000_15:
      00021C                        137 	.ds 1
      00021D                        138 _uart_check_cmd_ch_val_10000_15:
      00021D                        139 	.ds 1
      00021E                        140 _uart_check_cmd_pan_nibbles_10000_15:
      00021E                        141 	.ds 1
      00021F                        142 _uart_check_cmd_pan_val_10000_15:
      00021F                        143 	.ds 2
      000221                        144 _uart_check_cmd_c_10001_16:
      000221                        145 	.ds 1
      000222                        146 _uart_check_cmd_d_20001_23:
      000222                        147 	.ds 1
      000223                        148 _radio_set_channel_ch_10000_31:
      000223                        149 	.ds 1
      000224                        150 _pan_pass_filter_PARM_2:
      000224                        151 	.ds 1
      000225                        152 _pan_pass_filter_b_10000_35:
      000225                        153 	.ds 3
      000228                        154 _pan_pass_filter_o_10002_38:
      000228                        155 	.ds 1
      000229                        156 _handle_packet_pkt_buf_10000_45:
      000229                        157 	.ds 128
      0002A9                        158 _handle_packet_dst_offset_10002_53:
      0002A9                        159 	.ds 1
                                    160 ;--------------------------------------------------------
                                    161 ; absolute external ram data
                                    162 ;--------------------------------------------------------
                                    163 	.area XABS    (ABS,XDATA)
                                    164 ;--------------------------------------------------------
                                    165 ; initialized external ram data
                                    166 ;--------------------------------------------------------
                                    167 	.area XISEG   (XDATA)
                                    168 	.area HOME    (CODE)
                                    169 	.area GSINIT0 (CODE)
                                    170 	.area GSINIT1 (CODE)
                                    171 	.area GSINIT2 (CODE)
                                    172 	.area GSINIT3 (CODE)
                                    173 	.area GSINIT4 (CODE)
                                    174 	.area GSINIT5 (CODE)
                                    175 	.area GSINIT  (CODE)
                                    176 	.area GSFINAL (CODE)
                                    177 	.area CSEG    (CODE)
                                    178 ;--------------------------------------------------------
                                    179 ; interrupt vector
                                    180 ;--------------------------------------------------------
                                    181 	.area HOME    (CODE)
      000000                        182 __interrupt_vect:
      000000 02 00 4C         [24]  183 	ljmp	__sdcc_gsinit_startup
                                    184 ; restartable atomic support routines
      000003                        185 	.ds	5
      000008                        186 sdcc_atomic_exchange_rollback_start::
      000008 00               [12]  187 	nop
      000009 00               [12]  188 	nop
      00000A                        189 sdcc_atomic_exchange_pdata_impl:
      00000A E2               [24]  190 	movx	a, @r0
      00000B FB               [12]  191 	mov	r3, a
      00000C EA               [12]  192 	mov	a, r2
      00000D F2               [24]  193 	movx	@r0, a
      00000E 80 2C            [24]  194 	sjmp	sdcc_atomic_exchange_exit
      000010 00               [12]  195 	nop
      000011 00               [12]  196 	nop
      000012                        197 sdcc_atomic_exchange_xdata_impl:
      000012 E0               [24]  198 	movx	a, @dptr
      000013 FB               [12]  199 	mov	r3, a
      000014 EA               [12]  200 	mov	a, r2
      000015 F0               [24]  201 	movx	@dptr, a
      000016 80 24            [24]  202 	sjmp	sdcc_atomic_exchange_exit
      000018                        203 sdcc_atomic_compare_exchange_idata_impl:
      000018 E6               [12]  204 	mov	a, @r0
      000019 B5 02 02         [24]  205 	cjne	a, ar2, .+#5
      00001C EB               [12]  206 	mov	a, r3
      00001D F6               [12]  207 	mov	@r0, a
      00001E 22               [24]  208 	ret
      00001F 00               [12]  209 	nop
      000020                        210 sdcc_atomic_compare_exchange_pdata_impl:
      000020 E2               [24]  211 	movx	a, @r0
      000021 B5 02 02         [24]  212 	cjne	a, ar2, .+#5
      000024 EB               [12]  213 	mov	a, r3
      000025 F2               [24]  214 	movx	@r0, a
      000026 22               [24]  215 	ret
      000027 00               [12]  216 	nop
      000028                        217 sdcc_atomic_compare_exchange_xdata_impl:
      000028 E0               [24]  218 	movx	a, @dptr
      000029 B5 02 02         [24]  219 	cjne	a, ar2, .+#5
      00002C EB               [12]  220 	mov	a, r3
      00002D F0               [24]  221 	movx	@dptr, a
      00002E 22               [24]  222 	ret
      00002F                        223 sdcc_atomic_exchange_rollback_end::
                                    224 
      00002F                        225 sdcc_atomic_exchange_gptr_impl::
      00002F 30 F6 E0         [24]  226 	jnb	b.6, sdcc_atomic_exchange_xdata_impl
      000032 A8 82            [24]  227 	mov	r0, dpl
      000034 20 F5 D3         [24]  228 	jb	b.5, sdcc_atomic_exchange_pdata_impl
      000037                        229 sdcc_atomic_exchange_idata_impl:
      000037 EA               [12]  230 	mov	a, r2
      000038 C6               [12]  231 	xch	a, @r0
      000039 F5 82            [12]  232 	mov	dpl, a
      00003B 22               [24]  233 	ret
      00003C                        234 sdcc_atomic_exchange_exit:
      00003C 8B 82            [24]  235 	mov	dpl, r3
      00003E 22               [24]  236 	ret
      00003F                        237 sdcc_atomic_compare_exchange_gptr_impl::
      00003F 30 F6 E6         [24]  238 	jnb	b.6, sdcc_atomic_compare_exchange_xdata_impl
      000042 A8 82            [24]  239 	mov	r0, dpl
      000044 20 F5 D9         [24]  240 	jb	b.5, sdcc_atomic_compare_exchange_pdata_impl
      000047 80 CF            [24]  241 	sjmp	sdcc_atomic_compare_exchange_idata_impl
                                    242 ;--------------------------------------------------------
                                    243 ; global & static initialisations
                                    244 ;--------------------------------------------------------
                                    245 	.area HOME    (CODE)
                                    246 	.area GSINIT  (CODE)
                                    247 	.area GSFINAL (CODE)
                                    248 	.area GSINIT  (CODE)
                                    249 	.globl __sdcc_gsinit_startup
                                    250 	.globl __sdcc_program_startup
                                    251 	.globl __start__stack
                                    252 	.globl __mcs51_genXINIT
                                    253 	.globl __mcs51_genXRAMCLEAR
                                    254 	.globl __mcs51_genRAMCLEAR
                                    255 ;------------------------------------------------------------
                                    256 ;Allocation info for local variables in function 'uart_check_cmd'
                                    257 ;------------------------------------------------------------
                                    258 ;state         Allocated with name '_uart_check_cmd_state_10000_15'
                                    259 ;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_15'
                                    260 ;pan_nibbles   Allocated with name '_uart_check_cmd_pan_nibbles_10000_15'
                                    261 ;pan_val       Allocated with name '_uart_check_cmd_pan_val_10000_15'
                                    262 ;c             Allocated with name '_uart_check_cmd_c_10001_16'
                                    263 ;d             Allocated with name '_uart_check_cmd_d_20001_23'
                                    264 ;------------------------------------------------------------
                                    265 ;	sniffer_fixed.c:193: static uint8_t state = 0;        /* 0=нет, 1=канал, 2=pan */
      0000A5 90 02 1C         [24]  266 	mov	dptr,#_uart_check_cmd_state_10000_15
      0000A8 E4               [12]  267 	clr	a
      0000A9 F0               [24]  268 	movx	@dptr,a
                                    269 ;	sniffer_fixed.c:194: static uint8_t ch_val = 0;
      0000AA 90 02 1D         [24]  270 	mov	dptr,#_uart_check_cmd_ch_val_10000_15
      0000AD F0               [24]  271 	movx	@dptr,a
                                    272 ;	sniffer_fixed.c:195: static uint8_t pan_nibbles = 0;
      0000AE 90 02 1E         [24]  273 	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
      0000B1 F0               [24]  274 	movx	@dptr,a
                                    275 ;	sniffer_fixed.c:196: static uint16_t pan_val = 0;
      0000B2 90 02 1F         [24]  276 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      0000B5 F0               [24]  277 	movx	@dptr,a
      0000B6 A3               [24]  278 	inc	dptr
      0000B7 F0               [24]  279 	movx	@dptr,a
                                    280 	.area GSFINAL (CODE)
      0000B8 02 00 49         [24]  281 	ljmp	__sdcc_program_startup
                                    282 ;--------------------------------------------------------
                                    283 ; Home
                                    284 ;--------------------------------------------------------
                                    285 	.area HOME    (CODE)
                                    286 	.area HOME    (CODE)
      000049                        287 __sdcc_program_startup:
      000049 02 09 1E         [24]  288 	ljmp	_main
                                    289 ;	return from main will return to caller
                                    290 ;--------------------------------------------------------
                                    291 ; code
                                    292 ;--------------------------------------------------------
                                    293 	.area CSEG    (CODE)
                                    294 ;------------------------------------------------------------
                                    295 ;Allocation info for local variables in function 'clock_init'
                                    296 ;------------------------------------------------------------
                                    297 ;	sniffer_fixed.c:143: void clock_init(void) {
                                    298 ;	-----------------------------------------
                                    299 ;	 function clock_init
                                    300 ;	-----------------------------------------
      0000BB                        301 _clock_init:
                           000007   302 	ar7 = 0x07
                           000006   303 	ar6 = 0x06
                           000005   304 	ar5 = 0x05
                           000004   305 	ar4 = 0x04
                           000003   306 	ar3 = 0x03
                           000002   307 	ar2 = 0x02
                           000001   308 	ar1 = 0x01
                           000000   309 	ar0 = 0x00
                                    310 ;	sniffer_fixed.c:144: CLKCONCMD &= ~0x40;              /* 32 MHz XOSC */
      0000BB 53 C6 BF         [24]  311 	anl	_CLKCONCMD,#0xbf
                                    312 ;	sniffer_fixed.c:145: while (CLKCONSTA & 0x40);
      0000BE                        313 00101$:
      0000BE E5 9E            [12]  314 	mov	a,_CLKCONSTA
      0000C0 20 E6 FB         [24]  315 	jb	acc.6,00101$
                                    316 ;	sniffer_fixed.c:146: CLKCONCMD &= ~0x47;              /* делитель 1 */
      0000C3 53 C6 B8         [24]  317 	anl	_CLKCONCMD,#0xb8
                                    318 ;	sniffer_fixed.c:147: }
      0000C6 22               [24]  319 	ret
                                    320 ;------------------------------------------------------------
                                    321 ;Allocation info for local variables in function 'uart_init'
                                    322 ;------------------------------------------------------------
                                    323 ;	sniffer_fixed.c:149: void uart_init(void) {
                                    324 ;	-----------------------------------------
                                    325 ;	 function uart_init
                                    326 ;	-----------------------------------------
      0000C7                        327 _uart_init:
                                    328 ;	sniffer_fixed.c:150: PERCFG &= ~0x01;                 /* UART0 alt 1: P0.2 RX, P0.3 TX */
      0000C7 53 F1 FE         [24]  329 	anl	_PERCFG,#0xfe
                                    330 ;	sniffer_fixed.c:151: P0SEL |= (1 << 2) | (1 << 3);
      0000CA 43 F3 0C         [24]  331 	orl	_P0SEL,#0x0c
                                    332 ;	sniffer_fixed.c:152: P0DIR |= (1 << 3);
      0000CD 43 FD 08         [24]  333 	orl	_P0DIR,#0x08
                                    334 ;	sniffer_fixed.c:153: P0DIR &= ~(1 << 2);
      0000D0 53 FD FB         [24]  335 	anl	_P0DIR,#0xfb
                                    336 ;	sniffer_fixed.c:155: U0CSR |= 0x80;                   /* UART mode */
      0000D3 43 86 80         [24]  337 	orl	_U0CSR,#0x80
                                    338 ;	sniffer_fixed.c:156: U0GCR = (U0GCR & ~0x1F) | 11;
      0000D6 74 E0            [12]  339 	mov	a,#0xe0
      0000D8 55 C5            [12]  340 	anl	a,_U0GCR
      0000DA 44 0B            [12]  341 	orl	a,#0x0b
      0000DC F5 C5            [12]  342 	mov	_U0GCR,a
                                    343 ;	sniffer_fixed.c:157: U0BAUD = 216;                    /* 115200 @ 32 MHz */
      0000DE 75 C2 D8         [24]  344 	mov	_U0BAUD,#0xd8
                                    345 ;	sniffer_fixed.c:158: U0UCR = 0x02;                    /* 8N1 */
      0000E1 75 C4 02         [24]  346 	mov	_U0UCR,#0x02
                                    347 ;	sniffer_fixed.c:159: U0CSR |= 0x40;                   /* RX enable */
      0000E4 43 86 40         [24]  348 	orl	_U0CSR,#0x40
                                    349 ;	sniffer_fixed.c:160: }
      0000E7 22               [24]  350 	ret
                                    351 ;------------------------------------------------------------
                                    352 ;Allocation info for local variables in function 'uart_send_byte'
                                    353 ;------------------------------------------------------------
                                    354 ;b             Allocated with name '_uart_send_byte_b_10000_6'
                                    355 ;------------------------------------------------------------
                                    356 ;	sniffer_fixed.c:168: void uart_send_byte(uint8_t b) {
                                    357 ;	-----------------------------------------
                                    358 ;	 function uart_send_byte
                                    359 ;	-----------------------------------------
      0000E8                        360 _uart_send_byte:
      0000E8 E5 82            [12]  361 	mov	a,dpl
      0000EA 90 02 04         [24]  362 	mov	dptr,#_uart_send_byte_b_10000_6
      0000ED F0               [24]  363 	movx	@dptr,a
                                    364 ;	sniffer_fixed.c:169: U0DBUF = b;
      0000EE E0               [24]  365 	movx	a,@dptr
      0000EF F5 C1            [12]  366 	mov	_U0DBUF,a
                                    367 ;	sniffer_fixed.c:170: while (!(U0CSR & 0x02));
      0000F1                        368 00101$:
      0000F1 E5 86            [12]  369 	mov	a,_U0CSR
      0000F3 30 E1 FB         [24]  370 	jnb	acc.1,00101$
                                    371 ;	sniffer_fixed.c:171: U0CSR &= ~0x02;
      0000F6 53 86 FD         [24]  372 	anl	_U0CSR,#0xfd
                                    373 ;	sniffer_fixed.c:172: }
      0000F9 22               [24]  374 	ret
                                    375 ;------------------------------------------------------------
                                    376 ;Allocation info for local variables in function 'uart_send_hex'
                                    377 ;------------------------------------------------------------
                                    378 ;b             Allocated with name '_uart_send_hex_b_10000_8'
                                    379 ;hex           Allocated with name '_uart_send_hex_hex_10000_9'
                                    380 ;------------------------------------------------------------
                                    381 ;	sniffer_fixed.c:175: void uart_send_hex(uint8_t b) {
                                    382 ;	-----------------------------------------
                                    383 ;	 function uart_send_hex
                                    384 ;	-----------------------------------------
      0000FA                        385 _uart_send_hex:
      0000FA E5 82            [12]  386 	mov	a,dpl
      0000FC 90 02 05         [24]  387 	mov	dptr,#_uart_send_hex_b_10000_8
      0000FF F0               [24]  388 	movx	@dptr,a
                                    389 ;	sniffer_fixed.c:176: const char hex[] = "0123456789ABCDEF";
      000100 90 02 06         [24]  390 	mov	dptr,#_uart_send_hex_hex_10000_9
      000103 74 30            [12]  391 	mov	a,#0x30
      000105 F0               [24]  392 	movx	@dptr,a
      000106 90 02 07         [24]  393 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0001)
      000109 04               [12]  394 	inc	a
      00010A F0               [24]  395 	movx	@dptr,a
      00010B 90 02 08         [24]  396 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0002)
      00010E 04               [12]  397 	inc	a
      00010F F0               [24]  398 	movx	@dptr,a
      000110 90 02 09         [24]  399 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0003)
      000113 04               [12]  400 	inc	a
      000114 F0               [24]  401 	movx	@dptr,a
      000115 90 02 0A         [24]  402 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0004)
      000118 04               [12]  403 	inc	a
      000119 F0               [24]  404 	movx	@dptr,a
      00011A 90 02 0B         [24]  405 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0005)
      00011D 04               [12]  406 	inc	a
      00011E F0               [24]  407 	movx	@dptr,a
      00011F 90 02 0C         [24]  408 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0006)
      000122 04               [12]  409 	inc	a
      000123 F0               [24]  410 	movx	@dptr,a
      000124 90 02 0D         [24]  411 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0007)
      000127 04               [12]  412 	inc	a
      000128 F0               [24]  413 	movx	@dptr,a
      000129 90 02 0E         [24]  414 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0008)
      00012C 04               [12]  415 	inc	a
      00012D F0               [24]  416 	movx	@dptr,a
      00012E 90 02 0F         [24]  417 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0009)
      000131 04               [12]  418 	inc	a
      000132 F0               [24]  419 	movx	@dptr,a
      000133 90 02 10         [24]  420 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000a)
      000136 74 41            [12]  421 	mov	a,#0x41
      000138 F0               [24]  422 	movx	@dptr,a
      000139 90 02 11         [24]  423 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000b)
      00013C 04               [12]  424 	inc	a
      00013D F0               [24]  425 	movx	@dptr,a
      00013E 90 02 12         [24]  426 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000c)
      000141 04               [12]  427 	inc	a
      000142 F0               [24]  428 	movx	@dptr,a
      000143 90 02 13         [24]  429 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000d)
      000146 04               [12]  430 	inc	a
      000147 F0               [24]  431 	movx	@dptr,a
      000148 90 02 14         [24]  432 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000e)
      00014B 04               [12]  433 	inc	a
      00014C F0               [24]  434 	movx	@dptr,a
      00014D 90 02 15         [24]  435 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x000f)
      000150 04               [12]  436 	inc	a
      000151 F0               [24]  437 	movx	@dptr,a
      000152 90 02 16         [24]  438 	mov	dptr,#(_uart_send_hex_hex_10000_9 + 0x0010)
      000155 E4               [12]  439 	clr	a
      000156 F0               [24]  440 	movx	@dptr,a
                                    441 ;	sniffer_fixed.c:177: uart_send_byte(hex[(b >> 4) & 0x0F]);
      000157 90 02 05         [24]  442 	mov	dptr,#_uart_send_hex_b_10000_8
      00015A E0               [24]  443 	movx	a,@dptr
      00015B FF               [12]  444 	mov	r7,a
      00015C C4               [12]  445 	swap	a
      00015D 54 0F            [12]  446 	anl	a,#0x0f
      00015F 24 06            [12]  447 	add	a, #_uart_send_hex_hex_10000_9
      000161 F5 82            [12]  448 	mov	dpl,a
      000163 E4               [12]  449 	clr	a
      000164 34 02            [12]  450 	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
      000166 F5 83            [12]  451 	mov	dph,a
      000168 E0               [24]  452 	movx	a,@dptr
      000169 F5 82            [12]  453 	mov	dpl,a
      00016B C0 07            [24]  454 	push	ar7
      00016D 12 00 E8         [24]  455 	lcall	_uart_send_byte
      000170 D0 07            [24]  456 	pop	ar7
                                    457 ;	sniffer_fixed.c:178: uart_send_byte(hex[b & 0x0F]);
      000172 74 0F            [12]  458 	mov	a,#0x0f
      000174 5F               [12]  459 	anl	a,r7
      000175 24 06            [12]  460 	add	a, #_uart_send_hex_hex_10000_9
      000177 F5 82            [12]  461 	mov	dpl,a
      000179 E4               [12]  462 	clr	a
      00017A 34 02            [12]  463 	addc	a,#(_uart_send_hex_hex_10000_9 >> 8)
      00017C F5 83            [12]  464 	mov	dph,a
      00017E E0               [24]  465 	movx	a,@dptr
      00017F F5 82            [12]  466 	mov	dpl,a
                                    467 ;	sniffer_fixed.c:179: }
      000181 02 00 E8         [24]  468 	ljmp	_uart_send_byte
                                    469 ;------------------------------------------------------------
                                    470 ;Allocation info for local variables in function 'uart_send_hex16'
                                    471 ;------------------------------------------------------------
                                    472 ;v             Allocated with name '_uart_send_hex16_v_10000_10'
                                    473 ;------------------------------------------------------------
                                    474 ;	sniffer_fixed.c:181: void uart_send_hex16(uint16_t v) {
                                    475 ;	-----------------------------------------
                                    476 ;	 function uart_send_hex16
                                    477 ;	-----------------------------------------
      000184                        478 _uart_send_hex16:
      000184 AF 83            [24]  479 	mov	r7,dph
      000186 E5 82            [12]  480 	mov	a,dpl
      000188 90 02 17         [24]  481 	mov	dptr,#_uart_send_hex16_v_10000_10
      00018B F0               [24]  482 	movx	@dptr,a
      00018C EF               [12]  483 	mov	a,r7
      00018D A3               [24]  484 	inc	dptr
      00018E F0               [24]  485 	movx	@dptr,a
                                    486 ;	sniffer_fixed.c:182: uart_send_hex((uint8_t)(v >> 8));
      00018F 90 02 17         [24]  487 	mov	dptr,#_uart_send_hex16_v_10000_10
      000192 E0               [24]  488 	movx	a,@dptr
      000193 FE               [12]  489 	mov	r6,a
      000194 A3               [24]  490 	inc	dptr
      000195 E0               [24]  491 	movx	a,@dptr
      000196 FF               [12]  492 	mov	r7,a
      000197 F5 82            [12]  493 	mov	dpl,a
      000199 C0 07            [24]  494 	push	ar7
      00019B C0 06            [24]  495 	push	ar6
      00019D 12 00 FA         [24]  496 	lcall	_uart_send_hex
      0001A0 D0 06            [24]  497 	pop	ar6
      0001A2 D0 07            [24]  498 	pop	ar7
                                    499 ;	sniffer_fixed.c:183: uart_send_hex((uint8_t)v);
      0001A4 8E 82            [24]  500 	mov	dpl, r6
                                    501 ;	sniffer_fixed.c:184: }
      0001A6 02 00 FA         [24]  502 	ljmp	_uart_send_hex
                                    503 ;------------------------------------------------------------
                                    504 ;Allocation info for local variables in function 'uart_puts'
                                    505 ;------------------------------------------------------------
                                    506 ;s             Allocated with name '_uart_puts_s_10000_12'
                                    507 ;------------------------------------------------------------
                                    508 ;	sniffer_fixed.c:186: void uart_puts(const char *s) {
                                    509 ;	-----------------------------------------
                                    510 ;	 function uart_puts
                                    511 ;	-----------------------------------------
      0001A9                        512 _uart_puts:
      0001A9 AF F0            [24]  513 	mov	r7,b
      0001AB AE 83            [24]  514 	mov	r6,dph
      0001AD E5 82            [12]  515 	mov	a,dpl
      0001AF 90 02 19         [24]  516 	mov	dptr,#_uart_puts_s_10000_12
      0001B2 F0               [24]  517 	movx	@dptr,a
      0001B3 EE               [12]  518 	mov	a,r6
      0001B4 A3               [24]  519 	inc	dptr
      0001B5 F0               [24]  520 	movx	@dptr,a
      0001B6 EF               [12]  521 	mov	a,r7
      0001B7 A3               [24]  522 	inc	dptr
      0001B8 F0               [24]  523 	movx	@dptr,a
                                    524 ;	sniffer_fixed.c:187: while (*s) uart_send_byte(*s++);
      0001B9 90 02 19         [24]  525 	mov	dptr,#_uart_puts_s_10000_12
      0001BC E0               [24]  526 	movx	a,@dptr
      0001BD FD               [12]  527 	mov	r5,a
      0001BE A3               [24]  528 	inc	dptr
      0001BF E0               [24]  529 	movx	a,@dptr
      0001C0 FE               [12]  530 	mov	r6,a
      0001C1 A3               [24]  531 	inc	dptr
      0001C2 E0               [24]  532 	movx	a,@dptr
      0001C3 FF               [12]  533 	mov	r7,a
      0001C4                        534 00101$:
      0001C4 8D 82            [24]  535 	mov	dpl,r5
      0001C6 8E 83            [24]  536 	mov	dph,r6
      0001C8 8F F0            [24]  537 	mov	b,r7
      0001CA 12 09 59         [24]  538 	lcall	__gptrget
      0001CD FC               [12]  539 	mov	r4,a
      0001CE 60 23            [24]  540 	jz	00108$
      0001D0 0D               [12]  541 	inc	r5
      0001D1 BD 00 01         [24]  542 	cjne	r5,#0x00,00120$
      0001D4 0E               [12]  543 	inc	r6
      0001D5                        544 00120$:
      0001D5 90 02 19         [24]  545 	mov	dptr,#_uart_puts_s_10000_12
      0001D8 ED               [12]  546 	mov	a,r5
      0001D9 F0               [24]  547 	movx	@dptr,a
      0001DA EE               [12]  548 	mov	a,r6
      0001DB A3               [24]  549 	inc	dptr
      0001DC F0               [24]  550 	movx	@dptr,a
      0001DD EF               [12]  551 	mov	a,r7
      0001DE A3               [24]  552 	inc	dptr
      0001DF F0               [24]  553 	movx	@dptr,a
      0001E0 8C 82            [24]  554 	mov	dpl, r4
      0001E2 C0 07            [24]  555 	push	ar7
      0001E4 C0 06            [24]  556 	push	ar6
      0001E6 C0 05            [24]  557 	push	ar5
      0001E8 12 00 E8         [24]  558 	lcall	_uart_send_byte
      0001EB D0 05            [24]  559 	pop	ar5
      0001ED D0 06            [24]  560 	pop	ar6
      0001EF D0 07            [24]  561 	pop	ar7
      0001F1 80 D1            [24]  562 	sjmp	00101$
      0001F3                        563 00108$:
      0001F3 90 02 19         [24]  564 	mov	dptr,#_uart_puts_s_10000_12
      0001F6 ED               [12]  565 	mov	a,r5
      0001F7 F0               [24]  566 	movx	@dptr,a
      0001F8 EE               [12]  567 	mov	a,r6
      0001F9 A3               [24]  568 	inc	dptr
      0001FA F0               [24]  569 	movx	@dptr,a
      0001FB EF               [12]  570 	mov	a,r7
      0001FC A3               [24]  571 	inc	dptr
      0001FD F0               [24]  572 	movx	@dptr,a
                                    573 ;	sniffer_fixed.c:188: }
      0001FE 22               [24]  574 	ret
                                    575 ;------------------------------------------------------------
                                    576 ;Allocation info for local variables in function 'uart_check_cmd'
                                    577 ;------------------------------------------------------------
                                    578 ;state         Allocated with name '_uart_check_cmd_state_10000_15'
                                    579 ;ch_val        Allocated with name '_uart_check_cmd_ch_val_10000_15'
                                    580 ;pan_nibbles   Allocated with name '_uart_check_cmd_pan_nibbles_10000_15'
                                    581 ;pan_val       Allocated with name '_uart_check_cmd_pan_val_10000_15'
                                    582 ;c             Allocated with name '_uart_check_cmd_c_10001_16'
                                    583 ;d             Allocated with name '_uart_check_cmd_d_20001_23'
                                    584 ;------------------------------------------------------------
                                    585 ;	sniffer_fixed.c:192: void uart_check_cmd(void) {
                                    586 ;	-----------------------------------------
                                    587 ;	 function uart_check_cmd
                                    588 ;	-----------------------------------------
      0001FF                        589 _uart_check_cmd:
                                    590 ;	sniffer_fixed.c:198: if (!(U0CSR & 0x04)) return;     /* RX_BYTE (сбрасывается чтением U0DBUF) */
      0001FF E5 86            [12]  591 	mov	a,_U0CSR
      000201 20 E2 01         [24]  592 	jb	acc.2,00102$
      000204 22               [24]  593 	ret
      000205                        594 00102$:
                                    595 ;	sniffer_fixed.c:199: char c = U0DBUF;
      000205 90 02 21         [24]  596 	mov	dptr,#_uart_check_cmd_c_10001_16
      000208 E5 C1            [12]  597 	mov	a,_U0DBUF
      00020A F0               [24]  598 	movx	@dptr,a
                                    599 ;	sniffer_fixed.c:201: if (c == 'c' || c == 'C') { state = 1; ch_val = 0; return; }
      00020B E0               [24]  600 	movx	a,@dptr
      00020C FF               [12]  601 	mov	r7,a
      00020D BF 63 02         [24]  602 	cjne	r7,#0x63,00335$
      000210 80 03            [24]  603 	sjmp	00103$
      000212                        604 00335$:
      000212 BF 43 0C         [24]  605 	cjne	r7,#0x43,00104$
      000215                        606 00103$:
      000215 90 02 1C         [24]  607 	mov	dptr,#_uart_check_cmd_state_10000_15
      000218 74 01            [12]  608 	mov	a,#0x01
      00021A F0               [24]  609 	movx	@dptr,a
      00021B 90 02 1D         [24]  610 	mov	dptr,#_uart_check_cmd_ch_val_10000_15
      00021E E4               [12]  611 	clr	a
      00021F F0               [24]  612 	movx	@dptr,a
      000220 22               [24]  613 	ret
      000221                        614 00104$:
                                    615 ;	sniffer_fixed.c:202: if (c == 'p' || c == 'P') { state = 2; pan_val = 0; pan_nibbles = 0; return; }
      000221 BF 70 02         [24]  616 	cjne	r7,#0x70,00338$
      000224 80 03            [24]  617 	sjmp	00106$
      000226                        618 00338$:
      000226 BF 50 12         [24]  619 	cjne	r7,#0x50,00107$
      000229                        620 00106$:
      000229 90 02 1C         [24]  621 	mov	dptr,#_uart_check_cmd_state_10000_15
      00022C 74 02            [12]  622 	mov	a,#0x02
      00022E F0               [24]  623 	movx	@dptr,a
      00022F 90 02 1F         [24]  624 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      000232 E4               [12]  625 	clr	a
      000233 F0               [24]  626 	movx	@dptr,a
      000234 A3               [24]  627 	inc	dptr
      000235 F0               [24]  628 	movx	@dptr,a
      000236 90 02 1E         [24]  629 	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
      000239 F0               [24]  630 	movx	@dptr,a
      00023A 22               [24]  631 	ret
      00023B                        632 00107$:
                                    633 ;	sniffer_fixed.c:205: if (state == 0 && (c == 'r' || c == 'R')) {
      00023B 90 02 1C         [24]  634 	mov	dptr,#_uart_check_cmd_state_10000_15
      00023E E0               [24]  635 	movx	a,@dptr
      00023F FE               [12]  636 	mov	r6,a
      000240 70 17            [24]  637 	jnz	00110$
      000242 BF 72 02         [24]  638 	cjne	r7,#0x72,00342$
      000245 80 03            [24]  639 	sjmp	00109$
      000247                        640 00342$:
      000247 BF 52 0F         [24]  641 	cjne	r7,#0x52,00110$
      00024A                        642 00109$:
                                    643 ;	sniffer_fixed.c:206: g_raw_mode = 1;
      00024A 90 02 03         [24]  644 	mov	dptr,#_g_raw_mode
      00024D 74 01            [12]  645 	mov	a,#0x01
      00024F F0               [24]  646 	movx	@dptr,a
                                    647 ;	sniffer_fixed.c:207: uart_puts("RAW ON\r\n");
      000250 90 09 79         [24]  648 	mov	dptr,#___str_1
      000253 75 F0 80         [24]  649 	mov	b, #0x80
                                    650 ;	sniffer_fixed.c:208: return;
      000256 02 01 A9         [24]  651 	ljmp	_uart_puts
      000259                        652 00110$:
                                    653 ;	sniffer_fixed.c:210: if (state == 0 && (c == 'f' || c == 'F')) {
      000259 EE               [12]  654 	mov	a,r6
      00025A 70 1B            [24]  655 	jnz	00114$
      00025C 90 02 21         [24]  656 	mov	dptr,#_uart_check_cmd_c_10001_16
      00025F E0               [24]  657 	movx	a,@dptr
      000260 FF               [12]  658 	mov	r7,a
      000261 BF 66 02         [24]  659 	cjne	r7,#0x66,00346$
      000264 80 03            [24]  660 	sjmp	00113$
      000266                        661 00346$:
      000266 BF 46 0E         [24]  662 	cjne	r7,#0x46,00114$
      000269                        663 00113$:
                                    664 ;	sniffer_fixed.c:211: g_raw_mode = 0;
      000269 90 02 03         [24]  665 	mov	dptr,#_g_raw_mode
      00026C E4               [12]  666 	clr	a
      00026D F0               [24]  667 	movx	@dptr,a
                                    668 ;	sniffer_fixed.c:212: uart_puts("FLD ON\r\n");
      00026E 90 09 82         [24]  669 	mov	dptr,#___str_2
      000271 75 F0 80         [24]  670 	mov	b, #0x80
                                    671 ;	sniffer_fixed.c:213: return;
      000274 02 01 A9         [24]  672 	ljmp	_uart_puts
      000277                        673 00114$:
                                    674 ;	sniffer_fixed.c:215: if (c == 'i' || c == 'I') {
      000277 90 02 21         [24]  675 	mov	dptr,#_uart_check_cmd_c_10001_16
      00027A E0               [24]  676 	movx	a,@dptr
      00027B FF               [12]  677 	mov	r7,a
      00027C BF 69 02         [24]  678 	cjne	r7,#0x69,00349$
      00027F 80 03            [24]  679 	sjmp	00117$
      000281                        680 00349$:
      000281 BF 49 4A         [24]  681 	cjne	r7,#0x49,00118$
      000284                        682 00117$:
                                    683 ;	sniffer_fixed.c:216: state = 0;
      000284 90 02 1C         [24]  684 	mov	dptr,#_uart_check_cmd_state_10000_15
      000287 E4               [12]  685 	clr	a
      000288 F0               [24]  686 	movx	@dptr,a
                                    687 ;	sniffer_fixed.c:217: uart_puts("CH:");
      000289 90 09 8B         [24]  688 	mov	dptr,#___str_3
      00028C 75 F0 80         [24]  689 	mov	b, #0x80
      00028F 12 01 A9         [24]  690 	lcall	_uart_puts
                                    691 ;	sniffer_fixed.c:218: uart_send_hex(g_channel);
      000292 90 02 00         [24]  692 	mov	dptr,#_g_channel
      000295 E0               [24]  693 	movx	a,@dptr
      000296 F5 82            [12]  694 	mov	dpl,a
      000298 12 00 FA         [24]  695 	lcall	_uart_send_hex
                                    696 ;	sniffer_fixed.c:219: uart_puts(" PAN:");
      00029B 90 09 8F         [24]  697 	mov	dptr,#___str_4
      00029E 75 F0 80         [24]  698 	mov	b, #0x80
      0002A1 12 01 A9         [24]  699 	lcall	_uart_puts
                                    700 ;	sniffer_fixed.c:220: uart_send_hex16(g_pan_filter);
      0002A4 90 02 01         [24]  701 	mov	dptr,#_g_pan_filter
      0002A7 E0               [24]  702 	movx	a,@dptr
      0002A8 FC               [12]  703 	mov	r4,a
      0002A9 A3               [24]  704 	inc	dptr
      0002AA E0               [24]  705 	movx	a,@dptr
      0002AB FD               [12]  706 	mov	r5,a
      0002AC 8C 82            [24]  707 	mov	dpl, r4
      0002AE 8D 83            [24]  708 	mov	dph, r5
      0002B0 12 01 84         [24]  709 	lcall	_uart_send_hex16
                                    710 ;	sniffer_fixed.c:221: uart_puts(g_raw_mode ? " RAW\r\n" : " FLD\r\n");
      0002B3 90 02 03         [24]  711 	mov	dptr,#_g_raw_mode
      0002B6 E0               [24]  712 	movx	a,@dptr
      0002B7 60 06            [24]  713 	jz	00158$
      0002B9 7C 95            [12]  714 	mov	r4,#___str_5
      0002BB 7D 09            [12]  715 	mov	r5,#(___str_5 >> 8)
      0002BD 80 04            [24]  716 	sjmp	00159$
      0002BF                        717 00158$:
      0002BF 7C 9C            [12]  718 	mov	r4,#___str_6
      0002C1 7D 09            [12]  719 	mov	r5,#(___str_6 >> 8)
      0002C3                        720 00159$:
      0002C3 7B 80            [12]  721 	mov	r3,#0x80
      0002C5 8C 82            [24]  722 	mov	dpl, r4
      0002C7 8D 83            [24]  723 	mov	dph, r5
      0002C9 8B F0            [24]  724 	mov	b, r3
                                    725 ;	sniffer_fixed.c:222: return;
      0002CB 02 01 A9         [24]  726 	ljmp	_uart_puts
      0002CE                        727 00118$:
                                    728 ;	sniffer_fixed.c:225: if (state == 1 && c >= '0' && c <= '9') {
      0002CE BE 01 03         [24]  729 	cjne	r6,#0x01,00353$
      0002D1 EE               [12]  730 	mov	a,r6
      0002D2 80 01            [24]  731 	sjmp	00354$
      0002D4                        732 00353$:
      0002D4 E4               [12]  733 	clr	a
      0002D5                        734 00354$:
      0002D5 FD               [12]  735 	mov	r5,a
      0002D6 60 19            [24]  736 	jz	00121$
      0002D8 BF 30 00         [24]  737 	cjne	r7,#0x30,00356$
      0002DB                        738 00356$:
      0002DB 40 14            [24]  739 	jc	00121$
      0002DD EF               [12]  740 	mov	a,r7
      0002DE 24 C6            [12]  741 	add	a,#0xff - 0x39
      0002E0 40 0F            [24]  742 	jc	00121$
                                    743 ;	sniffer_fixed.c:226: ch_val = ch_val * 10 + (uint8_t)(c - '0');
      0002E2 90 02 1D         [24]  744 	mov	dptr,#_uart_check_cmd_ch_val_10000_15
      0002E5 E0               [24]  745 	movx	a,@dptr
      0002E6 75 F0 0A         [24]  746 	mov	b,#0x0a
      0002E9 A4               [48]  747 	mul	ab
      0002EA FC               [12]  748 	mov	r4,a
      0002EB EF               [12]  749 	mov	a,r7
      0002EC 24 D0            [12]  750 	add	a,#0xd0
      0002EE 2C               [12]  751 	add	a, r4
      0002EF F0               [24]  752 	movx	@dptr,a
                                    753 ;	sniffer_fixed.c:227: return;
      0002F0 22               [24]  754 	ret
      0002F1                        755 00121$:
                                    756 ;	sniffer_fixed.c:231: if (state == 2 && c != '\r' && c != '\n') {
      0002F1 E4               [12]  757 	clr	a
      0002F2 BE 02 01         [24]  758 	cjne	r6,#0x02,00359$
      0002F5 04               [12]  759 	inc	a
      0002F6                        760 00359$:
      0002F6 FF               [12]  761 	mov	r7,a
      0002F7 70 03            [24]  762 	jnz	00361$
      0002F9 02 03 9A         [24]  763 	ljmp	00139$
      0002FC                        764 00361$:
      0002FC 90 02 21         [24]  765 	mov	dptr,#_uart_check_cmd_c_10001_16
      0002FF E0               [24]  766 	movx	a,@dptr
      000300 FE               [12]  767 	mov	r6,a
      000301 BE 0D 03         [24]  768 	cjne	r6,#0x0d,00362$
      000304 02 03 9A         [24]  769 	ljmp	00139$
      000307                        770 00362$:
      000307 BE 0A 03         [24]  771 	cjne	r6,#0x0a,00363$
      00030A 02 03 9A         [24]  772 	ljmp	00139$
      00030D                        773 00363$:
                                    774 ;	sniffer_fixed.c:233: if (c >= '0' && c <= '9')      d = (uint8_t)(c - '0');
      00030D BE 30 00         [24]  775 	cjne	r6,#0x30,00364$
      000310                        776 00364$:
      000310 40 0E            [24]  777 	jc	00133$
      000312 EE               [12]  778 	mov	a,r6
      000313 24 C6            [12]  779 	add	a,#0xff - 0x39
      000315 40 09            [24]  780 	jc	00133$
      000317 EE               [12]  781 	mov	a,r6
      000318 24 D0            [12]  782 	add	a,#0xd0
      00031A 90 02 22         [24]  783 	mov	dptr,#_uart_check_cmd_d_20001_23
      00031D F0               [24]  784 	movx	@dptr,a
      00031E 80 36            [24]  785 	sjmp	00134$
      000320                        786 00133$:
                                    787 ;	sniffer_fixed.c:234: else if (c >= 'a' && c <= 'f') d = (uint8_t)(c - 'a' + 10);
      000320 90 02 21         [24]  788 	mov	dptr,#_uart_check_cmd_c_10001_16
      000323 E0               [24]  789 	movx	a,@dptr
      000324 FE               [12]  790 	mov	r6,a
      000325 BE 61 00         [24]  791 	cjne	r6,#0x61,00367$
      000328                        792 00367$:
      000328 40 0E            [24]  793 	jc	00129$
      00032A EE               [12]  794 	mov	a,r6
      00032B 24 99            [12]  795 	add	a,#0xff - 0x66
      00032D 40 09            [24]  796 	jc	00129$
      00032F 74 A9            [12]  797 	mov	a,#0xa9
      000331 2E               [12]  798 	add	a, r6
      000332 90 02 22         [24]  799 	mov	dptr,#_uart_check_cmd_d_20001_23
      000335 F0               [24]  800 	movx	@dptr,a
      000336 80 1E            [24]  801 	sjmp	00134$
      000338                        802 00129$:
                                    803 ;	sniffer_fixed.c:235: else if (c >= 'A' && c <= 'F') d = (uint8_t)(c - 'A' + 10);
      000338 90 02 21         [24]  804 	mov	dptr,#_uart_check_cmd_c_10001_16
      00033B E0               [24]  805 	movx	a,@dptr
      00033C FE               [12]  806 	mov	r6,a
      00033D BE 41 00         [24]  807 	cjne	r6,#0x41,00370$
      000340                        808 00370$:
      000340 40 0E            [24]  809 	jc	00125$
      000342 EE               [12]  810 	mov	a,r6
      000343 24 B9            [12]  811 	add	a,#0xff - 0x46
      000345 40 09            [24]  812 	jc	00125$
      000347 74 C9            [12]  813 	mov	a,#0xc9
      000349 2E               [12]  814 	add	a, r6
      00034A 90 02 22         [24]  815 	mov	dptr,#_uart_check_cmd_d_20001_23
      00034D F0               [24]  816 	movx	@dptr,a
      00034E 80 06            [24]  817 	sjmp	00134$
      000350                        818 00125$:
                                    819 ;	sniffer_fixed.c:236: else { state = 0; return; }
      000350 90 02 1C         [24]  820 	mov	dptr,#_uart_check_cmd_state_10000_15
      000353 E4               [12]  821 	clr	a
      000354 F0               [24]  822 	movx	@dptr,a
      000355 22               [24]  823 	ret
      000356                        824 00134$:
                                    825 ;	sniffer_fixed.c:237: if (pan_nibbles >= 4) { state = 0; uart_puts("ERR PAN (1-4 hex)\r\n"); return; }
      000356 90 02 1E         [24]  826 	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
      000359 E0               [24]  827 	movx	a,@dptr
      00035A FE               [12]  828 	mov	r6,a
      00035B BE 04 00         [24]  829 	cjne	r6,#0x04,00373$
      00035E                        830 00373$:
      00035E 40 0E            [24]  831 	jc	00137$
      000360 90 02 1C         [24]  832 	mov	dptr,#_uart_check_cmd_state_10000_15
      000363 E4               [12]  833 	clr	a
      000364 F0               [24]  834 	movx	@dptr,a
      000365 90 09 A3         [24]  835 	mov	dptr,#___str_7
      000368 75 F0 80         [24]  836 	mov	b, #0x80
      00036B 02 01 A9         [24]  837 	ljmp	_uart_puts
      00036E                        838 00137$:
                                    839 ;	sniffer_fixed.c:238: pan_nibbles++;
      00036E 90 02 1E         [24]  840 	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
      000371 EE               [12]  841 	mov	a,r6
      000372 04               [12]  842 	inc	a
      000373 F0               [24]  843 	movx	@dptr,a
                                    844 ;	sniffer_fixed.c:239: pan_val = (pan_val << 4) | d;
      000374 90 02 1F         [24]  845 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      000377 E0               [24]  846 	movx	a,@dptr
      000378 FC               [12]  847 	mov	r4,a
      000379 A3               [24]  848 	inc	dptr
      00037A E0               [24]  849 	movx	a,@dptr
      00037B C4               [12]  850 	swap	a
      00037C 54 F0            [12]  851 	anl	a,#0xf0
      00037E CC               [12]  852 	xch	a,r4
      00037F C4               [12]  853 	swap	a
      000380 CC               [12]  854 	xch	a,r4
      000381 6C               [12]  855 	xrl	a,r4
      000382 CC               [12]  856 	xch	a,r4
      000383 54 F0            [12]  857 	anl	a,#0xf0
      000385 CC               [12]  858 	xch	a,r4
      000386 6C               [12]  859 	xrl	a,r4
      000387 FE               [12]  860 	mov	r6,a
      000388 90 02 22         [24]  861 	mov	dptr,#_uart_check_cmd_d_20001_23
      00038B E0               [24]  862 	movx	a,@dptr
      00038C FA               [12]  863 	mov	r2,a
      00038D 7B 00            [12]  864 	mov	r3,#0x00
      00038F 90 02 1F         [24]  865 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      000392 EA               [12]  866 	mov	a,r2
      000393 4C               [12]  867 	orl	a,r4
      000394 F0               [24]  868 	movx	@dptr,a
      000395 EB               [12]  869 	mov	a,r3
      000396 4E               [12]  870 	orl	a,r6
      000397 A3               [24]  871 	inc	dptr
      000398 F0               [24]  872 	movx	@dptr,a
                                    873 ;	sniffer_fixed.c:240: return;
      000399 22               [24]  874 	ret
      00039A                        875 00139$:
                                    876 ;	sniffer_fixed.c:243: if (state == 1 && (c == '\r' || c == '\n')) {
      00039A ED               [12]  877 	mov	a,r5
      00039B 60 4A            [24]  878 	jz	00147$
      00039D 90 02 21         [24]  879 	mov	dptr,#_uart_check_cmd_c_10001_16
      0003A0 E0               [24]  880 	movx	a,@dptr
      0003A1 FE               [12]  881 	mov	r6,a
      0003A2 BE 0D 02         [24]  882 	cjne	r6,#0x0d,00376$
      0003A5 80 03            [24]  883 	sjmp	00146$
      0003A7                        884 00376$:
      0003A7 BE 0A 3D         [24]  885 	cjne	r6,#0x0a,00147$
      0003AA                        886 00146$:
                                    887 ;	sniffer_fixed.c:244: state = 0;
      0003AA 90 02 1C         [24]  888 	mov	dptr,#_uart_check_cmd_state_10000_15
      0003AD E4               [12]  889 	clr	a
      0003AE F0               [24]  890 	movx	@dptr,a
                                    891 ;	sniffer_fixed.c:245: if (ch_val >= 11 && ch_val <= 26) {
      0003AF 90 02 1D         [24]  892 	mov	dptr,#_uart_check_cmd_ch_val_10000_15
      0003B2 E0               [24]  893 	movx	a,@dptr
      0003B3 FE               [12]  894 	mov	r6,a
      0003B4 BE 0B 00         [24]  895 	cjne	r6,#0x0b,00379$
      0003B7                        896 00379$:
      0003B7 40 25            [24]  897 	jc	00143$
      0003B9 EE               [12]  898 	mov	a,r6
      0003BA 24 E5            [12]  899 	add	a,#0xff - 0x1a
      0003BC 40 20            [24]  900 	jc	00143$
                                    901 ;	sniffer_fixed.c:246: radio_set_channel(ch_val);
      0003BE 8E 82            [24]  902 	mov	dpl, r6
      0003C0 12 04 42         [24]  903 	lcall	_radio_set_channel
                                    904 ;	sniffer_fixed.c:247: uart_puts("CH SET:");
      0003C3 90 09 B7         [24]  905 	mov	dptr,#___str_8
      0003C6 75 F0 80         [24]  906 	mov	b, #0x80
      0003C9 12 01 A9         [24]  907 	lcall	_uart_puts
                                    908 ;	sniffer_fixed.c:248: uart_send_hex(ch_val);
      0003CC 90 02 1D         [24]  909 	mov	dptr,#_uart_check_cmd_ch_val_10000_15
      0003CF E0               [24]  910 	movx	a,@dptr
      0003D0 F5 82            [12]  911 	mov	dpl,a
      0003D2 12 00 FA         [24]  912 	lcall	_uart_send_hex
                                    913 ;	sniffer_fixed.c:249: uart_puts("\r\n");
      0003D5 90 09 BF         [24]  914 	mov	dptr,#___str_9
      0003D8 75 F0 80         [24]  915 	mov	b, #0x80
      0003DB 02 01 A9         [24]  916 	ljmp	_uart_puts
      0003DE                        917 00143$:
                                    918 ;	sniffer_fixed.c:251: uart_puts("ERR CH (11-26)\r\n");
      0003DE 90 09 C2         [24]  919 	mov	dptr,#___str_10
      0003E1 75 F0 80         [24]  920 	mov	b, #0x80
                                    921 ;	sniffer_fixed.c:253: return;
      0003E4 02 01 A9         [24]  922 	ljmp	_uart_puts
      0003E7                        923 00147$:
                                    924 ;	sniffer_fixed.c:255: if (state == 2 && (c == '\r' || c == '\n')) {
      0003E7 EF               [12]  925 	mov	a,r7
      0003E8 60 52            [24]  926 	jz	00153$
      0003EA 90 02 21         [24]  927 	mov	dptr,#_uart_check_cmd_c_10001_16
      0003ED E0               [24]  928 	movx	a,@dptr
      0003EE FF               [12]  929 	mov	r7,a
      0003EF BF 0D 02         [24]  930 	cjne	r7,#0x0d,00383$
      0003F2 80 03            [24]  931 	sjmp	00152$
      0003F4                        932 00383$:
      0003F4 BF 0A 45         [24]  933 	cjne	r7,#0x0a,00153$
      0003F7                        934 00152$:
                                    935 ;	sniffer_fixed.c:256: state = 0;
      0003F7 90 02 1C         [24]  936 	mov	dptr,#_uart_check_cmd_state_10000_15
      0003FA E4               [12]  937 	clr	a
      0003FB F0               [24]  938 	movx	@dptr,a
                                    939 ;	sniffer_fixed.c:257: if (pan_nibbles == 0) {
      0003FC 90 02 1E         [24]  940 	mov	dptr,#_uart_check_cmd_pan_nibbles_10000_15
      0003FF E0               [24]  941 	movx	a,@dptr
      000400 70 09            [24]  942 	jnz	00151$
                                    943 ;	sniffer_fixed.c:258: uart_puts("ERR PAN (1-4 hex)\r\n");
      000402 90 09 A3         [24]  944 	mov	dptr,#___str_7
      000405 75 F0 80         [24]  945 	mov	b, #0x80
                                    946 ;	sniffer_fixed.c:259: return;
      000408 02 01 A9         [24]  947 	ljmp	_uart_puts
      00040B                        948 00151$:
                                    949 ;	sniffer_fixed.c:261: g_pan_filter = pan_val;
      00040B 90 02 1F         [24]  950 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      00040E E0               [24]  951 	movx	a,@dptr
      00040F FE               [12]  952 	mov	r6,a
      000410 A3               [24]  953 	inc	dptr
      000411 E0               [24]  954 	movx	a,@dptr
      000412 FF               [12]  955 	mov	r7,a
      000413 90 02 01         [24]  956 	mov	dptr,#_g_pan_filter
      000416 EE               [12]  957 	mov	a,r6
      000417 F0               [24]  958 	movx	@dptr,a
      000418 EF               [12]  959 	mov	a,r7
      000419 A3               [24]  960 	inc	dptr
      00041A F0               [24]  961 	movx	@dptr,a
                                    962 ;	sniffer_fixed.c:262: uart_puts("PAN SET:");
      00041B 90 09 D3         [24]  963 	mov	dptr,#___str_11
      00041E 75 F0 80         [24]  964 	mov	b, #0x80
      000421 12 01 A9         [24]  965 	lcall	_uart_puts
                                    966 ;	sniffer_fixed.c:263: uart_send_hex16(pan_val);
      000424 90 02 1F         [24]  967 	mov	dptr,#_uart_check_cmd_pan_val_10000_15
      000427 E0               [24]  968 	movx	a,@dptr
      000428 FE               [12]  969 	mov	r6,a
      000429 A3               [24]  970 	inc	dptr
      00042A E0               [24]  971 	movx	a,@dptr
      00042B FF               [12]  972 	mov	r7,a
      00042C 8E 82            [24]  973 	mov	dpl, r6
      00042E 8F 83            [24]  974 	mov	dph, r7
      000430 12 01 84         [24]  975 	lcall	_uart_send_hex16
                                    976 ;	sniffer_fixed.c:264: uart_puts("\r\n");
      000433 90 09 BF         [24]  977 	mov	dptr,#___str_9
      000436 75 F0 80         [24]  978 	mov	b, #0x80
                                    979 ;	sniffer_fixed.c:265: return;
      000439 02 01 A9         [24]  980 	ljmp	_uart_puts
      00043C                        981 00153$:
                                    982 ;	sniffer_fixed.c:267: state = 0;
      00043C 90 02 1C         [24]  983 	mov	dptr,#_uart_check_cmd_state_10000_15
      00043F E4               [12]  984 	clr	a
      000440 F0               [24]  985 	movx	@dptr,a
                                    986 ;	sniffer_fixed.c:268: }
      000441 22               [24]  987 	ret
                                    988 ;------------------------------------------------------------
                                    989 ;Allocation info for local variables in function 'radio_set_channel'
                                    990 ;------------------------------------------------------------
                                    991 ;ch            Allocated with name '_radio_set_channel_ch_10000_31'
                                    992 ;------------------------------------------------------------
                                    993 ;	sniffer_fixed.c:271: void radio_set_channel(uint8_t ch) {
                                    994 ;	-----------------------------------------
                                    995 ;	 function radio_set_channel
                                    996 ;	-----------------------------------------
      000442                        997 _radio_set_channel:
      000442 E5 82            [12]  998 	mov	a,dpl
      000444 90 02 23         [24]  999 	mov	dptr,#_radio_set_channel_ch_10000_31
      000447 F0               [24] 1000 	movx	@dptr,a
                                   1001 ;	sniffer_fixed.c:272: if (ch < 11 || ch > 26) return;
      000448 E0               [24] 1002 	movx	a,@dptr
      000449 FF               [12] 1003 	mov	r7,a
      00044A BF 0B 00         [24] 1004 	cjne	r7,#0x0b,00112$
      00044D                       1005 00112$:
      00044D 40 05            [24] 1006 	jc	00101$
      00044F EF               [12] 1007 	mov	a,r7
      000450 24 E5            [12] 1008 	add	a,#0xff - 0x1a
      000452 50 01            [24] 1009 	jnc	00102$
      000454                       1010 00101$:
      000454 22               [24] 1011 	ret
      000455                       1012 00102$:
                                   1013 ;	sniffer_fixed.c:273: g_channel = ch;
      000455 90 02 00         [24] 1014 	mov	dptr,#_g_channel
      000458 EF               [12] 1015 	mov	a,r7
      000459 F0               [24] 1016 	movx	@dptr,a
                                   1017 ;	sniffer_fixed.c:274: RFST = ISRFOFF;
      00045A 75 E1 EF         [24] 1018 	mov	_RFST,#0xef
                                   1019 ;	sniffer_fixed.c:276: FREQCTRL = 11 + 5 * (ch - 11);
      00045D EF               [12] 1020 	mov	a,r7
      00045E 24 F5            [12] 1021 	add	a,#0xf5
      000460 75 F0 05         [24] 1022 	mov	b,#0x05
      000463 A4               [48] 1023 	mul	ab
      000464 24 0B            [12] 1024 	add	a, #0x0b
      000466 90 61 8F         [24] 1025 	mov	dptr,#0x618f
      000469 F0               [24] 1026 	movx	@dptr,a
                                   1027 ;	sniffer_fixed.c:277: RFST = ISFLUSHRX;
      00046A 75 E1 ED         [24] 1028 	mov	_RFST,#0xed
                                   1029 ;	sniffer_fixed.c:278: RFST = ISRXON;
      00046D 75 E1 E3         [24] 1030 	mov	_RFST,#0xe3
                                   1031 ;	sniffer_fixed.c:279: }
      000470 22               [24] 1032 	ret
                                   1033 ;------------------------------------------------------------
                                   1034 ;Allocation info for local variables in function 'radio_sniffer_init'
                                   1035 ;------------------------------------------------------------
                                   1036 ;	sniffer_fixed.c:281: void radio_sniffer_init(void) {
                                   1037 ;	-----------------------------------------
                                   1038 ;	 function radio_sniffer_init
                                   1039 ;	-----------------------------------------
      000471                       1040 _radio_sniffer_init:
                                   1041 ;	sniffer_fixed.c:282: FRMCTRL0 = 0x40;   /* только AUTOCRC: в FIFO после кадра RSSI + crc_ok|LQI */
      000471 90 61 89         [24] 1042 	mov	dptr,#0x6189
      000474 74 40            [12] 1043 	mov	a,#0x40
      000476 F0               [24] 1044 	movx	@dptr,a
                                   1045 ;	sniffer_fixed.c:283: AGCCTRL1 = 0x15;
      000477 90 61 B2         [24] 1046 	mov	dptr,#0x61b2
      00047A 74 15            [12] 1047 	mov	a,#0x15
      00047C F0               [24] 1048 	movx	@dptr,a
                                   1049 ;	sniffer_fixed.c:284: FSCAL1 = 0x00;
      00047D 90 61 AE         [24] 1050 	mov	dptr,#0x61ae
      000480 E4               [12] 1051 	clr	a
      000481 F0               [24] 1052 	movx	@dptr,a
                                   1053 ;	sniffer_fixed.c:288: FRMFILT0 = 0x00;
      000482 90 61 80         [24] 1054 	mov	dptr,#0x6180
      000485 F0               [24] 1055 	movx	@dptr,a
                                   1056 ;	sniffer_fixed.c:289: FRMFILT1 = 0x00;
      000486 A3               [24] 1057 	inc	dptr
      000487 F0               [24] 1058 	movx	@dptr,a
                                   1059 ;	sniffer_fixed.c:290: RFST = ISFLUSHRX;
      000488 75 E1 ED         [24] 1060 	mov	_RFST,#0xed
                                   1061 ;	sniffer_fixed.c:291: radio_set_channel(g_channel);
      00048B 90 02 00         [24] 1062 	mov	dptr,#_g_channel
      00048E E0               [24] 1063 	movx	a,@dptr
      00048F F5 82            [12] 1064 	mov	dpl,a
                                   1065 ;	sniffer_fixed.c:292: }
      000491 02 04 42         [24] 1066 	ljmp	_radio_set_channel
                                   1067 ;------------------------------------------------------------
                                   1068 ;Allocation info for local variables in function 'pan_pass_filter'
                                   1069 ;------------------------------------------------------------
                                   1070 ;len           Allocated with name '_pan_pass_filter_PARM_2'
                                   1071 ;b             Allocated with name '_pan_pass_filter_b_10000_35'
                                   1072 ;fcf           Allocated with name '_pan_pass_filter_fcf_10001_37'
                                   1073 ;dst_mode      Allocated with name '_pan_pass_filter_dst_mode_10001_37'
                                   1074 ;src_mode      Allocated with name '_pan_pass_filter_src_mode_10001_37'
                                   1075 ;pan_comp      Allocated with name '_pan_pass_filter_pan_comp_10001_37'
                                   1076 ;o             Allocated with name '_pan_pass_filter_o_10002_38'
                                   1077 ;dst_pan       Allocated with name '_pan_pass_filter_dst_pan_20002_39'
                                   1078 ;src_pan       Allocated with name '_pan_pass_filter_src_pan_20002_40'
                                   1079 ;sloc0         Allocated with name '_pan_pass_filter_sloc0_1_0'
                                   1080 ;sloc1         Allocated with name '_pan_pass_filter_sloc1_1_0'
                                   1081 ;sloc2         Allocated with name '_pan_pass_filter_sloc2_1_0'
                                   1082 ;------------------------------------------------------------
                                   1083 ;	sniffer_fixed.c:296: static uint8_t pan_pass_filter(const uint8_t *b, uint8_t len) {
                                   1084 ;	-----------------------------------------
                                   1085 ;	 function pan_pass_filter
                                   1086 ;	-----------------------------------------
      000494                       1087 _pan_pass_filter:
      000494 AF F0            [24] 1088 	mov	r7,b
      000496 AE 83            [24] 1089 	mov	r6,dph
      000498 E5 82            [12] 1090 	mov	a,dpl
      00049A 90 02 25         [24] 1091 	mov	dptr,#_pan_pass_filter_b_10000_35
      00049D F0               [24] 1092 	movx	@dptr,a
      00049E EE               [12] 1093 	mov	a,r6
      00049F A3               [24] 1094 	inc	dptr
      0004A0 F0               [24] 1095 	movx	@dptr,a
      0004A1 EF               [12] 1096 	mov	a,r7
      0004A2 A3               [24] 1097 	inc	dptr
      0004A3 F0               [24] 1098 	movx	@dptr,a
                                   1099 ;	sniffer_fixed.c:297: if (g_pan_filter == PAN_BROADCAST) return 1; /* promiscuous */
      0004A4 90 02 01         [24] 1100 	mov	dptr,#_g_pan_filter
      0004A7 E0               [24] 1101 	movx	a,@dptr
      0004A8 FE               [12] 1102 	mov	r6,a
      0004A9 A3               [24] 1103 	inc	dptr
      0004AA E0               [24] 1104 	movx	a,@dptr
      0004AB FF               [12] 1105 	mov	r7,a
      0004AC 8E 04            [24] 1106 	mov	ar4,r6
      0004AE 8F 05            [24] 1107 	mov	ar5,r7
      0004B0 BC FF 07         [24] 1108 	cjne	r4,#0xff,00102$
      0004B3 BD FF 04         [24] 1109 	cjne	r5,#0xff,00102$
      0004B6 75 82 01         [24] 1110 	mov	dpl, #0x01
      0004B9 22               [24] 1111 	ret
      0004BA                       1112 00102$:
                                   1113 ;	sniffer_fixed.c:298: if (len < 10) return 1;                      /* короткий/ACK - не атрибутируем */
      0004BA 90 02 24         [24] 1114 	mov	dptr,#_pan_pass_filter_PARM_2
      0004BD E0               [24] 1115 	movx	a,@dptr
      0004BE FD               [12] 1116 	mov	r5,a
      0004BF BD 0A 00         [24] 1117 	cjne	r5,#0x0a,00184$
      0004C2                       1118 00184$:
      0004C2 50 04            [24] 1119 	jnc	00104$
      0004C4 75 82 01         [24] 1120 	mov	dpl, #0x01
      0004C7 22               [24] 1121 	ret
      0004C8                       1122 00104$:
                                   1123 ;	sniffer_fixed.c:300: uint16_t fcf = (uint16_t)b[0] | ((uint16_t)b[1] << 8);
      0004C8 90 02 25         [24] 1124 	mov	dptr,#_pan_pass_filter_b_10000_35
      0004CB E0               [24] 1125 	movx	a,@dptr
      0004CC FB               [12] 1126 	mov	r3,a
      0004CD A3               [24] 1127 	inc	dptr
      0004CE E0               [24] 1128 	movx	a,@dptr
      0004CF FC               [12] 1129 	mov	r4,a
      0004D0 A3               [24] 1130 	inc	dptr
      0004D1 E0               [24] 1131 	movx	a,@dptr
      0004D2 FD               [12] 1132 	mov	r5,a
      0004D3 8B 82            [24] 1133 	mov	dpl,r3
      0004D5 8C 83            [24] 1134 	mov	dph,r4
      0004D7 8D F0            [24] 1135 	mov	b,r5
      0004D9 12 09 59         [24] 1136 	lcall	__gptrget
      0004DC F9               [12] 1137 	mov	r1,a
      0004DD 7A 00            [12] 1138 	mov	r2,#0x00
      0004DF 0B               [12] 1139 	inc	r3
      0004E0 BB 00 01         [24] 1140 	cjne	r3,#0x00,00186$
      0004E3 0C               [12] 1141 	inc	r4
      0004E4                       1142 00186$:
      0004E4 8B 82            [24] 1143 	mov	dpl,r3
      0004E6 8C 83            [24] 1144 	mov	dph,r4
      0004E8 8D F0            [24] 1145 	mov	b,r5
      0004EA 12 09 59         [24] 1146 	lcall	__gptrget
      0004ED FD               [12] 1147 	mov	r5,a
      0004EE E4               [12] 1148 	clr	a
      0004EF 42 01            [12] 1149 	orl	ar1,a
      0004F1 ED               [12] 1150 	mov	a,r5
      0004F2 42 02            [12] 1151 	orl	ar2,a
                                   1152 ;	sniffer_fixed.c:301: uint8_t dst_mode   = (fcf >> 10) & 0x03;
      0004F4 EA               [12] 1153 	mov	a,r2
      0004F5 03               [12] 1154 	rr	a
      0004F6 03               [12] 1155 	rr	a
      0004F7 54 3F            [12] 1156 	anl	a,#0x3f
      0004F9 FC               [12] 1157 	mov	r4,a
      0004FA 74 03            [12] 1158 	mov	a,#0x03
      0004FC 5C               [12] 1159 	anl	a,r4
      0004FD FD               [12] 1160 	mov	r5,a
                                   1161 ;	sniffer_fixed.c:302: uint8_t src_mode   = (fcf >> 14) & 0x03;
      0004FE EA               [12] 1162 	mov	a,r2
      0004FF 23               [12] 1163 	rl	a
      000500 23               [12] 1164 	rl	a
      000501 54 03            [12] 1165 	anl	a,#0x03
      000503 FB               [12] 1166 	mov	r3,a
      000504 74 03            [12] 1167 	mov	a,#0x03
      000506 5B               [12] 1168 	anl	a,r3
      000507 F5 0B            [12] 1169 	mov	_pan_pass_filter_sloc0_1_0,a
                                   1170 ;	sniffer_fixed.c:303: uint8_t pan_comp   = (fcf >> 6) & 0x01;
      000509 E9               [12] 1171 	mov	a,r1
      00050A 23               [12] 1172 	rl	a
      00050B 23               [12] 1173 	rl	a
      00050C 54 01            [12] 1174 	anl	a,#0x01
      00050E FB               [12] 1175 	mov	r3,a
                                   1176 ;	sniffer_fixed.c:305: if (dst_mode == 0 && src_mode == 0) return 0; /* без адресов - чужой ACK и т.п. */
      00050F ED               [12] 1177 	mov	a,r5
      000510 70 07            [24] 1178 	jnz	00106$
      000512 E5 0B            [12] 1179 	mov	a,_pan_pass_filter_sloc0_1_0
      000514 70 03            [24] 1180 	jnz	00106$
      000516 F5 82            [12] 1181 	mov	dpl,a
      000518 22               [24] 1182 	ret
      000519                       1183 00106$:
                                   1184 ;	sniffer_fixed.c:307: uint8_t o = 3;
      000519 90 02 28         [24] 1185 	mov	dptr,#_pan_pass_filter_o_10002_38
      00051C 74 03            [12] 1186 	mov	a,#0x03
      00051E F0               [24] 1187 	movx	@dptr,a
                                   1188 ;	sniffer_fixed.c:308: if (dst_mode) {
      00051F ED               [12] 1189 	mov	a,r5
      000520 60 66            [24] 1190 	jz	00111$
                                   1191 ;	sniffer_fixed.c:309: uint16_t dst_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
      000522 C0 03            [24] 1192 	push	ar3
      000524 90 02 25         [24] 1193 	mov	dptr,#_pan_pass_filter_b_10000_35
      000527 E0               [24] 1194 	movx	a,@dptr
      000528 F5 0C            [12] 1195 	mov	_pan_pass_filter_sloc1_1_0,a
      00052A A3               [24] 1196 	inc	dptr
      00052B E0               [24] 1197 	movx	a,@dptr
      00052C F5 0D            [12] 1198 	mov	(_pan_pass_filter_sloc1_1_0 + 1),a
      00052E A3               [24] 1199 	inc	dptr
      00052F E0               [24] 1200 	movx	a,@dptr
      000530 F5 0E            [12] 1201 	mov	(_pan_pass_filter_sloc1_1_0 + 2),a
      000532 74 03            [12] 1202 	mov	a,#0x03
      000534 25 0C            [12] 1203 	add	a, _pan_pass_filter_sloc1_1_0
      000536 FA               [12] 1204 	mov	r2,a
      000537 E4               [12] 1205 	clr	a
      000538 35 0D            [12] 1206 	addc	a, (_pan_pass_filter_sloc1_1_0 + 1)
      00053A FB               [12] 1207 	mov	r3,a
      00053B AC 0E            [24] 1208 	mov	r4,(_pan_pass_filter_sloc1_1_0 + 2)
      00053D 8A 82            [24] 1209 	mov	dpl,r2
      00053F 8B 83            [24] 1210 	mov	dph,r3
      000541 8C F0            [24] 1211 	mov	b,r4
      000543 12 09 59         [24] 1212 	lcall	__gptrget
      000546 FA               [12] 1213 	mov	r2,a
      000547 7C 00            [12] 1214 	mov	r4,#0x00
      000549 74 04            [12] 1215 	mov	a,#0x04
      00054B 25 0C            [12] 1216 	add	a, _pan_pass_filter_sloc1_1_0
      00054D F8               [12] 1217 	mov	r0,a
      00054E E4               [12] 1218 	clr	a
      00054F 35 0D            [12] 1219 	addc	a, (_pan_pass_filter_sloc1_1_0 + 1)
      000551 F9               [12] 1220 	mov	r1,a
      000552 AB 0E            [24] 1221 	mov	r3,(_pan_pass_filter_sloc1_1_0 + 2)
      000554 88 82            [24] 1222 	mov	dpl,r0
      000556 89 83            [24] 1223 	mov	dph,r1
      000558 8B F0            [24] 1224 	mov	b,r3
      00055A 12 09 59         [24] 1225 	lcall	__gptrget
      00055D FB               [12] 1226 	mov	r3,a
      00055E E4               [12] 1227 	clr	a
      00055F 42 02            [12] 1228 	orl	ar2,a
      000561 EB               [12] 1229 	mov	a,r3
      000562 42 04            [12] 1230 	orl	ar4,a
                                   1231 ;	sniffer_fixed.c:310: if (dst_pan == g_pan_filter) return 1;
      000564 EA               [12] 1232 	mov	a,r2
      000565 B5 06 06         [24] 1233 	cjne	a,ar6,00190$
      000568 EC               [12] 1234 	mov	a,r4
      000569 B5 07 02         [24] 1235 	cjne	a,ar7,00190$
      00056C 80 04            [24] 1236 	sjmp	00191$
      00056E                       1237 00190$:
      00056E D0 03            [24] 1238 	pop	ar3
      000570 80 06            [24] 1239 	sjmp	00109$
      000572                       1240 00191$:
      000572 D0 03            [24] 1241 	pop	ar3
      000574 75 82 01         [24] 1242 	mov	dpl, #0x01
      000577 22               [24] 1243 	ret
      000578                       1244 00109$:
                                   1245 ;	sniffer_fixed.c:312: o += (dst_mode == 2) ? 2 : 8;
      000578 BD 02 04         [24] 1246 	cjne	r5,#0x02,00120$
      00057B 7C 02            [12] 1247 	mov	r4,#0x02
      00057D 80 02            [24] 1248 	sjmp	00121$
      00057F                       1249 00120$:
      00057F 7C 08            [12] 1250 	mov	r4,#0x08
      000581                       1251 00121$:
      000581 90 02 28         [24] 1252 	mov	dptr,#_pan_pass_filter_o_10002_38
      000584 74 05            [12] 1253 	mov	a,#0x05
      000586 2C               [12] 1254 	add	a, r4
      000587 F0               [24] 1255 	movx	@dptr,a
      000588                       1256 00111$:
                                   1257 ;	sniffer_fixed.c:314: if (src_mode && !(dst_mode && pan_comp)) {
      000588 E5 0B            [12] 1258 	mov	a,_pan_pass_filter_sloc0_1_0
      00058A 60 57            [24] 1259 	jz	00115$
      00058C ED               [12] 1260 	mov	a,r5
      00058D 60 03            [24] 1261 	jz	00114$
      00058F EB               [12] 1262 	mov	a,r3
      000590 70 51            [24] 1263 	jnz	00115$
      000592                       1264 00114$:
                                   1265 ;	sniffer_fixed.c:315: uint16_t src_pan = (uint16_t)b[o] | ((uint16_t)b[o + 1] << 8);
      000592 90 02 25         [24] 1266 	mov	dptr,#_pan_pass_filter_b_10000_35
      000595 E0               [24] 1267 	movx	a,@dptr
      000596 FB               [12] 1268 	mov	r3,a
      000597 A3               [24] 1269 	inc	dptr
      000598 E0               [24] 1270 	movx	a,@dptr
      000599 FC               [12] 1271 	mov	r4,a
      00059A A3               [24] 1272 	inc	dptr
      00059B E0               [24] 1273 	movx	a,@dptr
      00059C FD               [12] 1274 	mov	r5,a
      00059D 90 02 28         [24] 1275 	mov	dptr,#_pan_pass_filter_o_10002_38
      0005A0 E0               [24] 1276 	movx	a,@dptr
      0005A1 F5 0C            [12] 1277 	mov	_pan_pass_filter_sloc1_1_0,a
      0005A3 2B               [12] 1278 	add	a, r3
      0005A4 F8               [12] 1279 	mov	r0,a
      0005A5 E4               [12] 1280 	clr	a
      0005A6 3C               [12] 1281 	addc	a, r4
      0005A7 F9               [12] 1282 	mov	r1,a
      0005A8 8D 02            [24] 1283 	mov	ar2,r5
      0005AA 88 82            [24] 1284 	mov	dpl,r0
      0005AC 89 83            [24] 1285 	mov	dph,r1
      0005AE 8A F0            [24] 1286 	mov	b,r2
      0005B0 12 09 59         [24] 1287 	lcall	__gptrget
      0005B3 F5 0F            [12] 1288 	mov	_pan_pass_filter_sloc2_1_0, a
      0005B5 75 10 00         [24] 1289 	mov	(_pan_pass_filter_sloc2_1_0 + 1),#0x00
      0005B8 A9 0C            [24] 1290 	mov	r1,_pan_pass_filter_sloc1_1_0
      0005BA 7A 00            [12] 1291 	mov	r2,#0x00
      0005BC 09               [12] 1292 	inc	r1
      0005BD B9 00 01         [24] 1293 	cjne	r1,#0x00,00197$
      0005C0 0A               [12] 1294 	inc	r2
      0005C1                       1295 00197$:
      0005C1 E9               [12] 1296 	mov	a,r1
      0005C2 2B               [12] 1297 	add	a, r3
      0005C3 FB               [12] 1298 	mov	r3,a
      0005C4 EA               [12] 1299 	mov	a,r2
      0005C5 3C               [12] 1300 	addc	a, r4
      0005C6 FC               [12] 1301 	mov	r4,a
      0005C7 8B 82            [24] 1302 	mov	dpl,r3
      0005C9 8C 83            [24] 1303 	mov	dph,r4
      0005CB 8D F0            [24] 1304 	mov	b,r5
      0005CD 12 09 59         [24] 1305 	lcall	__gptrget
      0005D0 FD               [12] 1306 	mov	r5,a
      0005D1 7B 00            [12] 1307 	mov	r3,#0x00
      0005D3 E5 0F            [12] 1308 	mov	a,_pan_pass_filter_sloc2_1_0
      0005D5 42 03            [12] 1309 	orl	ar3,a
                                   1310 ;	sniffer_fixed.c:316: if (src_pan == g_pan_filter) return 1;
      0005D7 EB               [12] 1311 	mov	a,r3
      0005D8 B5 06 08         [24] 1312 	cjne	a,ar6,00115$
      0005DB ED               [12] 1313 	mov	a,r5
      0005DC B5 07 04         [24] 1314 	cjne	a,ar7,00115$
      0005DF 75 82 01         [24] 1315 	mov	dpl, #0x01
      0005E2 22               [24] 1316 	ret
      0005E3                       1317 00115$:
                                   1318 ;	sniffer_fixed.c:318: return 0;
      0005E3 75 82 00         [24] 1319 	mov	dpl, #0x00
                                   1320 ;	sniffer_fixed.c:319: }
      0005E6 22               [24] 1321 	ret
                                   1322 ;------------------------------------------------------------
                                   1323 ;Allocation info for local variables in function 'rferr_check'
                                   1324 ;------------------------------------------------------------
                                   1325 ;	sniffer_fixed.c:327: void rferr_check(void) {
                                   1326 ;	-----------------------------------------
                                   1327 ;	 function rferr_check
                                   1328 ;	-----------------------------------------
      0005E7                       1329 _rferr_check:
                                   1330 ;	sniffer_fixed.c:328: if (RFERRF & 0x0C) {             /* RXOVERF | RXUNDERF */
      0005E7 E5 BF            [12] 1331 	mov	a,_RFERRF
      0005E9 54 0C            [12] 1332 	anl	a,#0x0c
      0005EB 60 06            [24] 1333 	jz	00103$
                                   1334 ;	sniffer_fixed.c:329: RFST = ISFLUSHRX;
      0005ED 75 E1 ED         [24] 1335 	mov	_RFST,#0xed
                                   1336 ;	sniffer_fixed.c:330: RFST = ISRXON;
      0005F0 75 E1 E3         [24] 1337 	mov	_RFST,#0xe3
      0005F3                       1338 00103$:
                                   1339 ;	sniffer_fixed.c:332: }
      0005F3 22               [24] 1340 	ret
                                   1341 ;------------------------------------------------------------
                                   1342 ;Allocation info for local variables in function 'handle_packet'
                                   1343 ;------------------------------------------------------------
                                   1344 ;sloc0         Allocated with name '_handle_packet_sloc0_1_0'
                                   1345 ;sloc1         Allocated with name '_handle_packet_sloc1_1_0'
                                   1346 ;sloc2         Allocated with name '_handle_packet_sloc2_1_0'
                                   1347 ;pkt_len       Allocated with name '_handle_packet_pkt_len_10000_45'
                                   1348 ;i             Allocated with name '_handle_packet_i_10000_45'
                                   1349 ;mpdu_len      Allocated with name '_handle_packet_mpdu_len_10000_45'
                                   1350 ;pkt_buf       Allocated with name '_handle_packet_pkt_buf_10000_45'
                                   1351 ;rssi          Allocated with name '_handle_packet_rssi_10000_45'
                                   1352 ;crc_lqi       Allocated with name '_handle_packet_crc_lqi_10000_45'
                                   1353 ;fcf           Allocated with name '_handle_packet_fcf_10001_52'
                                   1354 ;seq           Allocated with name '_handle_packet_seq_10001_52'
                                   1355 ;dst_mode      Allocated with name '_handle_packet_dst_mode_10001_52'
                                   1356 ;src_mode      Allocated with name '_handle_packet_src_mode_10001_52'
                                   1357 ;pan_comp      Allocated with name '_handle_packet_pan_comp_10001_52'
                                   1358 ;dst_offset    Allocated with name '_handle_packet_dst_offset_10002_53'
                                   1359 ;------------------------------------------------------------
                                   1360 ;	sniffer_fixed.c:335: void handle_packet(void) {
                                   1361 ;	-----------------------------------------
                                   1362 ;	 function handle_packet
                                   1363 ;	-----------------------------------------
      0005F4                       1364 _handle_packet:
                                   1365 ;	sniffer_fixed.c:347: pkt_len = RFD & 0x7F;         /* бит 7 длины - don't care */
      0005F4 E5 D9            [12] 1366 	mov	a,_RFD
      0005F6 54 7F            [12] 1367 	anl	a,#0x7f
      0005F8 FF               [12] 1368 	mov	r7,a
                                   1369 ;	sniffer_fixed.c:348: if (pkt_len < 5) {
      0005F9 BF 05 00         [24] 1370 	cjne	r7,#0x05,00273$
      0005FC                       1371 00273$:
      0005FC 50 0B            [24] 1372 	jnc	00105$
                                   1373 ;	sniffer_fixed.c:350: while (RXFIFOCNT > 0) (void)RFD;
      0005FE                       1374 00101$:
      0005FE 90 61 9B         [24] 1375 	mov	dptr,#0x619b
      000601 E0               [24] 1376 	movx	a,@dptr
      000602 60 04            [24] 1377 	jz	00103$
      000604 E5 D9            [12] 1378 	mov	a,_RFD
      000606 80 F6            [24] 1379 	sjmp	00101$
      000608                       1380 00103$:
                                   1381 ;	sniffer_fixed.c:351: return;
      000608 22               [24] 1382 	ret
      000609                       1383 00105$:
                                   1384 ;	sniffer_fixed.c:353: mpdu_len = (uint8_t)(pkt_len - 2);
      000609 8F 06            [24] 1385 	mov	ar6,r7
      00060B 1E               [12] 1386 	dec	r6
      00060C 1E               [12] 1387 	dec	r6
                                   1388 ;	sniffer_fixed.c:356: if ((uint8_t)(RXFIFOCNT + 1) < pkt_len) {
      00060D 90 61 9B         [24] 1389 	mov	dptr,#0x619b
      000610 E0               [24] 1390 	movx	a,@dptr
      000611 FD               [12] 1391 	mov	r5,a
      000612 0D               [12] 1392 	inc	r5
      000613 C3               [12] 1393 	clr	c
      000614 ED               [12] 1394 	mov	a,r5
      000615 9F               [12] 1395 	subb	a,r7
      000616 50 0B            [24] 1396 	jnc	00155$
                                   1397 ;	sniffer_fixed.c:358: while (RXFIFOCNT > 0) (void)RFD;
      000618                       1398 00106$:
      000618 90 61 9B         [24] 1399 	mov	dptr,#0x619b
      00061B E0               [24] 1400 	movx	a,@dptr
      00061C 60 04            [24] 1401 	jz	00108$
      00061E E5 D9            [12] 1402 	mov	a,_RFD
      000620 80 F6            [24] 1403 	sjmp	00106$
      000622                       1404 00108$:
                                   1405 ;	sniffer_fixed.c:359: return;
      000622 22               [24] 1406 	ret
                                   1407 ;	sniffer_fixed.c:362: for (i = 0; i < pkt_len; i++) pkt_buf[i] = RFD;
      000623                       1408 00155$:
      000623 7D 00            [12] 1409 	mov	r5,#0x00
      000625                       1410 00138$:
      000625 C3               [12] 1411 	clr	c
      000626 ED               [12] 1412 	mov	a,r5
      000627 9F               [12] 1413 	subb	a,r7
      000628 50 10            [24] 1414 	jnc	00111$
      00062A ED               [12] 1415 	mov	a,r5
      00062B 24 29            [12] 1416 	add	a, #_handle_packet_pkt_buf_10000_45
      00062D F5 82            [12] 1417 	mov	dpl,a
      00062F E4               [12] 1418 	clr	a
      000630 34 02            [12] 1419 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      000632 F5 83            [12] 1420 	mov	dph,a
      000634 E5 D9            [12] 1421 	mov	a,_RFD
      000636 F0               [24] 1422 	movx	@dptr,a
      000637 0D               [12] 1423 	inc	r5
      000638 80 EB            [24] 1424 	sjmp	00138$
      00063A                       1425 00111$:
                                   1426 ;	sniffer_fixed.c:363: rssi    = pkt_buf[mpdu_len];      /* статус-байт 1 */
      00063A EE               [12] 1427 	mov	a,r6
      00063B 24 29            [12] 1428 	add	a, #_handle_packet_pkt_buf_10000_45
      00063D F5 82            [12] 1429 	mov	dpl,a
      00063F E4               [12] 1430 	clr	a
      000640 34 02            [12] 1431 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      000642 F5 83            [12] 1432 	mov	dph,a
      000644 E0               [24] 1433 	movx	a,@dptr
      000645 FD               [12] 1434 	mov	r5,a
                                   1435 ;	sniffer_fixed.c:364: crc_lqi = pkt_buf[mpdu_len + 1];  /* статус-байт 2: bit7 = CRC_OK, 6:0 = LQI */
      000646 8E 04            [24] 1436 	mov	ar4,r6
      000648 EC               [12] 1437 	mov	a,r4
      000649 04               [12] 1438 	inc	a
      00064A 24 29            [12] 1439 	add	a, #_handle_packet_pkt_buf_10000_45
      00064C F5 82            [12] 1440 	mov	dpl,a
      00064E E4               [12] 1441 	clr	a
      00064F 34 02            [12] 1442 	addc	a,#(_handle_packet_pkt_buf_10000_45 >> 8)
      000651 F5 83            [12] 1443 	mov	dph,a
      000653 E0               [24] 1444 	movx	a,@dptr
      000654 FB               [12] 1445 	mov	r3,a
                                   1446 ;	sniffer_fixed.c:366: if (!pan_pass_filter(pkt_buf, mpdu_len)) {
      000655 90 02 24         [24] 1447 	mov	dptr,#_pan_pass_filter_PARM_2
      000658 EE               [12] 1448 	mov	a,r6
      000659 F0               [24] 1449 	movx	@dptr,a
      00065A 90 02 29         [24] 1450 	mov	dptr,#_handle_packet_pkt_buf_10000_45
      00065D 75 F0 00         [24] 1451 	mov	b, #0x00
      000660 C0 07            [24] 1452 	push	ar7
      000662 C0 06            [24] 1453 	push	ar6
      000664 C0 05            [24] 1454 	push	ar5
      000666 C0 04            [24] 1455 	push	ar4
      000668 C0 03            [24] 1456 	push	ar3
      00066A 12 04 94         [24] 1457 	lcall	_pan_pass_filter
      00066D E5 82            [12] 1458 	mov	a, dpl
      00066F D0 03            [24] 1459 	pop	ar3
      000671 D0 04            [24] 1460 	pop	ar4
      000673 D0 05            [24] 1461 	pop	ar5
      000675 D0 06            [24] 1462 	pop	ar6
      000677 D0 07            [24] 1463 	pop	ar7
      000679 70 01            [24] 1464 	jnz	00113$
                                   1465 ;	sniffer_fixed.c:368: return;
      00067B 22               [24] 1466 	ret
      00067C                       1467 00113$:
                                   1468 ;	sniffer_fixed.c:375: if (g_raw_mode) {
      00067C 90 02 03         [24] 1469 	mov	dptr,#_g_raw_mode
      00067F E0               [24] 1470 	movx	a,@dptr
      000680 60 34            [24] 1471 	jz	00116$
                                   1472 ;	sniffer_fixed.c:376: uart_send_hex(pkt_len);
      000682 8F 82            [24] 1473 	mov	dpl, r7
      000684 C0 07            [24] 1474 	push	ar7
      000686 12 00 FA         [24] 1475 	lcall	_uart_send_hex
      000689 D0 07            [24] 1476 	pop	ar7
                                   1477 ;	sniffer_fixed.c:377: for (i = 0; i < pkt_len; i++) uart_send_hex(pkt_buf[i]);
      00068B 7A 00            [12] 1478 	mov	r2,#0x00
      00068D                       1479 00141$:
      00068D C3               [12] 1480 	clr	c
      00068E EA               [12] 1481 	mov	a,r2
      00068F 9F               [12] 1482 	subb	a,r7
      000690 50 1B            [24] 1483 	jnc	00114$
      000692 EA               [12] 1484 	mov	a,r2
      000693 24 29            [12] 1485 	add	a, #_handle_packet_pkt_buf_10000_45
      000695 F5 82            [12] 1486 	mov	dpl,a
      000697 E4               [12] 1487 	clr	a
      000698 34 02            [12] 1488 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      00069A F5 83            [12] 1489 	mov	dph,a
      00069C E0               [24] 1490 	movx	a,@dptr
      00069D F5 82            [12] 1491 	mov	dpl,a
      00069F C0 07            [24] 1492 	push	ar7
      0006A1 C0 02            [24] 1493 	push	ar2
      0006A3 12 00 FA         [24] 1494 	lcall	_uart_send_hex
      0006A6 D0 02            [24] 1495 	pop	ar2
      0006A8 D0 07            [24] 1496 	pop	ar7
      0006AA 0A               [12] 1497 	inc	r2
      0006AB 80 E0            [24] 1498 	sjmp	00141$
      0006AD                       1499 00114$:
                                   1500 ;	sniffer_fixed.c:378: uart_puts("\r\n");
      0006AD 90 09 BF         [24] 1501 	mov	dptr,#___str_9
      0006B0 75 F0 80         [24] 1502 	mov	b, #0x80
                                   1503 ;	sniffer_fixed.c:379: return;
      0006B3 02 01 A9         [24] 1504 	ljmp	_uart_puts
      0006B6                       1505 00116$:
                                   1506 ;	sniffer_fixed.c:382: uint16_t fcf = (uint16_t)pkt_buf[0] | ((uint16_t)pkt_buf[1] << 8);
      0006B6 C0 03            [24] 1507 	push	ar3
      0006B8 90 02 29         [24] 1508 	mov	dptr,#_handle_packet_pkt_buf_10000_45
      0006BB E0               [24] 1509 	movx	a,@dptr
      0006BC FF               [12] 1510 	mov	r7,a
      0006BD 7A 00            [12] 1511 	mov	r2,#0x00
      0006BF 90 02 2A         [24] 1512 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0001)
      0006C2 E0               [24] 1513 	movx	a,@dptr
      0006C3 F9               [12] 1514 	mov	r1,a
      0006C4 E4               [12] 1515 	clr	a
      0006C5 42 07            [12] 1516 	orl	ar7,a
      0006C7 E9               [12] 1517 	mov	a,r1
      0006C8 42 02            [12] 1518 	orl	ar2,a
                                   1519 ;	sniffer_fixed.c:383: uint8_t seq = pkt_buf[2];
      0006CA 90 02 2B         [24] 1520 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0002)
      0006CD E0               [24] 1521 	movx	a,@dptr
      0006CE F9               [12] 1522 	mov	r1,a
                                   1523 ;	sniffer_fixed.c:384: uint8_t dst_mode = (fcf >> 10) & 0x03;
      0006CF EA               [12] 1524 	mov	a,r2
      0006D0 03               [12] 1525 	rr	a
      0006D1 03               [12] 1526 	rr	a
      0006D2 54 3F            [12] 1527 	anl	a,#0x3f
      0006D4 F8               [12] 1528 	mov	r0,a
      0006D5 7B 00            [12] 1529 	mov	r3,#0x00
      0006D7 74 03            [12] 1530 	mov	a,#0x03
      0006D9 58               [12] 1531 	anl	a,r0
      0006DA F5 08            [12] 1532 	mov	_handle_packet_sloc0_1_0,a
                                   1533 ;	sniffer_fixed.c:385: uint8_t src_mode = (fcf >> 14) & 0x03;
      0006DC EA               [12] 1534 	mov	a,r2
      0006DD 23               [12] 1535 	rl	a
      0006DE 23               [12] 1536 	rl	a
      0006DF 54 03            [12] 1537 	anl	a,#0x03
      0006E1 F8               [12] 1538 	mov	r0,a
      0006E2 74 03            [12] 1539 	mov	a,#0x03
      0006E4 58               [12] 1540 	anl	a,r0
      0006E5 F5 09            [12] 1541 	mov	_handle_packet_sloc1_1_0,a
                                   1542 ;	sniffer_fixed.c:386: uint8_t pan_comp = (fcf >> 6) & 0x01;
      0006E7 EF               [12] 1543 	mov	a,r7
      0006E8 23               [12] 1544 	rl	a
      0006E9 23               [12] 1545 	rl	a
      0006EA 54 01            [12] 1546 	anl	a,#0x01
      0006EC F5 0A            [12] 1547 	mov	_handle_packet_sloc2_1_0,a
                                   1548 ;	sniffer_fixed.c:388: uart_send_hex(mpdu_len);      /* длина = MPDU без статуса */
      0006EE 8E 82            [24] 1549 	mov	dpl, r6
      0006F0 C0 06            [24] 1550 	push	ar6
      0006F2 C0 05            [24] 1551 	push	ar5
      0006F4 C0 04            [24] 1552 	push	ar4
      0006F6 C0 03            [24] 1553 	push	ar3
      0006F8 C0 01            [24] 1554 	push	ar1
      0006FA 12 00 FA         [24] 1555 	lcall	_uart_send_hex
                                   1556 ;	sniffer_fixed.c:389: uart_send_byte('|');
      0006FD 75 82 7C         [24] 1557 	mov	dpl, #0x7c
      000700 12 00 E8         [24] 1558 	lcall	_uart_send_byte
      000703 D0 01            [24] 1559 	pop	ar1
                                   1560 ;	sniffer_fixed.c:390: uart_send_hex(seq);
      000705 89 82            [24] 1561 	mov	dpl, r1
      000707 12 00 FA         [24] 1562 	lcall	_uart_send_hex
                                   1563 ;	sniffer_fixed.c:391: uart_send_byte('|');
      00070A 75 82 7C         [24] 1564 	mov	dpl, #0x7c
      00070D 12 00 E8         [24] 1565 	lcall	_uart_send_byte
      000710 D0 03            [24] 1566 	pop	ar3
      000712 D0 04            [24] 1567 	pop	ar4
      000714 D0 05            [24] 1568 	pop	ar5
      000716 D0 06            [24] 1569 	pop	ar6
                                   1570 ;	sniffer_fixed.c:394: uint8_t dst_offset = 4;
      000718 90 02 A9         [24] 1571 	mov	dptr,#_handle_packet_dst_offset_10002_53
      00071B 74 04            [12] 1572 	mov	a,#0x04
      00071D F0               [24] 1573 	movx	@dptr,a
                                   1574 ;	sniffer_fixed.c:395: if (dst_mode) {
      00071E D0 03            [24] 1575 	pop	ar3
      000720 E5 08            [12] 1576 	mov	a,_handle_packet_sloc0_1_0
      000722 60 64            [24] 1577 	jz	00123$
                                   1578 ;	sniffer_fixed.c:396: dst_offset += 2;
      000724 90 02 A9         [24] 1579 	mov	dptr,#_handle_packet_dst_offset_10002_53
      000727 74 06            [12] 1580 	mov	a,#0x06
      000729 F0               [24] 1581 	movx	@dptr,a
                                   1582 ;	sniffer_fixed.c:397: if (dst_mode == 2) {
      00072A 74 02            [12] 1583 	mov	a,#0x02
      00072C B5 08 2A         [24] 1584 	cjne	a,_handle_packet_sloc0_1_0,00120$
                                   1585 ;	sniffer_fixed.c:398: uart_send_hex(pkt_buf[dst_offset]);
      00072F 90 02 2F         [24] 1586 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0006)
      000732 E0               [24] 1587 	movx	a,@dptr
      000733 F5 82            [12] 1588 	mov	dpl,a
      000735 C0 06            [24] 1589 	push	ar6
      000737 C0 05            [24] 1590 	push	ar5
      000739 C0 04            [24] 1591 	push	ar4
      00073B C0 03            [24] 1592 	push	ar3
      00073D 12 00 FA         [24] 1593 	lcall	_uart_send_hex
                                   1594 ;	sniffer_fixed.c:399: uart_send_hex(pkt_buf[dst_offset + 1]);
      000740 90 02 30         [24] 1595 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0007)
      000743 E0               [24] 1596 	movx	a,@dptr
      000744 F5 82            [12] 1597 	mov	dpl,a
      000746 12 00 FA         [24] 1598 	lcall	_uart_send_hex
      000749 D0 03            [24] 1599 	pop	ar3
      00074B D0 04            [24] 1600 	pop	ar4
      00074D D0 05            [24] 1601 	pop	ar5
      00074F D0 06            [24] 1602 	pop	ar6
                                   1603 ;	sniffer_fixed.c:400: dst_offset += 2;
      000751 90 02 A9         [24] 1604 	mov	dptr,#_handle_packet_dst_offset_10002_53
      000754 74 08            [12] 1605 	mov	a,#0x08
      000756 F0               [24] 1606 	movx	@dptr,a
      000757 80 48            [24] 1607 	sjmp	00124$
      000759                       1608 00120$:
                                   1609 ;	sniffer_fixed.c:401: } else if (dst_mode == 3) {
      000759 74 03            [12] 1610 	mov	a,#0x03
      00075B B5 08 43         [24] 1611 	cjne	a,_handle_packet_sloc0_1_0,00124$
                                   1612 ;	sniffer_fixed.c:402: uart_send_hex(pkt_buf[dst_offset]);
      00075E 90 02 2F         [24] 1613 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0006)
      000761 E0               [24] 1614 	movx	a,@dptr
      000762 F5 82            [12] 1615 	mov	dpl,a
      000764 C0 06            [24] 1616 	push	ar6
      000766 C0 05            [24] 1617 	push	ar5
      000768 C0 04            [24] 1618 	push	ar4
      00076A C0 03            [24] 1619 	push	ar3
      00076C 12 00 FA         [24] 1620 	lcall	_uart_send_hex
                                   1621 ;	sniffer_fixed.c:403: uart_send_hex(pkt_buf[dst_offset + 1]);
      00076F 90 02 30         [24] 1622 	mov	dptr,#(_handle_packet_pkt_buf_10000_45 + 0x0007)
      000772 E0               [24] 1623 	movx	a,@dptr
      000773 F5 82            [12] 1624 	mov	dpl,a
      000775 12 00 FA         [24] 1625 	lcall	_uart_send_hex
      000778 D0 03            [24] 1626 	pop	ar3
      00077A D0 04            [24] 1627 	pop	ar4
      00077C D0 05            [24] 1628 	pop	ar5
      00077E D0 06            [24] 1629 	pop	ar6
                                   1630 ;	sniffer_fixed.c:404: dst_offset += 8;
      000780 90 02 A9         [24] 1631 	mov	dptr,#_handle_packet_dst_offset_10002_53
      000783 74 0E            [12] 1632 	mov	a,#0x0e
      000785 F0               [24] 1633 	movx	@dptr,a
      000786 80 19            [24] 1634 	sjmp	00124$
      000788                       1635 00123$:
                                   1636 ;	sniffer_fixed.c:407: uart_puts("no_dst");
      000788 90 09 DC         [24] 1637 	mov	dptr,#___str_12
      00078B 75 F0 80         [24] 1638 	mov	b, #0x80
      00078E C0 06            [24] 1639 	push	ar6
      000790 C0 05            [24] 1640 	push	ar5
      000792 C0 04            [24] 1641 	push	ar4
      000794 C0 03            [24] 1642 	push	ar3
      000796 12 01 A9         [24] 1643 	lcall	_uart_puts
      000799 D0 03            [24] 1644 	pop	ar3
      00079B D0 04            [24] 1645 	pop	ar4
      00079D D0 05            [24] 1646 	pop	ar5
      00079F D0 06            [24] 1647 	pop	ar6
      0007A1                       1648 00124$:
                                   1649 ;	sniffer_fixed.c:409: uart_send_byte('|');
      0007A1 75 82 7C         [24] 1650 	mov	dpl, #0x7c
      0007A4 C0 06            [24] 1651 	push	ar6
      0007A6 C0 05            [24] 1652 	push	ar5
      0007A8 C0 04            [24] 1653 	push	ar4
      0007AA C0 03            [24] 1654 	push	ar3
      0007AC 12 00 E8         [24] 1655 	lcall	_uart_send_byte
      0007AF D0 03            [24] 1656 	pop	ar3
      0007B1 D0 04            [24] 1657 	pop	ar4
      0007B3 D0 05            [24] 1658 	pop	ar5
      0007B5 D0 06            [24] 1659 	pop	ar6
                                   1660 ;	sniffer_fixed.c:412: if (src_mode) {
      0007B7 E5 09            [12] 1661 	mov	a,_handle_packet_sloc1_1_0
      0007B9 70 03            [24] 1662 	jnz	00287$
      0007BB 02 08 74         [24] 1663 	ljmp	00132$
      0007BE                       1664 00287$:
                                   1665 ;	sniffer_fixed.c:413: if (!(dst_mode && pan_comp)) dst_offset += 2;
      0007BE E5 08            [12] 1666 	mov	a,_handle_packet_sloc0_1_0
      0007C0 60 04            [24] 1667 	jz	00125$
      0007C2 E5 0A            [12] 1668 	mov	a,_handle_packet_sloc2_1_0
      0007C4 70 07            [24] 1669 	jnz	00126$
      0007C6                       1670 00125$:
      0007C6 90 02 A9         [24] 1671 	mov	dptr,#_handle_packet_dst_offset_10002_53
      0007C9 E0               [24] 1672 	movx	a,@dptr
      0007CA 24 02            [12] 1673 	add	a,#0x02
      0007CC F0               [24] 1674 	movx	@dptr,a
      0007CD                       1675 00126$:
                                   1676 ;	sniffer_fixed.c:414: if (src_mode == 2) {
      0007CD 74 02            [12] 1677 	mov	a,#0x02
      0007CF B5 09 51         [24] 1678 	cjne	a,_handle_packet_sloc1_1_0,00129$
                                   1679 ;	sniffer_fixed.c:415: uart_send_hex(pkt_buf[dst_offset]);
      0007D2 90 02 A9         [24] 1680 	mov	dptr,#_handle_packet_dst_offset_10002_53
      0007D5 E0               [24] 1681 	movx	a,@dptr
      0007D6 FF               [12] 1682 	mov	r7,a
      0007D7 24 29            [12] 1683 	add	a, #_handle_packet_pkt_buf_10000_45
      0007D9 F5 82            [12] 1684 	mov	dpl,a
      0007DB E4               [12] 1685 	clr	a
      0007DC 34 02            [12] 1686 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      0007DE F5 83            [12] 1687 	mov	dph,a
      0007E0 E0               [24] 1688 	movx	a,@dptr
      0007E1 F5 82            [12] 1689 	mov	dpl,a
      0007E3 C0 07            [24] 1690 	push	ar7
      0007E5 C0 06            [24] 1691 	push	ar6
      0007E7 C0 05            [24] 1692 	push	ar5
      0007E9 C0 04            [24] 1693 	push	ar4
      0007EB C0 03            [24] 1694 	push	ar3
      0007ED 12 00 FA         [24] 1695 	lcall	_uart_send_hex
      0007F0 D0 03            [24] 1696 	pop	ar3
      0007F2 D0 04            [24] 1697 	pop	ar4
      0007F4 D0 05            [24] 1698 	pop	ar5
      0007F6 D0 06            [24] 1699 	pop	ar6
      0007F8 D0 07            [24] 1700 	pop	ar7
                                   1701 ;	sniffer_fixed.c:416: uart_send_hex(pkt_buf[dst_offset + 1]);
      0007FA 7A 00            [12] 1702 	mov	r2,#0x00
      0007FC 0F               [12] 1703 	inc	r7
      0007FD BF 00 01         [24] 1704 	cjne	r7,#0x00,00292$
      000800 0A               [12] 1705 	inc	r2
      000801                       1706 00292$:
      000801 EF               [12] 1707 	mov	a,r7
      000802 24 29            [12] 1708 	add	a, #_handle_packet_pkt_buf_10000_45
      000804 F5 82            [12] 1709 	mov	dpl,a
      000806 EA               [12] 1710 	mov	a,r2
      000807 34 02            [12] 1711 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      000809 F5 83            [12] 1712 	mov	dph,a
      00080B E0               [24] 1713 	movx	a,@dptr
      00080C F5 82            [12] 1714 	mov	dpl,a
      00080E C0 06            [24] 1715 	push	ar6
      000810 C0 05            [24] 1716 	push	ar5
      000812 C0 04            [24] 1717 	push	ar4
      000814 C0 03            [24] 1718 	push	ar3
      000816 12 00 FA         [24] 1719 	lcall	_uart_send_hex
      000819 D0 03            [24] 1720 	pop	ar3
      00081B D0 04            [24] 1721 	pop	ar4
      00081D D0 05            [24] 1722 	pop	ar5
      00081F D0 06            [24] 1723 	pop	ar6
      000821 80 6A            [24] 1724 	sjmp	00133$
      000823                       1725 00129$:
                                   1726 ;	sniffer_fixed.c:418: uart_send_hex(pkt_buf[dst_offset]);
      000823 90 02 A9         [24] 1727 	mov	dptr,#_handle_packet_dst_offset_10002_53
      000826 E0               [24] 1728 	movx	a,@dptr
      000827 FF               [12] 1729 	mov	r7,a
      000828 24 29            [12] 1730 	add	a, #_handle_packet_pkt_buf_10000_45
      00082A F5 82            [12] 1731 	mov	dpl,a
      00082C E4               [12] 1732 	clr	a
      00082D 34 02            [12] 1733 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      00082F F5 83            [12] 1734 	mov	dph,a
      000831 E0               [24] 1735 	movx	a,@dptr
      000832 F5 82            [12] 1736 	mov	dpl,a
      000834 C0 07            [24] 1737 	push	ar7
      000836 C0 06            [24] 1738 	push	ar6
      000838 C0 05            [24] 1739 	push	ar5
      00083A C0 04            [24] 1740 	push	ar4
      00083C C0 03            [24] 1741 	push	ar3
      00083E 12 00 FA         [24] 1742 	lcall	_uart_send_hex
      000841 D0 03            [24] 1743 	pop	ar3
      000843 D0 04            [24] 1744 	pop	ar4
      000845 D0 05            [24] 1745 	pop	ar5
      000847 D0 06            [24] 1746 	pop	ar6
      000849 D0 07            [24] 1747 	pop	ar7
                                   1748 ;	sniffer_fixed.c:419: uart_send_hex(pkt_buf[dst_offset + 1]);
      00084B 7A 00            [12] 1749 	mov	r2,#0x00
      00084D 0F               [12] 1750 	inc	r7
      00084E BF 00 01         [24] 1751 	cjne	r7,#0x00,00293$
      000851 0A               [12] 1752 	inc	r2
      000852                       1753 00293$:
      000852 EF               [12] 1754 	mov	a,r7
      000853 24 29            [12] 1755 	add	a, #_handle_packet_pkt_buf_10000_45
      000855 F5 82            [12] 1756 	mov	dpl,a
      000857 EA               [12] 1757 	mov	a,r2
      000858 34 02            [12] 1758 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      00085A F5 83            [12] 1759 	mov	dph,a
      00085C E0               [24] 1760 	movx	a,@dptr
      00085D F5 82            [12] 1761 	mov	dpl,a
      00085F C0 06            [24] 1762 	push	ar6
      000861 C0 05            [24] 1763 	push	ar5
      000863 C0 04            [24] 1764 	push	ar4
      000865 C0 03            [24] 1765 	push	ar3
      000867 12 00 FA         [24] 1766 	lcall	_uart_send_hex
      00086A D0 03            [24] 1767 	pop	ar3
      00086C D0 04            [24] 1768 	pop	ar4
      00086E D0 05            [24] 1769 	pop	ar5
      000870 D0 06            [24] 1770 	pop	ar6
      000872 80 19            [24] 1771 	sjmp	00133$
      000874                       1772 00132$:
                                   1773 ;	sniffer_fixed.c:422: uart_puts("no_src");
      000874 90 09 E3         [24] 1774 	mov	dptr,#___str_13
      000877 75 F0 80         [24] 1775 	mov	b, #0x80
      00087A C0 06            [24] 1776 	push	ar6
      00087C C0 05            [24] 1777 	push	ar5
      00087E C0 04            [24] 1778 	push	ar4
      000880 C0 03            [24] 1779 	push	ar3
      000882 12 01 A9         [24] 1780 	lcall	_uart_puts
      000885 D0 03            [24] 1781 	pop	ar3
      000887 D0 04            [24] 1782 	pop	ar4
      000889 D0 05            [24] 1783 	pop	ar5
      00088B D0 06            [24] 1784 	pop	ar6
      00088D                       1785 00133$:
                                   1786 ;	sniffer_fixed.c:424: uart_send_byte('|');
      00088D 75 82 7C         [24] 1787 	mov	dpl, #0x7c
      000890 C0 06            [24] 1788 	push	ar6
      000892 C0 05            [24] 1789 	push	ar5
      000894 C0 04            [24] 1790 	push	ar4
      000896 C0 03            [24] 1791 	push	ar3
      000898 12 00 E8         [24] 1792 	lcall	_uart_send_byte
      00089B D0 03            [24] 1793 	pop	ar3
      00089D D0 04            [24] 1794 	pop	ar4
      00089F D0 05            [24] 1795 	pop	ar5
      0008A1 D0 06            [24] 1796 	pop	ar6
                                   1797 ;	sniffer_fixed.c:426: uart_send_byte(crc_lqi & 0x80 ? '1' : '0');   /* CRC OK */
      0008A3 EB               [12] 1798 	mov	a,r3
      0008A4 30 E7 04         [24] 1799 	jnb	acc.7,00148$
      0008A7 7F 31            [12] 1800 	mov	r7,#0x31
      0008A9 80 02            [24] 1801 	sjmp	00149$
      0008AB                       1802 00148$:
      0008AB 7F 30            [12] 1803 	mov	r7,#0x30
      0008AD                       1804 00149$:
      0008AD 8F 82            [24] 1805 	mov	dpl, r7
      0008AF C0 06            [24] 1806 	push	ar6
      0008B1 C0 05            [24] 1807 	push	ar5
      0008B3 C0 04            [24] 1808 	push	ar4
      0008B5 12 00 E8         [24] 1809 	lcall	_uart_send_byte
                                   1810 ;	sniffer_fixed.c:427: uart_send_byte('|');
      0008B8 75 82 7C         [24] 1811 	mov	dpl, #0x7c
      0008BB 12 00 E8         [24] 1812 	lcall	_uart_send_byte
      0008BE D0 04            [24] 1813 	pop	ar4
      0008C0 D0 05            [24] 1814 	pop	ar5
                                   1815 ;	sniffer_fixed.c:428: uart_send_hex(rssi);
      0008C2 8D 82            [24] 1816 	mov	dpl, r5
      0008C4 C0 04            [24] 1817 	push	ar4
      0008C6 12 00 FA         [24] 1818 	lcall	_uart_send_hex
                                   1819 ;	sniffer_fixed.c:429: uart_send_byte('|');
      0008C9 75 82 7C         [24] 1820 	mov	dpl, #0x7c
      0008CC 12 00 E8         [24] 1821 	lcall	_uart_send_byte
      0008CF D0 04            [24] 1822 	pop	ar4
      0008D1 D0 06            [24] 1823 	pop	ar6
                                   1824 ;	sniffer_fixed.c:431: for (i = 0; i < mpdu_len; i++) {
      0008D3 EC               [12] 1825 	mov	a,r4
      0008D4 14               [12] 1826 	dec	a
      0008D5 FF               [12] 1827 	mov	r7,a
      0008D6 7D 00            [12] 1828 	mov	r5,#0x00
      0008D8                       1829 00144$:
      0008D8 C3               [12] 1830 	clr	c
      0008D9 ED               [12] 1831 	mov	a,r5
      0008DA 9E               [12] 1832 	subb	a,r6
      0008DB 50 38            [24] 1833 	jnc	00136$
                                   1834 ;	sniffer_fixed.c:432: uart_send_hex(pkt_buf[i]);
      0008DD ED               [12] 1835 	mov	a,r5
      0008DE 24 29            [12] 1836 	add	a, #_handle_packet_pkt_buf_10000_45
      0008E0 F5 82            [12] 1837 	mov	dpl,a
      0008E2 E4               [12] 1838 	clr	a
      0008E3 34 02            [12] 1839 	addc	a, #(_handle_packet_pkt_buf_10000_45 >> 8)
      0008E5 F5 83            [12] 1840 	mov	dph,a
      0008E7 E0               [24] 1841 	movx	a,@dptr
      0008E8 F5 82            [12] 1842 	mov	dpl,a
      0008EA C0 07            [24] 1843 	push	ar7
      0008EC C0 06            [24] 1844 	push	ar6
      0008EE C0 05            [24] 1845 	push	ar5
      0008F0 12 00 FA         [24] 1846 	lcall	_uart_send_hex
      0008F3 D0 05            [24] 1847 	pop	ar5
      0008F5 D0 06            [24] 1848 	pop	ar6
      0008F7 D0 07            [24] 1849 	pop	ar7
                                   1850 ;	sniffer_fixed.c:433: if (i < mpdu_len - 1) uart_send_byte(':');
      0008F9 8D 04            [24] 1851 	mov	ar4,r5
      0008FB C3               [12] 1852 	clr	c
      0008FC EC               [12] 1853 	mov	a,r4
      0008FD 9F               [12] 1854 	subb	a,r7
      0008FE 50 12            [24] 1855 	jnc	00145$
      000900 75 82 3A         [24] 1856 	mov	dpl, #0x3a
      000903 C0 07            [24] 1857 	push	ar7
      000905 C0 06            [24] 1858 	push	ar6
      000907 C0 05            [24] 1859 	push	ar5
      000909 12 00 E8         [24] 1860 	lcall	_uart_send_byte
      00090C D0 05            [24] 1861 	pop	ar5
      00090E D0 06            [24] 1862 	pop	ar6
      000910 D0 07            [24] 1863 	pop	ar7
      000912                       1864 00145$:
                                   1865 ;	sniffer_fixed.c:431: for (i = 0; i < mpdu_len; i++) {
      000912 0D               [12] 1866 	inc	r5
      000913 80 C3            [24] 1867 	sjmp	00144$
      000915                       1868 00136$:
                                   1869 ;	sniffer_fixed.c:435: uart_puts("\r\n");
      000915 90 09 BF         [24] 1870 	mov	dptr,#___str_9
      000918 75 F0 80         [24] 1871 	mov	b, #0x80
                                   1872 ;	sniffer_fixed.c:436: }
      00091B 02 01 A9         [24] 1873 	ljmp	_uart_puts
                                   1874 ;------------------------------------------------------------
                                   1875 ;Allocation info for local variables in function 'main'
                                   1876 ;------------------------------------------------------------
                                   1877 ;	sniffer_fixed.c:439: void main(void) {
                                   1878 ;	-----------------------------------------
                                   1879 ;	 function main
                                   1880 ;	-----------------------------------------
      00091E                       1881 _main:
                                   1882 ;	sniffer_fixed.c:442: g_channel = 11;
      00091E 90 02 00         [24] 1883 	mov	dptr,#_g_channel
      000921 74 0B            [12] 1884 	mov	a,#0x0b
      000923 F0               [24] 1885 	movx	@dptr,a
                                   1886 ;	sniffer_fixed.c:443: g_pan_filter = PAN_BROADCAST;   /* promiscuous по умолчанию */
      000924 90 02 01         [24] 1887 	mov	dptr,#_g_pan_filter
      000927 74 FF            [12] 1888 	mov	a,#0xff
      000929 F0               [24] 1889 	movx	@dptr,a
      00092A A3               [24] 1890 	inc	dptr
      00092B F0               [24] 1891 	movx	@dptr,a
                                   1892 ;	sniffer_fixed.c:444: g_raw_mode = 0;                 /* по умолчанию полевой лог */
      00092C 90 02 03         [24] 1893 	mov	dptr,#_g_raw_mode
      00092F E4               [12] 1894 	clr	a
      000930 F0               [24] 1895 	movx	@dptr,a
                                   1896 ;	sniffer_fixed.c:446: clock_init();
      000931 12 00 BB         [24] 1897 	lcall	_clock_init
                                   1898 ;	sniffer_fixed.c:447: uart_init();
      000934 12 00 C7         [24] 1899 	lcall	_uart_init
                                   1900 ;	sniffer_fixed.c:448: radio_sniffer_init();
      000937 12 04 71         [24] 1901 	lcall	_radio_sniffer_init
                                   1902 ;	sniffer_fixed.c:449: uart_puts("SNIFFER v2 READY\r\n");
      00093A 90 09 EA         [24] 1903 	mov	dptr,#___str_14
      00093D 75 F0 80         [24] 1904 	mov	b, #0x80
      000940 12 01 A9         [24] 1905 	lcall	_uart_puts
                                   1906 ;	sniffer_fixed.c:451: while (1) {
      000943                       1907 00104$:
                                   1908 ;	sniffer_fixed.c:452: uart_check_cmd();
      000943 12 01 FF         [24] 1909 	lcall	_uart_check_cmd
                                   1910 ;	sniffer_fixed.c:453: rferr_check();
      000946 12 05 E7         [24] 1911 	lcall	_rferr_check
                                   1912 ;	sniffer_fixed.c:455: if (RFIRQF0 & 0x40) {      /* RXPKTDONE */
      000949 E5 E9            [12] 1913 	mov	a,_RFIRQF0
      00094B 30 E6 F5         [24] 1914 	jnb	acc.6,00104$
                                   1915 ;	sniffer_fixed.c:456: RFIRQF0 &= ~0x40;
      00094E 53 E9 BF         [24] 1916 	anl	_RFIRQF0,#0xbf
                                   1917 ;	sniffer_fixed.c:457: S1CON = 0x00;
      000951 75 9B 00         [24] 1918 	mov	_S1CON,#0x00
                                   1919 ;	sniffer_fixed.c:458: handle_packet();
      000954 12 05 F4         [24] 1920 	lcall	_handle_packet
                                   1921 ;	sniffer_fixed.c:461: }
      000957 80 EA            [24] 1922 	sjmp	00104$
                                   1923 	.area CSEG    (CODE)
                                   1924 	.area CONST   (CODE)
                                   1925 	.area CONST   (CODE)
      000979                       1926 ___str_1:
      000979 52 41 57 20 4F 4E     1927 	.ascii "RAW ON"
      00097F 0D                    1928 	.db 0x0d
      000980 0A                    1929 	.db 0x0a
      000981 00                    1930 	.db 0x00
                                   1931 	.area CSEG    (CODE)
                                   1932 	.area CONST   (CODE)
      000982                       1933 ___str_2:
      000982 46 4C 44 20 4F 4E     1934 	.ascii "FLD ON"
      000988 0D                    1935 	.db 0x0d
      000989 0A                    1936 	.db 0x0a
      00098A 00                    1937 	.db 0x00
                                   1938 	.area CSEG    (CODE)
                                   1939 	.area CONST   (CODE)
      00098B                       1940 ___str_3:
      00098B 43 48 3A              1941 	.ascii "CH:"
      00098E 00                    1942 	.db 0x00
                                   1943 	.area CSEG    (CODE)
                                   1944 	.area CONST   (CODE)
      00098F                       1945 ___str_4:
      00098F 20 50 41 4E 3A        1946 	.ascii " PAN:"
      000994 00                    1947 	.db 0x00
                                   1948 	.area CSEG    (CODE)
                                   1949 	.area CONST   (CODE)
      000995                       1950 ___str_5:
      000995 20 52 41 57           1951 	.ascii " RAW"
      000999 0D                    1952 	.db 0x0d
      00099A 0A                    1953 	.db 0x0a
      00099B 00                    1954 	.db 0x00
                                   1955 	.area CSEG    (CODE)
                                   1956 	.area CONST   (CODE)
      00099C                       1957 ___str_6:
      00099C 20 46 4C 44           1958 	.ascii " FLD"
      0009A0 0D                    1959 	.db 0x0d
      0009A1 0A                    1960 	.db 0x0a
      0009A2 00                    1961 	.db 0x00
                                   1962 	.area CSEG    (CODE)
                                   1963 	.area CONST   (CODE)
      0009A3                       1964 ___str_7:
      0009A3 45 52 52 20 50 41 4E  1965 	.ascii "ERR PAN (1-4 hex)"
             20 28 31 2D 34 20 68
             65 78 29
      0009B4 0D                    1966 	.db 0x0d
      0009B5 0A                    1967 	.db 0x0a
      0009B6 00                    1968 	.db 0x00
                                   1969 	.area CSEG    (CODE)
                                   1970 	.area CONST   (CODE)
      0009B7                       1971 ___str_8:
      0009B7 43 48 20 53 45 54 3A  1972 	.ascii "CH SET:"
      0009BE 00                    1973 	.db 0x00
                                   1974 	.area CSEG    (CODE)
                                   1975 	.area CONST   (CODE)
      0009BF                       1976 ___str_9:
      0009BF 0D                    1977 	.db 0x0d
      0009C0 0A                    1978 	.db 0x0a
      0009C1 00                    1979 	.db 0x00
                                   1980 	.area CSEG    (CODE)
                                   1981 	.area CONST   (CODE)
      0009C2                       1982 ___str_10:
      0009C2 45 52 52 20 43 48 20  1983 	.ascii "ERR CH (11-26)"
             28 31 31 2D 32 36 29
      0009D0 0D                    1984 	.db 0x0d
      0009D1 0A                    1985 	.db 0x0a
      0009D2 00                    1986 	.db 0x00
                                   1987 	.area CSEG    (CODE)
                                   1988 	.area CONST   (CODE)
      0009D3                       1989 ___str_11:
      0009D3 50 41 4E 20 53 45 54  1990 	.ascii "PAN SET:"
             3A
      0009DB 00                    1991 	.db 0x00
                                   1992 	.area CSEG    (CODE)
                                   1993 	.area CONST   (CODE)
      0009DC                       1994 ___str_12:
      0009DC 6E 6F 5F 64 73 74     1995 	.ascii "no_dst"
      0009E2 00                    1996 	.db 0x00
                                   1997 	.area CSEG    (CODE)
                                   1998 	.area CONST   (CODE)
      0009E3                       1999 ___str_13:
      0009E3 6E 6F 5F 73 72 63     2000 	.ascii "no_src"
      0009E9 00                    2001 	.db 0x00
                                   2002 	.area CSEG    (CODE)
                                   2003 	.area CONST   (CODE)
      0009EA                       2004 ___str_14:
      0009EA 53 4E 49 46 46 45 52  2005 	.ascii "SNIFFER v2 READY"
             20 76 32 20 52 45 41
             44 59
      0009FA 0D                    2006 	.db 0x0d
      0009FB 0A                    2007 	.db 0x0a
      0009FC 00                    2008 	.db 0x00
                                   2009 	.area CSEG    (CODE)
                                   2010 	.area XINIT   (CODE)
                                   2011 	.area CABS    (ABS,CODE)

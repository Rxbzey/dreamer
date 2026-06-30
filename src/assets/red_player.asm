;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module red_player
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _red_player_metasprites
	.globl _red_player_metasprite7
	.globl _red_player_metasprite6
	.globl _red_player_metasprite5
	.globl _red_player_metasprite4
	.globl _red_player_metasprite3
	.globl _red_player_metasprite2
	.globl _red_player_metasprite1
	.globl _red_player_metasprite0
	.globl _red_player_tiles
	.globl _red_player_palettes
	.globl b___func_red_player
	.globl ___func_red_player
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/assets/red_player.c:8: BANKREF(red_player)
;	---------------------------------
; Function __func_red_player
; ---------------------------------
	b___func_red_player	= 0
___func_red_player::
	.local b___func_red_player 
	___bank_red_player = b___func_red_player 
	.globl ___bank_red_player 
	.area _CODE
_red_player_palettes:
	.dw #0x0000
	.dw #0x0c64
	.dw #0x111f
	.dw #0x265e
_red_player_tiles:
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x13	; 19
	.db #0x0f	; 15
	.db #0x17	; 23
	.db #0x0f	; 15
	.db #0x34	; 52	'4'
	.db #0x0f	; 15
	.db #0x38	; 56	'8'
	.db #0x07	; 7
	.db #0x77	; 119	'w'
	.db #0x28	; 40
	.db #0x6a	; 106	'j'
	.db #0x3d	; 61
	.db #0x7f	; 127
	.db #0x0d	; 13
	.db #0x7e	; 126
	.db #0x27	; 39
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x1b	; 27
	.db #0x04	; 4
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0x09	; 9
	.db #0x06	; 6
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0xe0	; 224
	.db #0xc8	; 200
	.db #0xf0	; 240
	.db #0xe8	; 232
	.db #0xf0	; 240
	.db #0x2c	; 44
	.db #0xf0	; 240
	.db #0x1c	; 28
	.db #0xe0	; 224
	.db #0xee	; 238
	.db #0x14	; 20
	.db #0x56	; 86	'V'
	.db #0xbc	; 188
	.db #0xfc	; 252
	.db #0xb0	; 176
	.db #0x7c	; 124
	.db #0xe0	; 224
	.db #0xfc	; 252
	.db #0x08	; 8
	.db #0xfc	; 252
	.db #0x30	; 48	'0'
	.db #0x78	; 120	'x'
	.db #0xb0	; 176
	.db #0xb0	; 176
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x13	; 19
	.db #0x0f	; 15
	.db #0x17	; 23
	.db #0x0f	; 15
	.db #0x34	; 52	'4'
	.db #0x0f	; 15
	.db #0x38	; 56	'8'
	.db #0x07	; 7
	.db #0x77	; 119	'w'
	.db #0x28	; 40
	.db #0x6a	; 106	'j'
	.db #0x3d	; 61
	.db #0x3f	; 63
	.db #0x0d	; 13
	.db #0x3e	; 62
	.db #0x07	; 7
	.db #0x6f	; 111	'o'
	.db #0x30	; 48	'0'
	.db #0x7f	; 127
	.db #0x30	; 48	'0'
	.db #0x39	; 57	'9'
	.db #0x06	; 6
	.db #0x16	; 22
	.db #0x09	; 9
	.db #0x11	; 17
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x13	; 19
	.db #0x0c	; 12
	.db #0x37	; 55	'7'
	.db #0x08	; 8
	.db #0x3a	; 58
	.db #0x05	; 5
	.db #0x7f	; 127
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x30	; 48	'0'
	.db #0x7f	; 127
	.db #0x1c	; 28
	.db #0x7c	; 124
	.db #0x2b	; 43
	.db #0x3b	; 59
	.db #0x04	; 4
	.db #0x19	; 25
	.db #0x07	; 7
	.db #0x0c	; 12
	.db #0x03	; 3
	.db #0x0b	; 11
	.db #0x04	; 4
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0xe0	; 224
	.db #0x08	; 8
	.db #0xf0	; 240
	.db #0xc8	; 200
	.db #0x30	; 48	'0'
	.db #0xec	; 236
	.db #0x10	; 16
	.db #0x5c	; 92
	.db #0xa0	; 160
	.db #0xfe	; 254
	.db #0x04	; 4
	.db #0xf6	; 246
	.db #0x0c	; 12
	.db #0xfc	; 252
	.db #0x38	; 56	'8'
	.db #0x3c	; 60
	.db #0xd0	; 208
	.db #0xde	; 222
	.db #0x2c	; 44
	.db #0x9e	; 158
	.db #0xec	; 236
	.db #0x3c	; 60
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x13	; 19
	.db #0x0c	; 12
	.db #0x37	; 55	'7'
	.db #0x08	; 8
	.db #0x3a	; 58
	.db #0x05	; 5
	.db #0x7f	; 127
	.db #0x20	; 32
	.db #0x6f	; 111	'o'
	.db #0x30	; 48	'0'
	.db #0x3f	; 63
	.db #0x1c	; 28
	.db #0x3c	; 60
	.db #0x0b	; 11
	.db #0x7b	; 123
	.db #0x24	; 36
	.db #0x79	; 121	'y'
	.db #0x27	; 39
	.db #0x3c	; 60
	.db #0x03	; 3
	.db #0x17	; 23
	.db #0x08	; 8
	.db #0x11	; 17
	.db #0x0e	; 14
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x18	; 24
	.db #0x27	; 39
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x06	; 6
	.db #0x0e	; 14
	.db #0x07	; 7
	.db #0x17	; 23
	.db #0x0b	; 11
	.db #0x17	; 23
	.db #0x08	; 8
	.db #0x1f	; 31
	.db #0x06	; 6
	.db #0x2f	; 47
	.db #0x16	; 22
	.db #0x27	; 39
	.db #0x18	; 24
	.db #0x18	; 24
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0xe0	; 224
	.db #0x38	; 56	'8'
	.db #0xf0	; 240
	.db #0x3c	; 60
	.db #0xf0	; 240
	.db #0x22	; 34
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x70	; 112	'p'
	.db #0xf8	; 248
	.db #0xd0	; 208
	.db #0xf8	; 248
	.db #0xd0	; 208
	.db #0xf8	; 248
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0xf8	; 248
	.db #0x00	; 0
	.db #0x24	; 36
	.db #0xd8	; 216
	.db #0xc8	; 200
	.db #0x30	; 48	'0'
	.db #0x70	; 112	'p'
	.db #0x00	; 0
	.db #0x07	; 7
	.db #0x00	; 0
	.db #0x08	; 8
	.db #0x07	; 7
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x10	; 16
	.db #0x0f	; 15
	.db #0x18	; 24
	.db #0x27	; 39
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x3f	; 63
	.db #0x00	; 0
	.db #0x1f	; 31
	.db #0x06	; 6
	.db #0x0e	; 14
	.db #0x07	; 7
	.db #0x17	; 23
	.db #0x0f	; 15
	.db #0x17	; 23
	.db #0x0c	; 12
	.db #0x17	; 23
	.db #0x0b	; 11
	.db #0x17	; 23
	.db #0x0b	; 11
	.db #0x0f	; 15
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x03	; 3
	.db #0x03	; 3
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x30	; 48	'0'
	.db #0xe0	; 224
	.db #0x38	; 56	'8'
	.db #0xf0	; 240
	.db #0x3c	; 60
	.db #0xf0	; 240
	.db #0x22	; 34
	.db #0xfc	; 252
	.db #0xfc	; 252
	.db #0x70	; 112	'p'
	.db #0xf8	; 248
	.db #0xd0	; 208
	.db #0xf8	; 248
	.db #0xd0	; 208
	.db #0xf8	; 248
	.db #0xf0	; 240
	.db #0xd0	; 208
	.db #0xe0	; 224
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0xc0	; 192
	.db #0x20	; 32
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
	.db #0xe0	; 224
	.db #0x00	; 0
	.db #0x10	; 16
	.db #0xe0	; 224
	.db #0x08	; 8
	.db #0xf0	; 240
	.db #0x08	; 8
	.db #0xf0	; 240
	.db #0x18	; 24
	.db #0xe4	; 228
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0xfc	; 252
	.db #0x00	; 0
	.db #0xf8	; 248
	.db #0x60	; 96
	.db #0x70	; 112	'p'
	.db #0xe0	; 224
	.db #0xe8	; 232
	.db #0xd0	; 208
	.db #0xe8	; 232
	.db #0x10	; 16
	.db #0xe8	; 232
	.db #0xd0	; 208
	.db #0xe8	; 232
	.db #0xd0	; 208
	.db #0xf0	; 240
	.db #0x00	; 0
	.db #0x20	; 32
	.db #0xc0	; 192
	.db #0xc0	; 192
	.db #0x00	; 0
_red_player_metasprite0:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x00	; 0
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x02	; 2
	.db #0x00	; 0
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite1:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x04	; 4
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x04	; 4
	.db #0x20	; 32
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite2:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x06	; 6
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x08	; 8
	.db #0x00	; 0
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite3:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x0a	; 10
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x0a	; 10
	.db #0x20	; 32
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite4:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x0c	; 12
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x0e	; 14
	.db #0x00	; 0
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite5:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x10	; 16
	.db #0x00	; 0
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x12	; 18
	.db #0x00	; 0
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite6:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x0e	; 14
	.db #0x20	; 32
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x0c	; 12
	.db #0x20	; 32
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprite7:
	.db #0xf8	; -8
	.db #0xf8	; -8
	.db #0x12	; 18
	.db #0x20	; 32
	.db #0x00	;  0
	.db #0x08	;  8
	.db #0x14	; 20
	.db #0x00	; 0
	.db #0x80	; -128
	.db #0x00	;  0
	.db #0x00	; 0
	.db #0x00	; 0
_red_player_metasprites:
	.dw _red_player_metasprite0
	.dw _red_player_metasprite1
	.dw _red_player_metasprite2
	.dw _red_player_metasprite3
	.dw _red_player_metasprite4
	.dw _red_player_metasprite5
	.dw _red_player_metasprite6
	.dw _red_player_metasprite7
	.area _INITIALIZER
	.area _CABS (ABS)

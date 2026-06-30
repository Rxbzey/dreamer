;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module map_system
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _maps_get
	.globl _current_map
	.globl _map_system_load
	.globl _map_get_tile
	.globl _map_is_blocked
	.globl _map_pixel_is_blocked
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_current_map::
	.ds 2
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
;src/systems/map_system.c:7: void map_system_load(uint8_t map_id) {
;	---------------------------------
; Function map_system_load
; ---------------------------------
_map_system_load::
;src/systems/map_system.c:8: current_map = maps_get(map_id);
	call	_maps_get
	ld	hl, #_current_map
	ld	(hl), c
	inc	hl
	ld	(hl), b
;src/systems/map_system.c:9: }
	ret
;src/systems/map_system.c:11: uint8_t map_get_tile(uint8_t x, uint8_t y) {
;	---------------------------------
; Function map_get_tile
; ---------------------------------
_map_get_tile::
	add	sp, #-3
	ldhl	sp,	#2
	ld	(hl), a
	ld	b, e
;src/systems/map_system.c:12: if (x >= current_map->width || y >= current_map->height) return 0u;
	ld	a, (_current_map)
	ld	e, a
	ld	hl, #_current_map + 1
	ld	d, (hl)
	ld	l, e
	ld	h, d
	inc	hl
	inc	hl
	inc	hl
	ld	c, (hl)
	ldhl	sp,	#2
	ld	a, (hl)
	sub	a, c
	jr	NC, 00101$
	ld	hl, #0x0004
	add	hl, de
	ld	a, b
	sub	a, (hl)
	jr	C, 00102$
00101$:
	xor	a, a
	jr	00104$
00102$:
;src/systems/map_system.c:13: return current_map->tiles[(uint16_t)y * current_map->width + x];
	ld	hl, #0x0005
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#0
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ld	e, b
	xor	a, a
	ld	b, #0x00
	ld	d, a
	call	__mulint
	ldhl	sp,	#2
	ld	l, (hl)
	ld	h, #0x00
	add	hl, bc
	ld	c, l
	ld	b, h
	pop	hl
	push	hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	a, (bc)
00104$:
;src/systems/map_system.c:14: }
	add	sp, #3
	ret
;src/systems/map_system.c:16: uint8_t map_is_blocked(uint8_t x, uint8_t y) {
;	---------------------------------
; Function map_is_blocked
; ---------------------------------
_map_is_blocked::
	add	sp, #-3
	ldhl	sp,	#2
	ld	(hl), a
	ld	b, e
;src/systems/map_system.c:17: if (x >= current_map->width || y >= current_map->height) return 1u;
	ld	a, (_current_map)
	ld	e, a
	ld	hl, #_current_map + 1
	ld	d, (hl)
	ld	l, e
	ld	h, d
	inc	hl
	inc	hl
	inc	hl
	ld	c, (hl)
	ldhl	sp,	#2
	ld	a, (hl)
	sub	a, c
	jr	NC, 00101$
	ld	hl, #0x0004
	add	hl, de
	ld	a, b
	sub	a, (hl)
	jr	C, 00102$
00101$:
	ld	a, #0x01
	jr	00104$
00102$:
;src/systems/map_system.c:18: return (current_map->collision[(uint16_t)y * current_map->width + x] & COLL_BLOCK) != 0u;
	ld	hl, #0x0007
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#0
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ld	e, b
	xor	a, a
	ld	b, #0x00
	ld	d, a
	call	__mulint
	ldhl	sp,	#2
	ld	l, (hl)
	ld	h, #0x00
	add	hl, bc
	ld	c, l
	ld	b, h
	pop	hl
	push	hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	a, (bc)
	and	a, #0x01
	sub	a, #0x01
	ld	a, #0x00
	rla
	xor	a, #0x01
00104$:
;src/systems/map_system.c:19: }
	add	sp, #3
	ret
;src/systems/map_system.c:21: uint8_t map_pixel_is_blocked(uint16_t px, uint16_t py) {
;	---------------------------------
; Function map_pixel_is_blocked
; ---------------------------------
_map_pixel_is_blocked::
;src/systems/map_system.c:22: return map_is_blocked((uint8_t)(px / META_SIZE), (uint8_t)(py / META_SIZE));
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	d
	rr	e
	srl	d
	rr	e
	srl	d
	rr	e
	srl	d
	rr	e
	ld	a, e
	ld	e, c
;src/systems/map_system.c:23: }
	jp	_map_is_blocked
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

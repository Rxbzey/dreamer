;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module npc
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _renderer_hide_unused_sprites
	.globl _renderer_draw_npc
	.globl _dialogue_start
	.globl _npc_load_for_current_map
	.globl _npc_update
	.globl _npc_draw
	.globl _npc_blocks_box
	.globl _npc_try_dialogue
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_npcs:
	.ds 48
_active_npcs:
	.ds 1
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
;src/entities/npc.c:20: void npc_load_for_current_map(void) {
;	---------------------------------
; Function npc_load_for_current_map
; ---------------------------------
_npc_load_for_current_map::
	add	sp, #-9
;src/entities/npc.c:22: active_npcs = current_map->npc_count;
	ld	a, (_current_map)
	ld	hl, #_current_map + 1
	ld	h, (hl)
	ld	l, a
	ld	de, #0x000b
	add	hl, de
	ld	a, (hl)
	ld	(#_active_npcs),a
;src/entities/npc.c:23: if (active_npcs > MAX_NPCS) active_npcs = MAX_NPCS;
	ld	a, #0x06
	ld	hl, #_active_npcs
	sub	a, (hl)
	jr	NC, 00111$
	ld	(hl), #0x06
;src/entities/npc.c:25: for (i = 0u; i != active_npcs; ++i) {
00111$:
	ldhl	sp,	#8
	ld	(hl), #0x00
00105$:
	ld	a, (#_active_npcs)
	ldhl	sp,	#8
	sub	a, (hl)
	jp	Z, 00107$
;src/entities/npc.c:26: npcs[i].def = &current_map->npcs[i];
	ldhl	sp,	#8
	ld	c, (hl)
	xor	a, a
	ld	l, c
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_npcs)
	ld	c, a
	ld	a, h
	adc	a, #>(_npcs)
	ld	b, a
	inc	sp
	inc	sp
	push	bc
	ld	a, (_current_map)
	ld	hl, #_current_map + 1
	ld	h, (hl)
	ld	l, a
	ld	de, #0x0009
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#2
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#8
	ld	e, (hl)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	add	hl, hl
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ldhl	sp,	#2
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#8
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#7
	ld	(hl-), a
	pop	de
	push	de
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
;src/entities/npc.c:27: npcs[i].x = (uint16_t)npcs[i].def->x * META_SIZE;
	ld	hl, #0x0002
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl+), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	ld	e, h
	ldhl	sp,	#6
	ld	(hl+), a
	ld	(hl), e
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	ld	d, a
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
;src/entities/npc.c:28: npcs[i].y = (uint16_t)npcs[i].def->y * META_SIZE;
	ld	hl, #0x0004
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#8
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#7
	ld	(hl), a
	pop	de
	push	de
	ld	a, (de)
	ld	l, a
	inc	de
	ld	a, (de)
	ld	h, a
	inc	hl
	ld	l, (hl)
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	ld	e, h
	ldhl	sp,	#4
	ld	(hl+), a
	ld	a, e
	ld	(hl+), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
;src/entities/npc.c:29: npcs[i].patrol_dir = 1;
	ld	hl, #0x0006
	add	hl, bc
	ld	(hl), #0x01
;src/entities/npc.c:30: npcs[i].patrol_timer = 0u;
	ld	hl, #0x0007
	add	hl, bc
	ld	(hl), #0x00
;src/entities/npc.c:25: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#8
	inc	(hl)
	jp	00105$
00107$:
;src/entities/npc.c:32: }
	add	sp, #9
	ret
;src/entities/npc.c:34: void npc_update(void) {
;	---------------------------------
; Function npc_update
; ---------------------------------
_npc_update::
	add	sp, #-6
;src/entities/npc.c:36: for (i = 0u; i != active_npcs; ++i) {
	ld	c, #0x00
00107$:
	ld	a, (#_active_npcs)
	sub	a, c
	jp	Z, 00109$
;src/entities/npc.c:37: if (npcs[i].def->behavior == BEHAVIOR_PATROL_HORIZONTAL) {
	ld	l, c
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	e, l
	ld	d, h
	ld	hl, #_npcs
	add	hl, de
	inc	sp
	inc	sp
	ld	e, l
	ld	d, h
	push	de
	ld	a, (de)
	ld	l, a
	inc	de
	ld	a, (de)
	ld	h, a
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	bit	0, (hl)
	jr	Z, 00108$
;src/entities/npc.c:38: ++npcs[i].patrol_timer;
	pop	de
	push	de
	ld	hl, #0x0007
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	inc	a
	ld	b, a
	ld	(de), a
;src/entities/npc.c:41: npcs[i].patrol_dir = -npcs[i].patrol_dir;
	push	de
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0006
	add	hl, de
	pop	de
	push	hl
	ld	a, l
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#3
	ld	(hl), a
;src/entities/npc.c:39: if (npcs[i].patrol_timer >= 50u) {
	ld	a, b
	sub	a, #0x32
	jr	C, 00102$
;src/entities/npc.c:40: npcs[i].patrol_timer = 0u;
;src/entities/npc.c:41: npcs[i].patrol_dir = -npcs[i].patrol_dir;
	dec	hl
	xor	a, a
	ld	(de), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	b, a
	xor	a, a
	sub	a, b
	ld	b, a
	ld	a, (hl-)
	ld	l, (hl)
	ld	h, a
	ld	(hl), b
00102$:
;src/entities/npc.c:43: npcs[i].x += npcs[i].patrol_dir;
	pop	de
	push	de
	ld	hl, #0x0002
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl-)
	dec	hl
	dec	hl
	ld	d, a
	ld	a, (de)
	ld	b, a
	inc	de
	ld	a, (de)
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	af
	ld	a, (de)
	ld	l, a
	rlca
	sbc	a, a
	ld	h, a
	pop	af
	ld	e, b
	ld	d, a
	add	hl, de
	ld	e, l
	ld	d, h
	ldhl	sp,	#2
	ld	a, e
	ld	(hl+), a
	ld	a, d
	ld	(hl+), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ldhl	sp,	#2
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
00108$:
;src/entities/npc.c:36: for (i = 0u; i != active_npcs; ++i) {
	inc	c
	jp	00107$
00109$:
;src/entities/npc.c:46: }
	add	sp, #6
	ret
;src/entities/npc.c:48: void npc_draw(uint16_t camera_x, uint16_t camera_y) {
;	---------------------------------
; Function npc_draw
; ---------------------------------
_npc_draw::
	add	sp, #-8
	ldhl	sp,	#5
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
	ldhl	sp,	#3
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/npc.c:50: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#7
	ld	(hl), #0x00
00103$:
	ld	a, (#_active_npcs)
	ldhl	sp,	#7
	sub	a, (hl)
	jr	Z, 00101$
;src/entities/npc.c:51: renderer_draw_npc(NPC_OAM_BASE + i, npcs[i].x, npcs[i].y, camera_x, camera_y, npcs[i].def->sprite_asset);
	ldhl	sp,	#7
	ld	c, (hl)
	xor	a, a
	ld	l, c
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_npcs)
	ld	c, a
	ld	a, h
	adc	a, #>(_npcs)
	ld	b, a
	ld	l, c
	ld	h, b
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	inc	hl
	inc	hl
	ld	a, (hl)
	ldhl	sp,	#0
	ld	(hl), a
	ld	hl, #0x0004
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#1
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ld	l, c
	ld	h, b
	inc	hl
	inc	hl
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#7
	ld	a, (hl)
	inc	a
	inc	a
	inc	a
	inc	a
	ldhl	sp,	#0
	ld	h, (hl)
	push	hl
	inc	sp
	ldhl	sp,	#4
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	inc	hl
	push	de
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	de
	ldhl	sp,	#6
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	de
	ld	e, c
	ld	d, b
	call	_renderer_draw_npc
;src/entities/npc.c:50: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#7
	inc	(hl)
	jr	00103$
00101$:
;src/entities/npc.c:53: renderer_hide_unused_sprites(NPC_OAM_BASE + active_npcs);
	ld	a, (#_active_npcs)
	inc	a
	inc	a
	inc	a
	inc	a
	call	_renderer_hide_unused_sprites
;src/entities/npc.c:54: }
	add	sp, #8
	ret
;src/entities/npc.c:56: uint8_t npc_blocks_box(uint16_t left, uint16_t top, uint16_t right, uint16_t bottom) {
;	---------------------------------
; Function npc_blocks_box
; ---------------------------------
_npc_blocks_box::
	add	sp, #-11
	ldhl	sp,	#8
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
	ldhl	sp,	#6
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/npc.c:58: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#10
	ld	(hl), #0x00
00108$:
	ld	a, (#_active_npcs)
	ldhl	sp,	#10
	sub	a, (hl)
	jp	Z, 00106$
;src/entities/npc.c:59: uint16_t nl = npcs[i].x + 3u;
	ldhl	sp,	#10
	ld	c, (hl)
	xor	a, a
	ld	l, c
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_npcs)
	ld	c, a
	ld	a, h
	adc	a, #>(_npcs)
	ld	b, a
	ld	l, c
	ld	h, b
	inc	hl
	inc	hl
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#4
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#4
	ld	a, (hl)
	ldhl	sp,	#0
	ld	(hl), a
	ldhl	sp,	#5
	ld	a, (hl)
	ldhl	sp,	#1
	ld	(hl+), a
	pop	de
	push	de
	inc	de
	inc	de
	inc	de
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
;src/entities/npc.c:60: uint16_t nt = npcs[i].y + 7u;
	ld	hl, #0x0004
	add	hl, bc
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	hl, #0x0007
	add	hl, bc
	ld	e, l
	ld	a, h
	ldhl	sp,	#4
	ld	(hl), e
	inc	hl
	ld	(hl), a
;src/entities/npc.c:61: uint16_t nr = npcs[i].x + 12u;
	pop	de
	push	de
	ld	hl, #0x000c
	add	hl, de
	ld	e, l
	ld	d, h
;src/entities/npc.c:62: uint16_t nb = npcs[i].y + 15u;
	ld	hl, #0x000f
	add	hl, bc
	ld	c, l
	ld	b, h
;src/entities/npc.c:64: if (left <= nr && right >= nl && top <= nb && bottom >= nt) return 1u;
	ldhl	sp,	#8
	ld	a, e
	sub	a, (hl)
	inc	hl
	ld	a, d
	sbc	a, (hl)
	jr	C, 00109$
	ldhl	sp,	#13
	ld	e, l
	ld	d, h
	ldhl	sp,	#2
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jr	C, 00109$
	ldhl	sp,	#6
	ld	a, c
	sub	a, (hl)
	inc	hl
	ld	a, b
	sbc	a, (hl)
	jr	C, 00109$
	ldhl	sp,	#15
	ld	e, l
	ld	d, h
	ldhl	sp,	#4
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jr	C, 00109$
	ld	a, #0x01
	jr	00110$
00109$:
;src/entities/npc.c:58: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#10
	inc	(hl)
	jp	00108$
00106$:
;src/entities/npc.c:66: return 0u;
	xor	a, a
00110$:
;src/entities/npc.c:67: }
	add	sp, #11
	pop	hl
	add	sp, #4
	jp	(hl)
;src/entities/npc.c:69: uint8_t npc_try_dialogue(uint8_t tile_x, uint8_t tile_y) {
;	---------------------------------
; Function npc_try_dialogue
; ---------------------------------
_npc_try_dialogue::
	add	sp, #-7
	ldhl	sp,	#5
	ld	(hl-), a
;src/entities/npc.c:71: for (i = 0u; i != active_npcs; ++i) {
	ld	a, e
	ld	(hl+), a
	inc	hl
	ld	(hl), #0x00
00106$:
	ld	a, (#_active_npcs)
	ldhl	sp,	#6
	sub	a, (hl)
	jp	Z, 00104$
;src/entities/npc.c:72: if ((uint8_t)(npcs[i].x / META_SIZE) == tile_x && (uint8_t)(npcs[i].y / META_SIZE) == tile_y) {
	ldhl	sp,	#6
	ld	a, (hl)
	ld	d, #0x00
	add	a, a
	rl	d
	add	a, a
	rl	d
	add	a, a
	rl	d
	ld	e, a
	ld	hl, #_npcs
	add	hl, de
	inc	sp
	inc	sp
	push	hl
	inc	hl
	inc	hl
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ldhl	sp,	#5
	ld	a, (hl)
	sub	a, c
	jr	NZ, 00107$
	pop	de
	push	de
	ld	hl, #0x0004
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#3
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl-)
	ld	d, a
	ld	a, (de)
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl+)
	ld	(hl+), a
	ld	a, (hl-)
	sub	a, (hl)
	jr	NZ, 00107$
;src/entities/npc.c:73: dialogue_start(npcs[i].def->dialog_id);
	pop	de
	push	de
	ld	a, (de)
	ldhl	sp,	#2
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0003
	add	hl, de
	inc	sp
	inc	sp
	ld	e, l
	ld	d, h
	push	de
	ld	a, (de)
	ldhl	sp,	#6
	ld	(hl), a
	call	_dialogue_start
;src/entities/npc.c:74: return 1u;
	ld	a, #0x01
	jr	00108$
00107$:
;src/entities/npc.c:71: for (i = 0u; i != active_npcs; ++i) {
	ldhl	sp,	#6
	inc	(hl)
	jp	00106$
00104$:
;src/entities/npc.c:77: return 0u;
	xor	a, a
00108$:
;src/entities/npc.c:78: }
	add	sp, #7
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

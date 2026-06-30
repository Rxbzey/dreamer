;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module player
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _map_pixel_is_blocked
	.globl _map_system_load
	.globl _npc_try_dialogue
	.globl _npc_blocks_box
	.globl _npc_load_for_current_map
	.globl _dialogue_start
	.globl _player
	.globl _player_spawn
	.globl _player_update
	.globl _player_try_interact
	.globl _player_sprite_frame
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_player::
	.ds 7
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
;src/entities/player.c:12: static uint8_t can_stand_at(uint16_t x, uint16_t y) {
;	---------------------------------
; Function can_stand_at
; ---------------------------------
_can_stand_at:
	add	sp, #-8
	ldhl	sp,	#6
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/player.c:13: uint16_t left = x + 4u;
	ld	hl, #0x0004
	add	hl, de
	ld	c, l
	ld	a, h
	ldhl	sp,	#0
	ld	(hl), c
	inc	hl
	ld	(hl), a
;src/entities/player.c:14: uint16_t right = x + 11u;
	ld	hl, #0x000b
	add	hl, de
	ld	e, l
	ld	d, h
;src/entities/player.c:15: uint16_t top = y + 9u;
	ldhl	sp,	#6
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	hl, #0x0009
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl-), a
	ld	a, (hl-)
	dec	hl
	ld	(hl), a
	ldhl	sp,	#5
	ld	a, (hl-)
	dec	hl
	ld	(hl), a
;src/entities/player.c:16: uint16_t bottom = y + 15u;
	ld	hl, #0x000f
	add	hl, bc
	ld	c, l
	ld	a, h
	ldhl	sp,	#4
	ld	(hl), c
	inc	hl
	ld	(hl), a
;src/entities/player.c:18: if (map_pixel_is_blocked(left, top)) return 0u;
	push	de
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	_map_pixel_is_blocked
	pop	de
	or	a, a
	jr	Z, 00102$
	xor	a, a
	jr	00111$
00102$:
;src/entities/player.c:19: if (map_pixel_is_blocked(right, top)) return 0u;
	push	de
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	call	_map_pixel_is_blocked
	pop	de
	or	a, a
	jr	Z, 00104$
	xor	a, a
	jr	00111$
00104$:
;src/entities/player.c:20: if (map_pixel_is_blocked(left, bottom)) return 0u;
	push	de
	ldhl	sp,	#6
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	_map_pixel_is_blocked
	pop	de
	or	a, a
	jr	Z, 00106$
	xor	a, a
	jr	00111$
00106$:
;src/entities/player.c:21: if (map_pixel_is_blocked(right, bottom)) return 0u;
	push	de
	ldhl	sp,	#6
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	call	_map_pixel_is_blocked
	pop	de
	or	a, a
	jr	Z, 00108$
	xor	a, a
	jr	00111$
00108$:
;src/entities/player.c:22: if (npc_blocks_box(left, top, right, bottom)) return 0u;
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	push	bc
	push	de
	ldhl	sp,	#6
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	_npc_blocks_box
	or	a, a
	jr	Z, 00110$
	xor	a, a
	jr	00111$
00110$:
;src/entities/player.c:24: return 1u;
	ld	a, #0x01
00111$:
;src/entities/player.c:25: }
	add	sp, #8
	ret
;src/entities/player.c:27: void player_spawn(uint8_t meta_x, uint8_t meta_y, Direction dir) {
;	---------------------------------
; Function player_spawn
; ---------------------------------
_player_spawn::
;src/entities/player.c:28: player.x = (uint16_t)meta_x * META_SIZE;
	ld	l, a
	ld	bc, #_player
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	ld	(bc), a
	inc	bc
	ld	a, h
	ld	(bc), a
;src/entities/player.c:29: player.y = (uint16_t)meta_y * META_SIZE;
	ld	l, e
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	c, l
	ld	b, h
	ld	hl, #(_player + 2)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/player.c:30: player.dir = dir;
	ld	de, #(_player + 4)
	ldhl	sp,	#2
	ld	a, (hl)
	ld	(de), a
;src/entities/player.c:31: player.anim_tick = 0u;
	ld	hl, #_player + 5
	ld	(hl), #0x00
;src/entities/player.c:32: player.anim_frame = 0u;
	ld	hl, #_player + 6
	ld	(hl), #0x00
;src/entities/player.c:33: }
	pop	hl
	inc	sp
	jp	(hl)
;src/entities/player.c:35: void player_update(uint8_t joy) {
;	---------------------------------
; Function player_update
; ---------------------------------
_player_update::
	add	sp, #-6
;src/entities/player.c:36: int8_t dx = 0;
	ldhl	sp,	#0
	ld	(hl), #0x00
;src/entities/player.c:37: int8_t dy = 0;
	inc	hl
	ld	(hl), #0x00
;src/entities/player.c:39: if (joy & J_LEFT) {
	bit	1, a
	jr	Z, 00110$
;src/entities/player.c:40: dx = -1;
	ldhl	sp,	#0
	ld	(hl), #0xff
;src/entities/player.c:41: player.dir = DIR_LEFT;
	ld	hl, #(_player + 4)
	ld	(hl), #0x02
	jr	00111$
00110$:
;src/entities/player.c:42: } else if (joy & J_RIGHT) {
	bit	0, a
	jr	Z, 00107$
;src/entities/player.c:43: dx = PLAYER_SPEED;
	ldhl	sp,	#0
	ld	(hl), #0x01
;src/entities/player.c:44: player.dir = DIR_RIGHT;
	ld	hl, #(_player + 4)
	ld	(hl), #0x03
	jr	00111$
00107$:
;src/entities/player.c:45: } else if (joy & J_UP) {
	bit	2, a
	jr	Z, 00104$
;src/entities/player.c:46: dy = -1;
	ldhl	sp,	#1
	ld	(hl), #0xff
;src/entities/player.c:47: player.dir = DIR_UP;
	ld	hl, #(_player + 4)
	ld	(hl), #0x01
	jr	00111$
00104$:
;src/entities/player.c:48: } else if (joy & J_DOWN) {
	bit	3, a
	jr	Z, 00111$
;src/entities/player.c:49: dy = PLAYER_SPEED;
	ldhl	sp,	#1
	ld	(hl), #0x01
;src/entities/player.c:50: player.dir = DIR_DOWN;
	ld	hl, #(_player + 4)
	ld	(hl), #0x00
00111$:
;src/entities/player.c:53: if (dx || dy) {
	ldhl	sp,	#0
	ld	a, (hl)
	or	a, a
	jr	NZ, 00120$
	inc	hl
	ld	a, (hl)
	or	a, a
	jp	Z, 00121$
00120$:
;src/entities/player.c:54: uint16_t next_x = player.x + dx;
	ld	hl, #_player
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#0
	ld	a, (hl)
	ld	l, a
	rlca
	sbc	a, a
	ld	h, a
	add	hl, bc
	ld	c, l
	ld	b, h
	ldhl	sp,	#2
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/player.c:55: uint16_t next_y = player.y + dy;
	ld	hl, #(_player + 2)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#1
	ld	a, (hl)
	ld	e, c
	ld	d, b
	ld	l, a
	rlca
	sbc	a, a
	ld	h, a
	add	hl, de
	ld	e, l
	ld	a, h
	ldhl	sp,	#4
	ld	(hl), e
	inc	hl
	ld	(hl), a
;src/entities/player.c:57: if (dx && can_stand_at(next_x, player.y)) player.x = next_x;
	ldhl	sp,	#0
	ld	a, (hl)
	or	a, a
	jr	Z, 00113$
	inc	hl
	inc	hl
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	_can_stand_at
	or	a, a
	jr	Z, 00113$
	ld	de, #_player
	ldhl	sp,	#2
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
00113$:
;src/entities/player.c:58: if (dy && can_stand_at(player.x, next_y)) player.y = next_y;
	ldhl	sp,	#1
	ld	a, (hl)
	or	a, a
	jr	Z, 00116$
	ld	hl, #_player
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ldhl	sp,	#6
	ld	c, (hl)
	ldhl	sp,	#7
	ld	b, (hl)
	pop	de
	call	_can_stand_at
	or	a, a
	jr	Z, 00116$
	ld	de, #(_player + 2)
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
00116$:
;src/entities/player.c:60: ++player.anim_tick;
	ld	a, (#(_player + 5) + 0)
	inc	a
	ldhl	sp,	#5
	ld	(hl), a
	ld	de, #(_player + 5)
	ld	(de), a
;src/entities/player.c:61: if (player.anim_tick >= 12u) {
	ld	a, (hl)
	sub	a, #0x0c
	jr	C, 00124$
;src/entities/player.c:62: player.anim_tick = 0u;
	ld	hl, #(_player + 5)
	ld	(hl), #0x00
;src/entities/player.c:63: player.anim_frame ^= 1u;
	ld	a, (#(_player + 6) + 0)
	ldhl	sp,#5
	ld	(hl), a
	xor	a, #0x01
	ld	(hl), a
	ld	de, #(_player + 6)
	ld	(de), a
	jr	00124$
00121$:
;src/entities/player.c:66: player.anim_frame = 0u;
	ld	hl, #(_player + 6)
	ld	(hl), #0x00
00124$:
;src/entities/player.c:68: }
	add	sp, #6
	ret
;src/entities/player.c:70: static void facing_tile(uint8_t *tx, uint8_t *ty) {
;	---------------------------------
; Function facing_tile
; ---------------------------------
_facing_tile:
	add	sp, #-6
	ldhl	sp,	#4
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
	ldhl	sp,	#2
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/entities/player.c:71: uint16_t fx = player.x + 8u;
	ld	hl, #_player
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	hl, #0x0008
	add	hl, bc
	ld	c, l
	ld	b, h
;src/entities/player.c:72: uint16_t fy = player.y + 12u;
	ld	hl, #_player + 2
	ld	a,	(hl+)
	ld	h, (hl)
	add	a, #0x0c
	ld	e, a
	ld	a, h
	adc	a, #0x00
	ldhl	sp,	#0
	ld	(hl), e
	inc	hl
	ld	(hl), a
;src/entities/player.c:74: if (player.dir == DIR_LEFT) fx -= META_SIZE;
	ld	a, (#(_player + 4) + 0)
	ld	e, c
	ld	d, b
	cp	a, #0x02
	jr	NZ, 00108$
	ld	a, e
	add	a, #0xf0
	ld	c, a
	ld	a, d
	adc	a, #0xff
	ld	b, a
	jr	00109$
00108$:
;src/entities/player.c:75: else if (player.dir == DIR_RIGHT) fx += META_SIZE;
	cp	a, #0x03
	jr	NZ, 00105$
	ld	hl, #0x0010
	add	hl, de
	ld	c, l
	ld	b, h
	jr	00109$
00105$:
;src/entities/player.c:76: else if (player.dir == DIR_UP) fy -= META_SIZE;
	pop	de
	push	de
	dec	a
	jr	NZ, 00102$
	ld	a, e
	add	a, #0xf0
	ld	e, a
	ld	a, d
	adc	a, #0xff
	ldhl	sp,	#0
	ld	(hl), e
	inc	hl
	ld	(hl), a
	jr	00109$
00102$:
;src/entities/player.c:77: else fy += META_SIZE;
	ld	hl, #0x0010
	add	hl, de
	ld	e, l
	ld	a, h
	ldhl	sp,	#0
	ld	(hl), e
	inc	hl
	ld	(hl), a
00109$:
;src/entities/player.c:79: *tx = (uint8_t)(fx / META_SIZE);
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	h, (hl)
	ld	l, a
	ld	(hl), c
;src/entities/player.c:80: *ty = (uint8_t)(fy / META_SIZE);
	pop	bc
	push	bc
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ldhl	sp,	#2
	ld	a, (hl+)
	ld	h, (hl)
	ld	l, a
	ld	(hl), c
;src/entities/player.c:81: }
	add	sp, #6
	ret
;src/entities/player.c:83: uint8_t player_try_interact(void) {
;	---------------------------------
; Function player_try_interact
; ---------------------------------
_player_try_interact::
	add	sp, #-10
;src/entities/player.c:88: facing_tile(&tx, &ty);
	ldhl	sp,	#5
	ld	c, l
	ld	b, h
	ldhl	sp,	#4
	ld	e, l
	ld	d, h
	call	_facing_tile
;src/entities/player.c:90: if (npc_try_dialogue(tx, ty)) return 1u;
	ldhl	sp,	#5
	ld	a, (hl-)
	ld	e, a
	ld	a, (hl)
	call	_npc_try_dialogue
	ldhl	sp,#9
	ld	(hl), a
	or	a, a
	jr	Z, 00123$
	ld	a, #0x01
	jp	00117$
;src/entities/player.c:92: for (i = 0u; i != current_map->sign_count; ++i) {
00123$:
	ldhl	sp,	#9
	ld	(hl), #0x00
00112$:
	ld	a, (#_current_map)
	ldhl	sp,	#2
	ld	(hl), a
	ld	a, (#_current_map + 1)
	ldhl	sp,	#3
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0011
	add	hl, de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	c, a
	ldhl	sp,	#9
	ld	a, (hl)
	sub	a, c
	jp	Z, 00127$
;src/entities/player.c:93: if (current_map->signs[i].x == tx && current_map->signs[i].y == ty) {
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x000f
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#9
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#8
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ldhl	sp,	#0
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#9
	ld	c, (hl)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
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
	ld	d, (hl)
	pop	hl
	push	hl
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#9
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#8
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	c, a
	ldhl	sp,	#4
	ld	a, (hl)
	sub	a, c
	jr	NZ, 00113$
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	pop	hl
	push	hl
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#9
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#8
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	l, e
	ld	h, d
	inc	hl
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
	ld	a, (hl+)
	inc	hl
	ld	d, a
	ld	a, (de)
	ld	c, a
	ld	a, (hl)
	sub	a, c
	jr	NZ, 00113$
;src/entities/player.c:94: dialogue_start(current_map->signs[i].dialog_id);
	ldhl	sp,#7
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0002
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
	ld	d, (hl)
	ld	a, (de)
	call	_dialogue_start
;src/entities/player.c:95: return 1u;
	ld	a, #0x01
	jp	00117$
00113$:
;src/entities/player.c:92: for (i = 0u; i != current_map->sign_count; ++i) {
	ldhl	sp,	#9
	inc	(hl)
	jp	00112$
;src/entities/player.c:99: for (i = 0u; i != current_map->door_count; ++i) {
00127$:
	ldhl	sp,	#9
	ld	(hl), #0x00
00115$:
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x000e
	add	hl, de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ld	c, a
	ldhl	sp,	#9
	ld	a, (hl)
	sub	a, c
	jp	Z, 00110$
;src/entities/player.c:100: if (current_map->doors[i].x == tx && current_map->doors[i].y == ty) {
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x000c
	add	hl, de
	ld	c, l
	ld	b, h
	ld	e, c
	ld	d, b
	ld	a, (de)
	ldhl	sp,	#7
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl+), a
	ld	c, (hl)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	add	hl, hl
	ld	c, l
	ld	b, h
	ldhl	sp,	#7
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	a, (de)
	ld	e, a
	ldhl	sp,	#4
	ld	a, (hl)
	sub	a, e
	jp	NZ, 00116$
	ldhl	sp,	#7
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, bc
	ld	c,l
	ld	b,h
	inc	hl
	ld	e, (hl)
	ldhl	sp,	#5
	ld	a, (hl)
	sub	a, e
	jr	NZ, 00116$
;src/entities/player.c:101: const DoorDef *door = &current_map->doors[i];
	ldhl	sp,	#2
	ld	a, c
	ld	(hl+), a
;src/entities/player.c:102: map_system_load(door->dest_map);
	ld	a, b
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0002
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#10
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#9
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	(hl), a
	call	_map_system_load
;src/entities/player.c:103: npc_load_for_current_map();
	call	_npc_load_for_current_map
;src/entities/player.c:104: player_spawn(door->dest_x, door->dest_y, (Direction)door->dest_dir);
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0005
	add	hl, de
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ldhl	sp,	#6
	ld	(hl), a
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0004
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#10
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#9
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl-)
	dec	hl
	ld	d, a
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0003
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#10
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#9
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#6
	ld	a, (hl+)
	push	af
	inc	sp
	ld	a, (hl+)
	inc	hl
	ld	e, a
	ld	a, (hl)
	call	_player_spawn
;src/entities/player.c:105: return 1u;
	ld	a, #0x01
	jr	00117$
00116$:
;src/entities/player.c:99: for (i = 0u; i != current_map->door_count; ++i) {
	ldhl	sp,	#9
	inc	(hl)
	jp	00115$
00110$:
;src/entities/player.c:109: return 0u;
	xor	a, a
00117$:
;src/entities/player.c:110: }
	add	sp, #10
	ret
;src/entities/player.c:112: uint8_t player_sprite_frame(void) {
;	---------------------------------
; Function player_sprite_frame
; ---------------------------------
_player_sprite_frame::
;src/entities/player.c:113: if (player.dir == DIR_UP) return player.anim_frame ? SPR_PLAYER_UP_1 : SPR_PLAYER_UP_0;
	ld	hl, #_player + 4
	ld	c, (hl)
	ld	hl, #_player + 6
	ld	b, (hl)
	ld	a, c
	dec	a
	jr	NZ, 00102$
	ld	a, b
	or	a, a
	jr	Z, 00109$
	ld	a, #0x03
	ret
00109$:
	ld	a, #0x02
	ret
00102$:
;src/entities/player.c:114: if (player.dir == DIR_RIGHT) return player.anim_frame ? SPR_PLAYER_RIGHT_1 : SPR_PLAYER_RIGHT_0;
	ld	a, c
	sub	a, #0x03
	jr	NZ, 00104$
	or	a, b
	jr	Z, 00111$
	ld	a, #0x05
	ret
00111$:
	ld	a, #0x04
	ret
00104$:
;src/entities/player.c:115: if (player.dir == DIR_LEFT) return player.anim_frame ? SPR_PLAYER_LEFT_1 : SPR_PLAYER_LEFT_0;
	ld	a, c
	sub	a, #0x02
	jr	NZ, 00106$
	or	a, b
	jr	Z, 00113$
	ld	a, #0x07
	ret
00113$:
	ld	a, #0x06
	ret
00106$:
;src/entities/player.c:116: return player.anim_frame ? SPR_PLAYER_DOWN_1 : SPR_PLAYER_DOWN_0;
	ld	a, b
	or	a, a
	ld	a, #0x01
	ret	NZ
	xor	a, a
;src/entities/player.c:117: }
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

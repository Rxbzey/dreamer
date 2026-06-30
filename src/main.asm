;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module main
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _renderer_draw_player
	.globl _renderer_set_camera
	.globl _renderer_draw_map
	.globl _renderer_init
	.globl _map_system_load
	.globl _maps_get
	.globl _player_sprite_frame
	.globl _player_try_interact
	.globl _player_update
	.globl _player_spawn
	.globl _npc_draw
	.globl _npc_update
	.globl _npc_load_for_current_map
	.globl _dialogue_clear_redraw_flag
	.globl _dialogue_needs_redraw
	.globl _dialogue_is_active
	.globl _dialogue_update
	.globl _assets_load_temp
	.globl _display_off
	.globl _wait_vbl_done
	.globl _joypad
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_previous_joy:
	.ds 1
_camera_meta_x:
	.ds 1
_camera_meta_y:
	.ds 1
_camera_x:
	.ds 2
_camera_y:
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
;src/main.c:18: static uint16_t clamp_camera_axis(uint16_t player_px, uint8_t map_meta_size, uint8_t screen_px) {
;	---------------------------------
; Function clamp_camera_axis
; ---------------------------------
_clamp_camera_axis:
	add	sp, #-10
	ldhl	sp,	#8
	ld	(hl), e
	inc	hl
	ld	(hl), d
;src/main.c:19: uint16_t map_px = (uint16_t)map_meta_size * META_SIZE;
	ld	l, a
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	c, l
	ld	b, h
	ldhl	sp,	#6
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/main.c:22: if (map_px <= screen_px) return 0u;
	ldhl	sp,	#12
	ld	c, (hl)
	ld	b, #0x00
	ldhl	sp,	#6
	ld	a, c
	sub	a, (hl)
	inc	hl
	ld	a, b
	sbc	a, (hl)
	jr	C, 00102$
	ld	bc, #0x0000
	jp	00108$
00102$:
;src/main.c:23: if (player_px + 8u <= (screen_px / 2u)) {
	ldhl	sp,	#8
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	hl, #0x0008
	add	hl, bc
	inc	sp
	inc	sp
	push	hl
	ldhl	sp,	#12
	ld	c, (hl)
	ld	b, #0x00
	ldhl	sp,	#2
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	srl	(hl)
	dec	hl
	rr	(hl)
	ldhl	sp,	#2
	ld	e, l
	ld	d, h
	ldhl	sp,	#0
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jr	C, 00104$
;src/main.c:24: target = 0u;
	xor	a, a
	ldhl	sp,	#0
	ld	(hl+), a
	ld	(hl), a
	jr	00105$
00104$:
;src/main.c:26: target = player_px + 8u - (screen_px / 2u);
	pop	de
	push	de
	ldhl	sp,	#2
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ldhl	sp,	#5
	ld	(hl-), a
	ld	(hl), e
	ld	a, (hl)
	ldhl	sp,	#0
	ld	(hl), a
	ldhl	sp,	#5
	ld	a, (hl)
	ldhl	sp,	#1
	ld	(hl), a
00105$:
;src/main.c:28: if (target > map_px - screen_px) target = map_px - screen_px;
	ldhl	sp,	#12
	ld	c, (hl)
	ldhl	sp,	#6
	ld	a, (hl)
	ldhl	sp,	#2
	ld	(hl), a
	ldhl	sp,	#7
	ld	a, (hl)
	ldhl	sp,	#3
	ld	(hl+), a
	ld	a, c
	ld	(hl+), a
	xor	a, a
	ld	(hl-), a
	dec	hl
	dec	hl
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	ld	d, a
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ldhl	sp,	#7
	ld	(hl-), a
	ld	(hl), e
	ldhl	sp,	#0
	ld	a, (hl)
	ldhl	sp,	#4
	ld	(hl), a
	ldhl	sp,	#1
	ld	a, (hl)
	ldhl	sp,	#5
	ld	(hl), a
	ldhl	sp,	#6
	ld	e, l
	ld	d, h
	ldhl	sp,	#4
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jr	NC, 00107$
	ldhl	sp,	#6
	ld	a, (hl)
	ldhl	sp,	#0
	ld	(hl), a
	ldhl	sp,	#7
	ld	a, (hl)
	ldhl	sp,	#1
	ld	(hl), a
00107$:
;src/main.c:29: return target;
	pop	bc
	push	bc
00108$:
;src/main.c:30: }
	add	sp, #10
	pop	hl
	inc	sp
	jp	(hl)
;src/main.c:32: static void update_camera(void) {
;	---------------------------------
; Function update_camera
; ---------------------------------
_update_camera:
;src/main.c:33: camera_x = clamp_camera_axis(player.x, current_map->width, 160u);
	ld	a, (_current_map)
	ld	hl, #_current_map + 1
	ld	h, (hl)
	ld	l, a
	inc	hl
	inc	hl
	inc	hl
	ld	c, (hl)
	ld	hl, #_player
	ld	a, (hl+)
	ld	b, a
	ld	l, (hl)
	ld	a, #0xa0
	push	af
	inc	sp
	ld	a, c
	ld	e, b
	ld	d, l
	call	_clamp_camera_axis
	ld	hl, #_camera_x
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/main.c:34: camera_y = clamp_camera_axis(player.y, current_map->height, 144u);
	ld	a, (_current_map)
	ld	hl, #_current_map + 1
	ld	h, (hl)
	ld	l, a
	ld	de, #0x0004
	add	hl, de
	ld	a, (hl)
	ld	hl, #_player + 2
	ld	c, (hl)
	inc	hl
	ld	b, (hl)
	ld	h, #0x90
	push	hl
	inc	sp
	ld	e, c
	ld	d, b
	call	_clamp_camera_axis
	ld	hl, #_camera_y
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/main.c:35: camera_meta_x = (uint8_t)(camera_x / META_SIZE);
	ld	a, (_camera_x)
	ld	l, a
	ld	a, (_camera_x + 1)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, h
	ld	(_camera_meta_x), a
;src/main.c:36: camera_meta_y = (uint8_t)(camera_y / META_SIZE);
	ld	a, (_camera_y)
	ld	l, a
	ld	a, (_camera_y + 1)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, h
	ld	(_camera_meta_y), a
;src/main.c:38: renderer_set_camera((uint8_t)camera_x, (uint8_t)camera_y);
	ld	a, (_camera_y)
	ld	e, a
	ld	a, (_camera_x)
;src/main.c:39: }
	jp	_renderer_set_camera
;src/main.c:41: static void load_map_at(uint8_t map_id, uint8_t x, uint8_t y, Direction dir) {
;	---------------------------------
; Function load_map_at
; ---------------------------------
_load_map_at:
	dec	sp
	ldhl	sp,	#0
	ld	(hl), e
;src/main.c:42: map_system_load(map_id);
	call	_map_system_load
;src/main.c:43: npc_load_for_current_map();
	call	_npc_load_for_current_map
;src/main.c:44: player_spawn(x, y, dir);
	ldhl	sp,	#4
	ld	a, (hl-)
	push	af
	inc	sp
	ld	e, (hl)
	ldhl	sp,	#1
	ld	a, (hl)
	call	_player_spawn
;src/main.c:45: update_camera();
	call	_update_camera
;src/main.c:46: renderer_draw_map(current_map, camera_meta_x, camera_meta_y);
	ld	a, (_camera_meta_y)
	push	af
	inc	sp
	ld	a, (_camera_meta_x)
	ld	hl, #_current_map
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	call	_renderer_draw_map
;src/main.c:47: }
	inc	sp
	pop	hl
	pop	af
	jp	(hl)
;src/main.c:49: void main(void) {
;	---------------------------------
; Function main
; ---------------------------------
_main::
	add	sp, #-4
;src/main.c:50: DISPLAY_OFF;
	call	_display_off
;src/main.c:51: assets_load_temp();
	call	_assets_load_temp
;src/main.c:52: renderer_init();
	call	_renderer_init
;src/main.c:54: load_map_at(MAP_VILLAGE, maps_get(MAP_VILLAGE)->spawn_x, maps_get(MAP_VILLAGE)->spawn_y, maps_get(MAP_VILLAGE)->spawn_dir);
	xor	a, a
	call	_maps_get
	ld	hl, #0x0014
	add	hl, bc
	ld	d, (hl)
	push	de
	xor	a, a
	call	_maps_get
	pop	de
	ld	hl, #0x0013
	add	hl, bc
	ld	e, (hl)
	push	de
	xor	a, a
	call	_maps_get
	pop	de
	ld	hl, #0x0012
	add	hl, bc
	ld	a, (hl)
	push	de
	inc	sp
	ld	h, e
	push	hl
	inc	sp
	ld	e, a
	xor	a, a
	call	_load_map_at
;src/main.c:56: while (1) {
00113$:
;src/main.c:57: uint8_t joy = joypad();
	call	_joypad
	ldhl	sp,	#0
	ld	(hl), a
;src/main.c:58: uint8_t pressed = joy & ~previous_joy;
	ld	a, (#_previous_joy)
	cpl
	ld	c, a
	ldhl	sp,	#0
	ld	a, (hl)
	and	a, c
	ldhl	sp,	#3
;src/main.c:59: uint8_t redraw_map = 0u;
	ld	(hl-), a
	ld	(hl), #0x00
;src/main.c:61: if (dialogue_is_active()) {
	call	_dialogue_is_active
	or	a, a
	jr	Z, 00106$
;src/main.c:62: dialogue_update(pressed);
	ldhl	sp,	#3
	ld	a, (hl)
	call	_dialogue_update
	jr	00107$
00106$:
;src/main.c:64: player_update(joy);
	ldhl	sp,	#0
	ld	a, (hl)
	call	_player_update
;src/main.c:65: npc_update();
	call	_npc_update
;src/main.c:66: if (pressed & J_A) {
	push	hl
	ldhl	sp,	#5
	bit	4, (hl)
	pop	hl
	jr	Z, 00107$
;src/main.c:67: uint8_t map_before = current_map->id;
	ld	hl, #_current_map
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, (hl)
	ldhl	sp,	#3
	ld	(hl), a
;src/main.c:68: player_try_interact();
	call	_player_try_interact
;src/main.c:69: if (current_map->id != map_before) {
	ld	hl, #_current_map
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	c, (hl)
	ldhl	sp,	#3
	ld	a, (hl)
	sub	a, c
	jr	Z, 00107$
;src/main.c:70: redraw_map = 1u;
	ldhl	sp,	#2
	ld	(hl), #0x01
00107$:
;src/main.c:75: update_camera();
	call	_update_camera
;src/main.c:76: if (dialogue_needs_redraw()) {
	call	_dialogue_needs_redraw
	or	a, a
	jr	Z, 00109$
;src/main.c:77: redraw_map = 1u;
	ldhl	sp,	#2
	ld	(hl), #0x01
;src/main.c:78: dialogue_clear_redraw_flag();
	call	_dialogue_clear_redraw_flag
00109$:
;src/main.c:80: if (redraw_map) renderer_draw_map(current_map, camera_meta_x, camera_meta_y);
	ldhl	sp,	#2
	ld	a, (hl)
	or	a, a
	jr	Z, 00111$
	ld	a, (_camera_meta_y)
	push	af
	inc	sp
	ld	a, (_camera_meta_x)
	ld	hl, #_current_map
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	call	_renderer_draw_map
00111$:
;src/main.c:82: renderer_draw_player(player.x, player.y, camera_x, camera_y, player_sprite_frame());
	call	_player_sprite_frame
	ldhl	sp,	#1
	ld	(hl), a
	ld	hl, #(_player + 2)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	de, #_player
	ld	a, (de)
	ldhl	sp,	#2
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl-), a
	dec	hl
	ld	a, (hl)
	push	af
	inc	sp
	ld	a, (_camera_y)
	ld	e, a
	ld	hl, #_camera_y + 1
	ld	d, (hl)
	push	de
	ld	a, (_camera_x)
	ld	e, a
	ld	hl, #_camera_x + 1
	ld	d, (hl)
	push	de
	ldhl	sp,	#7
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	_renderer_draw_player
;src/main.c:83: npc_draw(camera_x, camera_y);
	ld	a, (_camera_y)
	ld	c, a
	ld	hl, #_camera_y + 1
	ld	b, (hl)
	ld	a, (_camera_x)
	ld	e, a
	ld	hl, #_camera_x + 1
	ld	d, (hl)
	call	_npc_draw
;src/main.c:85: previous_joy = joy;
	ldhl	sp,	#0
	ld	a, (hl)
	ld	(#_previous_joy),a
;src/main.c:86: wait_vbl_done();
	call	_wait_vbl_done
	jp	00113$
;src/main.c:88: }
	add	sp, #4
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

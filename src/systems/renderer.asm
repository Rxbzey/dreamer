;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module renderer
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _dialogue_ui_tile_for_char
	.globl _set_win_tiles
	.globl _set_bkg_tiles
	.globl _renderer_init
	.globl _renderer_draw_map
	.globl _renderer_set_camera
	.globl _renderer_draw_player
	.globl _renderer_draw_npc
	.globl _renderer_hide_unused_sprites
	.globl _renderer_show_dialog_box
	.globl _renderer_hide_dialog_box
	.globl _renderer_draw_dialog_text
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
;src/systems/renderer.c:12: void renderer_init(void) {
;	---------------------------------
; Function renderer_init
; ---------------------------------
_renderer_init::
;src/systems/renderer.c:13: SPRITES_8x16;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x04
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:14: HIDE_WIN;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xdf
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:15: SHOW_BKG;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x01
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:16: SHOW_SPRITES;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x02
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:17: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:18: }
	ret
;src/systems/renderer.c:20: void renderer_draw_map(const MapDef *map, uint8_t cam_meta_x, uint8_t cam_meta_y) {
;	---------------------------------
; Function renderer_draw_map
; ---------------------------------
_renderer_draw_map::
	add	sp, #-16
	ld	c, e
	ld	b, d
;src/systems/renderer.c:27: for (my = 0; my < 16u; ++my) {
	ld	hl, #0x0005
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl), a
	ld	hl, #0x0004
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#8
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#7
	ld	(hl+), a
	inc	bc
	inc	bc
	inc	bc
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	ldhl	sp,	#14
	ld	(hl), #0x00
;src/systems/renderer.c:28: for (mx = 0; mx < 16u; ++mx) {
00117$:
	ldhl	sp,	#14
	ld	a, (hl)
	add	a, a
	ldhl	sp,	#10
	ld	(hl), a
	ldhl	sp,	#15
	ld	(hl), #0x00
00108$:
;src/systems/renderer.c:29: uint8_t tile_id = MT_GRASS;
	ldhl	sp,	#13
	ld	(hl), #0x00
;src/systems/renderer.c:32: if (mx < map->width && my < map->height) {
	ldhl	sp,#8
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	inc	hl
	ld	d, a
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#15
	ld	a, (hl)
	ldhl	sp,	#11
	sub	a, (hl)
	jr	NC, 00102$
	ldhl	sp,#6
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	c, a
	ldhl	sp,	#14
	ld	a, (hl)
	sub	a, c
	jr	NC, 00102$
;src/systems/renderer.c:33: tile_id = map->tiles[(uint16_t)my * map->width + mx];
	ldhl	sp,#4
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ldhl	sp,	#12
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl+), a
	ld	e, (hl)
	xor	a, a
	ldhl	sp,	#11
	ld	c, (hl)
	ld	b, #0x00
	ld	d, a
	call	__mulint
	ldhl	sp,	#15
	ld	l, (hl)
	ld	h, #0x00
	add	hl, bc
	ld	c, l
	ld	b, h
	ldhl	sp,	#12
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, bc
	ld	c, l
	ld	b, h
	ld	a, (bc)
	ldhl	sp,	#13
	ld	(hl), a
00102$:
;src/systems/renderer.c:35: meta = &temp_metatiles[tile_id];
	ldhl	sp,	#13
	ld	c, (hl)
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	ld	de, #_temp_metatiles
	add	hl, de
	ld	c, l
	ld	b, h
;src/systems/renderer.c:36: tiles[0] = meta->tl;
	ld	a, (bc)
	ldhl	sp,	#0
	ld	(hl), a
;src/systems/renderer.c:37: tiles[1] = meta->tr;
	ld	l, c
	ld	h, b
	inc	hl
	ld	a, (hl)
	ldhl	sp,	#1
	ld	(hl), a
;src/systems/renderer.c:38: tiles[2] = meta->bl;
	ld	l, c
	ld	h, b
	inc	hl
	inc	hl
	ld	a, (hl)
	ldhl	sp,	#2
	ld	(hl), a
;src/systems/renderer.c:39: tiles[3] = meta->br;
	ld	l, c
	ld	h, b
	inc	hl
	inc	hl
	inc	hl
	ld	a, (hl)
	ldhl	sp,	#3
	ld	(hl), a
;src/systems/renderer.c:41: set_bkg_tiles(mx * 2u, my * 2u, 2u, 2u, tiles);
	ldhl	sp,	#15
	ld	a, (hl-)
	dec	hl
	add	a, a
	ld	(hl), a
	ld	hl, #0
	add	hl, sp
	push	hl
	ld	hl, #0x202
	push	hl
	ldhl	sp,	#14
	ld	a, (hl)
	push	af
	inc	sp
	ldhl	sp,	#18
	ld	a, (hl)
	push	af
	inc	sp
	call	_set_bkg_tiles
	add	sp, #6
;src/systems/renderer.c:42: if (_cpu == CGB_TYPE) {
	ld	a, (#__cpu)
	sub	a, #0x11
	jr	NZ, 00109$
;src/systems/renderer.c:43: VBK_REG = 1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/systems/renderer.c:44: tiles[0] = meta->palette;
	inc	bc
	inc	bc
	inc	bc
	inc	bc
	ld	a, (bc)
	ldhl	sp,	#0
;src/systems/renderer.c:45: tiles[1] = meta->palette;
	ld	(hl+), a
	ld	a, (bc)
;src/systems/renderer.c:46: tiles[2] = meta->palette;
	ld	(hl+), a
	ld	a, (bc)
;src/systems/renderer.c:47: tiles[3] = meta->palette;
	ld	(hl+), a
	ld	a, (bc)
	ld	(hl), a
;src/systems/renderer.c:48: set_bkg_tiles(mx * 2u, my * 2u, 2u, 2u, tiles);
	ld	hl, #0
	add	hl, sp
	push	hl
	ld	hl, #0x202
	push	hl
	ldhl	sp,	#14
	ld	a, (hl)
	push	af
	inc	sp
	ldhl	sp,	#18
	ld	a, (hl)
	push	af
	inc	sp
	call	_set_bkg_tiles
	add	sp, #6
;src/systems/renderer.c:49: VBK_REG = 0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
00109$:
;src/systems/renderer.c:28: for (mx = 0; mx < 16u; ++mx) {
	ldhl	sp,	#15
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x10
	jp	C, 00108$
;src/systems/renderer.c:27: for (my = 0; my < 16u; ++my) {
	dec	hl
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x10
	jp	C, 00117$
;src/systems/renderer.c:53: }
	add	sp, #16
	pop	hl
	inc	sp
	jp	(hl)
;src/systems/renderer.c:55: void renderer_set_camera(uint8_t camera_x, uint8_t camera_y) {
;	---------------------------------
; Function renderer_set_camera
; ---------------------------------
_renderer_set_camera::
	ldh	(_SCX_REG + 0), a
	ld	a, e
	ldh	(_SCY_REG + 0), a
;src/systems/renderer.c:56: move_bkg(camera_x, camera_y);
;src/systems/renderer.c:57: }
	ret
;src/systems/renderer.c:59: void renderer_draw_player(uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t frame) {
;	---------------------------------
; Function renderer_draw_player
; ---------------------------------
_renderer_draw_player::
	ld	a, c
;src/systems/renderer.c:66: (uint8_t)(world_y - camera_y + 8u)
	ldhl	sp,	#4
	ld	c, (hl)
;src/systems/renderer.c:65: (uint8_t)(world_x - camera_x + 8u),
	dec	hl
	dec	hl
	sub	a, c
	add	a, #0x08
	ld	b, a
	ld	a, e
	ld	c, (hl)
	sub	a, c
	add	a, #0x08
	ld	c, a
;src/systems/renderer.c:61: red_player_metasprites[frame],
	ldhl	sp,	#6
	ld	e, (hl)
	ld	d, #0x00
	ld	l, e
	ld	h, d
	add	hl, hl
	ld	de, #_red_player_metasprites
	add	hl, de
	ld	a, (hl+)
	ld	l, (hl)
;/private/tmp/gbdk-check/gbdk/include/gb/metasprites.h:160: __current_metasprite = metasprite;
	ld	e, a
	ld	d, l
	ld	hl, #___current_metasprite
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
;/private/tmp/gbdk-check/gbdk/include/gb/metasprites.h:161: __current_base_tile = base_tile;
;/private/tmp/gbdk-check/gbdk/include/gb/metasprites.h:162: __current_base_prop = base_prop;
	xor	a, a
	ld	(#___current_base_tile), a
	ld	(#___current_base_prop),a
;/private/tmp/gbdk-check/gbdk/include/gb/metasprites.h:163: return __move_metasprite(base_sprite, (y << 8) | (uint8_t)x);
	ld	d, b
	ld	e, c
	xor	a, a
	call	___move_metasprite
;src/systems/renderer.c:67: );
;src/systems/renderer.c:68: }
	pop	hl
	add	sp, #5
	jp	(hl)
;src/systems/renderer.c:70: void renderer_draw_npc(uint8_t sprite_id, uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t sprite_tile) {
;	---------------------------------
; Function renderer_draw_npc
; ---------------------------------
_renderer_draw_npc::
	dec	sp
	dec	sp
	ld	b, a
	inc	sp
	inc	sp
	push	de
;src/systems/renderer.c:71: set_sprite_tile(sprite_id, sprite_tile);
	ldhl	sp,	#10
	ld	c, (hl)
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1887: shadow_OAM[nb].tile=tile;
	ld	l, b
	ld	h, #0x00
	add	hl, hl
	add	hl, hl
	ld	e, l
	ld	d, h
	ld	hl,#_shadow_OAM + 1
	add	hl,de
	inc	hl
	ld	(hl), c
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1946: shadow_OAM[nb].prop=prop;
	ld	hl,#_shadow_OAM + 1
	add	hl,de
	inc	hl
	inc	hl
	ld	(hl), #0x01
;src/systems/renderer.c:73: move_sprite(sprite_id, (uint8_t)(world_x - camera_x + 8u), (uint8_t)(world_y - camera_y + 16u));
	ldhl	sp,	#4
	ld	a, (hl)
	ldhl	sp,	#8
	ld	c, (hl)
	sub	a, c
	add	a, #0x10
	ld	b, a
	ldhl	sp,	#0
	ld	a, (hl)
	ldhl	sp,	#6
	ld	c, (hl)
	sub	a, c
	add	a, #0x08
	ld	c, a
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1973: OAM_item_t * itm = &shadow_OAM[nb];
	ld	hl, #_shadow_OAM
	add	hl, de
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1974: itm->y=y, itm->x=x;
	ld	(hl), b
	inc	hl
	ld	(hl), c
;src/systems/renderer.c:73: move_sprite(sprite_id, (uint8_t)(world_x - camera_x + 8u), (uint8_t)(world_y - camera_y + 16u));
;src/systems/renderer.c:74: }
	inc	sp
	inc	sp
	pop	hl
	add	sp, #7
	jp	(hl)
;src/systems/renderer.c:76: void renderer_hide_unused_sprites(uint8_t first_sprite) {
;	---------------------------------
; Function renderer_hide_unused_sprites
; ---------------------------------
_renderer_hide_unused_sprites::
	ld	c, a
;src/systems/renderer.c:78: for (i = first_sprite; i != 40u; ++i) {
00104$:
	ld	a, c
	sub	a, #0x28
	ret	Z
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1973: OAM_item_t * itm = &shadow_OAM[nb];
	ld	de, #_shadow_OAM+0
	ld	l, c
	xor	a, a
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, de
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1974: itm->y=y, itm->x=x;
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/systems/renderer.c:78: for (i = first_sprite; i != 40u; ++i) {
	inc	c
;src/systems/renderer.c:81: }
	jr	00104$
;src/systems/renderer.c:83: void renderer_show_dialog_box(void) {
;	---------------------------------
; Function renderer_show_dialog_box
; ---------------------------------
_renderer_show_dialog_box::
	add	sp, #-3
;src/systems/renderer.c:87: uint8_t attr = DIALOGUE_PALETTE;
	ldhl	sp,	#1
	ld	(hl), #0x07
;src/systems/renderer.c:89: for (y = 0u; y != 5u; ++y) {
	ld	c, #0x00
;src/systems/renderer.c:90: for (x = 0u; x != 20u; ++x) {
00147$:
	ld	a, c
	sub	a, #0x04
	ld	a, #0x01
	jr	Z, 00244$
	xor	a, a
00244$:
	ldhl	sp,	#2
	ld	(hl), a
	ld	b, #0x00
00130$:
;src/systems/renderer.c:91: if (y == 0u && x == 0u) tile = DIALOGUE_TILE_TL;
	ld	a, c
	or	a, a
	jr	NZ, 00122$
	or	a, b
	jr	NZ, 00122$
	ldhl	sp,	#0
	ld	(hl), #0x41
	jr	00123$
00122$:
;src/systems/renderer.c:92: else if (y == 0u && x == 19u) tile = DIALOGUE_TILE_TR;
	ld	a, b
	sub	a, #0x13
	ld	a, #0x01
	jr	Z, 00246$
	xor	a, a
00246$:
	ld	e, a
	ld	a, c
	or	a, a
	jr	NZ, 00118$
	or	a, e
	jr	Z, 00118$
	ldhl	sp,	#0
	ld	(hl), #0x42
	jr	00123$
00118$:
;src/systems/renderer.c:93: else if (y == 4u && x == 0u) tile = DIALOGUE_TILE_BL;
	ldhl	sp,	#2
	ld	a, (hl)
	or	a, a
	jr	Z, 00114$
	ld	a, b
	or	a, a
	jr	NZ, 00114$
	dec	hl
	dec	hl
	ld	(hl), #0x43
	jr	00123$
00114$:
;src/systems/renderer.c:94: else if (y == 4u && x == 19u) tile = DIALOGUE_TILE_BR;
	ldhl	sp,	#2
	ld	a, (hl)
	or	a, a
	jr	Z, 00110$
	ld	a, e
	or	a, a
	jr	Z, 00110$
	dec	hl
	dec	hl
	ld	(hl), #0x44
	jr	00123$
00110$:
;src/systems/renderer.c:95: else if (y == 0u || y == 4u) tile = DIALOGUE_TILE_H;
	ld	a, c
	or	a, a
	jr	Z, 00105$
	ldhl	sp,	#2
	ld	a, (hl)
	or	a, a
	jr	Z, 00106$
00105$:
	ldhl	sp,	#0
	ld	(hl), #0x45
	jr	00123$
00106$:
;src/systems/renderer.c:96: else if (x == 0u || x == 19u) tile = DIALOGUE_TILE_V;
	ld	a, b
	or	a, a
	jr	Z, 00101$
	ld	a, e
	or	a, a
	jr	Z, 00102$
00101$:
	ldhl	sp,	#0
	ld	(hl), #0x47
	jr	00123$
00102$:
;src/systems/renderer.c:97: else tile = DIALOGUE_TILE_FILL;
	ldhl	sp,	#0
	ld	(hl), #0x40
00123$:
;src/systems/renderer.c:99: set_win_tiles(x, y, 1u, 1u, &tile);
	ldhl	sp,	#0
	push	hl
	ld	hl, #0x101
	push	hl
	ld	a, c
	push	af
	inc	sp
	push	bc
	inc	sp
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:100: if (_cpu == CGB_TYPE) {
	ld	a, (#__cpu)
	sub	a, #0x11
	jr	NZ, 00131$
;src/systems/renderer.c:101: VBK_REG = 1u;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/systems/renderer.c:102: set_win_tiles(x, y, 1u, 1u, &attr);
	ld	hl, #1
	add	hl, sp
	push	hl
	ld	hl, #0x101
	push	hl
	ld	a, c
	push	af
	inc	sp
	push	bc
	inc	sp
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:103: VBK_REG = 0u;
	xor	a, a
	ldh	(_VBK_REG + 0), a
00131$:
;src/systems/renderer.c:90: for (x = 0u; x != 20u; ++x) {
	inc	b
	ld	a, b
	sub	a, #0x14
	jp	NZ, 00130$
;src/systems/renderer.c:89: for (y = 0u; y != 5u; ++y) {
	inc	c
	ld	a, c
	sub	a, #0x05
	jp	NZ, 00147$
;/private/tmp/gbdk-check/gbdk/include/gb/gb.h:1739: WX_REG=x, WY_REG=y;
	ld	a, #0x07
	ldh	(_WX_REG + 0), a
	ld	a, #0x68
	ldh	(_WY_REG + 0), a
;src/systems/renderer.c:109: SHOW_WIN;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x20
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:110: }
	add	sp, #3
	ret
;src/systems/renderer.c:112: void renderer_hide_dialog_box(void) {
;	---------------------------------
; Function renderer_hide_dialog_box
; ---------------------------------
_renderer_hide_dialog_box::
;src/systems/renderer.c:113: HIDE_WIN;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xdf
	ldh	(_LCDC_REG + 0), a
;src/systems/renderer.c:114: }
	ret
;src/systems/renderer.c:116: void renderer_draw_dialog_text(const char *text, uint8_t visible_chars) {
;	---------------------------------
; Function renderer_draw_dialog_text
; ---------------------------------
_renderer_draw_dialog_text::
	add	sp, #-59
	ldhl	sp,	#56
	ld	(hl), e
	inc	hl
	ld	(hl), d
	dec	hl
	dec	hl
	ld	(hl), a
;src/systems/renderer.c:121: for (i = 0u; i != 18u; ++i) {
	ldhl	sp,	#18
	ld	c, l
	ld	b, h
	ld	e, #0x00
00109$:
;src/systems/renderer.c:122: line1[i] = DIALOGUE_FONT_BASE;
	push	de
	ld	d, #0x00
	ld	hl, #2
	add	hl, sp
	add	hl, de
	pop	de
	ld	(hl), #0x49
;src/systems/renderer.c:123: line2[i] = DIALOGUE_FONT_BASE;
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x49
;src/systems/renderer.c:121: for (i = 0u; i != 18u; ++i) {
	inc	e
	ld	a, e
	sub	a, #0x12
	jr	NZ, 00109$
;src/systems/renderer.c:126: for (i = 0u; i != visible_chars && i != 36u; ++i) {
	ldhl	sp,	#58
	ld	(hl), #0x00
00113$:
	ldhl	sp,	#55
	ld	a, (hl)
	ldhl	sp,	#58
	sub	a, (hl)
	jr	Z, 00105$
	ldhl	sp,	#58
	ld	a, (hl)
	sub	a, #0x24
	jr	Z, 00105$
;src/systems/renderer.c:127: if (i < 18u) line1[i] = dialogue_ui_tile_for_char(text[i]);
	ldhl	sp,#56
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	ld	d, a
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#54
	ld	(hl), a
	ldhl	sp,	#58
	ld	a, (hl)
	sub	a, #0x12
	jr	NC, 00103$
	push	hl
	ld	hl, #2
	add	hl, sp
	ld	e, l
	ld	d, h
	pop	hl
	ldhl	sp,	#58
	ld	l, (hl)
	ld	h, #0x00
	add	hl, de
	ld	e, l
	ld	d, h
	push	bc
	push	de
	ldhl	sp,	#58
	ld	a, (hl)
	call	_dialogue_ui_tile_for_char
	pop	de
	pop	bc
	ld	(de), a
	jr	00114$
00103$:
;src/systems/renderer.c:128: else line2[i - 18u] = dialogue_ui_tile_for_char(text[i]);
	ldhl	sp,	#58
	ld	a, (hl)
	add	a, #0xee
	add	a, c
	ld	e, a
	ld	a, #0x00
	adc	a, b
	ld	d, a
	push	bc
	push	de
	ldhl	sp,	#58
	ld	a, (hl)
	call	_dialogue_ui_tile_for_char
	pop	de
	pop	bc
	ld	(de), a
00114$:
;src/systems/renderer.c:126: for (i = 0u; i != visible_chars && i != 36u; ++i) {
	ldhl	sp,	#58
	inc	(hl)
	jr	00113$
00105$:
;src/systems/renderer.c:131: set_win_tiles(1u, 1u, 18u, 1u, line1);
	ld	hl, #0
	add	hl, sp
	push	hl
	ld	hl, #0x112
	push	hl
	ld	hl, #0x101
	push	hl
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:132: set_win_tiles(1u, 3u, 18u, 1u, line2);
	push	bc
	ld	hl, #0x112
	push	hl
	ld	hl, #0x301
	push	hl
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:133: if (_cpu == CGB_TYPE) {
	ld	a, (#__cpu)
	sub	a, #0x11
	jr	NZ, 00117$
;src/systems/renderer.c:135: for (i = 0u; i != 18u; ++i) attrs[i] = DIALOGUE_PALETTE;
	ldhl	sp,	#36
	ld	c, l
	ld	b, h
	ld	e, #0x00
00115$:
	ld	l, e
	ld	h, #0x00
	add	hl, bc
	ld	(hl), #0x07
	inc	e
	ld	a, e
	sub	a, #0x12
	jr	NZ, 00115$
;src/systems/renderer.c:136: VBK_REG = 1u;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/systems/renderer.c:137: set_win_tiles(1u, 1u, 18u, 1u, attrs);
	push	bc
	ld	hl, #0x112
	push	hl
	ld	hl, #0x101
	push	hl
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:138: set_win_tiles(1u, 3u, 18u, 1u, attrs);
	push	bc
	ld	hl, #0x112
	push	hl
	ld	hl, #0x301
	push	hl
	call	_set_win_tiles
	add	sp, #6
;src/systems/renderer.c:139: VBK_REG = 0u;
	xor	a, a
	ldh	(_VBK_REG + 0), a
00117$:
;src/systems/renderer.c:141: }
	add	sp, #59
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

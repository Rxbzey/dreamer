;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module dialogue_system
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _renderer_draw_dialog_text
	.globl _renderer_hide_dialog_box
	.globl _renderer_show_dialog_box
	.globl _dialogue_get_text
	.globl _strlen
	.globl _dialogue_start
	.globl _dialogue_update
	.globl _dialogue_is_active
	.globl _dialogue_needs_redraw
	.globl _dialogue_clear_redraw_flag
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_active_text:
	.ds 2
_active:
	.ds 1
_visible_chars:
	.ds 1
_total_chars:
	.ds 1
_text_tick:
	.ds 1
_needs_redraw:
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
;src/dialogues/dialogue_system.c:16: static void draw_visible_text(void) {
;	---------------------------------
; Function draw_visible_text
; ---------------------------------
_draw_visible_text:
;src/dialogues/dialogue_system.c:17: renderer_draw_dialog_text(active_text, visible_chars);
	ld	a, (_visible_chars)
	ld	hl, #_active_text
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
;src/dialogues/dialogue_system.c:18: }
	jp	_renderer_draw_dialog_text
;src/dialogues/dialogue_system.c:20: void dialogue_start(uint8_t dialogue_id) {
;	---------------------------------
; Function dialogue_start
; ---------------------------------
_dialogue_start::
;src/dialogues/dialogue_system.c:21: active_text = dialogue_get_text(dialogue_id);
	call	_dialogue_get_text
	ld	hl, #_active_text
	ld	a, c
	ld	(hl+), a
;src/dialogues/dialogue_system.c:22: total_chars = (uint8_t)strlen(active_text);
	ld	a, b
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	push	de
	call	_strlen
	pop	hl
	ld	hl, #_total_chars
	ld	(hl), e
;src/dialogues/dialogue_system.c:23: if (total_chars > 36u) total_chars = 36u;
	ld	a, #0x24
	sub	a, (hl)
	jr	NC, 00102$
	ld	(hl), #0x24
00102$:
;src/dialogues/dialogue_system.c:24: visible_chars = 0u;
;src/dialogues/dialogue_system.c:25: text_tick = 0u;
	xor	a, a
	ld	(#_visible_chars), a
	ld	(#_text_tick),a
;src/dialogues/dialogue_system.c:26: active = 1u;
	ld	hl, #_active
	ld	(hl), #0x01
;src/dialogues/dialogue_system.c:27: needs_redraw = 0u;
	xor	a, a
	ld	(#_needs_redraw),a
;src/dialogues/dialogue_system.c:28: renderer_show_dialog_box();
	call	_renderer_show_dialog_box
;src/dialogues/dialogue_system.c:29: draw_visible_text();
;src/dialogues/dialogue_system.c:30: }
	jp	_draw_visible_text
;src/dialogues/dialogue_system.c:32: void dialogue_update(uint8_t pressed) {
;	---------------------------------
; Function dialogue_update
; ---------------------------------
_dialogue_update::
	ld	c, a
;src/dialogues/dialogue_system.c:33: if (!active) return;
	ld	a, (#_active)
	or	a, a
	ret	Z
;src/dialogues/dialogue_system.c:36: if (visible_chars < total_chars) {
	ld	a, (#_visible_chars)
	ld	hl, #_total_chars
	sub	a, (hl)
	ld	a, #0x00
	rla
	ld	b, a
;src/dialogues/dialogue_system.c:35: if (pressed & J_A) {
	bit	4, c
	jr	Z, 00107$
;src/dialogues/dialogue_system.c:36: if (visible_chars < total_chars) {
	ld	a, b
	or	a, a
	jr	Z, 00104$
;src/dialogues/dialogue_system.c:37: visible_chars = total_chars;
	ld	a, (#_total_chars)
;src/dialogues/dialogue_system.c:38: draw_visible_text();
	ld	(#_visible_chars), a
	jp	_draw_visible_text
00104$:
;src/dialogues/dialogue_system.c:40: active = 0u;
;src/dialogues/dialogue_system.c:41: needs_redraw = 0u;
	xor	a, a
	ld	(#_active), a
	ld	(#_needs_redraw),a
;src/dialogues/dialogue_system.c:42: renderer_hide_dialog_box();
;src/dialogues/dialogue_system.c:44: return;
	jp	_renderer_hide_dialog_box
00107$:
;src/dialogues/dialogue_system.c:47: ++text_tick;
	ld	hl, #_text_tick
	inc	(hl)
;src/dialogues/dialogue_system.c:48: if (text_tick >= 3u && visible_chars < total_chars) {
	ld	a, (hl)
	sub	a, #0x03
	ret	C
	ld	a, b
	or	a, a
	ret	Z
;src/dialogues/dialogue_system.c:49: text_tick = 0u;
	ld	(hl), #0x00
;src/dialogues/dialogue_system.c:50: ++visible_chars;
	ld	hl, #_visible_chars
	inc	(hl)
;src/dialogues/dialogue_system.c:51: draw_visible_text();
;src/dialogues/dialogue_system.c:53: }
	jp	_draw_visible_text
;src/dialogues/dialogue_system.c:55: uint8_t dialogue_is_active(void) {
;	---------------------------------
; Function dialogue_is_active
; ---------------------------------
_dialogue_is_active::
;src/dialogues/dialogue_system.c:56: return active;
	ld	a, (_active)
;src/dialogues/dialogue_system.c:57: }
	ret
;src/dialogues/dialogue_system.c:59: uint8_t dialogue_needs_redraw(void) {
;	---------------------------------
; Function dialogue_needs_redraw
; ---------------------------------
_dialogue_needs_redraw::
;src/dialogues/dialogue_system.c:60: return needs_redraw;
	ld	a, (_needs_redraw)
;src/dialogues/dialogue_system.c:61: }
	ret
;src/dialogues/dialogue_system.c:63: void dialogue_clear_redraw_flag(void) {
;	---------------------------------
; Function dialogue_clear_redraw_flag
; ---------------------------------
_dialogue_clear_redraw_flag::
;src/dialogues/dialogue_system.c:64: needs_redraw = 0u;
	xor	a, a
	ld	(#_needs_redraw),a
;src/dialogues/dialogue_system.c:65: }
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

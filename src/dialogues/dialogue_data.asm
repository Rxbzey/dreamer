;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Mac OS X x86_64)
;--------------------------------------------------------
	.module dialogue_data
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _dialogue_get_text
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
;src/dialogues/dialogue_data.c:23: const char *dialogue_get_text(uint8_t dialogue_id) {
;	---------------------------------
; Function dialogue_get_text
; ---------------------------------
_dialogue_get_text::
;src/dialogues/dialogue_data.c:24: if (dialogue_id >= DLG_COUNT) return "";
	ld	c, a
	sub	a, #0x08
	jr	C, 00102$
	ld	bc, #___str_0
	ret
00102$:
;src/dialogues/dialogue_data.c:25: return dialogues[dialogue_id];
	xor	a, a
	ld	l, c
	ld	h, a
	add	hl, hl
	ld	de, #_dialogues
	add	hl, de
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
;src/dialogues/dialogue_data.c:26: }
	ret
_text_elder:
	.ascii "Anciano: La aldea ya respira. Luego vendran mazmorras."
	.db 0x00
_text_merchant:
	.ascii "Comerciante: Mis cajas seran una tienda cuando haya inventar"
	.ascii "io."
	.db 0x00
_text_child:
	.ascii "Nino: Puedo patrullar. Pequeno, pero con futuro."
	.db 0x00
_text_villager:
	.ascii "Aldeano: Las puertas no saben de casas, solo de destinos."
	.db 0x00
_text_sign_welcome:
	.ascii "Cartel: Aldea Brisa. Prototipo RPG GBC."
	.db 0x00
_text_sign_empty:
	.ascii "Cartel: Terreno reservado para futuras expansiones."
	.db 0x00
_text_house_owner:
	.ascii "Vecino: Este interior es otro mapa independiente."
	.db 0x00
_text_table:
	.ascii "Mesa: Un mueble temporal con colision propia."
	.db 0x00
_dialogues:
	.dw _text_elder
	.dw _text_merchant
	.dw _text_child
	.dw _text_villager
	.dw _text_sign_welcome
	.dw _text_sign_empty
	.dw _text_house_owner
	.dw _text_table
___str_0:
	.db 0x00
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)

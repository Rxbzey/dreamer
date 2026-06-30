#ifndef DIALOGUE_UI_H
#define DIALOGUE_UI_H

#include <stdint.h>

#define DIALOGUE_TILE_BASE 64u
#define DIALOGUE_TILE_COUNT 52u
#define DIALOGUE_PALETTE 7u

#define DIALOGUE_TILE_FILL (DIALOGUE_TILE_BASE + 0u)
#define DIALOGUE_TILE_TL (DIALOGUE_TILE_BASE + 1u)
#define DIALOGUE_TILE_TR (DIALOGUE_TILE_BASE + 2u)
#define DIALOGUE_TILE_BL (DIALOGUE_TILE_BASE + 3u)
#define DIALOGUE_TILE_BR (DIALOGUE_TILE_BASE + 4u)
#define DIALOGUE_TILE_H (DIALOGUE_TILE_BASE + 5u)
#define DIALOGUE_TILE_V (DIALOGUE_TILE_BASE + 7u)
#define DIALOGUE_FONT_BASE (DIALOGUE_TILE_BASE + 9u)

void dialogue_ui_load(void);
uint8_t dialogue_ui_tile_for_char(char value);

#endif

#include "assets/tileset_temp.h"

#include "assets/asset_ids.h"
#include "assets/coastal_tileset.h"
#include "assets/dialogue_ui.h"
#include "assets/red_player.h"

#include <gb/cgb.h>

#define TILE_BLANK 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
#define TILE_DARK  0xff,0xff,0xff,0x81,0xff,0x81,0xff,0x81,0xff,0x81,0xff,0x81,0xff,0x81,0xff,0xff
#define TILE_SOLID 0xff,0x00,0xff,0x00,0xff,0x00,0xff,0x00,0xff,0x00,0xff,0x00,0xff,0x00,0xff,0x00
#define TILE_STRIP 0xff,0x00,0x00,0x00,0xff,0x00,0x00,0x00,0xff,0x00,0x00,0x00,0xff,0x00,0x00,0x00

static const uint8_t temp_sprite_tiles[] = {
    TILE_BLANK, TILE_DARK, TILE_BLANK, TILE_SOLID,
    TILE_BLANK, TILE_STRIP, TILE_BLANK, TILE_SOLID,
    TILE_BLANK, TILE_DARK, TILE_BLANK, TILE_SOLID,
    TILE_BLANK, TILE_DARK, TILE_BLANK, TILE_SOLID
};

static const UWORD sprite_palettes[] = {
    RGB(0, 0, 0), RGB(23, 16, 9), RGB(12, 8, 20), RGB(31, 26, 18)
};

void assets_load_temp(void) {
    set_bkg_data(ART_TILE_BASE, COASTAL_BKG_TILE_COUNT, coastal_bkg_tiles);
    set_sprite_data(red_player_TILE_ORIGIN, red_player_TILE_COUNT, red_player_tiles);
    set_sprite_data(SPR_NPC_ELDER - 8u, TEMP_SPRITE_TILE_COUNT, temp_sprite_tiles);
    dialogue_ui_load();

    set_sprite_palette(0, 1u, red_player_palettes);
    set_sprite_palette(1, 1u, sprite_palettes);

    if (_cpu == CGB_TYPE) {
        set_bkg_palette(0, COASTAL_BKG_PALETTE_COUNT, coastal_bkg_palettes);
        dialogue_ui_load();
    }
}

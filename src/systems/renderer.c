#include "systems/renderer.h"

#include <gb/gb.h>
#include <gbdk/metasprites.h>

#include "assets/asset_ids.h"
#include "assets/dialogue_ui.h"
#include "assets/red_player.h"
#include "assets/tileset_temp.h"
#include "config/game_config.h"

void renderer_init(void) {
    SPRITES_8x16;
    HIDE_WIN;
    SHOW_BKG;
    SHOW_SPRITES;
    DISPLAY_ON;
}

void renderer_draw_map(const MapDef *map, uint8_t cam_meta_x, uint8_t cam_meta_y) {
    uint8_t mx;
    uint8_t my;
    uint8_t tiles[4];
    (void)cam_meta_x;
    (void)cam_meta_y;

    for (my = 0; my < 16u; ++my) {
        for (mx = 0; mx < 16u; ++mx) {
            uint8_t tile_id = MT_GRASS;
            const MetatileDef *meta;

            if (mx < map->width && my < map->height) {
                tile_id = map->tiles[(uint16_t)my * map->width + mx];
            }
            meta = &temp_metatiles[tile_id];
            tiles[0] = meta->tl;
            tiles[1] = meta->tr;
            tiles[2] = meta->bl;
            tiles[3] = meta->br;

            set_bkg_tiles(mx * 2u, my * 2u, 2u, 2u, tiles);
            if (_cpu == CGB_TYPE) {
                VBK_REG = 1;
                tiles[0] = meta->palette;
                tiles[1] = meta->palette;
                tiles[2] = meta->palette;
                tiles[3] = meta->palette;
                set_bkg_tiles(mx * 2u, my * 2u, 2u, 2u, tiles);
                VBK_REG = 0;
            }
        }
    }
}

void renderer_set_camera(uint8_t camera_x, uint8_t camera_y) {
    move_bkg(camera_x, camera_y);
}

void renderer_draw_player(uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t frame) {
    move_metasprite_ex(
        red_player_metasprites[frame],
        red_player_TILE_ORIGIN,
        S_PAL(0),
        PLAYER_OAM_BASE,
        (uint8_t)(world_x - camera_x + 8u),
        (uint8_t)(world_y - camera_y + 8u)
    );
}

void renderer_draw_npc(uint8_t sprite_id, uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t sprite_tile) {
    set_sprite_tile(sprite_id, sprite_tile);
    set_sprite_prop(sprite_id, S_PAL(1));
    move_sprite(sprite_id, (uint8_t)(world_x - camera_x + 8u), (uint8_t)(world_y - camera_y + 16u));
}

void renderer_hide_unused_sprites(uint8_t first_sprite) {
    uint8_t i;
    for (i = first_sprite; i != 40u; ++i) {
        move_sprite(i, 0u, 0u);
    }
}

void renderer_show_dialog_box(void) {
    uint8_t x;
    uint8_t y;
    uint8_t tile;
    uint8_t attr = DIALOGUE_PALETTE;

    for (y = 0u; y != 5u; ++y) {
        for (x = 0u; x != 20u; ++x) {
            if (y == 0u && x == 0u) tile = DIALOGUE_TILE_TL;
            else if (y == 0u && x == 19u) tile = DIALOGUE_TILE_TR;
            else if (y == 4u && x == 0u) tile = DIALOGUE_TILE_BL;
            else if (y == 4u && x == 19u) tile = DIALOGUE_TILE_BR;
            else if (y == 0u || y == 4u) tile = DIALOGUE_TILE_H;
            else if (x == 0u || x == 19u) tile = DIALOGUE_TILE_V;
            else tile = DIALOGUE_TILE_FILL;

            set_win_tiles(x, y, 1u, 1u, &tile);
            if (_cpu == CGB_TYPE) {
                VBK_REG = 1u;
                set_win_tiles(x, y, 1u, 1u, &attr);
                VBK_REG = 0u;
            }
        }
    }

    move_win(7u, 104u);
    SHOW_WIN;
}

void renderer_hide_dialog_box(void) {
    HIDE_WIN;
}

void renderer_draw_dialog_text(const char *text, uint8_t visible_chars) {
    uint8_t i;
    uint8_t line1[18];
    uint8_t line2[18];

    for (i = 0u; i != 18u; ++i) {
        line1[i] = DIALOGUE_FONT_BASE;
        line2[i] = DIALOGUE_FONT_BASE;
    }

    for (i = 0u; i != visible_chars && i != 36u; ++i) {
        if (i < 18u) line1[i] = dialogue_ui_tile_for_char(text[i]);
        else line2[i - 18u] = dialogue_ui_tile_for_char(text[i]);
    }

    set_win_tiles(1u, 1u, 18u, 1u, line1);
    set_win_tiles(1u, 3u, 18u, 1u, line2);
    if (_cpu == CGB_TYPE) {
        uint8_t attrs[18];
        for (i = 0u; i != 18u; ++i) attrs[i] = DIALOGUE_PALETTE;
        VBK_REG = 1u;
        set_win_tiles(1u, 1u, 18u, 1u, attrs);
        set_win_tiles(1u, 3u, 18u, 1u, attrs);
        VBK_REG = 0u;
    }
}

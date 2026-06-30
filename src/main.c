#include <gb/gb.h>
#include <stdint.h>

#include "assets/tileset_temp.h"
#include "dialogues/dialogue_system.h"
#include "entities/npc.h"
#include "entities/player.h"
#include "maps/map_defs.h"
#include "systems/map_system.h"
#include "systems/renderer.h"

static uint8_t previous_joy;
static uint8_t camera_meta_x;
static uint8_t camera_meta_y;
static uint16_t camera_x;
static uint16_t camera_y;

static uint16_t clamp_camera_axis(uint16_t player_px, uint8_t map_meta_size, uint8_t screen_px) {
    uint16_t map_px = (uint16_t)map_meta_size * META_SIZE;
    uint16_t target;

    if (map_px <= screen_px) return 0u;
    if (player_px + 8u <= (screen_px / 2u)) {
        target = 0u;
    } else {
        target = player_px + 8u - (screen_px / 2u);
    }
    if (target > map_px - screen_px) target = map_px - screen_px;
    return target;
}

static void update_camera(void) {
    camera_x = clamp_camera_axis(player.x, current_map->width, 160u);
    camera_y = clamp_camera_axis(player.y, current_map->height, 144u);
    camera_meta_x = (uint8_t)(camera_x / META_SIZE);
    camera_meta_y = (uint8_t)(camera_y / META_SIZE);

    renderer_set_camera((uint8_t)camera_x, (uint8_t)camera_y);
}

static void load_map_at(uint8_t map_id, uint8_t x, uint8_t y, Direction dir) {
    map_system_load(map_id);
    npc_load_for_current_map();
    player_spawn(x, y, dir);
    update_camera();
    renderer_draw_map(current_map, camera_meta_x, camera_meta_y);
}

void main(void) {
    DISPLAY_OFF;
    assets_load_temp();
    renderer_init();

    load_map_at(MAP_VILLAGE, maps_get(MAP_VILLAGE)->spawn_x, maps_get(MAP_VILLAGE)->spawn_y, maps_get(MAP_VILLAGE)->spawn_dir);

    while (1) {
        uint8_t joy = joypad();
        uint8_t pressed = joy & ~previous_joy;
        uint8_t redraw_map = 0u;

        if (dialogue_is_active()) {
            dialogue_update(pressed);
        } else {
            player_update(joy);
            npc_update();
            if (pressed & J_A) {
                uint8_t map_before = current_map->id;
                player_try_interact();
                if (current_map->id != map_before) {
                    redraw_map = 1u;
                }
            }
        }

        update_camera();
        if (dialogue_needs_redraw()) {
            redraw_map = 1u;
            dialogue_clear_redraw_flag();
        }
        if (redraw_map) renderer_draw_map(current_map, camera_meta_x, camera_meta_y);

        renderer_draw_player(player.x, player.y, camera_x, camera_y, player_sprite_frame());
        npc_draw(camera_x, camera_y);

        previous_joy = joy;
        wait_vbl_done();
    }
}

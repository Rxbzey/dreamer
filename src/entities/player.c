#include "entities/player.h"

#include <gb/gb.h>

#include "assets/asset_ids.h"
#include "dialogues/dialogue_system.h"
#include "entities/npc.h"
#include "systems/map_system.h"

Player player;

static uint8_t can_stand_at(uint16_t x, uint16_t y) {
    uint16_t left = x + 4u;
    uint16_t right = x + 11u;
    uint16_t top = y + 9u;
    uint16_t bottom = y + 15u;

    if (map_pixel_is_blocked(left, top)) return 0u;
    if (map_pixel_is_blocked(right, top)) return 0u;
    if (map_pixel_is_blocked(left, bottom)) return 0u;
    if (map_pixel_is_blocked(right, bottom)) return 0u;
    if (npc_blocks_box(left, top, right, bottom)) return 0u;

    return 1u;
}

void player_spawn(uint8_t meta_x, uint8_t meta_y, Direction dir) {
    player.x = (uint16_t)meta_x * META_SIZE;
    player.y = (uint16_t)meta_y * META_SIZE;
    player.dir = dir;
    player.anim_tick = 0u;
    player.anim_frame = 0u;
}

void player_update(uint8_t joy) {
    int8_t dx = 0;
    int8_t dy = 0;

    if (joy & J_LEFT) {
        dx = -1;
        player.dir = DIR_LEFT;
    } else if (joy & J_RIGHT) {
        dx = PLAYER_SPEED;
        player.dir = DIR_RIGHT;
    } else if (joy & J_UP) {
        dy = -1;
        player.dir = DIR_UP;
    } else if (joy & J_DOWN) {
        dy = PLAYER_SPEED;
        player.dir = DIR_DOWN;
    }

    if (dx || dy) {
        uint16_t next_x = player.x + dx;
        uint16_t next_y = player.y + dy;

        if (dx && can_stand_at(next_x, player.y)) player.x = next_x;
        if (dy && can_stand_at(player.x, next_y)) player.y = next_y;

        ++player.anim_tick;
        if (player.anim_tick >= 12u) {
            player.anim_tick = 0u;
            player.anim_frame ^= 1u;
        }
    } else {
        player.anim_frame = 0u;
    }
}

static void facing_tile(uint8_t *tx, uint8_t *ty) {
    uint16_t fx = player.x + 8u;
    uint16_t fy = player.y + 12u;

    if (player.dir == DIR_LEFT) fx -= META_SIZE;
    else if (player.dir == DIR_RIGHT) fx += META_SIZE;
    else if (player.dir == DIR_UP) fy -= META_SIZE;
    else fy += META_SIZE;

    *tx = (uint8_t)(fx / META_SIZE);
    *ty = (uint8_t)(fy / META_SIZE);
}

uint8_t player_try_interact(void) {
    uint8_t i;
    uint8_t tx;
    uint8_t ty;

    facing_tile(&tx, &ty);

    if (npc_try_dialogue(tx, ty)) return 1u;

    for (i = 0u; i != current_map->sign_count; ++i) {
        if (current_map->signs[i].x == tx && current_map->signs[i].y == ty) {
            dialogue_start(current_map->signs[i].dialog_id);
            return 1u;
        }
    }

    for (i = 0u; i != current_map->door_count; ++i) {
        if (current_map->doors[i].x == tx && current_map->doors[i].y == ty) {
            const DoorDef *door = &current_map->doors[i];
            map_system_load(door->dest_map);
            npc_load_for_current_map();
            player_spawn(door->dest_x, door->dest_y, (Direction)door->dest_dir);
            return 1u;
        }
    }

    return 0u;
}

uint8_t player_sprite_frame(void) {
    if (player.dir == DIR_UP) return player.anim_frame ? SPR_PLAYER_UP_1 : SPR_PLAYER_UP_0;
    if (player.dir == DIR_RIGHT) return player.anim_frame ? SPR_PLAYER_RIGHT_1 : SPR_PLAYER_RIGHT_0;
    if (player.dir == DIR_LEFT) return player.anim_frame ? SPR_PLAYER_LEFT_1 : SPR_PLAYER_LEFT_0;
    return player.anim_frame ? SPR_PLAYER_DOWN_1 : SPR_PLAYER_DOWN_0;
}

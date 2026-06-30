#include "entities/npc.h"

#include "config/game_config.h"
#include "dialogues/dialogue_system.h"
#include "entities/entity_defs.h"
#include "systems/map_system.h"
#include "systems/renderer.h"

typedef struct NPCState {
    const NPCDef *def;
    uint16_t x;
    uint16_t y;
    int8_t patrol_dir;
    uint8_t patrol_timer;
} NPCState;

static NPCState npcs[MAX_NPCS];
static uint8_t active_npcs;

void npc_load_for_current_map(void) {
    uint8_t i;
    active_npcs = current_map->npc_count;
    if (active_npcs > MAX_NPCS) active_npcs = MAX_NPCS;

    for (i = 0u; i != active_npcs; ++i) {
        npcs[i].def = &current_map->npcs[i];
        npcs[i].x = (uint16_t)npcs[i].def->x * META_SIZE;
        npcs[i].y = (uint16_t)npcs[i].def->y * META_SIZE;
        npcs[i].patrol_dir = 1;
        npcs[i].patrol_timer = 0u;
    }
}

void npc_update(void) {
    uint8_t i;
    for (i = 0u; i != active_npcs; ++i) {
        if (npcs[i].def->behavior == BEHAVIOR_PATROL_HORIZONTAL) {
            ++npcs[i].patrol_timer;
            if (npcs[i].patrol_timer >= 50u) {
                npcs[i].patrol_timer = 0u;
                npcs[i].patrol_dir = -npcs[i].patrol_dir;
            }
            npcs[i].x += npcs[i].patrol_dir;
        }
    }
}

void npc_draw(uint16_t camera_x, uint16_t camera_y) {
    uint8_t i;
    for (i = 0u; i != active_npcs; ++i) {
        renderer_draw_npc(NPC_OAM_BASE + i, npcs[i].x, npcs[i].y, camera_x, camera_y, npcs[i].def->sprite_asset);
    }
    renderer_hide_unused_sprites(NPC_OAM_BASE + active_npcs);
}

uint8_t npc_blocks_box(uint16_t left, uint16_t top, uint16_t right, uint16_t bottom) {
    uint8_t i;
    for (i = 0u; i != active_npcs; ++i) {
        uint16_t nl = npcs[i].x + 3u;
        uint16_t nt = npcs[i].y + 7u;
        uint16_t nr = npcs[i].x + 12u;
        uint16_t nb = npcs[i].y + 15u;

        if (left <= nr && right >= nl && top <= nb && bottom >= nt) return 1u;
    }
    return 0u;
}

uint8_t npc_try_dialogue(uint8_t tile_x, uint8_t tile_y) {
    uint8_t i;
    for (i = 0u; i != active_npcs; ++i) {
        if ((uint8_t)(npcs[i].x / META_SIZE) == tile_x && (uint8_t)(npcs[i].y / META_SIZE) == tile_y) {
            dialogue_start(npcs[i].def->dialog_id);
            return 1u;
        }
    }
    return 0u;
}

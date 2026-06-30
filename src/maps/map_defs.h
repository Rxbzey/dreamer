#ifndef MAP_DEFS_H
#define MAP_DEFS_H

#include <stdint.h>

#include "config/game_config.h"
#include "entities/entity_defs.h"

#define COLL_NONE 0u
#define COLL_BLOCK 1u

typedef enum MapId {
    MAP_VILLAGE = 0,
    MAP_HOUSE_01,
    MAP_HOUSE_02,
    MAP_HOUSE_03,
    MAP_COUNT
} MapId;

typedef struct MapDef {
    uint8_t id;
    const char *name;
    uint8_t width;
    uint8_t height;
    const uint8_t *tiles;
    const uint8_t *collision;
    const NPCDef *npcs;
    uint8_t npc_count;
    const DoorDef *doors;
    uint8_t door_count;
    const SignDef *signs;
    uint8_t sign_count;
    uint8_t spawn_x;
    uint8_t spawn_y;
    Direction spawn_dir;
} MapDef;

const MapDef *maps_get(uint8_t map_id);

#endif


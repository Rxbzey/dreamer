#include "systems/map_system.h"

#include "config/game_config.h"

const MapDef *current_map;

void map_system_load(uint8_t map_id) {
    current_map = maps_get(map_id);
}

uint8_t map_get_tile(uint8_t x, uint8_t y) {
    if (x >= current_map->width || y >= current_map->height) return 0u;
    return current_map->tiles[(uint16_t)y * current_map->width + x];
}

uint8_t map_is_blocked(uint8_t x, uint8_t y) {
    if (x >= current_map->width || y >= current_map->height) return 1u;
    return (current_map->collision[(uint16_t)y * current_map->width + x] & COLL_BLOCK) != 0u;
}

uint8_t map_pixel_is_blocked(uint16_t px, uint16_t py) {
    return map_is_blocked((uint8_t)(px / META_SIZE), (uint8_t)(py / META_SIZE));
}


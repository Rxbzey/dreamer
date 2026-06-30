#ifndef MAP_SYSTEM_H
#define MAP_SYSTEM_H

#include <stdint.h>

#include "maps/map_defs.h"

extern const MapDef *current_map;

void map_system_load(uint8_t map_id);
uint8_t map_get_tile(uint8_t x, uint8_t y);
uint8_t map_is_blocked(uint8_t x, uint8_t y);
uint8_t map_pixel_is_blocked(uint16_t px, uint16_t py);

#endif


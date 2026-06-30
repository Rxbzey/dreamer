#ifndef TILESET_TEMP_H
#define TILESET_TEMP_H

#include <stdint.h>
#include <gb/gb.h>

#define ART_TILE_BASE 128u
#define TEMP_SPRITE_TILE_COUNT 16u

typedef struct MetatileDef {
    uint8_t tl;
    uint8_t tr;
    uint8_t bl;
    uint8_t br;
    uint8_t palette;
} MetatileDef;

extern const MetatileDef temp_metatiles[];

void assets_load_temp(void);

#endif

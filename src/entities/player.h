#ifndef PLAYER_H
#define PLAYER_H

#include <stdint.h>

#include "config/game_config.h"

typedef struct Player {
    uint16_t x;
    uint16_t y;
    Direction dir;
    uint8_t anim_tick;
    uint8_t anim_frame;
} Player;

extern Player player;

void player_spawn(uint8_t meta_x, uint8_t meta_y, Direction dir);
void player_update(uint8_t joy);
uint8_t player_try_interact(void);
uint8_t player_sprite_frame(void);

#endif

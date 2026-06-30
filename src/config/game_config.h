#ifndef GAME_CONFIG_H
#define GAME_CONFIG_H

#include <stdint.h>

#define SCREEN_TILES_W 20u
#define SCREEN_TILES_H 18u
#define VIEW_META_W 10u
#define VIEW_META_H 9u
#define TILE_SIZE 8u
#define META_SIZE 16u

#define MAX_NPCS 6u
#define MAX_DIALOG_CHARS 54u
#define PLAYER_SPEED 1u

typedef enum Direction {
    DIR_DOWN = 0,
    DIR_UP,
    DIR_LEFT,
    DIR_RIGHT
} Direction;

#endif


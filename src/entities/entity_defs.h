#ifndef ENTITY_DEFS_H
#define ENTITY_DEFS_H

#include <stdint.h>

typedef enum EntityBehavior {
    BEHAVIOR_IDLE = 0,
    BEHAVIOR_PATROL_HORIZONTAL
} EntityBehavior;

typedef struct NPCDef {
    uint8_t x;
    uint8_t y;
    uint8_t sprite_asset;
    uint8_t dialog_id;
    EntityBehavior behavior;
} NPCDef;

typedef struct DoorDef {
    uint8_t x;
    uint8_t y;
    uint8_t dest_map;
    uint8_t dest_x;
    uint8_t dest_y;
    uint8_t dest_dir;
} DoorDef;

typedef struct SignDef {
    uint8_t x;
    uint8_t y;
    uint8_t dialog_id;
} SignDef;

#endif


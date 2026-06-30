#include "maps/map_defs.h"

#include "assets/asset_ids.h"
#include "dialogues/dialogue_data.h"

#define G MT_GRASS
#define P MT_PATH
#define T MT_TREE
#define F MT_FLOWER
#define R MT_ROCK
#define H MT_FENCE_H
#define V MT_FENCE_V
#define S MT_SIGN
#define W MT_WATER
#define RL MT_HOUSE_ROOF_L
#define RM MT_HOUSE_ROOF_M
#define RR MT_HOUSE_ROOF_R
#define WL MT_HOUSE_WALL_L
#define WM MT_HOUSE_WALL_M
#define WR MT_HOUSE_WALL_R
#define D MT_HOUSE_DOOR
#define O MT_FLOOR
#define X MT_WALL
#define U MT_RUG
#define B MT_BED
#define A MT_TABLE
#define Q MT_POT
#define H00 MT_HOUSE_00
#define H01 MT_HOUSE_01
#define H02 MT_HOUSE_02
#define H03 MT_HOUSE_03
#define H10 MT_HOUSE_10
#define H11 MT_HOUSE_11
#define H12 MT_HOUSE_12
#define H13 MT_HOUSE_13
#define H20 MT_HOUSE_20
#define H21 MT_HOUSE_21
#define H22 MT_HOUSE_22
#define H23 MT_HOUSE_23
#define H30 MT_HOUSE_30
#define H31 MT_HOUSE_31
#define H32 MT_HOUSE_32
#define H33 MT_HOUSE_33
#define H40 MT_HOUSE_40
#define H41 MT_HOUSE_41
#define H42 MT_HOUSE_42
#define H43 MT_HOUSE_43

#define C0 COLL_NONE
#define C1 COLL_BLOCK

static const uint8_t village_tiles[] = {
    T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,
    T,G,G,G,G,P,P,P,P,P,G,G,G,G,G,T,
    T,G,H00,H01,H02,H03,P,P,P,H00,H01,H02,H03,G,G,T,
    T,G,H10,H11,H12,H13,P,G,P,H10,H11,H12,H13,G,S,T,
    T,G,H20,H21,H22,H23,P,F,P,H20,H21,H22,H23,G,G,T,
    T,G,H30,H31,H32,H33,P,G,P,H30,H31,H32,H33,G,G,T,
    T,G,H40,H41,H42,H43,P,P,P,H40,H41,H42,H43,G,G,T,
    T,G,G,P,P,P,P,P,P,P,P,P,P,G,S,T,
    T,G,F,P,G,G,G,G,W,W,W,G,P,G,G,T,
    T,G,G,P,G,T,G,G,W,W,W,G,P,G,R,T,
    T,S,G,P,P,H00,H01,H02,H03,G,G,G,P,G,G,T,
    T,G,G,G,P,H10,H11,H12,H13,G,F,G,P,G,G,T,
    T,G,W,W,P,H20,H21,H22,H23,G,G,G,P,G,G,T,
    T,G,W,W,P,H30,H31,H32,H33,G,G,P,P,P,G,T,
    T,G,G,G,P,H40,H41,H42,H43,P,P,P,H,H,G,T,
    T,T,T,T,T,T,T,T,T,T,T,T,T,T,T,T
};

static const uint8_t village_collision[] = {
    C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C1,C1,C1,C1,C0,C0,C0,C1,C1,C1,C1,C0,C0,C1,
    C1,C0,C1,C1,C1,C1,C0,C0,C0,C1,C1,C1,C1,C0,C1,C1,
    C1,C0,C1,C1,C1,C1,C0,C0,C0,C1,C1,C1,C1,C0,C0,C1,
    C1,C0,C1,C1,C1,C1,C0,C0,C0,C1,C1,C1,C1,C0,C0,C1,
    C1,C0,C1,C0,C1,C1,C0,C0,C0,C1,C0,C1,C1,C0,C0,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C0,C1,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C1,C1,C1,C0,C0,C0,C0,C1,
    C1,C0,C0,C0,C0,C1,C0,C0,C1,C1,C1,C0,C0,C0,C1,C1,
    C1,C1,C0,C0,C0,C1,C1,C1,C1,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C0,C0,C0,C1,C1,C1,C1,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C1,C1,C0,C1,C1,C1,C1,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C1,C1,C0,C1,C1,C1,C1,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C0,C0,C0,C1,C0,C1,C1,C0,C0,C0,C1,C1,C0,C1,
    C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,C1
};

static const uint8_t house_tiles[] = {
    X,X,X,X,X,X,X,X,X,X,
    X,O,O,O,O,O,O,O,O,X,
    X,O,B,B,O,O,A,A,O,X,
    X,O,B,B,O,O,A,A,O,X,
    X,O,O,O,O,O,O,O,O,X,
    X,O,Q,O,O,O,O,Q,O,X,
    X,O,O,O,O,O,O,O,O,X,
    X,O,O,O,O,U,U,O,O,X,
    X,X,X,X,X,U,U,X,X,X
};

static const uint8_t house_collision[] = {
    C1,C1,C1,C1,C1,C1,C1,C1,C1,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C1,C1,C0,C0,C1,C1,C0,C1,
    C1,C0,C1,C1,C0,C0,C1,C1,C0,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C1,C0,C0,C0,C0,C1,C0,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C1,
    C1,C0,C0,C0,C0,C0,C0,C0,C0,C1,
    C1,C1,C1,C1,C1,C1,C1,C1,C1,C1
};

static const NPCDef village_npcs[] = {
    { 7, 7, SPR_NPC_ELDER, DLG_ELDER, BEHAVIOR_IDLE },
    { 12, 8, SPR_NPC_MERCHANT, DLG_MERCHANT, BEHAVIOR_IDLE },
    { 3, 9, SPR_NPC_CHILD, DLG_CHILD, BEHAVIOR_PATROL_HORIZONTAL },
    { 13, 13, SPR_NPC_VILLAGER, DLG_VILLAGER, BEHAVIOR_IDLE }
};

static const NPCDef house_npcs[] = {
    { 4, 5, SPR_NPC_VILLAGER, DLG_HOUSE_OWNER, BEHAVIOR_IDLE }
};

static const DoorDef village_doors[] = {
    { 3, 6, MAP_HOUSE_01, 5, 7, DIR_DOWN },
    { 10, 6, MAP_HOUSE_02, 5, 7, DIR_DOWN },
    { 6, 14, MAP_HOUSE_03, 5, 7, DIR_DOWN }
};

static const DoorDef house_01_doors[] = {
    { 5, 8, MAP_VILLAGE, 3, 7, DIR_DOWN },
    { 6, 8, MAP_VILLAGE, 3, 7, DIR_DOWN }
};

static const DoorDef house_02_doors[] = {
    { 5, 8, MAP_VILLAGE, 10, 7, DIR_DOWN },
    { 6, 8, MAP_VILLAGE, 10, 7, DIR_DOWN }
};

static const DoorDef house_03_doors[] = {
    { 5, 8, MAP_VILLAGE, 6, 13, DIR_DOWN },
    { 6, 8, MAP_VILLAGE, 6, 13, DIR_DOWN }
};

static const SignDef village_signs[] = {
    { 14, 3, DLG_SIGN_WELCOME },
    { 14, 7, DLG_SIGN_EMPTY },
    { 1, 10, DLG_SIGN_EMPTY }
};

static const SignDef house_signs[] = {
    { 6, 2, DLG_TABLE }
};

static const MapDef map_table[MAP_COUNT] = {
    { MAP_VILLAGE, "Aldea Brisa", 16, 16, village_tiles, village_collision, village_npcs, 4, village_doors, 3, village_signs, 3, 8, 9, DIR_DOWN },
    { MAP_HOUSE_01, "Casa Oeste", 10, 9, house_tiles, house_collision, house_npcs, 1, house_01_doors, 2, house_signs, 1, 5, 7, DIR_DOWN },
    { MAP_HOUSE_02, "Casa Este", 10, 9, house_tiles, house_collision, house_npcs, 1, house_02_doors, 2, house_signs, 1, 5, 7, DIR_DOWN },
    { MAP_HOUSE_03, "Casa Sur", 10, 9, house_tiles, house_collision, house_npcs, 1, house_03_doors, 2, house_signs, 1, 5, 7, DIR_DOWN }
};

const MapDef *maps_get(uint8_t map_id) {
    if (map_id >= MAP_COUNT) return &map_table[MAP_VILLAGE];
    return &map_table[map_id];
}

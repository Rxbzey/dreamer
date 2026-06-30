#ifndef NPC_H
#define NPC_H

#include <stdint.h>

void npc_load_for_current_map(void);
void npc_update(void);
void npc_draw(uint16_t camera_x, uint16_t camera_y);
uint8_t npc_blocks_box(uint16_t left, uint16_t top, uint16_t right, uint16_t bottom);
uint8_t npc_try_dialogue(uint8_t tile_x, uint8_t tile_y);

#endif

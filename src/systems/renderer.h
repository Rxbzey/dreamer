#ifndef RENDERER_H
#define RENDERER_H

#include <stdint.h>

#include "maps/map_defs.h"

#define PLAYER_OAM_BASE 0u
#define NPC_OAM_BASE 4u

void renderer_init(void);
void renderer_draw_map(const MapDef *map, uint8_t cam_meta_x, uint8_t cam_meta_y);
void renderer_set_camera(uint8_t camera_x, uint8_t camera_y);
void renderer_draw_player(uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t frame);
void renderer_draw_npc(uint8_t sprite_id, uint16_t world_x, uint16_t world_y, uint16_t camera_x, uint16_t camera_y, uint8_t sprite_tile);
void renderer_hide_unused_sprites(uint8_t first_sprite);
void renderer_show_dialog_box(void);
void renderer_hide_dialog_box(void);
void renderer_draw_dialog_text(const char *text, uint8_t visible_chars);

#endif

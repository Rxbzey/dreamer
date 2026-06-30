#ifndef DIALOGUE_SYSTEM_H
#define DIALOGUE_SYSTEM_H

#include <stdint.h>

void dialogue_start(uint8_t dialogue_id);
void dialogue_update(uint8_t pressed);
uint8_t dialogue_is_active(void);
uint8_t dialogue_needs_redraw(void);
void dialogue_clear_redraw_flag(void);

#endif


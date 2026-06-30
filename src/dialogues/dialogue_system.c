#include "dialogues/dialogue_system.h"

#include <gb/gb.h>
#include <string.h>

#include "dialogues/dialogue_data.h"
#include "systems/renderer.h"

static const char *active_text;
static uint8_t active;
static uint8_t visible_chars;
static uint8_t total_chars;
static uint8_t text_tick;
static uint8_t needs_redraw;

static void draw_visible_text(void) {
    renderer_draw_dialog_text(active_text, visible_chars);
}

void dialogue_start(uint8_t dialogue_id) {
    active_text = dialogue_get_text(dialogue_id);
    total_chars = (uint8_t)strlen(active_text);
    if (total_chars > 36u) total_chars = 36u;
    visible_chars = 0u;
    text_tick = 0u;
    active = 1u;
    needs_redraw = 0u;
    renderer_show_dialog_box();
    draw_visible_text();
}

void dialogue_update(uint8_t pressed) {
    if (!active) return;

    if (pressed & J_A) {
        if (visible_chars < total_chars) {
            visible_chars = total_chars;
            draw_visible_text();
        } else {
            active = 0u;
            needs_redraw = 0u;
            renderer_hide_dialog_box();
        }
        return;
    }

    ++text_tick;
    if (text_tick >= 3u && visible_chars < total_chars) {
        text_tick = 0u;
        ++visible_chars;
        draw_visible_text();
    }
}

uint8_t dialogue_is_active(void) {
    return active;
}

uint8_t dialogue_needs_redraw(void) {
    return needs_redraw;
}

void dialogue_clear_redraw_flag(void) {
    needs_redraw = 0u;
}

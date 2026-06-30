#ifndef DIALOGUE_DATA_H
#define DIALOGUE_DATA_H

#include <stdint.h>

typedef enum DialogueId {
    DLG_ELDER = 0,
    DLG_MERCHANT,
    DLG_CHILD,
    DLG_VILLAGER,
    DLG_SIGN_WELCOME,
    DLG_SIGN_EMPTY,
    DLG_HOUSE_OWNER,
    DLG_TABLE,
    DLG_COUNT
} DialogueId;

const char *dialogue_get_text(uint8_t dialogue_id);

#endif


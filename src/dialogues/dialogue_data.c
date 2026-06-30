#include "dialogues/dialogue_data.h"

static const char text_elder[] = "Anciano: La aldea ya respira. Luego vendran mazmorras.";
static const char text_merchant[] = "Comerciante: Mis cajas seran una tienda cuando haya inventario.";
static const char text_child[] = "Nino: Puedo patrullar. Pequeno, pero con futuro.";
static const char text_villager[] = "Aldeano: Las puertas no saben de casas, solo de destinos.";
static const char text_sign_welcome[] = "Cartel: Aldea Brisa. Prototipo RPG GBC.";
static const char text_sign_empty[] = "Cartel: Terreno reservado para futuras expansiones.";
static const char text_house_owner[] = "Vecino: Este interior es otro mapa independiente.";
static const char text_table[] = "Mesa: Un mueble temporal con colision propia.";

static const char *const dialogues[DLG_COUNT] = {
    text_elder,
    text_merchant,
    text_child,
    text_villager,
    text_sign_welcome,
    text_sign_empty,
    text_house_owner,
    text_table
};

const char *dialogue_get_text(uint8_t dialogue_id) {
    if (dialogue_id >= DLG_COUNT) return "";
    return dialogues[dialogue_id];
}


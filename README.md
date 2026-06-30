# Aldea GBC RPG

Base modular para un RPG top-down estilo Zelda clasico de Game Boy Color usando GBDK-2020 y C.

## Estado actual

- Aldea exterior jugable.
- Movimiento en 4 direcciones.
- Metatiles de 16x16 compuestos por tiles reales de 8x8.
- Tileset exterior inspirado en Pokemon Crystal: pasto, camino, arboles, agua y casas de piedra/barro tipo Judea antigua.
- Colisiones por mapa.
- NPCs con dialogo.
- Caja de dialogo fija en la capa WINDOW, estilo RPG de Game Boy.
- Casas con interiores independientes.
- Puertas genericas con mapa destino y posicion destino.
- Assets temporales desacoplados mediante identificadores.

## Compilar

Instala GBDK-2020 y ejecuta:

```sh
make GBDK_HOME=/ruta/a/gbdk
```

La ROM se genera en:

```text
build/aldea_gbc.gbc
```

## Reemplazar sprites

El jugador ya usa metasprites de 16x16 preparados para personajes tipo RPG de GBC.
El asset actual viene de:

```text
src/assets/source/red_player_16.png
```

Ese PNG contiene 8 frames de 16x16 en este orden:

```text
down_0, down_1, up_0, up_1, right_0, right_1, left_0, left_1
```

Se convierte a GBDK con:

```sh
~/Downloads/gbdk/bin/png2asset src/assets/source/red_player_16.png -c red_player -sw 16 -sh 16 -spr8x16 -keep_palette_order -max_palettes 1 -o src/assets/red_player.c
```

El motor no usa rutas del atlas original. Solo carga los IDs y frames declarados en `src/assets/asset_ids.h`.
Para reemplazar el personaje, conserva el mismo orden de frames y regenera `src/assets/red_player.c`.

## Controles

- Cruceta: mover.
- A: interactuar, hablar, entrar o salir.

## Estructura

```text
src/
  assets/      tiles, sprites temporales e identificadores
  audio/       reservado
  config/      constantes globales
  dialogues/   datos y sistema de dialogos
  entities/    jugador y NPCs
  maps/        datos de mapas
  save/        reservado
  systems/     render, mapa y colisiones
```
# dreamer

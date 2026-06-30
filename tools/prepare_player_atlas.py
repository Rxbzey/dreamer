#!/usr/bin/env python3
"""Prepare a x2 RPG character atlas for GBDK png2asset.

The output sheet is 8 frames of 16x16:
down_0, down_1, up_0, up_1, right_0, right_1, left_0, left_1.
"""

from pathlib import Path
import argparse

from PIL import Image


FRAME_CELLS = (
    (0, 0),
    (16, 0),
    (64, 0),
    (80, 0),
    (192, 0),
    (208, 0),
    (128, 0),
    (144, 0),
)


def normalize_frame(frame: Image.Image) -> Image.Image:
    """Keep atlas alpha intact and normalize opaque outline pixels."""
    pixels = frame.load()
    width, height = frame.size

    for y in range(height):
        for x in range(width):
            r, g, b, a = pixels[x, y]
            if a == 0:
                pixels[x, y] = (0, 0, 0, 0)
            elif (r, g, b) in ((0, 0, 0), (0, 0, 1)):
                pixels[x, y] = (36, 28, 28, a)

    return frame


def to_indexed_sprite_sheet(sheet: Image.Image) -> Image.Image:
    indexed = Image.new("P", sheet.size, 0)
    indexed.putpalette(
        [
            0, 0, 0,      # 0: hardware-transparent sprite color
            36, 28, 28,   # 1: dark outline
            248, 64, 32,  # 2: red
            245, 150, 79, # 3: light orange
        ] + [0, 0, 0] * 252
    )
    indexed.info["transparency"] = 0

    pixels = sheet.load()
    out = indexed.load()
    for y in range(sheet.height):
        for x in range(sheet.width):
            r, g, b, a = pixels[x, y]
            if a == 0:
                out[x, y] = 0
            elif (r, g, b) == (36, 28, 28):
                out[x, y] = 1
            elif abs(r - 248) + abs(g - 64) + abs(b - 32) < abs(r - 245) + abs(g - 150) + abs(b - 79):
                out[x, y] = 2
            else:
                out[x, y] = 3

    return indexed


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("atlas", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    atlas = Image.open(args.atlas).convert("RGBA")
    small = atlas.resize((atlas.width // 2, atlas.height // 2), Image.Resampling.NEAREST)
    sheet = Image.new("RGBA", (16 * len(FRAME_CELLS), 16), (0, 0, 0, 0))
    for index, (x, y) in enumerate(FRAME_CELLS):
        frame = normalize_frame(small.crop((x, y, x + 16, y + 16)))
        sheet.alpha_composite(frame, (index * 16, 0))

    args.output.parent.mkdir(parents=True, exist_ok=True)
    to_indexed_sprite_sheet(sheet).save(args.output)


if __name__ == "__main__":
    main()

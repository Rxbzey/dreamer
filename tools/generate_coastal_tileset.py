from pathlib import Path
from PIL import Image, ImageDraw


ROOT = Path(__file__).resolve().parents[1]
ATLAS_PATH = ROOT / "src/assets/atlas/atlas x1.png"
OUT_C = ROOT / "src/assets/coastal_tileset.c"
OUT_H = ROOT / "src/assets/coastal_tileset.h"
SOURCE_DIR = ROOT / "src/assets/source"

PALETTES = [
    [(216, 248, 216), (176, 248, 80), (96, 200, 8), (40, 112, 0)],
    [(216, 248, 216), (176, 248, 80), (184, 184, 248), (96, 200, 8)],
    [(216, 248, 216), (184, 184, 248), (144, 152, 248), (107, 99, 255)],
    [(216, 248, 216), (136, 152, 176), (56, 88, 120), (58, 58, 58)],
    [(216, 248, 216), (248, 152, 0), (216, 80, 40), (58, 58, 58)],
    [(216, 248, 216), (136, 152, 176), (72, 72, 64), (58, 58, 58)],
    [(216, 248, 216), (248, 152, 0), (144, 48, 0), (58, 58, 58)],
]

PAL_GRASS = 0
PAL_LIGHT = 1
PAL_WATER = 2
PAL_STONE = 3
PAL_ROOF = 4
PAL_WALL = 5
PAL_WOOD = 6


def crop(atlas, x, y, bg=None):
    tile = atlas.crop((x, y, x + 16, y + 16)).convert("RGBA")
    if bg is not None:
        base = bg.copy()
        pixels = []
        for src_px, bg_px in zip(tile.getdata(), base.getdata()):
            if src_px[3] == 0 or src_px[:3] == (0, 0, 0):
                pixels.append(bg_px)
            else:
                pixels.append(src_px)
        base.putdata(pixels)
        return base
    return tile


def nearest(color, palette):
    r, g, b = color[:3]
    best_i = 0
    best_d = 999999
    for i, (pr, pg, pb) in enumerate(palette):
        d = (r - pr) * (r - pr) + (g - pg) * (g - pg) + (b - pb) * (b - pb)
        if d < best_d:
            best_d = d
            best_i = i
    return best_i


def quantize_indices(img, palette_id):
    palette = PALETTES[palette_id]
    indexed = []
    for px in img.convert("RGBA").getdata():
        if px[3] == 0:
            indexed.append(0)
        else:
            indexed.append(nearest(px, palette))
    return indexed


def tile_bytes(indexed, x0, y0):
    out = []
    for y in range(8):
        lo = 0
        hi = 0
        for x in range(8):
            value = indexed[(y0 + y) * 16 + (x0 + x)] & 3
            bit = 7 - x
            lo |= (value & 1) << bit
            hi |= ((value >> 1) & 1) << bit
        out.extend([lo, hi])
    return tuple(out)


def render_metatile(indexed, palette_id):
    img = Image.new("RGBA", (16, 16))
    pal = PALETTES[palette_id]
    img.putdata([pal[i] + (255,) for i in indexed])
    return img


def draw_fence(horizontal=True):
    img = Image.new("RGBA", (16, 16), PALETTES[PAL_GRASS][0] + (255,))
    d = ImageDraw.Draw(img)
    dark = PALETTES[PAL_WOOD][3]
    mid = PALETTES[PAL_WOOD][2]
    if horizontal:
        d.rectangle((0, 6, 15, 8), fill=dark)
        d.rectangle((0, 9, 15, 11), fill=mid)
        for x in (2, 10):
            d.rectangle((x, 3, x + 2, 14), fill=dark)
    else:
        d.rectangle((6, 0, 8, 15), fill=dark)
        d.rectangle((9, 0, 11, 15), fill=mid)
        for y in (2, 10):
            d.rectangle((3, y, 14, y + 2), fill=dark)
    return img


def draw_sign():
    img = Image.new("RGBA", (16, 16), PALETTES[PAL_GRASS][0] + (255,))
    d = ImageDraw.Draw(img)
    dark = PALETTES[PAL_WOOD][3]
    mid = PALETTES[PAL_WOOD][2]
    light = PALETTES[PAL_WOOD][1]
    d.rectangle((3, 2, 12, 8), fill=light)
    d.rectangle((3, 2, 12, 8), outline=dark)
    d.rectangle((7, 9, 8, 15), fill=mid)
    return img


def make_preview(metatiles, rendered):
    strip = Image.new("RGBA", (len(metatiles) * 16, 16), (0, 0, 0, 0))
    for i, (name, _, _) in enumerate(metatiles):
        strip.paste(rendered[name], (i * 16, 0))
    strip.resize((strip.width * 2, 32), Image.Resampling.NEAREST).save(
        SOURCE_DIR / "coastal_metatiles_clean_preview.png"
    )

    house = Image.new("RGBA", (64, 80), (0, 0, 0, 0))
    for row in range(5):
        for col in range(4):
            house.paste(rendered[f"MT_HOUSE_{row}{col}"], (col * 16, row * 16))
    house.resize((128, 160), Image.Resampling.NEAREST).save(
        SOURCE_DIR / "coastal_house_4x5_clean_preview.png"
    )


def main():
    SOURCE_DIR.mkdir(parents=True, exist_ok=True)
    atlas = Image.open(ATLAS_PATH).convert("RGBA")
    grass_bg = crop(atlas, 176, 112)
    pale_bg = crop(atlas, 208, 112)

    metatiles = [
        ("MT_GRASS", crop(atlas, 176, 112), PAL_GRASS),
        ("MT_PATH", crop(atlas, 208, 112), PAL_LIGHT),
        ("MT_TREE", crop(atlas, 112, 160, grass_bg), PAL_GRASS),
        ("MT_FLOWER", crop(atlas, 160, 128, grass_bg), PAL_LIGHT),
        ("MT_ROCK", crop(atlas, 224, 32, grass_bg), PAL_STONE),
        ("MT_FENCE_H", draw_fence(True), PAL_WOOD),
        ("MT_FENCE_V", draw_fence(False), PAL_WOOD),
        ("MT_SIGN", draw_sign(), PAL_WOOD),
        ("MT_WATER", crop(atlas, 16, 160), PAL_WATER),
        ("MT_HOUSE_ROOF_L", crop(atlas, 176, 192, grass_bg), PAL_ROOF),
        ("MT_HOUSE_ROOF_M", crop(atlas, 192, 192, grass_bg), PAL_ROOF),
        ("MT_HOUSE_ROOF_R", crop(atlas, 208, 192, grass_bg), PAL_ROOF),
        ("MT_HOUSE_WALL_L", crop(atlas, 176, 224, grass_bg), PAL_WALL),
        ("MT_HOUSE_WALL_M", crop(atlas, 192, 224, grass_bg), PAL_WALL),
        ("MT_HOUSE_WALL_R", crop(atlas, 208, 224, grass_bg), PAL_WALL),
        ("MT_HOUSE_DOOR", crop(atlas, 192, 240, grass_bg), PAL_WOOD),
        ("MT_FLOOR", crop(atlas, 176, 208, pale_bg), PAL_WOOD),
        ("MT_WALL", crop(atlas, 176, 224, pale_bg), PAL_WALL),
        ("MT_RUG", crop(atlas, 16, 176), PAL_WATER),
        ("MT_BED", crop(atlas, 208, 224, pale_bg), PAL_WALL),
        ("MT_TABLE", crop(atlas, 208, 208, pale_bg), PAL_WOOD),
        ("MT_POT", crop(atlas, 224, 208, pale_bg), PAL_WOOD),
    ]

    for row, y in enumerate(range(176, 256, 16)):
        for col, x in enumerate(range(176, 240, 16)):
            palette = PAL_ROOF if row <= 2 else (PAL_WOOD if row == 4 else PAL_WALL)
            metatiles.append((f"MT_HOUSE_{row}{col}", crop(atlas, x, y, grass_bg), palette))

    tile_ids = {}
    tile_data = []
    rendered = {}
    c_metas = []

    for name, img, pal in metatiles:
        indexed = quantize_indices(img, pal)
        rendered[name] = render_metatile(indexed, pal)
        ids = []
        for x, y in ((0, 0), (8, 0), (0, 8), (8, 8)):
            data = tile_bytes(indexed, x, y)
            if data not in tile_ids:
                tile_ids[data] = len(tile_data)
                tile_data.append(data)
            ids.append(tile_ids[data])
        c_metas.append((name, ids, pal))

    if len(tile_data) > 128:
        raise RuntimeError(f"too many background tiles: {len(tile_data)}")

    make_preview(metatiles, rendered)

    with OUT_H.open("w") as f:
        f.write("#ifndef COASTAL_TILESET_H\n")
        f.write("#define COASTAL_TILESET_H\n\n")
        f.write("#include <stdint.h>\n")
        f.write("#include <gb/cgb.h>\n\n")
        f.write('#include "assets/tileset_temp.h"\n\n')
        f.write(f"#define COASTAL_BKG_TILE_COUNT {len(tile_data)}u\n")
        f.write(f"#define COASTAL_BKG_PALETTE_COUNT {len(PALETTES)}u\n\n")
        f.write("extern const uint8_t coastal_bkg_tiles[];\n")
        f.write("extern const UWORD coastal_bkg_palettes[];\n\n")
        f.write("#endif\n")

    with OUT_C.open("w") as f:
        f.write('#include "assets/coastal_tileset.h"\n')
        f.write('#include "assets/asset_ids.h"\n\n')
        f.write("#define A(n) (ART_TILE_BASE + (n))\n\n")
        f.write("const uint8_t coastal_bkg_tiles[] = {\n")
        for data in tile_data:
            f.write("    " + ",".join(f"0x{b:02x}" for b in data) + ",\n")
        f.write("};\n\n")
        f.write("const MetatileDef temp_metatiles[MT_COUNT] = {\n")
        for name, ids, pal in c_metas:
            f.write(
                f"    {{ A({ids[0]}u), A({ids[1]}u), A({ids[2]}u), A({ids[3]}u), {pal}u }}, /* {name} */\n"
            )
        f.write("};\n\n")
        f.write("const UWORD coastal_bkg_palettes[] = {\n")
        for palette in PALETTES:
            f.write("    ")
            f.write(", ".join(f"RGB8({r},{g},{b})" for r, g, b in palette))
            f.write(",\n")
        f.write("};\n")

    print(f"generated {len(tile_data)} unique 8x8 tiles from {ATLAS_PATH.name}")
    print(SOURCE_DIR / "coastal_metatiles_clean_preview.png")
    print(SOURCE_DIR / "coastal_house_4x5_clean_preview.png")


if __name__ == "__main__":
    main()

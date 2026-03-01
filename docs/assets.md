# Asset Specifications

All source art lives in `res/`. PNG files must be **indexed-colour** (palette mode) to be accepted by SGDK's rescomp tool.

---

## Hardware Constraints (applies to all assets)

| Rule | Detail |
|------|--------|
| Palettes | 4 palettes × 16 colours = 64 on-screen colours total |
| Palette index 0 | Always transparent for sprites — leave it black / unused |
| Tile grid | All art must align to an 8 × 8 px grid |
| No alpha | Pixels are fully opaque or fully transparent (index 0 only) |
| Max sprite width | 32 px (4 tiles) per SGDK hardware sprite |
| Colour depth | 9-bit VDP colour (RGB333 — 8 steps per channel) |

---

## player.png

| Property | Value |
|----------|-------|
| File | `res/player.png` |
| Canvas size | **32 × 128 px** |
| Frame size | **32 × 32 px** |
| Frame count | **4** (arranged top-to-bottom, one column) |
| Palette | PAL0 (palette index 0 = transparent) |
| Colour mode | Indexed, 16 colours max |

### Frame layout

```
y =   0 ┌────────────┐
         │  Frame 0   │  idle / landing squish
y =  32 ├────────────┤
         │  Frame 1   │  walk A — foot back
y =  64 ├────────────┤
         │  Frame 2   │  walk B — foot forward
y =  96 ├────────────┤
         │  Frame 3   │  airborne (jump & fall)
y = 128 └────────────┘
```

### Notes

- Frame 0 doubles as both the **idle** and **landing squish** frame. Make it look slightly squished vertically (or add a squish-specific version — but with only 4 frames, reuse is practical).
- The sprite is flipped horizontally at runtime (`SPR_setHFlip`) — draw only the **right-facing** version.
- Walk frames should have clearly different foot positions so the alternation reads clearly at 8-frame intervals.

---

## ground_tiles.png

| Property | Value |
|----------|-------|
| File | `res/ground_tiles.png` |
| Canvas size | **128 × 8 px** |
| Tile size | **8 × 8 px** |
| Tile count | **16 tiles** in a single horizontal row |
| Palette | PAL0 or PAL1 |
| Colour mode | Indexed, 16 colours max |

### Suggested tile assignments

| Tile index | Content |
|-----------|---------|
| 0 | Solid ground — centre fill |
| 1 | Ground — top edge (grass / stone cap) |
| 2 | Ground — left corner cap |
| 3 | Ground — right corner cap |
| 4–15 | Variations: dirt, stone, crumble, etc. (expand later) |

### Notes

- Tile 0 in the tileset is **not** the VDP transparent tile — that is VDP tile index 0 globally. Rescomp allocates VRAM sequentially so plan palette index 0 as transparent for sprites only.
- The tileset is loaded with `TILESET til_ground` and drawn via `VDP_setTileMapXY` or `VDP_drawBGTilemap`.

---

## bg.png

| Property | Value |
|----------|-------|
| File | `res/bg.png` |
| Canvas size | **320 × 224 px** |
| Palette | PAL2 (leaves PAL0/PAL1 free for player and tiles) |
| Colour mode | Indexed, 16 colours max |

### Notes

- Declared as `IMAGE img_bg` in `resources.res` — rescomp generates a tileset + tilemap + palette bundle automatically.
- 320 × 224 is the full Mega Drive display at 320-wide mode (40 × 28 tiles).
- Keep the background simple: solid sky gradient or a static mountain/cloud layer. Complex backgrounds eat palette entries and VRAM tiles quickly.
- The 16-colour palette for `bg.png` should **not** overlap with critical sprite colours. Use PAL2 so it's completely isolated.

---

## Recommended Tooling

| Task | Tool |
|------|------|
| Pixel art creation | [Aseprite](https://www.aseprite.org/) — exports indexed PNG natively |
| Palette management | Aseprite palette editor or [Tilemancer](https://led.itch.io/tilemancer) |
| Verify indexed mode | `file res/player.png` → should say `PNG image data ... 8-bit colormap` |
| Check palette size | Aseprite → Palette → ensure ≤ 16 colours per sheet |

### Converting an existing PNG to indexed with ImageMagick

```bash
# Convert to 16-colour indexed PNG using dithering
convert input.png -colors 16 -type Palette PNG8:output.png
```

> Note: Auto-quantisation rarely produces game-ready palettes. Always hand-tune in Aseprite after conversion.

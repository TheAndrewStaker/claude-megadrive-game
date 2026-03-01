// resources.res — rescomp asset declarations
// All PNG files live in res/ alongside this file.
// Run `make` (via Docker) to generate resources.h / resources.c.

// ── Player spritesheet ──────────────────────────────────────────────────────
// player.png  : 32 × 128 px, 4 frames of 32 × 32 arranged top-to-bottom
//   frame 0   : idle / landing squish
//   frame 1   : walk A
//   frame 2   : walk B
//   frame 3   : airborne (jump & fall)
//
// SPRITE <id> "<file>" <tile_w> <tile_h> <compression> <time_between_frames>
//   tile_w / tile_h in 8-px tiles → 32px = 4 tiles
//   time = 0  → manual frame control (SPR_setFrame)
SPRITE spr_player "player.png" 4 4 NONE 0

// ── Ground tileset ──────────────────────────────────────────────────────────
// ground_tiles.png : 128 × 8 px — a single row of 16 distinct 8×8 tiles.
// Use with VDP_setTileMapXY / VDP_drawBGTilemap to build the ground strip.
TILESET til_ground "ground_tiles.png" NONE NONE

// ── Background image ────────────────────────────────────────────────────────
// bg.png : 320 × 224 px — full-screen sky / background.
// IMAGE type bundles tileset + tilemap + palette into one resource.
IMAGE img_bg "bg.png" NONE

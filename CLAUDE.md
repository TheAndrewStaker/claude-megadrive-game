# Project: [Your Game Name]
Sega Mega Drive homebrew platformer built with SGDK.

## Toolchain
- SGDK via Docker: `ghcr.io/stephane-d/sgdk`
- Build: `docker compose run build` (or `docker run --rm -v "$(pwd)":/src ghcr.io/stephane-d/sgdk make -f /sgdk/makefile.gen`)
- Output: `out/rom.bin` → MegaEverdrive Pro SD card
- Emulator for testing: Blastem

## Project Structure
- `src/main.c` — main game loop, physics, input, animation
- `res/resources.res` — rescomp asset declarations
- `res/` — all PNG assets (indexed color)
- `out/rom.bin` — compiled ROM

## Hardware Constraints (never forget these)
- 4 palettes × 16 colors = 64 colors total on screen
- Palette index 0 = transparent for sprites
- All sprites must be multiples of 8px (max 32px wide)
- No alpha blending — pixels are fully opaque or fully transparent
- Tiles are 8×8px — all art must align to 8px grid
- fix16 type for all physics values — use FIX16() macro

## Physics Constants (src/main.c)
- GRAVITY 0.35
- JUMP_FORCE -7.5
- WALK_SPEED 2.5
- MAX_FALL_SPEED 8.0
- GROUND_Y 160
- LAND_ANIM_DURATION 8

## Current State
- [x] Player walk, jump, fall, land with squish
- [x] Ground collision
- [x] Sprite flip on direction change
- [ ] PNG assets created
- [ ] First successful ROM build

## Coding Conventions
- All physics in fix16 — never raw floats
- One .c file per system (player.c, enemy.c etc) as project grows
- Comments on every hardware register interaction
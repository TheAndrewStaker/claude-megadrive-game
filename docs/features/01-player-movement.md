# Player Movement

**File:** `src/main.c`
**Status:** implemented — awaiting PNG assets for first ROM build

---

## Controls

| Input | Action |
|-------|--------|
| D-Pad Left / Right | Walk |
| A, B, or C | Jump (edge-triggered — must release & press again to re-jump) |

---

## Physics Constants

Defined at the top of `src/main.c` as `#define` macros using the `FIX16()` macro so every value is a compile-time fixed-point literal.

| Constant | Value | Notes |
|----------|-------|-------|
| `GRAVITY` | 0.35 | Added to `vy` every frame while airborne |
| `JUMP_FORCE` | −7.5 | Set as initial `vy` on jump (negative = up) |
| `WALK_SPEED` | 2.5 | Subtracted/added to `x` each frame while held |
| `MAX_FALL_SPEED` | 8.0 | `vy` is clamped here — prevents tunnelling |
| `GROUND_Y` | 160 px | Pixel row of the ground surface |
| `LAND_ANIM_DURATION` | 8 frames | Duration of the landing squish hold |

---

## State Machine

```
         hold left/right
ST_IDLE ──────────────────► ST_WALK
   ▲                            ▲
   │ release                    │ release
   │                            │
   └──────────── ST_LAND ───────┘
                    ▲
            land_timer → 0
                    │
   ┌────────────────┘
   │ A/B/C pressed
   ▼
ST_AIR (both rising and falling)
```

States:

- **ST_IDLE** — standing still, `FRAME_IDLE` (frame 0)
- **ST_WALK** — moving horizontally, alternates `FRAME_WALK_A` / `FRAME_WALK_B` (frames 1↔2) every `WALK_FRAME_DURATION` game frames
- **ST_AIR** — airborne (jump or fall), `FRAME_AIR` (frame 3)
- **ST_LAND** — squish on landing, `FRAME_IDLE` held for `LAND_ANIM_DURATION` frames before transitioning to idle or walk

---

## Sprite Flip

`SPR_setHFlip(spr, !p.facing_right)` is called every draw frame. The flip flag is updated whenever the player presses left or right — it persists in `p.facing_right` so the sprite keeps facing the last direction when idle or airborne.

---

## Ground Collision

The player sprite is 32 × 32 px. Ground contact is detected by checking the sprite's **top-left y** against `GROUND_Y − 32` so the sprite's bottom edge aligns with `GROUND_Y`:

```
  p.y  →  ┌──────────┐
           │  sprite  │  32 px
GROUND_Y → └──────────┘
```

The collision simply clamps `p.y` to `FIX16(GROUND_Y - 32)` and zeroes `vy`. No tile-map collision is implemented yet.

---

## Fix16 Usage

All positions and velocities use SGDK's `fix16` type (signed 16.16 fixed-point). This avoids floating-point on the 68000 processor.

```c
// Correct — compile-time fixed-point constant
p.vy = FIX16(-7.5);

// Correct — fixed-point arithmetic
p.vy = fix16Add(p.vy, GRAVITY);

// Correct — convert to pixel integer for sprite/VDP calls
SPR_setPosition(spr, fix16ToInt(p.x), fix16ToInt(p.y));
```

Never pass raw `float` or `double` values to physics variables.

---

## Future Work

- Tile-map ground collision (multiple platforms)
- Coyote time / jump buffering
- Variable jump height (release button to cut jump short)
- Enemy collision using the sprite BOX collider

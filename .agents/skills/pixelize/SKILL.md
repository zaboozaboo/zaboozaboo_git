---
name: pixelize
description: Convert any image (GPT/AI-generated art, photos, concept art) into clean game-ready pixel art - nearest-neighbor downscale to a true pixel grid, limited palette (db16, db32, pico8, gameboy, nes, aap64), crisp alpha, optional 1px outline. Use after generating an image with pixeltamer or when the user asks to pixelize, make 도트/픽셀아트 from an image, or fix fake pixels in an AI sprite. Free and offline (Pillow only).
---

# Pixelize

Turns an image into real pixel art on a single grid. Runs locally, no API, no cost.

```bash
python3 <this skill's directory>/scripts/pixelize.py \
  --input raw.png --output sprite.png --size 32 --palette db32 [--outline palette-darkest]
```

- `--size`: target square size in pixels (16, 32, 48, 64). Pick the size the game's other assets use.
- `--palette`: `db16`, `db32`, `pico8`, `gameboy`, `nes`, `aap64`. Use one palette for the whole game.
- `--outline`: `none` (default), `palette-darkest`, `tone-shift`, `random`. Sprites only.
- `--transparent-bg`: removes the background first; needs `pip install rembg onnxruntime`. Without it, generate the source on a plain or transparent background.

Workflow with GPT images:
1. Generate with the `pixeltamer` skill (ask for a single subject, plain background, flat pixel-art style).
2. Run pixelize with the project's size and palette.
3. Look at the result next to an existing tile at 1x; fix or regenerate if the pixel size or palette doesn't match.

Requires: `python3 -m pip install pillow`.

Based on pixelize.py from ianlintner/ai-pixel-art-image-generation (MIT, see LICENSE).

# Knight sprite integration (2.6)

The isometric preview now supports the supplied 2D HD Character Knight atlas.

## Required asset upload

Copy the `assets/knight/` directory from the companion asset archive into the repository root. Keep filenames and capitalization unchanged. The preview expects:

- Idle.png, Walk.png, Run.png
- Melee.png, Kick.png
- TakeDamage.png, Die.png
- ShieldBlockMid.png, CrouchRun.png, Rolling.png

The supplied PNG sheets are 1920×1024 RGBA. The preview samples them as 15 columns × 8 directional rows, with 128×128 cells. The selected row follows the fighter facing direction.

## Preview

Open `client/preview/isometric-v2.html` after the assets are present. If the assets are not uploaded, the existing procedural fighter remains as a fallback.

## Current limitation

The GitHub connector can update text files but cannot upload the binary PNG files from the attached ZIP. The code integration is committed; the companion ZIP must still be added to the repository as binary assets.

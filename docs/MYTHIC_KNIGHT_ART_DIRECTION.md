# Pixel Brawl — Mythic Knight Visual Direction

## Goal
Move the supplied knight toward a dark mythological, painterly action-game presentation inspired by the broad visual language of Hades, without copying its character designs, sprites, UI, or exact assets.

## Character treatment
- Preserve the supplied knight silhouette, armor identity, directional sprite animation, and frame timing.
- Increase local contrast and saturation slightly so armor planes and silhouette read clearly at isometric camera distance.
- Use a deep ink-colored contour/shadow, restrained warm-gold rim light, and a soft amber under-light.
- Keep hit reactions readable: warm white/gold flash for normal hits; crimson/ember accents for heavy hits.
- Maintain grounded feet and a compact contact shadow. Never stretch the sprite to fake perspective.

## Palette and atmosphere
- Deep charcoal, muted stone green, oxblood/wine shadows, bronze, and warm gold.
- Dark vignette around the arena with a restrained warm central light.
- Effects should be brief, directional, and high contrast rather than large opaque explosions.

## Animation polish
- Keep the original 8-direction sheet row mapping and state-specific clips.
- Use walk/run speed thresholds with eased transitions; avoid changing frame dimensions or cropping.
- Preserve attack hit-stop, recoil, and impact particles. Add anticipation and follow-through only where source frames permit.

## Technical note
The current preview applies a lightweight canvas color/lighting treatment at draw time. It does not repaint the source PNGs. A true hand-painted conversion requires redrawing or regenerating each animation frame consistently, then validating all directional rows and frame alignment.

## 2.6.1 combat readability pass
- Added warm-gold shield arc, light/heavy weapon trails, and hit flash overlays to the sprite-rendered path (previously the sprite path returned before these overlays could render).
- Increased sprite contrast/saturation slightly with a restrained sepia warmth.
- Added a grounded multiply contact shadow beneath sprite-rendered fighters.
- These are runtime canvas treatments; source animation sheets remain unchanged. Verify in browser with the Knight PNGs present.


## 2.7 Knight redesign concept approval draft
A new original visual concept has been generated as a design reference (not a production sprite sheet):
- Preserve a readable armored knight silhouette with silver/iron plate, restrained antique-gold trim, and a deep oxblood-red scarf/cape.
- Helmet remains fully enclosed; use a narrow dark visor with a subtle warm reflection. No copied Hades character motifs or iconography.
- Shield is a broad kite/round hybrid with a simple original laurel crest; sword has a clean readable blade silhouette.
- Materials should use painterly brush texture, chipped edges, warm gold rim light, and deep wine/charcoal shadows.
- Keep the silhouette readable at the actual gameplay sprite scale; cape and scarf shapes must not obscure sword hand, shield edge, feet, or attack arcs.
- Keep the source Knight sheet's animation timing as a motion reference, but redraw/rebuild the character consistently across all 8 directions and all combat states.

### Production gate
The generated concept sheet is only a static visual direction reference. It is not suitable for direct runtime animation: it contains presentation panels, inconsistent pose scales, and a painted background. Production requires clean transparent per-frame sprites or a consistently gridded atlas with fixed cell size, origin, and frame metadata. Do not replace the runtime atlas with this concept image.

## 2.8.2 runtime atlas path and direction mapping
- Corrected runtime URLs from `../../assets/knight/` to `../assets/knight/` relative to `client/preview/isometric-v2.html`; this matches the required `client/assets/knight/` upload location.
- Corrected eight-way row selection for screen-space vectors: east=5, south-east=6, south=7, south-west=0, west=1, north-west=2, north=3, north-east=4, matching the supplied atlas row ordering.
- Added distinct light attack clips: Melee, Melee2, and MeleeSpin mapped to combo stages 1–3.
- Runtime still needs the binary PNG atlas folder uploaded to `client/assets/knight/` before the preview can display the supplied knight.

## 2.8.3 delivered runtime bundle alignment
- Verified the downloadable bundle contains 18 PNG sheets plus `atlas.json`; every PNG is 1920×1024 RGBA with 15 columns × 8 directional rows and 128×128 cells.
- Corrected preview clip paths and case to match the bundle's actual lowercase filenames (including `light_attack_2.png`, `light_attack_3.png`, `heavy_attack.png`, `guard_start.png`, and `dodge_roll.png`).
- Removed the invalid fallback reference to a nonexistent `hit.png` sheet; an unavailable animation now cleanly falls through to the procedural fighter renderer.
- Animation frame time now advances using render delta time (clamped) instead of a hard-coded 1/60 per render.
- Added metadata entries for guard start, backwards run, strafing, 180-degree turn, and unsheathing. The directional row map remains aligned with the atlas order: SW, W, NW, N, NE, E, SE, S.
- **Binary PNG upload remains pending.** The GitHub connection can update text files, but this workflow has not uploaded the 18 binary sheets. Extract the supplied runtime ZIP into `client/assets/knight/` before browser verification.
- Verification performed: ZIP inventory and PNG dimensions checked locally; source references checked against the archive. Browser visual/runtime testing is not yet performed.

## 2.8.4 guard animation transition fix
- Fixed the guard state selector so the non-looping `guard_start` clip advances to the looping `guard` clip after 0.25 seconds.
- Previously the selector returned `guardStart` on both sides of the elapsed-time condition, leaving the startup pose held indefinitely.
- Static source check confirms the transition now has distinct startup and loop states. Browser verification still depends on uploading the PNG atlas.

## 2.8.5 directional guard gameplay
- Shield blocking now checks the angle between the player's facing vector and each enemy's attack direction.
- A frontal block (dot threshold 0.34) applies 1 chip damage and emits a short gold impact burst; an attack from behind or outside the guard arc applies the full 5 damage and triggers the hurt state.
- Added a brief block feedback timer and shield spark overlay.
- Static source verification completed; actual feel/balance and browser rendering remain unverified until the atlas is installed and the preview is run.

- Follow-up source check corrected the shield spark arc radius/angle arguments before runtime testing.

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

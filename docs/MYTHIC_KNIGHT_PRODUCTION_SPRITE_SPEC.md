# Mythic Knight — Production Sprite Specification

## Approved visual direction
Use the newly generated full-body concept as the visual reference: silver/iron plate armor, antique-gold trim, oxblood scarf and torn cape, closed angular helmet, long sword, and dark kite shield with a restrained gold laurel crest. Keep a readable silhouette at the isometric gameplay scale.

## Style
- Original dark-mythic painterly game art; use broad genre-level inspiration only.
- Strong angular brush shapes, layered metal planes, chipped edges, deep charcoal/wine shadows, warm amber rim light.
- Avoid photorealistic material noise; preserve clear value grouping and readable forms when reduced.
- Keep sword, shield, feet, and cape silhouette distinct in all directions.

## Runtime sprite requirements
The concept image is a static reference only. Do not use it as an animation atlas.
- Transparent PNG frames.
- 8 directional rows, consistent row order across every action.
- Fixed frame cell size and consistent ground/foot pivot.
- Separate clips: idle, walk, run, light attack 1/2/3, heavy attack, guard, hurt, dash, death.
- Keep armor, helmet, shield, sword, scarf and cape design identical across all clips.
- Record frame count, FPS, loop flag, cell dimensions, and pivot in JSON metadata.
- Export a preview contact sheet and validate no clipped cape, sword, shield, or feet.

## Integration gate
Do not replace the current runtime knight atlas until the full set of transparent directional animation frames exists and passes visual QA. The current generated concept pack is for art direction and modeling/redrawing reference, not runtime use.

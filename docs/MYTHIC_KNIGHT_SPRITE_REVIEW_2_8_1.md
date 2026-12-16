# Pixel Brawl — Mythic Knight Sprite Review (2.8.1)

## Deliverable
A generated visual review pack is available to the project team as a separate review artifact. It contains two art-direction overview sheets showing the intended knight identity, action categories, palette, and overall presentation.

## Approved visual direction
- Original dark-mythic painterly action-game style.
- Silver/iron armor, antique gold trim, oxblood-red scarf/cape, charcoal shadows, warm amber rim light.
- Preserve the current knight's readable sword-and-shield combat identity.
- Keep cape motion secondary to silhouette readability; never obscure weapon, shield, hands, or feet.
- Maintain consistent foot pivot, character scale, and camera orientation across all clips.

## Important production limitation
The generated overview sheets are **not runtime sprite atlases**. They contain editorial labels, panel layouts, background treatments, uneven frame spacing, and non-uniform sprite placement. They must not be sliced automatically or loaded into the game's animation renderer.

## Required production pipeline
1. Redraw the character as clean transparent individual frames.
2. Build fixed-grid atlases with a documented cell size and foot pivot.
3. Produce 8-direction idle, walk, and run.
4. Produce separate light combo 1/2/3, heavy attack, block, hurt, death, and dodge/roll clips.
5. Add metadata for frame count, FPS, looping, direction row, and event frames.
6. Validate each clip in the browser preview at gameplay scale before replacing the existing character.

## Runtime status
The current preview still uses its existing knight loader/fallback path. The generated review sheets have not been integrated as runtime animation assets. No claim of completed in-game character replacement or browser visual validation is made by this commit.

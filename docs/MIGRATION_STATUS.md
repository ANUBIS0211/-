# Pixel Brawl migration status

Destination repository: `ANUBIS0211/-`
Development branch: `dev/2.3-isometric`

## Migrated in this pass
- Project-level README and current art/gameplay direction.
- Playable self-contained browser prototype at `client/preview/isometric-v2.html`.
- Client run instructions and explicit prototype limitations.

## Still to migrate from the local 2.2 package
The local archive `pixel-brawl-2.2-hades-inspired-project.zip` contains additional material not yet committed here:
- `client/preview/art-integrated.html` (large embedded-art preview, approximately 7.9 MB).
- Arena PNGs: foundry, dojo, ruins, and arena prototype concept.
- Fighter PNGs and Kiro animation sheets, including normalized variants.
- Animation metadata and the prior design/pass notes.

These binary assets are intentionally not marked as migrated. Add them in a separate asset-import pass, ideally using Git LFS for larger files if repository policy allows it.

## Next engineering milestones
1. Import and audit the existing sprite sheets and arena textures.
2. Replace procedural fighter rendering with original directional animation assets.
3. Separate world coordinates, camera transform, collision, and depth sorting into maintainable modules.
4. Add attack state machine, frame events, hitboxes, hitstop, knockback, and defensive timing.
5. Implement deterministic room simulation and authoritative multiplayer synchronization.
6. Add WeChat/Douyin input, lifecycle, networking, and packaging adapters.

## 2.3.1 combat pass
- Added a directional light-attack chain with three stages and a short input buffer window.
- Third light hit has increased reach, damage, knockback, and stronger impact particles.
- Heavy attack is now a separate finisher with stronger knockback and a short forward impulse.
- Attack checks now use the fighter's facing direction instead of a full-circle radius.
- HUD reports the current combo stage.
- This remains a local browser prototype; the attack timings and balance require hands-on playtesting.

## 2.4 sprite animation integration pass
- Added a sprite-sheet loader for Kiro idle, walk, run, attack-hit, hurt, and death states.
- Added frame-rate metadata and directional horizontal flipping based on facing.
- Kept procedural rendering as a safe fallback when the image assets are not present.
- Added animation metadata JSON under `client/assets/art/characters/kiro/animation.json`.
- **Asset migration is still incomplete:** the PNG sprite sheets themselves have not yet been uploaded to this repository, so the preview will continue to use procedural fallback until those files are added.
- This is an animation integration scaffold, not a verified production animation result. The original sheets are single-row atlases with different source frame heights; visual alignment and frame trimming still need an asset QA pass.

## 2.4.1 depth and facing pass
- Unified props and fighters into one ground-anchor Y-sorted render list, allowing a pillar/statue to occlude a fighter behind it and a fighter to appear in front when appropriate.
- Sprite animation frame time now advances per fighter and resets on animation-state transitions instead of deriving every animation frame from global wall-clock time.
- Sprite orientation now rotates according to the isometric-projected movement/facing vector rather than only flipping horizontally.
- The PNG sheets remain absent from the repository; procedural fallback is still expected until the original art assets are uploaded and their actual atlas dimensions are verified.

## 2.5 Kiro atlas mapping pass
- Inspected the available local Kiro RGBA strips: idle 2048×58 (35 frames), walk 2048×40 (51), run 2048×146 (14), hit 2048×22 (90), hurt 2048×35 (58), death 2048×33 (62), dash 2048×60 (34), jump 2048×24 (85), crouch-walk 2048×27 (74).
- Corrected the preview loader to use the real sprite-strip filenames and actual per-strip frame dimensions; added dash, jump, and crouch animation entries.
- Updated animation metadata JSON accordingly.
- **Important:** these PNG files are present in the working asset bundle but have not yet been committed as binary blobs to this GitHub branch. Until the nine PNG files are uploaded to `client/assets/art/characters/kiro/`, the browser preview will use its procedural fallback. Animation state/atlas mapping is prepared, not yet visually verified.

## 2.5.1 Kiro asset bundle prepared
- Re-checked source archive and confirmed exact filenames and dimensions for nine Kiro sprite strips.
- Corrected preview asset URLs to `idle.png`, `walk.png`, `run.png`, `hit.png`, `hurt.png`, `death.png`, `dash.png`, `jump_unused.png`, and `crouch_walk.png`.
- Generated a compact downloadable asset bundle with the nine original RGBA PNG strips and matching animation metadata.
- **GitHub binary upload is still pending**: this connector exposes text/file-content operations but no direct local-file upload operation for these binary PNGs. The downloadable bundle is ready for manual upload into `client/assets/art/characters/kiro/`.


## 2.5.2 survival combat feedback pass
- Added one-time +10 HP recovery (10% of the player's 100 HP maximum) when either AI opponent is defeated.
- Defeated AI fighters are removed from the arena render and no longer run their attack/approach update.
- HUD now shows the remaining AI count (0–2).
- Added brief global hit-stop on successful hits, with a stronger pause for heavy attacks and the third light-combo hit.
- This pass is code-reviewed by source inspection only; no browser runtime or automated test runner is configured in this repository.
- Kiro PNG sprite sheets are still not committed; the character renderer therefore continues to use the procedural fallback until assets are uploaded.

## 2.5.3 combat HUD pass
- Added a player health bar and per-AI health bars above living opponents.
- Kept remaining-AI count and combo stage in the HUD text.
- This is a visual HUD addition; no automated browser test or screenshot validation is configured yet.

## 2026-12-16 · 2.8.5 combat integration update
- Corrected the guard-start animation to transition into the looping guard stance after its startup clip.
- Implemented directional shield blocking: attacks within the frontal guard arc deal chip damage; attacks from outside the arc deal full damage and trigger hurt feedback.
- Added brief gold shield impact feedback for successful blocks.
- Updated the preview launcher text to advertise the current combat prototype features.
- Remaining external dependency: the 18 PNG knight sheets and `atlas.json` are still absent from `client/assets/knight/`; the PowerShell installer is ready but must be run on the user's local clone with the runtime ZIP.
- Validation status: GitHub source and tree checks only. No Actions workflows are configured, and browser runtime/visual tests have not yet been performed.

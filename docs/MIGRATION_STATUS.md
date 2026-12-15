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

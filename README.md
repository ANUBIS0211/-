# Pixel Brawl

Pixel Brawl is an online multiplayer action-fighting game targeting WeChat Mini Games and Douyin Mini Games.

## Current art and gameplay direction

- Fixed isometric / 2.5D camera looking diagonally from lower-left toward upper-right.
- Large continuous arenas targeting approximately 3 screens wide by 3 screens high.
- Dark-fantasy, hand-painted visual direction inspired by the broad atmosphere and combat readability of Hades; all characters, environments, animations, and effects must remain original.
- Natural eight-direction movement with acceleration, deceleration, turning, obstacle sliding, depth sorting, and camera follow.
- Combat controls: light attack, heavy attack, and defense. Jump is intentionally removed.
- Modes: 1v1, 2v2, four-player free-for-all, and one player versus two AI survival. In survival, defeating an AI restores 10% health.
- Planned online features: friend invitations, friend-visible rankings, and leaderboards.

## Migration status

This repository is the new canonical destination under ANUBIS0211. The existing prototype package is being migrated and integrated in stages. Do not treat this bootstrap README as confirmation that all source assets have already been uploaded.

## Development plan

1. Import the existing prototype source and art assets.
2. Establish a stable isometric world-coordinate, camera, collision, and depth-sorting pipeline.
3. Replace placeholder fighters with original production-quality character assets and directional animation sets.
4. Integrate combat hitboxes, animation events, hit-stop, knockback, and effects.
5. Build arena hazards and online room / matchmaking / leaderboard services.
6. Validate browser preview and WeChat / Douyin Mini Game builds.

## Prototype package

The latest locally assembled prototype package is named `pixel-brawl-2.2-hades-inspired-project.zip`. It should be imported as source material, then reviewed and integrated; it is not yet a production-ready online game.

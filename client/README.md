# Client prototype

`preview/isometric-v2.html` is a self-contained playable browser prototype for the current 2.3 direction.

## Current prototype features
- 960×540 canvas with an isometric world projection.
- World dimensions 2880×1620 (approximately 3 screens by 3 screens in world coordinates).
- Smooth acceleration/deceleration and normalized eight-direction movement.
- Camera follow, depth-sorted actors and props, obstacle collision with edge sliding.
- Light attack, heavy attack, guard, impact particles, and short camera shake.
- Keyboard and touch buttons.

## Important limitations
This is a prototype, not the production game. Character drawings and environment details are procedural placeholders. It does not yet contain production sprite sheets, rigged 2.5D characters, real online multiplayer, friend invitations, ranking services, or WeChat/Douyin platform adapters.

## Run
Open `preview/isometric-v2.html` in a modern desktop or mobile browser. Keyboard: WASD / arrows, J, K, L. Touch controls are shown on screen.

## Install the HD Knight runtime atlas

The preview expects the 18 PNG sheets and `atlas.json` under `client/assets/knight/`.
Download the runtime bundle supplied in the project conversation, then from the repository root in PowerShell run:

```powershell
git switch dev/2.3-isometric
.\scripts\install-knight-assets.ps1 -ZipPath "$env:USERPROFILE\Downloads\pixel-brawl-knight-runtime-assets.zip"
```

The helper validates the expected archive entries, extracts them to the exact runtime directory, commits the files, and pushes the development branch. If Git reports that there is nothing to commit, inspect `git status` and confirm the assets are already present before proceeding.

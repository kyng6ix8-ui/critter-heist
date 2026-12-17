# AI Handoff — Critter Heist

You are continuing an existing Roblox game project. Do not restart it, rename it, replace the architecture, or silently discard working code.

## Repository
- GitHub: https://github.com/kyng6ix8-ui/critter-heist
- Default branch: main
- Project uses Rojo 7 and Luau.

## Product direction
Original creature-collecting island adventure with egg discovery/theft as a later mechanic. Do not copy another game's code, map, name, UI, or proprietary assets. Use only assets with verified reuse rights; prefer CC0.

## Current implemented source
- `default.project.json`: Rojo DataModel mapping.
- `src/shared/Config.lua`: egg tiers, weighted pet pools, prices.
- `src/server/Main.server.lua`: DataStore load/save, server-authoritative hatch/equip/sell, remotes, autosave; failed data loads now lock economy and skip saving to protect existing data.
- `src/server/Monetization.server.lua`: server-side gamepass ownership checks and purchase prompts; pass IDs are 0 placeholders until created.
- `src/server/World.server.lua`: procedural three-island starter map with bridges, vegetation placeholders, spawn and egg pedestals. Egg pedestal prompts now ask the client to hatch the matching egg through the same server-authoritative hatch handler.
- `src/client/Main.client.lua`: runtime UI, hatch buttons, inventory, equip/unequip, creature selling, and a multi-item gamepass shop. World egg prompts route through the hatch request.
- `README.md`, `GAME_DESIGN.md`, `ASSET_SOURCES.md`.

## Latest work (2026-12-18)
- Added world pedestal hatch routing into the server hatch handler.
- Added a multi-item gamepass shop UI and per-creature sell controls.
- Generated a square Critter Heist cover/icon artwork in the conversation. It has not yet been uploaded to the Roblox experience or committed as a binary repository asset.
- Attempted to create the experience through Creator Hub; Roblox requires the desktop Studio application for new experience creation. No experience/place was created, and no public or private publish was performed.
- GitHub Actions run #21 passed on the latest source commit: Rojo installation, `rojo build default.project.json`, and required-file checks all succeeded. This is a successful CI build, not a Roblox Studio playtest.

## Important current limitations
This is a prototype and has NOT yet been run in Roblox Studio. The map is currently procedural placeholder geometry rather than final imported asset art. Egg pedestals do not yet trigger hatching. There is no 3D pet follower, trading, raid/theft system, quests, or boss encounters. Gamepass IDs are not configured, so purchases are disabled until the owner creates the experience in Roblox Studio, then creates passes in Creator Hub and the IDs are inserted into Config. Do not claim it is published or tested unless you actually verify that.

## Immediate tasks
1. Run `rojo build default.project.json -o CritterHeist.rbxlx`.
2. Fix all Rojo/Luau issues and run Luau lint/static analysis.
3. Open in Studio and test with multiple clients.
4. GetState RemoteFunction and client subscription/snapshot synchronization are implemented; still verify in Studio.
5. Add DataStore retry/backoff and safer schema validation/migration.
6. Add a proper mobile UI layout and user feedback for remote failures.
7. Import verified CC0 creature/environment assets; inspect all scripts in each asset.
8. Build a playable island and egg spawn interaction.
9. Add pet follower visuals using the imported licensed assets.
10. Add automated CI and, only after owner configures secrets, publishing workflow.

## Safety and ownership
Never request Roblox passwords or cookies. Use scoped Open Cloud API keys stored as GitHub Actions secrets. Never print secrets in logs. Publishing must target an experience/place the repository owner controls.

## Handoff reporting
Maintain TASKS.md and update this file whenever architecture, setup, or verified test status changes. Distinguish implemented, statically checked, Studio-tested, and published.

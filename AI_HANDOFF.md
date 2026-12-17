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
- `src/server/Monetization.server.lua`: server-side gamepass ownership checks and purchase prompts; three real gamepass IDs are configured.
- `src/server/World.server.lua`: procedural three-island starter map with bridges, vegetation placeholders, spawn and egg pedestals. Egg pedestal prompts ask the client to hatch the matching egg through the same server-authoritative hatch handler.
- `src/client/Main.client.lua`: runtime UI, hatch buttons, inventory, equip/unequip, creature selling, and a multi-item gamepass shop. World egg prompts route through the hatch request.
- `README.md`, `GAME_DESIGN.md`, `ASSET_SOURCES.md`.

## Latest work (2026-12-18)
- Corrected both floating-island bridge slopes/heights in `World.server.lua`; commit `95688c0`. GitHub Actions run #33 is queued for validation.
- Added world pedestal hatch routing into the server hatch handler.
- Added a multi-item gamepass shop UI and per-creature sell controls.
- Generated a square Critter Heist cover/icon artwork in the conversation. It has not yet been uploaded to the Roblox experience or committed as a binary repository asset.
- Reused the existing experience `Squid game tower` (universeId `4200544843`, start placeId `11870325239`) and renamed it `Critter Heist`.
- Creator Hub access was set to private/playtest mode (only owner and authorized collaborators).
- Created and priced three passes: Critter Heist VIP `2129448397` (99 R$), Extra Creature Slots `2132036354` (149 R$), Lucky Hatcher `2132342297` (199 R$). Their IDs are now in Config.lua.
- Updated Game Details description and Adventure genre. Promotional text saved as `Hatch. Collect. Explore!`; genre/subgenre are locked until Jan 16, 2027.
- Roblox Creator Hub browser UI has no place-file upload or publish action. The Places menu only offers Edit in Studio; icon and thumbnails are uploadable in Creator Hub but require a local image file.
- GitHub Actions run #29 passed and produced a downloadable `CritterHeist-place` `.rbxlx` artifact. This build has not been opened or tested in Studio and has not been uploaded/published to Roblox.
- GitHub Actions run #21 passed on the latest source commit: Rojo installation, `rojo build default.project.json`, and required-file checks all succeeded. This is a successful CI build, not a Roblox Studio playtest.

## Important current limitations
This is a prototype and has NOT yet been run in Roblox Studio. The map is currently procedural placeholder geometry rather than final imported asset art. Egg pedestals route to the server-authoritative hatch handler; both island bridges now slope to meet island surface heights. There is no 3D pet follower, trading, raid/theft system, quests, or boss encounters. Gamepass IDs are configured, but purchase prompts and benefits still require an in-Studio test. The place code is not yet live. Do not claim it is published or tested unless you actually verify that.

## Immediate tasks
1. Download the `CritterHeist-place` artifact from GitHub Actions run #29, or run `rojo build default.project.json -o CritterHeist.rbxlx`.
2. Fix all Rojo/Luau issues and run Luau lint/static analysis.
3. Open in Studio and test with multiple clients.
4. GetState RemoteFunction and client subscription/snapshot synchronization are implemented; still verify in Studio.
5. Add DataStore retry/backoff and safer schema validation/migration.
6. Add a proper mobile UI layout and user feedback for remote failures.
7. Import verified CC0 creature/environment assets; inspect all scripts in each asset.
8. Replace placeholder map geometry with reviewed CC0 assets and verify egg spawn interaction.
9. Add pet follower visuals using the imported licensed assets.
10. Publish the built place privately from Roblox Studio; then test live DataStore and passes.

## Safety and ownership
Never request Roblox passwords or cookies. Use scoped Open Cloud API keys stored as GitHub Actions secrets. Never print secrets in logs. Publishing must target an experience/place the repository owner controls.

## Handoff reporting
Maintain TASKS.md and update this file whenever architecture, setup, or verified test status changes. Distinguish implemented, statically checked, Studio-tested, and published.

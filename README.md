# Critter Heist

A Roblox creature-collection prototype built with Luau and Rojo. The first milestone includes server-authoritative egg hatching (including world egg pedestals), creature inventory, equip/unequip, selling, currency, DataStore persistence, and a configurable gamepass shop UI.

## Requirements
- Roblox Studio (Windows or macOS)
- Rojo 7.x
- A Roblox experience you own
- Studio API access enabled for DataStore testing

## Project layout
- `src/shared/Config.lua`: egg tables, hatch prices, progression limits
- `src/server/Main.server.lua`: server-owned economy, hatching, inventory, saving
- `src/client/Main.client.lua`: touch-friendly starter UI
- `default.project.json`: Rojo DataModel mapping

## Build
Install Rojo 7.x, then run:
```sh
rojo build default.project.json -o CritterHeist.rbxlx
```
Open the resulting place in Roblox Studio and test with **Start Server** and at least one client.

## DataStore testing
Publish a private test experience you own, enable **Game Settings → Security → Enable Studio Access to API Services**, and test with a separate test universe where possible. Never use production player data for experiments.

## Current scope and known limitations
This is an early playable-systems prototype, not a finished commercial simulator. It includes a procedural three-island placeholder map and working source-side egg pedestal routing, but has not been opened or tested in Roblox Studio. Imported creature meshes, pet-follow visuals, trading, theft/raid mechanics, boss encounters, and production-grade analytics remain outstanding. The three live gamepass IDs are configured in `src/shared/Config.lua`. The existing Roblox experience has been renamed Critter Heist and set to private/playtest access; the new place build still needs to be uploaded and tested in Roblox Studio. Add licensed assets only after reviewing their individual licenses and inspecting imported files for scripts. The starter UI creates its own interface at runtime.

## Security
All currency changes, hatch rolls, inventory changes, equip operations, and sales are validated on the server. Never trust client-supplied prices, pet stats, rarity, or currency. Do not commit Roblox API keys, cookies, or other secrets.

## Assets and licenses
See [ASSET_SOURCES.md](ASSET_SOURCES.md). Third-party asset licenses must be checked per asset and preserved in the project.

# Task Tracker

## Implemented in source
- [x] Rojo project mapping
- [x] Shared egg and creature configuration
- [x] Server-side hatch price and weighted rarity roll
- [x] Server-side creature inventory
- [x] Equip/unequip with team limit
- [x] Sell creature for server-calculated coins
- [x] DataStore load/save with protected calls
- [x] Periodic save and shutdown save
- [x] Starter touch/mouse UI
- [x] Configurable gamepass catalog and server-side ownership/purchase prompts (IDs still need to be created and configured)
- [x] Procedural three-island placeholder map with bridges, foliage, spawn, and egg pedestals
- [x] Connect world egg pedestal prompts to the server-authoritative hatch flow
- [x] Add multi-pass shop UI and creature sell controls
- [x] Prevent saving or allowing economy actions when player data fails to load
- [x] Game design, asset register, AI handoff

## Not yet verified
- [x] Rojo build succeeds (GitHub Actions run #21, 2026-12-18)
- [ ] Luau static analysis passes
- [ ] Roblox Studio multiplayer test (not run; requires desktop Studio)
- [ ] DataStore persistence test in private test universe
- [ ] Mobile UI test
- [ ] Asset imports and license review

## Not yet implemented
- [ ] Replace procedural placeholder map art with imported, reviewed CC0 environment assets
- [ ] Connect egg pedestal ProximityPrompts to hatch flow and unlock checks
- [ ] 3D pet followers
- [ ] Quests and rewards
- [ ] Trading
- [ ] Egg heist / raid mechanics
- [ ] Bosses and timed events
- [ ] Production-grade exploit and economy testing
- [ ] Configure actual gamepass IDs and test all pass benefits
- [ ] Create the Roblox experience in desktop Studio (Creator Hub browser cannot create experiences)
- [ ] Roblox Open Cloud publishing workflow

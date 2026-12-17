# Critter Heist — Game Design

## Pillar
A social creature-collection adventure about exploring wild islands, finding eggs, hatching unusual creatures, and building a stronger collection.

## Core loop
Explore → find an egg → hatch → collect/equip → complete activities → earn coins → unlock further areas.

## First playable milestone
1. Player data and currency persistence.
2. Three egg tiers with weighted rarity tables.
3. Server-side hatch rolls and costs.
4. Pet inventory, equip/unequip limit, and sell-for-coins.
5. Basic responsive UI usable with mouse and touch.

## Later milestones
- Island hub and three themed exploration zones.
- World egg nests and interact prompts.
- Creature followers using licensed meshes/animations.
- Daily quests and timed island events.
- Safe trading with server-side validation and confirmation.
- Competitive egg heists with protected starter inventory and cooldowns.
- Boss encounters and progression gates.
- Accessibility, localization, telemetry, moderation and exploit testing.

## Design safeguards
- No paid random rewards without clear odds and policy review.
- No deceptive purchase prompts.
- Avoid pay-to-win stat advantages.
- Trading must use server escrow/confirmation and prevent item duplication.
- Never permit client-authoritative currency or inventory updates.

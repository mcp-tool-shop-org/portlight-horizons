---
title: Welcome to Portlight Horizons
description: Complete player and developer handbook for Portlight Horizons — an Age-of-Sail 2.5D maritime RPG in Godot 4.7.
sidebar:
  order: 0
---

**Portlight Horizons** (`v0.1.0.0.0`) is an Age-of-Sail 2.5D maritime trading, exploration, and naval combat RPG built in **Godot 4.7**, inspired by *Uncharted Waters: New Horizons* and illustrated in the painterly early-modern **Salt Road** gouache aesthetic.

## What Makes Portlight Horizons Distinct

1. **Wind & Current Seamanship Matters:** Sailing across the `24,576 × 18,432` world sea is governed by polar point-of-sail curves, latitude wind belts (Mediterranean westerlies, trade winds, doldrums, and seasonal monsoons), four flowing ocean current highways, and five moving cyclonic storm systems.
2. **Zero-Arbitrage Dynamic Port Markets:** Eighteen trade goods react unit-by-unit (`quote_buy` / `quote_sell`) to port supply and specialty tiers. Dumping cargo depresses local prices; scarce imports command steep margins.
3. **Twenty Bespoke Painted Harbours:** Every port in all five seas features its own Salt Road waterfront panorama (`assets/art/ports/`) with calibrated 2.5D walkable stone quays, animated water shimmer, dusk and moonlight atmosphere, and illustrated interiors.
4. **Three Career Fame Tracks:** Build **Trade Fame** through high-margin voyages and Guild contracts, **Discovery Fame** by charting fifteen hidden world wonders with your Spyglass (`[Q]`), and **Naval Fame** by defeating hunting corsairs in tactical broadside and boarding duels.

## Handbook Chapters

### Player Guides

- **[Getting Started](getting-started/)** — System requirements, launching on Windows/Linux/macOS, full keyboard and mouse controls, and your first profitable voyage.
- **[Captains & Specialist Mates](captains-and-mates/)** — All six playable Captains, starting vessels, home ports, and the six recruitable tavern officers.
- **[Navigation, Economy & Discoveries](navigation-and-trade/)** — Points of sail, ocean currents, storm survival, FIFO cargo holds, Guild contracts, and Spyglass exploration.
- **[Painted Harbours & Naval Duels](harbours-and-combat/)** — Walking 2.5D port quays, Shipyard hull upgrades and refits, weather-gage broadside gunnery, and boarding actions.

### World Reference

- **[The Five Seas & Twenty Harbours](world-atlas/)** — Regional architecture and atmosphere, wind belts, the four ocean current highways, storm danger belts, and the complete 20-port trade directory.
- **[Fleet & Maritime Economy](trade-and-ships/)** — All four hulls with exact sailing polars and upkeep, the eighteen trade goods and their corridors, unit-by-unit fair pricing, and Merchant Guild charters.
- **[Uncharted Wonders & Named Corsairs](discoveries-and-corsairs/)** — Spyglass survey mechanics, non-spoiler expedition clues for the fifteen Uncharted Discoveries, and survival dossiers on the four named corsair captains.

### Developer Reference

- **[Architecture, Verification & Security](architecture-and-security/)** — Scene/script layout, `world_content.json` schema, atomic save format, `scripts/verify.sh`, and offline security posture.

---
title: Navigation, Economy & Discoveries
description: Seamanship physics, ocean currents, storm survival, fair port pricing, Guild contracts, and uncharted discoveries.
sidebar:
  order: 3
---

## Seamanship & World Physics

The `24,576 × 18,432` sea (`scripts/world_map_data.gd`, `scripts/ship_controller.gd`) models realistic Age-of-Sail trade routing:

- **Points of Sail:** Square-rigged vessels (**Trade Brigantine**, **Merchant Galleon**) surge ahead on a **broad reach** (`112°`–`156°` off the wind) but luff *In Irons* pinching into headwinds (within `36°`–`45°` of the eye). Fore-and-aft rigs (**Coastal Sloop**, **Swift Cutter**) tack much closer to the wind — full polar profiles in [Fleet & Maritime Economy](../trade-and-ships/).
- **Global Wind Belts & Ocean Currents:** Prevailing westerlies drive North Atlantic crossings; trade winds carry hulls south and west; equatorial monsoon belts shift across the East Indies; and four major current streams add direct drift velocity along ocean highways.
- **Cyclonic Storms (`scripts/storm_system.gd`):** Five moving low-pressure storm cells sweep across open basins. Entering an outer rainband reduces visibility and speed; crossing the eye wall inflicts hull wear unless mitigated by reefing (`Space`) or hiring **Diogo Mendes**.
- **Provisions & Rations:** Each day at sea consumes **Water** and **Food** proportional to crew size. Pressing `R` switches to **Half Rations**, doubling endurance on long South Seas legs at the cost of gradual morale decay.

## Fair 18-Good Market Economy

Portlight Horizons enforces **strictly monotonic, arbitrage-safe unit pricing** (`scripts/economy_manager.gd`):

1. **Sequential Unit Quotes:** Buying `N` tons computes `quote_buy(port_id, good_id, qty)` one ton at a time, increasing scarcity with each ton loaded. Selling `N` tons computes `quote_sell` one ton at a time as local stock rises.
2. **Zero Same-Port Arbitrage:** Local `sell_price` is strictly clamped below local `buy_price` (`sell_price <= buy_price - 1`), verified automatically on every CI run (`arb_safe=true`).
3. **FIFO Cargo Lots:** Cargo holds track purchase cost per lot so the Market Exchange always displays your exact weighted average cost basis and net silver margin per ton before you sell.

### Commodity Categories (18 Goods)
- **Commodities:** Grain, Timber, Iron Ore, Cotton, Dyes, Pelts
- **Provisions & Medicine:** Rum, Tobacco, Medicines
- **Military:** Weapons
- **High-Value Luxuries:** Tea, Spice, Porcelain, Silk, Pearls
- **Contraband (Black Markets only):** Stolen Cargo, Black Powder, Opium

Full base prices, weights, and regional corridors for every good are charted in [Fleet & Maritime Economy](../trade-and-ships/).

## Merchant Guild Contracts & 15 Discoveries

- **Timed Delivery Charters:** Every port's **Merchant Guild** (`[3]`) posts regional supply contracts specifying commodity, tonnage, destination harbour, deadline day, silver payout, and **Trade Fame**.
- **Spyglass Exploration (`[Q]`):** Fifteen uncharted landmarks, sunken ruins, volcanic calderas, and rare reefs are hidden across the five regions (`scripts/discovery_layer.gd`). When golden shimmer motes appear near a remote coast or island, press `Q` within range to chart the discovery, then report it at any Guildhall for silver patronage and **Discovery Fame**.

---
title: Painted Harbours & Naval Duels
description: Walking the 20 bespoke 2.5D Salt Road quays, upgrading ships, and fighting tactical wind-aware naval battles.
sidebar:
  order: 4
---

## 20 Bespoke Painted 2.5D Harbours

Dropping anchor (`[E]`) at any of the twenty world ports transitions into `PortTown` (`scripts/port_town.gd`), loading that harbour's dedicated `1344 × 768` **Salt Road** gouache panorama (`assets/art/ports/port_<id>.png`):

- **Mediterranean (4 ports):** *Porto Novo*, *Al-Manar*, *Silva Bay*, *Corsair's Rest*
- **North Atlantic (3 ports):** *Ironhaven*, *Stormwall*, *Thornport*
- **West Africa (4 ports):** *Sun Harbor*, *Palm Cove*, *Iron Point*, *Pearl Shallows*
- **East Indies (6 ports):** *Jade Port*, *Monsoon Reach*, *Silk Haven*, *Crosswind Isle*, *Dragon's Gate*, *Spice Narrows*
- **South Seas (3 ports):** *Ember Isle*, *Typhoon Anchorage*, *Coral Throne*

Each harbour defines its own perspective stone-quay walk line (`p0` → `p1`), depth scaling (`s0` → `s1`), animated water glint zone, and elevated brass doorway plaques leading into illustrated interior desks (`scripts/harbour_desk.gd`). Docking at dusk or night applies dynamic amber or moonlit indigo atmosphere while preserving each port's unmistakable silhouette.

## Master Shipyard & Hull Refits

At any port equipped with a **Master Shipyard** (`[4]`), you can:

1. **Repair & Resupply:** Patch storm or battle hull damage and top up Water and Food casks.
2. **Purchase New Hulls (with 65% Trade-In):** Upgrade from a nimble **Coastal Sloop** (`30t`) or **Swift Cutter** (`50t`) to a **Trade Brigantine** (`80t`) or **Merchant Galleon** (`150t`, `12` cannon).
3. **Custom Hull Remodeling:** Refit internal deck space (`25s` per step) between **Expanded Cargo Hold** (`+10t` per tier), **Provision Cabins** (`+5` supply days per tier), and **Heavy Broadside Gunports** (`+2` cannon per tier) — full trade-offs in [Fleet & Maritime Economy](../trade-and-ships/).

## Tactical 2.5D Naval Duels

When a hunting corsair intercepts your flagship on the open sea and you choose **Clear for Action**, combat opens on a dedicated wind-driven battle sea (`scripts/naval_duel.gd`, `shaders/battle_sea.gdshader`):

- **Weather Gage & Firing Arcs:** Cannon broadsides fire perpendicular to your hull (port and starboard arcs). Turning across the wind lets you bring fresh batteries to bear while staying outside the corsair's broadside cone.
- **Broadside Gunnery (`Space` / Click):** Volleys launch physical cannonballs with smoke plumes, hull splinters, and reload timers scaled by gun count, crew morale, Captain combat bonus, and **Tomasz Vane**'s gunnery perk.
- **Grapple & Boarding (`B`):** Closing within `145` yards enables grappling hooks to resolve deck-to-deck melee against weakened enemy crews for maximum prize silver and salvaged cargo.

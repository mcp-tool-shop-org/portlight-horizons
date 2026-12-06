# Ember Isle — the Obsidian Harbour

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `ember_isle` |
| name | Ember Isle |
| region | South Seas |
| map_x | 34 |
| map_y | 28 |
| port_fee | 6 |
| provision_cost | 2 |
| repair_cost | 4 |
| crew_cost | 5 |
| features | — |
| chart u/v (world_map_data.gd) | 0.655 / 0.760 |

> **Description (verbatim):** "Volcanic island with obsidian beaches. Rich in rare minerals and medicinal plants."

## 1. Harbour Architecture & Salt Road Visual Grammar

Ember Isle is the South Seas at their most dramatic: a volcanic island harbour where dark basalt stone seawalls hold the anchorage against the swell, and the shore itself is obsidian-black sand beneath a brooding volcanic ridge. The regional grammar is volcanic mass — black rock worked into breakwaters and storehouse walls — set against water of impossible brightness.

That contrast is the painting: stark dark volcanic rock against bright turquoise shoals, the neon coral shallows of the region running right up to beaches the colour of coal. Timber ore wharves stand on heavy piles along the inner harbour, and weathered stone storehouses — squat, wind-braced, salt-whitened at the seams — line the black shore beneath the ridge.

Overhead the South Seas sky performs: towering cumulus stacked miles high, fierce sweeping winds tearing their crowns, light changing by the minute from glare to bruise. On the ridge above the roofs, threads of volcanic steam rise and shred in the trades, and after rain the black sand mirrors the clouds so the whole port seems to stand on sky. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Medicines | 25 | 20 | 2.5 | 1.6 | 0.15 |
| Dyes | 20 | 18 | 2.0 | 1.5 | 0.15 |
| Iron Ore | 15 | 12 | 1.5 | 1.2 | 0.15 |
| Grain | 5 | 8 | 0.5 | 0.5 | 0.15 |
| Timber | 5 | 8 | 0.5 | 0.5 | 0.15 |
| Weapons | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Rum | 5 | 8 | 0.8 | 0.6 | 0.15 |
| Pelts | 5 | 8 | 0.8 | 0.7 | 0.15 |
| Cotton | 4 | 6 | 0.5 | 0.55 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Medicines (1.6), Dyes (1.5), Iron Ore (1.2)

**Scarce / Import (affinity ≤ 0.7):** Grain (0.5), Timber (0.5), Weapons (0.5), Rum (0.6), Pelts (0.7), Cotton (0.55)

**Captain's trade notes.** The isle's riches are exactly what the charter promises — rare minerals and medicinal plants. Medicines at 1.6 affinity and 25 crates deep make this the world's medicine chest: the premium runs are Dragon's Gate (0.4 — the hungriest market anywhere), Thornport (0.45), Pearl Shallows (0.45), and Iron Point (0.5) `[invented]`. Dyes (1.5) rival West Africa's and sell to Silk Haven's looms (0.5) and Porto Novo (0.6) `[invented]`. Volcanic iron (1.2) tops up holds bound for the iron-starved East Indies (Jade Port, Silk Haven, Dragon's Gate all 0.5) `[invented]`. Everything the mountain cannot grow must come in: grain (0.5), timber (0.5) — best from Typhoon Anchorage next door (1.4) — weapons (0.5) from Ironhaven's forges, rum (0.6) from Coral Throne (1.3) or Palm Cove (1.7) `[invented]`. The grounded South Seas expedition contracts ("Few have returned with profit") pay a premium on exactly this manifest. No black market here; contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A basalt-walled exchange where the healers' guild sells by the bundle and the jar — fever barks, crater mosses, oils pressed from ridge-top shrubs — beside trays of mineral dyes ground from the mountain's veins `[invented]`. **Rumor:** the fever season in the East has buyers bidding sight-unseen; a Dragon's Gate agent offered to charter the whole medicine harvest and was refused on principle — the isle sells to ships, not monopolies `[invented]` (grounded in medicines 1.6 here and 0.4 at Dragon's Gate). **Mood:** apothecary-calm over volcanic heat; every price firm as basalt `[invented]`.

### Tavern
A lava-stone cellar-house dug into the seawall's root, cool in the heat, where crews drink imported rum (0.6) under a ceiling of old scorch marks the host refuses to explain `[invented]`. **Rumor:** half a day south lies the half-drowned caldera the pilots call the singing ash — turquoise mineral plumes under a halo of steam, and a sound in the vents like a low choir; crews who anchor near it come back claiming the isle's own ridge answers at night `[invented]` (the Caldera of Singing Ash is a grounded South Seas discovery). **Mood:** superstitious, companionable, loud when the ridge rumbles — silence being worse `[invented]`.

### Shipyard
**No shipyard service here**, and repairs run dear (repair_cost 4) because every plank is imported (timber affinity 0.5). The nearest working `shipyard` is at [Typhoon Anchorage](./typhoon_anchorage.md), 24 by sloop — the storm-refuge yard. The isle keeps a black-sand careening beach below the seawall: hulls scraped with obsidian flakes, seams payed with mineral pitch from the ridge springs, work that is excellent and ruinously priced `[invented]`. **Rumor:** the pitch-gatherers say the mountain's hot springs shifted after the last tremor, and the careening-master is quietly mapping new vents before his rivals do `[invented]`. **Mood:** resourceful scarcity; nothing wasted, everything invoiced `[invented]`.

### Merchant Guild
A stone counting-house whose clerks broker the medicine-relief contracts that make the isle famous — "every crate of medicine is a life saved," as the standing guild notice runs (grounded contract flavor) `[invented]`. **Rumor:** the guild posts a standing South Seas expedition charter west with doubled bonus, and the clerk keeps a private list of captains who have made the run twice — it is a short list `[invented]` (grounded in the expedition contract family). **Mood:** mission-minded commerce; the ledgers here save lives and know it `[invented]`.

### Harbour Pier
The timber ore wharves take deep-laden hulls against fat rope fenders while the Roaring Trades comb spray off the breakwater crest `[invented]` (the fierce southern trade winds are grounded in the world chart data). The harbour master reads the ridge's steam threads each dawn like other masters read a glass `[invented]`. **Rumor:** pilots report Old Coral's Deep Reef squadron working the Volcanic Passage's sulfur hazes, surfacing out of the warm murk where lookouts trust their eyes least `[invented]` (Old Coral's Deep Reef is the canon South Seas corsair threat; the Passage's sulfur air is grounded lane lore). **Mood:** weather-eyed, volcano-eyed, unflappable about both `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Typhoon Anchorage](./typhoon_anchorage.md) | 24 | 0.14 | sloop | — | [South Seas lanes](../lanes/south_seas.md) |
| [Coral Throne](./coral_throne.md) | 28 | 0.15 | sloop | — | [South Seas lanes](../lanes/south_seas.md) |
| [Spice Narrows](./spice_narrows.md) | 48 | 0.18 | galleon | The Volcanic Passage | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Crosswind Isle](./crosswind_isle.md) | 56 | 0.19 | galleon | — | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Volcanic Passage — "Warm currents and sulfur air. The locals say the sea boils near the islands on bad days."

## 5. History, Governance & Cultural Lore

Ember Isle is the South Seas' volcanic apothecary: an island of obsidian beaches rich in rare minerals and medicinal plants, northern gate of the region via The Volcanic Passage — the lane of warm currents and sulfur air where, the locals say, the sea boils near the islands on bad days.

`[invented]` The isle is governed by the Ash Council: the healers' guild, the dye-grinders, and the spring-keepers who hold the mountain's geothermal veins in trust. Precedence among them is settled by the isle's oldest law, the Mountain's Share — after every tremor or ashfall, the first harvest of every trade goes not to market but to the common storehouse, and whoever gave the most that year speaks first in council. Wealth on Ember Isle is therefore measured twice: once in silver, once in what you surrendered to the mountain, and only the second number is carved on your door.

`[invented]` The isle's medicine fame was born of its own afflictions. Chronicles tell of the Grey Season, when a vent-change poisoned the eastern springs and the healers — unable to import remedies past the Passage's storms — learned to compound them from the ridge itself: fever bark, crater moss, the bitter crimson lichen that grows only where the rock steams. What cured the isle became its export, and the healers' oath still binds them to sell to any flag, any port, any enemy — sickness, the oath runs, flies no colours. Even Old Coral's Deep Reef corsairs are said to stand off the harbour and send a single unarmed boat when fever strikes their fleets; the healers meet it at the breakwater, and both sides pretend it never happened `[invented]`.

`[invented]` The isle's festival is Emberfall, kept on the anniversary of the Grey Season's end: at dusk the harbour lanterns are doused and relit from a single flame carried down from the ridge-top spring-house, passed boat to boat across the black water until the whole anchorage glows — the mountain's fire, tamed to lamplight, returned to the sea that surrounds it.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Typhoon Anchorage](./typhoon_anchorage.md) · [Coral Throne](./coral_throne.md) · [Spice Narrows](./spice_narrows.md) · [Crosswind Isle](./crosswind_isle.md)
- Lane atlases: [South Seas lanes](../lanes/south_seas.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

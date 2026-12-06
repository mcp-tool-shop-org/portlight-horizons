# Iron Point — the Ore Quay at the River Mouth

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `iron_point` |
| name | Iron Point |
| region | West Africa |
| map_x | 18 |
| map_y | 24 |
| port_fee | 4 |
| provision_cost | 3 |
| repair_cost | 3 |
| crew_cost | 4 |
| features | — |
| chart u/v (world_map_data.gd) | 0.395 / 0.640 |

> **Description (verbatim):** "Mining settlement at the river mouth. Iron flows out, everything else flows in at a premium."

## 1. Harbour Architecture & Salt Road Visual Grammar

Iron Point is a river-mouth trading settlement on the West African coast, built where red-earth bluffs meet brown river water and the sea. Sturdy timber-and-sandstone ore warehouses stand in a working row behind the waterline — squat, thick-doored, their lower courses stained rust-red by ore dust and laterite mud — in the regional idiom of sun-baked sandstone made brutally practical.

The jetty is muddy stone, and along it lie the port's true architecture: heavy wooden barges loaded with dark iron ore, gunwale-deep, queued for the ships that anchor clear of the river bar. The bright equatorial sun casts the region's crisp hard shadows, splitting the scene into glare on the water and black shade under warehouse eaves and canvas awnings.

Upriver, the bluffs climb toward the diggings, and everything that rolls down them — carts, chutes, barefoot porters with head-pans — converges on the jetty in one continuous ochre-and-iron procession. The palette is narrow and strong: red earth, dark ore, sun-bleached timber, brown river, blue-white sky. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Iron Ore | 50 | 45 | 4.0 | 1.7 | 0.15 |
| Grain | 8 | 12 | 1.0 | 0.5 | 0.15 |
| Timber | 12 | 15 | 1.5 | 0.8 | 0.15 |
| Porcelain | 2 | 4 | 0.5 | 0.55 | 0.15 |
| Weapons | 8 | 10 | 1.0 | 0.6 | 0.15 |
| Rum | 5 | 8 | 0.8 | 0.6 | 0.15 |
| Medicines | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Pelts | 6 | 8 | 1.0 | 0.9 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Iron Ore (1.7)

**Scarce / Import (affinity ≤ 0.7):** Grain (0.5), Porcelain (0.55), Weapons (0.6), Rum (0.6), Medicines (0.5)

**Captain's trade notes.** One export, world-class: iron ore at 1.7 affinity with a 4.0 restock — tied with Ironhaven for the cheapest iron anywhere, and without the North Atlantic detour. The premium markets are the iron-starved East Indies — Jade Port (0.5), Silk Haven (0.5), Dragon's Gate (0.5) — reachable via the 60-distance brigantine lane to Crosswind Isle, and Al-Manar (0.55), whose merchants bid fiercely for iron by charter `[invented]`. The charter's warning cuts the other way too: everything else flows in at a premium, so almost any staple sells here — grain (0.5) from Porto Novo, rum (0.6) from Palm Cove next door, medicines (0.5) from Stormwall or Ember Isle, weapons (0.6) from Ironhaven `[invented]`. A short, grounded coasting triangle — Palm Cove rum in, iron out to Sun Harbor's forges (iron 1.3 there, so margins thin; carry it further) — teaches new captains the lesson quickly: iron pays by the long lane, not the short one `[invented]`. No contraband trades here; black markets are Corsair's Rest and Spice Narrows only.

## 3. Walkable Harbour Doors

### Market
A weighing-yard rather than a hall: ore barges alongside, beam-scales big enough to hang a cart, and a factor who quotes one price for ore and sighs before quoting everything else `[invented]`. **Rumor:** the diggings have cut a new seam so rich the warehouses are over target already — fifty crates on hand against forty-five wanted — and the factor is discounting ore for any hull that can clear the jetty this week `[invented]` (grounded in stock 50 / target 45). **Mood:** dusty, blunt, arithmetic without ornament `[invented]`.

### Tavern
A tin-roofed canteen where the rum costs premium coin (0.6 affinity) and arrives by the same ships that take the ore away `[invented]`. Miners drink at dusk with the river mud still on their boots. **Rumor:** east along the coast, where the cold southern current meets the warm drift, whale pods breach in numbers no one counts honestly — and a captain who logged the cape's position stood drinks for a week on the guild's reward `[invented]` (the Cape of Singing Leviathans is a grounded West African discovery at the current-meeting). **Mood:** bone-tired, generous on payday, short-fused in the heat `[invented]`.

### Shipyard
**No shipyard service here**, and none nearby: no direct lane from Iron Point reaches a `shipyard` port. The nearest yards by the charted lanes are at [Porto Novo](./porto_novo.md) via [Sun Harbor](./sun_harbor.md) (18 + 40 along The Cotton Crossing). The river mouth offers a barge-wrights' slip — ore barges rebuilt endlessly from the same timber, a steam-box, and a smith who can forge any fitting but shape no hull `[invented]`. **Rumor:** the barge-wrights claim the river silts a wreck a decade and gives one back a century later; the last gift was a longboat of no nation anyone could name `[invented]`. **Mood:** improvisational, iron-fisted literally `[invented]`.

### Merchant Guild
A strongbox of an office — sandstone, one barred window — where the clerk weighs silver with the same scales-discipline the yard applies to ore `[invented]`. Iron-procurement contracts for Mediterranean and East Indies forges post here steadily (grounded contract family). **Rumor:** a standing charter to prove the Crosswind lane with a full ore cargo has doubled its bonus twice this season for want of a brigantine willing to try it `[invented]` (grounded: the lane requires brigantine class, danger 0.16). **Mood:** unsentimental, solvent, faintly smug about it `[invented]`.

### Harbour Pier
The muddy-stone jetty works to the river's rhythm: barges down on the ebb, empties poled back on the flood `[invented]`. The harbour master doubles as bar-pilot, reading the shifting river mouth by eye and charging nothing for the advice because wrecks block his jetty `[invented]`. **Rumor:** pilots warn that the NE Trade Winds have been setting ships hard onto the bar at the bluff's foot this season; the harbour master wants a beacon the settlement will not pay for `[invented]` (the NE Trades along West Africa are grounded in the world chart data). **Mood:** gruff, riverine, allergic to delay `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Sun Harbor](./sun_harbor.md) | 18 | 0.09 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Palm Cove](./palm_cove.md) | 22 | 0.11 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Crosswind Isle](./crosswind_isle.md) | 60 | 0.16 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |

## 5. History, Governance & Cultural Lore

Iron Point is West Africa's mining settlement at the river mouth, and its charter is a balance sheet: iron flows out, everything else flows in at a premium. It is the region's heavy-industry counterpart to Sun Harbor's cloth and Palm Cove's rum — and, with Ironhaven, one of the world's two great sources of cheap ore.

`[invented]` The settlement is run by the Seam Council: the mine captains of the upriver diggings, the barge-masters' guild, and a representative of the river families who were here before the ore was found and whose treaty-right to a toll on every barge is the colony's founding law. The Council's ledger-book constitution has one memorable clause — "no silver leaves before the rice arrives" — written after the famine year when the settlement exported a fortune and nearly starved beside it, and the reason grain procurement outranks every other contract on the guild board `[invented]` (consistent with grain affinity 0.5).

`[invented]` Culture at the Point is work and the pride of work. The headline event of any week is the Lading — the choreographed loading of a deep-sea ship from a chain of barges, drummed to keep time, which crews treat as a competitive sport with standing records chalked on the largest warehouse wall. Miners' families mark births by hammering a nail of first-smelt iron into the house doorpost, and a departing sailor who has dealt fairly is given one as a token: iron from the Point calls iron home, the saying runs.

`[invented]` The settlement's one superstition faces the sea, not the mine: no ship is farewelled on the ebb without someone casting a pan of ore dust on the water — rent, the river families say, paid to the current that does the real carrying.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Sun Harbor](./sun_harbor.md) · [Palm Cove](./palm_cove.md) · [Crosswind Isle](./crosswind_isle.md)
- Lane atlases: [West Africa lanes](../lanes/west_africa.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

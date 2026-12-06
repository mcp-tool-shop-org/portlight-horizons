# Spice Narrows — the Hidden Anchorage

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `spice_narrows` |
| name | Spice Narrows |
| region | East Indies |
| map_x | 38 |
| map_y | 20 |
| port_fee | 5 |
| provision_cost | 3 |
| repair_cost | 5 |
| crew_cost | 6 |
| features | `black_market` |
| chart u/v (world_map_data.gd) | 0.735 / 0.550 |

> **Description (verbatim):** "Hidden anchorage in the spice archipelago. The most concentrated spice market in the world."

## 1. Harbour Architecture & Salt Road Visual Grammar

Spice Narrows hides between lush green volcanic islets — a secluded anchorage deep in the spice archipelago, invisible until a ship is already inside the winding straits the port is named for. The harbour, when it opens, is less a town than a working secret: stilted dark teak spice-drying sheds standing over the water on black piles, and crowded stone jetties overflowing with clove and nutmeg sacks stacked faster than they can be shipped.

Warm humid mist drifts through the tropical canopy behind the sheds, softening the steep green of the islets into layered silhouettes; after the archipelago's brief downpours the whole anchorage steams. The light is filtered jungle-gold, falling in patches through gaps in the canopy onto wet stone, burlap, and the dark gloss of teak.

Scent is the port's architecture as much as timber — the drying sheds vent clove-sweet air across the water, and crews swear they smell the Narrows before they sight them. Everything is built to be struck, hidden, or denied: sheds on stilts, jetties without names, mooring rings in the mangrove shadow. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Spice | 45 | 40 | 4.0 | 1.8 | 0.15 |
| Pearls | 8 | 6 | 1.0 | 1.3 | 0.15 |
| Silk | 10 | 12 | 1.0 | 0.9 | 0.15 |
| Weapons | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Grain | 5 | 8 | 0.5 | 0.5 | 0.15 |
| Rum | 6 | 8 | 0.8 | 0.6 | 0.15 |
| Pelts | 5 | 6 | 0.8 | 0.8 | 0.15 |
| Opium | 10 | 8 | 0.5 | 1.4 | 0.15 |
| Stolen Cargo | 8 | 6 | 0.8 | 1.0 | 0.15 |
| Black Powder | 3 | 4 | 0.3 | 0.6 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Spice (1.8), Pearls (1.3), Opium (1.4)

**Scarce / Import (affinity ≤ 0.7):** Weapons (0.5), Grain (0.5), Rum (0.6), Black Powder (0.6)

**Captain's trade notes.** Spice at 1.8 affinity, 45 sacks deep, restocking at 4.0 — the most concentrated spice market in the world, exactly as the charter says, and the global ceiling for the trade. Sell it anywhere west: Thornport and Sun Harbor (0.5), or feed Al-Manar's bazaar (1.5 there — thinner margin, shorter road) `[invented]`. The Narrows is also one of only two `black_market` ports (with Corsair's Rest): the only places Opium, Black Powder, and Stolen Cargo trade at all. The grounded contraband axis is The Smuggler's Run — 80 distance, danger 0.25, galleon-only — moving opium west (1.4 here, 0.7 at the Rest) and black powder east (1.3 at the Rest, 0.6 here) `[invented]`. Legal inbound cargo earns almost as well: weapons (0.5) from Ironhaven (1.6), grain (0.5) from Porto Novo (1.4), rum (0.6) from Palm Cove (1.7) `[invented]`. Budget for the world's worst repair rate (5, tied) and remember the grounded Syndicate rule from the smugglers' ledgers: the Monsoon Syndicate controls every pipe of opium east of Crosswind Isle — and you are well east of Crosswind Isle.

## 3. Walkable Harbour Doors

### Market
By day, the spice floor: sacks split for sampling, graders calling clove and nutmeg lots, mace weighed on hand-scales `[invented]`. By night, the `black_market` (grounded feature) opens behind the same counters — opium bricks, unmarked crates, powder kegs — priced by lantern-code and sold without paper `[invented]`. **Rumor:** the Syndicate's tally-men walk the floor at closing and chalk a mark on any stall that sold to a face they did not know `[invented]` (the Syndicate's opium control is grounded contract lore). **Mood:** two moods in one room — market-loud until dusk, then very quiet and very polite `[invented]`.

### Tavern
A stilt-house over the dark water, floor slats breathing clove air off the tide, serving arrack, scarce rum (0.6), and silence as required `[invented]`. **Rumor:** Typhoon Mei drank here once, paid in pearls, and left the change — the house keeps the pearls nailed above the bar as both shrine and warning `[invented]` (Typhoon Mei is the canon East Indies corsair admiral; the visit is tavern legend). **Mood:** low-voiced, alliance-making, every table a negotiation `[invented]`.

### Shipyard
**No shipyard service here**, and the repair ledger (repair_cost 5, tied for the world's worst) punishes the fact. The nearest working `shipyard` is at [Monsoon Reach](./monsoon_reach.md), 26 north by brigantine. The Narrows offers instead a mangrove careening creek — screened from every sightline, palm-trunk ways, pitch and patchwork done fast and silent, favoured by crews whose hulls must not be seen by daylight `[invented]`. **Rumor:** the creek-master can make a ship vanish for a season — moored under cut canopy, name planed off, crew dispersed among the drying sheds `[invented]`. **Mood:** wordless efficiency, paid in advance `[invented]`.

### Merchant Guild
No chartered hall; the Narrows' paperwork is handled by a factor the jetties call the Nutmeg Clerk, who writes legal spice manifests with one hand and Syndicate consignments with the other `[invented]`. Smuggling contracts post here as openly as procurement posts elsewhere — opium runs west, powder deliveries, fencing work (grounded contract families). **Rumor:** the Clerk's ledger keys contraband to spice-lot numbers, so the books balance even when searched — the garrison at Dragon's Gate has seized three copies and proven nothing `[invented]`. **Mood:** industrious duplicity, scrupulous about shares `[invented]`.

### Harbour Pier
Stone jetties crowd with sacks and longboats; moorings go unnamed and unnumbered, assigned by a pier-boss who remembers every keel he has ever waved in `[invented]`. Port fee is a modest 5 silver — the real tolls are private `[invented]`. **Rumor:** south toward the volcanic line, the locals say the sea boils near the islands on bad days — the warm, sulfurous reach of the Volcanic Passage — and pilots time their southern departures by which islets are steaming `[invented]` (the boiling-sea saying is grounded in the Volcanic Passage lane lore). **Mood:** watchful, unhurried, nothing seen and everything noticed `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Monsoon Reach](./monsoon_reach.md) | 26 | 0.13 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Silk Haven](./silk_haven.md) | 20 | 0.11 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Dragon's Gate](./dragons_gate.md) | 28 | 0.14 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Ember Isle](./ember_isle.md) | 48 | 0.18 | galleon | The Volcanic Passage | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Corsair's Rest](./corsairs_rest.md) | 80 | 0.25 | galleon | The Smuggler's Run | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Volcanic Passage — "Warm currents and sulfur air. The locals say the sea boils near the islands on bad days." The Smuggler's Run — "Only the desperate or the bold sail this direct. Pirate kings once controlled both ends."

## 5. History, Governance & Cultural Lore

Spice Narrows is the hidden anchorage of the spice archipelago and the most concentrated spice market in the world — and, with Corsair's Rest, one of the world's two black-market ports. The two facts are one fact: the Narrows sits at the eastern end of The Smuggler's Run, the 80-distance galleon lane whose both ends, the lore records, pirate kings once controlled, and it is the Run's eastern terminus still — only the desperate or the bold sail it direct.

`[invented]` The Narrows has no government that would admit the name. The islets' grower families hold the spice gardens by inheritance; the drying-shed bosses hold the waterfront by custom; and over both stands the unwritten concession the jetties call the Admiral's Peace — the Monsoon Syndicate's guarantee of the anchorage's hiddenness, paid for in the opium monopoly it holds east of Crosswind Isle (grounded in the smugglers' contract lore). Typhoon Mei's tally-men do not rule the Narrows; they insure it, which the growers will tell you is both better and worse.

`[invented]` The port's history is a chronicle of staying hidden. The old pirate kings fortified the straits' false mouths and let the true channel silt-signposted itself with wrecks; the spice guilds that "discovered" the archipelago three times in three centuries each found only steam, green water, and silence, their charts wrong by an islet every time. Narrows families still rank themselves by which deception their ancestors tended — the lamp-families who moved the false beacons, the chart-families who sold the wrong soundings, the quiet-families who simply never spoke. Marriage across all three, the saying goes, makes a child invisible `[invented]`.

`[invented]` For all its shadow-trade, the Narrows' soul is the harvest. When the clove pick comes in, the anchorage drops every pretense for a week: drying sheds fire day and night, the straits smell of it for leagues — hiddenness be damned — and the growers hold the Scattering, rowing the first basket's worth out to the channel mouth and casting it on the ebb. Spice for the sea, the growers say: the one buyer who always pays, and never tells.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Monsoon Reach](./monsoon_reach.md) · [Silk Haven](./silk_haven.md) · [Dragon's Gate](./dragons_gate.md) · [Ember Isle](./ember_isle.md) · [Corsair's Rest](./corsairs_rest.md)
- Lane atlases: [East Indies lanes](../lanes/east_indies.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

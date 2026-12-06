# Sun Harbor — the Cotton Wharf of the Golden Coast

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `sun_harbor` |
| name | Sun Harbor |
| region | West Africa |
| map_x | 14 |
| map_y | 22 |
| port_fee | 5 |
| provision_cost | 2 |
| repair_cost | 4 |
| crew_cost | 3 |
| features | — |
| chart u/v (world_map_data.gd) | 0.275 / 0.555 |

> **Description (verbatim):** "Golden coast port where cotton bales stack higher than the warehouses."

## 1. Harbour Architecture & Salt Road Visual Grammar

Sun Harbor is the golden coast made architecture: a sun-drenched trading harbour at bright morning, its broad stone wharf lined with warm ochre-red sandstone and whitewashed merchant arcades in the West African grammar of sun-baked masonry and canvas shade. The famous sight is the cargo itself — towering stacks of canvas-wrapped cotton bales rising, exactly as the charter promises, higher than the warehouses behind them, with wooden handcarts threading the canyons between.

The light is high, bright, and equatorial, cutting deep crisp shadows under the arcade arches and the shade awnings over the waterfront stalls. Beyond the roofs, palms and golden coastal bluffs stand against a clear bright sky, and heavy wooden lighters work the warm turquoise water between anchored ships and the wharf steps.

Colour belongs to the trade goods: raw cotton white, indigo vats glinting violet-black in the dyers' row, red-earth dust on every lower course of stone. The arcades keep their cool blue shade all day while the wharf blazes — a painting divided cleanly into furnace and shelter. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Cotton | 35 | 30 | 3.0 | 1.5 | 0.15 |
| Iron Ore | 25 | 22 | 2.0 | 1.3 | 0.15 |
| Dyes | 20 | 18 | 2.0 | 1.4 | 0.15 |
| Pelts | 15 | 12 | 2.0 | 1.4 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Spice | 5 | 8 | 0.8 | 0.5 | 0.15 |
| Rum | 10 | 12 | 1.0 | 0.8 | 0.15 |
| Porcelain | 3 | 5 | 0.5 | 0.55 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Cotton (1.5), Iron Ore (1.3), Dyes (1.4), Pelts (1.4)

**Scarce / Import (affinity ≤ 0.7):** Silk (0.5), Spice (0.5), Porcelain (0.55)

**Captain's trade notes.** Sun Harbor is the northern anchor of two great grounded crossings. The Cotton Crossing to Porto Novo is the textbook loop — Mediterranean grain south, Gold Coast cotton north, the route that clothed an empire — and cotton (1.5) also lands well at Ironhaven (0.5), Monsoon Reach (0.5), and Jade Port (0.6) `[invented]`. Dyes (1.4) feed the textile mills of the Mediterranean and North Atlantic (grounded in the dye-freight contract lore), and pelts (1.4) ride east profitably to Silk Haven (0.6) `[invented]`. The Long Crossing to Crosswind Isle — weeks of open water, the route that separates traders from merchants — is the galleon road east for captains chasing silk (1.7 at Silk Haven against 0.5 here) and spice (1.8 at Spice Narrows against 0.5 here) `[invented]`. Note repair costs run high (4): patch up before the long lanes, not after `[invented]`. No black market here — contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A whitewashed arcade market where cotton is sold by the stack, dyes by the sealed vat, and the midday heat enforces a two-hour silence the traders call the sun's recess `[invented]`. The market factor works from a cool inner office, spectacles sliding on his nose, pricing bales by a pinch of fibre rolled between finger and thumb `[invented]`. **Rumor:** an eastern buyer has posted standing silver for every bolt of silk landed this season — the arcades are starving for luxury cloth `[invented]` (grounded in silk affinity 0.5, stock 3). **Mood:** heat-slowed but sharp; every lazy-sounding bid is a trap `[invented]`.

### Tavern
A palm-shaded courtyard behind the dyers' row, serving palm wine alongside middling-priced rum (0.8) and the coast's best grilled fish `[invented]`. Crews gather at dusk when the wharf cools. **Rumor:** gold-coast navigators drink here before the Long Crossing, and the old ones still argue over the thousand-year baobab on the ochre sea arch — the secret landmark, they say, that tells you where to leave the coast and trust the open sea `[invented]` (the Monolith of the Baobab Cape is a grounded West African discovery used as a navigators' landmark). **Mood:** easy, valedictory — half the drinkers sail at dawn on lanes that frighten them `[invented]`.

### Shipyard
**No shipyard service here.** Sun Harbor loads ships; it does not build them, and its repair ledger (repair_cost 4) punishes captains who arrive battered. The nearest working `shipyard` is at [Porto Novo](./porto_novo.md), 40 north along The Cotton Crossing. Locally there is only a careening hard beyond the dye vats — a sloped sand beach, palm-trunk rollers, and caulkers who will get a hull watertight enough to reach a real yard `[invented]`. **Rumor:** the careening gang keeps a tally-board of every hull they have "sent north alive," and takes it personally when one fails to arrive `[invented]`. **Mood:** cheerfully overworked `[invented]`.

### Merchant Guild
A sandstone counting-house under the largest awning on the wharf, its clerks fluent in the paperwork of three regions `[invented]`. Cotton return-freight and Mediterranean circuit contracts post here constantly (grounded contract families). **Rumor:** the guild is assembling a convoy charter for the Long Crossing — galleons only, shares sold in advance, and the fine print quietly prices in the lane's 0.18 danger `[invented]`. **Mood:** brisk colonial-exchange energy, ledgers kept to the minute `[invented]`.

### Harbour Pier
The broad stone wharf is the coast's front step: lighters shuttling to anchored deep-draught ships, tally-men calling bale counts, and the harbour master pacing the pier head under a parasol held by a long-suffering apprentice `[invented]`. **Rumor:** pilots report the Canary & Gold Coast Current running strong this season, sweeping southbound hulls toward Palm Cove days early — and sweeping the unwary past it entirely `[invented]` (the southbound Gold Coast current is grounded in the world chart data). **Mood:** loud, organized, proud of its throughput `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Palm Cove](./palm_cove.md) | 20 | 0.1 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Iron Point](./iron_point.md) | 18 | 0.09 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Pearl Shallows](./pearl_shallows.md) | 24 | 0.1 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Porto Novo](./porto_novo.md) | 40 | 0.12 | cutter | The Cotton Crossing | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Al-Manar](./al_manar.md) | 48 | 0.15 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Crosswind Isle](./crosswind_isle.md) | 64 | 0.18 | galleon | The Long Crossing | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Cotton Crossing — "Mediterranean grain south, Gold Coast cotton north. The route that clothed an empire." The Long Crossing — "Weeks of open water. The route that separates traders from merchants. Many set out. Fewer arrive."

## 5. History, Governance & Cultural Lore

Sun Harbor is the golden coast port where cotton bales stack higher than the warehouses — the hub of West Africa's sea trade, northern terminus of the regional coasting lanes and launching point of both The Cotton Crossing (the route that clothed an empire) and The Long Crossing, of which the lane lore says only: many set out, fewer arrive.

`[invented]` The port is ruled by the Court of Factors, an assembly of the great trading families who hold the whitewashed arcade houses, presided over by a rotating First Factor chosen each year by weight of export cleared. Beneath the commercial court runs an older authority: the bluff-top council of coastal chiefs who own the land the port stands on and lease it, by a treaty renewed each generation, for a fixed share of every bale — the arrangement locals call "the cloth rent." Neither power can act without the other, which has kept Sun Harbor peaceful and its lawyers wealthy.

`[invented]` The city's identity is woven, literally, from its trade. Indigo-dyed cloth is the mark of citizenship; a factor's rank is read from the pattern of his wharf-day wrapper; and the port's proverb — "thread by thread the sail is made" — is quoted equally at weddings and loan negotiations. Navigators enjoy near-priestly status: the families that produce the pilots for the Long Crossing keep their sea-knowledge as a dowry, and the baobab landmark on the southern cape appears in their teaching songs `[invented]`.

`[invented]` Sun Harbor's great festival is First Bale, at the opening of the cotton season: the year's first bale is carried the length of the wharf on the shoulders of last year's best crew, chalked by every factor it passes, and finally sold at mock-auction for a deliberately absurd price — the silver going to the widows' fund of the Long Crossing, which is never short of names.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Palm Cove](./palm_cove.md) · [Iron Point](./iron_point.md) · [Pearl Shallows](./pearl_shallows.md) · [Porto Novo](./porto_novo.md) · [Al-Manar](./al_manar.md) · [Crosswind Isle](./crosswind_isle.md)
- Lane atlases: [West Africa lanes](../lanes/west_africa.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

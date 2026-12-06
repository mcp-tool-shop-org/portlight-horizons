# Silva Bay — the Shipwrights' Cradle

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `silva_bay` |
| name | Silva Bay |
| region | Mediterranean |
| map_x | 14 |
| map_y | 10 |
| port_fee | 4 |
| provision_cost | 2 |
| repair_cost | 1 |
| crew_cost | 5 |
| features | `shipyard` |
| chart u/v (world_map_data.gd) | 0.320 / 0.230 |

> **Description (verbatim):** "Timber-rich bay surrounded by dense forests. The shipwrights here are the best in the region."

## 1. Harbour Architecture & Salt Road Visual Grammar

Silva Bay is a forested coastal shipwright bay under clear morning light: a curved stone waterfront lined not with warehouses first but with weathered oak slipways, where the half-built ribs of wooden ships rise like whale skeletons against the water. Behind the terracotta-roofed workshops, tall stone pines climb the limestone cliffs in dense ranks — the timber-rich forests of the charter pressing right down to the tide.

The quay's still life is the shipwright's trade itself: stacked timber planks seasoning in open cribs, coils of hemp rope, sawhorses, and adze-curled shavings drifting on the harbour's azure shallows. The Mediterranean light does its regional work — bright and golden in the morning, copper by dusk — but here it falls on working wood rather than limewash: weathered oak, fresh-cut pine, tarred keels.

The sound carries in the painting even when nothing moves: you read mallet blows in the scattered trenails, saw rhythm in the pit dust, and the bay's whole crescent feels like one open-air workshop cradled between forest and sea. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Timber | 45 | 40 | 3.5 | 1.6 | 0.15 |
| Iron Ore | 20 | 18 | 2.0 | 1.3 | 0.15 |
| Grain | 15 | 18 | 1.5 | 0.9 | 0.15 |
| Cotton | 8 | 10 | 1.0 | 0.6 | 0.15 |
| Weapons | 5 | 8 | 0.8 | 0.55 | 0.15 |
| Pelts | 12 | 10 | 1.5 | 1.3 | 0.15 |
| Rum | 8 | 10 | 1.0 | 0.7 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Timber (1.6), Iron Ore (1.3), Pelts (1.3)

**Scarce / Import (affinity ≤ 0.7):** Cotton (0.6), Weapons (0.55), Rum (0.7), Silk (0.5)

**Captain's trade notes.** Timber at 1.6 is the bay's fortune — the richest timber market in the world — and it moves two proven ways: the short grounded Timber Run to Porto Novo's yards, and long-haul to the timber-starved East, where Monsoon Reach pays on a 0.45 affinity and Ember Isle on 0.5 `[invented]`. Iron (1.3) rides along profitably to Al-Manar (0.55) or Jade Port (0.5). Inbound, the yard's appetite shapes demand: weapons are scarce (0.55) and cheap at Ironhaven (1.6) one brigantine lane north, rum (0.7) loads cheap at Palm Cove (1.7) down the inter-regional lane, and cotton (0.6) at Sun Harbor (1.5) `[invented]`. Pelts (1.3) top up any hold bound for Silk Haven (0.6). Contraband never lands here — the black markets are Corsair's Rest (a 14-distance temptation away) and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A timber-framed market shed between two slipways, smelling of resin, sawdust, and tar `[invented]`. Goods are sold by the shipload rather than the sack; the factor's samples are planks you may walk on `[invented]`. **Rumor:** a Porto Novo syndicate tried to buy the entire autumn felling in advance and was refused — the wrights will not let their own yard queue go short `[invented]` (grounded in timber stock 45 against target 40). **Mood:** plain-spoken, measured twice, cut once `[invented]`.

### Tavern
The Adze & Anchor `[invented]` sits at the crescent's midpoint, its bar a single oiled oak flitch too heavy to steal `[invented]`. Sawyers, riggers, and visiting crews drink under a ceiling hung with broken-in half-models. **Rumor:** Mateo Vale, the Chart Navigator, drinks here when home between surveys (his home port is canon), and is said to pay for charts of the western approaches in silver and for tales of uncharted islets in wine `[invented]`. **Mood:** steady, craftsmanlike, loud only when a launch goes well `[invented]`.

### Shipyard
Silva Bay carries a working `shipyard` feature, and more: the charter itself declares the shipwrights here are the best in the region, and the repair ledger proves it — repair_cost 1, the cheapest in the world alongside Ironhaven. Oak ribs rise on the slips under the cliff pines, and the master shipwright reads a hull's wounds with his palm flat on the strakes before quoting a price `[invented]`. **Rumor:** the yard keeps a seasoned stock of "singing oak" from one grove the wrights will not name, reserved for keels laid for captains they respect `[invented]`. **Mood:** the quiet arrogance of people who are, in fact, the best in the region `[invented]`.

### Merchant Guild
A modest stone counting-house, its clerks more fluent in board-feet than in bills of exchange `[invented]`. Timber-procurement contracts for the East Indies and South Seas yards post here first (grounded in the timber-shipyard contract family). **Rumor:** the clerk has quietly stopped insuring cargoes on the 14-distance lane to Corsair's Rest — officially for paperwork reasons, actually because too many "lost" cargoes keep reappearing repainted `[invented]` (grounded in the lane and the cove's black market). **Mood:** provincial, honest, slightly scandalized by the wider world `[invented]`.

### Harbour Pier
A curved stone quay where newly launched hulls lie alongside for fitting-out, smelling of fresh tar and pine `[invented]`. The harbour master doubles as launch-master, and his whistle signals cradle-releases as often as moorings `[invented]`. **Rumor:** pier hands swear that on still mornings you can hear Porto Novo's bells carry up the Timber Run — and that when the bells sound wrong, the Shadow Lane is busy that night `[invented]`. **Mood:** familial, unhurried, protective of the bay's quiet `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Porto Novo](./porto_novo.md) | 16 | 0.08 | sloop | The Timber Run | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Al-Manar](./al_manar.md) | 20 | 0.1 | sloop | — | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Corsair's Rest](./corsairs_rest.md) | 14 | 0.15 | sloop | — | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Ironhaven](./ironhaven.md) | 32 | 0.11 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Palm Cove](./palm_cove.md) | 44 | 0.13 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Timber Run — "Short and safe — the shipwrights' lifeline. Silva Bay's timber built Porto Novo's fleet."

## 5. History, Governance & Cultural Lore

Silva Bay is the Mediterranean's timber-rich bay surrounded by dense forests, whose shipwrights are the best in the region by the charter's own judgment. Its lifeline is The Timber Run — short and safe — and the lane lore is explicit about the relationship: Silva Bay's timber built Porto Novo's fleet. It is also the home port of Mateo Vale, the Chart Navigator (canon).

`[invented]` The bay is governed by the Wrights' Council, five master shipwrights elected by the yards, whose authority rests on a single founding law called the Grove Charter: for every keel laid, a stand of pine must be planted on the cliffs, and no grove may be felled before its planter's grandchildren consent. Outsiders laugh at a port ruled by foresters' arithmetic; the Council points out that every rival timber coast on the middle sea is now bare rock, and theirs is not.

`[invented]` Silva Bay's awkward secret is its neighbour: Corsair's Rest lies a mere 14 distance south, the shortest lane out of the bay, and the cove's dark-sailed cutters were — every one — built somewhere. The Council officially sells to any buyer with silver and asks no questions about repainted transoms; unofficially, the yards mark their keels with a hidden scribe-line, and when a pirate hull is taken and broken up, the wrights pay quiet funeral-silver to the families its timber harmed. Scarlet Ana is said to respect the bay enough to leave its coasters unmolested — good shipwrights being harder to replace than cargoes `[invented]`.

`[invented]` The year's great day is Launch Festival, when every yard times its readiest hull for the same spring tide and the whole crescent goes down the slips in sequence, cradle after cradle, to a single rolling cheer — followed by the Wrights' Council solemnly planting the year's groves while the sawdust still floats on the bay.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Porto Novo](./porto_novo.md) · [Al-Manar](./al_manar.md) · [Corsair's Rest](./corsairs_rest.md) · [Ironhaven](./ironhaven.md) · [Palm Cove](./palm_cove.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

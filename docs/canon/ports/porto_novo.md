# Porto Novo — the Grain Gate of the Middle Sea

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `porto_novo` |
| name | Porto Novo |
| region | Mediterranean |
| map_x | 18 |
| map_y | 8 |
| port_fee | 5 |
| provision_cost | 1 |
| repair_cost | 2 |
| crew_cost | 4 |
| features | `shipyard` |
| chart u/v (world_map_data.gd) | 0.405 / 0.185 |

> **Description (verbatim):** "A bustling harbor city, gateway to inland trade. Grain ships fill the docks."

## 1. Harbour Architecture & Salt Road Visual Grammar

Seen flat-on from across the calm azure water, Porto Novo's quay is the Salt Road grammar in its purest Mediterranean form: a patchwork of warm ochre and cream limewashed grain warehouses leaning forward over stone wharves, no two façades quite the same near-miss tone. Timber hoist beams project from the terracotta tile gables with tackle hanging ready, and the dockside below is crowded with stacked, chalk-marked barrels awaiting the morning's lighters.

The light is the city's signature — warm golden morning harbour sun raking along the waterfront, turning the limewash honey-coloured and throwing the hoist beams' shadows long across the flagstones. Wooden brigantines ride moored in rows, sails furled, while grain ships fill the docks just as the charter says. Behind the warehouses, limestone hills carry cypress and olive groves up away from the sea, and a stone watchtower marks the harbour mouth in the regional manner.

By dusk the same quay turns copper, lanterns are hung from the hoist tackle, and the chalk marks on the barrels glow faintly against wood gone blue in the shade — the painted hour when the port's bustle slows to the creak of mooring lines. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Grain | 40 | 35 | 3.0 | 1.4 | 0.15 |
| Timber | 20 | 25 | 2.0 | 0.8 | 0.15 |
| Iron Ore | 15 | 15 | 1.5 | 1.0 | 0.15 |
| Cotton | 10 | 12 | 1.0 | 0.6 | 0.15 |
| Rum | 18 | 20 | 1.5 | 1.1 | 0.15 |
| Dyes | 8 | 10 | 1.0 | 0.6 | 0.15 |
| Pelts | 8 | 10 | 1.0 | 0.8 | 0.15 |
| Porcelain | 4 | 6 | 0.5 | 0.55 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Grain (1.4), Rum (1.1)

**Scarce / Import (affinity ≤ 0.7):** Cotton (0.6), Dyes (0.6), Porcelain (0.55)

**Captain's trade notes.** Grain is the whole game here: the deepest, cheapest grain stock in the Mediterranean, feeding The Grain Road to Al-Manar, where grain sits at 0.5 affinity and merchants bid fiercely. Further afield it pays even better at Iron Point (0.5), Jade Port (0.5), and the hungry volcanic ports of the South Seas `[invented]`. The classic loop is the grounded Cotton Crossing: grain south to Sun Harbor, cotton (1.5 there, 0.6 here) and dyes (1.4 there, 0.6 here) north — the route that clothed an empire. Porcelain from Jade Port (1.6) lands on a 0.55 market here for captains working the long eastern lanes `[invented]`. Buy timber for the shipyard at Silva Bay (1.6) rather than here (0.8). No contraband trades at Porto Novo — Opium, Black Powder, and Stolen Cargo move only through the black markets of Corsair's Rest and Spice Narrows, and the Shadow Lane to the former starts suspiciously close by `[invented]`.

## 3. Walkable Harbour Doors

### Market
A colonnaded market hall shaded by faded striped awnings, floored in grain dust that gilds every boot `[invented]`. Brass beam-scales swing over sacks stacked chest-high, and the market factor — ink-stained fingers, brass spectacles — quotes grain prices from memory in a bored sing-song `[invented]`. **Rumor:** an Al-Manar buying agent has been overpaying for early harvest lots, trying to corner the Grain Road before the autumn fleets sail `[invented]` (grounded in Al-Manar's 0.5 grain affinity). **Mood:** busy, confident, the self-assurance of a market that has never known a hungry year `[invented]`.

### Tavern
A courtyard tavern under a vine trellis, wine casks along one wall and cheap rum (1.1 locally) along the other; the host pours for grain-fleet crews, guild runners, and at least one person on any given night who claims to have sailed the Shadow Lane `[invented]`. **Rumor:** regulars whisper that Scarlet Ana's Crimson Tide has been seen refitting in a cove two headlands south, and that half the "fishermen" drinking in the corner draw her pay `[invented]` (Scarlet Ana is the canon Mediterranean corsair). **Mood:** garrulous, wine-warm, gossip traded at grain-exchange speed `[invented]`.

### Shipyard
Porto Novo carries a working `shipyard` feature. The yard spreads along the harbour's western arm — slipways, sawpits, and a half-planked hull on trestles — fed by Silva Bay timber down The Timber Run, the shipwrights' lifeline; the lane lore is blunt that Silva Bay's timber built Porto Novo's fleet. Repairs are cheap (repair_cost 2) and the yard builds everything from coastal sloops to merchant galleons `[invented]`. **Rumor:** the master shipwright is said to keep the half-model of every hull the yard ever launched in a locked loft, and to consult them like oracles before each new keel `[invented]`. **Mood:** methodical craft-pride, timber-scented patience `[invented]`.

### Merchant Guild
The guild counting-house is a dignified dressed-stone façade with tall shuttered windows and an iron-studded oak door up three steps — the Mediterranean guild grammar exactly. This is the home office of Lorenzo Conti, the Guild Merchant, sharpest-eyed of Porto Novo's captains (canon), and the clerks treat his old desk as a shrine `[invented]`. **Rumor:** the guild is drafting a premium charter for the first captain to prove a regular Mediterranean–West Africa circuit this season `[invented]` (grounded in the circuit contract family). **Mood:** urbane, precise, quietly competitive `[invented]`.

### Harbour Pier
The great pier is the city's front door and the world's: as the canonical home harbour, it is the one port every new captain already knows. Gangplanks slam down from grain ships in a steady drumbeat while the harbour master, grey-haired in a heavy tarred coat, conducts the moorings by whistle like an orchestra `[invented]`. **Rumor:** pier porters claim a weathered bronze colossus lies tumbled in the surf of an uncharted islet west of the shipping lane, toes the size of longboats `[invented]` (the Shattered Harbour Colossus is a grounded Mediterranean discovery). **Mood:** bustling, welcoming, the practiced warmth of a port that profits from strangers `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Al-Manar](./al_manar.md) | 24 | 0.12 | sloop | The Grain Road | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Silva Bay](./silva_bay.md) | 16 | 0.08 | sloop | The Timber Run | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Corsair's Rest](./corsairs_rest.md) | 18 | 0.18 | sloop | The Shadow Lane | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Ironhaven](./ironhaven.md) | 36 | 0.12 | cutter | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Sun Harbor](./sun_harbor.md) | 40 | 0.12 | cutter | The Cotton Crossing | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Grain Road — "The oldest trade route in the Mediterranean. Grain ships have sailed this lane since before memory." The Timber Run — "Short and safe — the shipwrights' lifeline. Silva Bay's timber built Porto Novo's fleet." The Shadow Lane — "Every merchant denies using it. Every merchant uses it. The line between trade and smuggling runs through these waters." The Cotton Crossing — "Mediterranean grain south, Gold Coast cotton north. The route that clothed an empire."

## 5. History, Governance & Cultural Lore

Porto Novo is the bustling harbor city of the Mediterranean, gateway to inland trade, its docks filled with grain ships — and it anchors the oldest trade route in the world, The Grain Road to Al-Manar, which grain ships have sailed since before memory. It is also, by canon, the first harbour on every new captain's chart and the home port of Lorenzo Conti, the Guild Merchant.

`[invented]` The city is governed by the Grain Tribunal, three elected syndics — one for the inland growers, one for the warehouse families, one for the fleet — who set the harvest price each equinox from the watchtower balcony, announced by flag hoist so the whole roadstead learns it at once. The Tribunal's oldest law, the Open Quay Act, guarantees any hull a berth and a fair scale regardless of flag, which is why Porto Novo grew into the gateway while prouder cities starved behind their tariffs.

`[invented]` Its respectability has a shadow, and the shadow has a name: the eighteen-distance lane to Corsair's Rest that every merchant denies using and every merchant uses. Tribunal clerks call cargoes that return from it "re-exports"; dockhands call them "night grain." Scarlet Ana's Crimson Tide takes its tithe from the lane's traffic, and more than one warehouse family is quietly suspected of paying her retainer in rum rather than reporting losses `[invented]`.

`[invented]` The civic year turns on First Sheaf, the festival of the opening harvest convoy: the year's first grain ship is dressed in olive boughs, a loaf baked from its sample sack is broken on the pier head, and every captain in harbour gets a measure of new wine — paid for, the Tribunal is careful to note, out of the port fee.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Al-Manar](./al_manar.md) · [Silva Bay](./silva_bay.md) · [Corsair's Rest](./corsairs_rest.md) · [Ironhaven](./ironhaven.md) · [Sun Harbor](./sun_harbor.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

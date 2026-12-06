# Crosswind Isle — the Free Port of All Winds

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `crosswind_isle` |
| name | Crosswind Isle |
| region | East Indies |
| map_x | 32 |
| map_y | 16 |
| port_fee | 6 |
| provision_cost | 2 |
| repair_cost | 3 |
| crew_cost | 5 |
| features | `safe_harbor` |
| chart u/v (world_map_data.gd) | 0.625 / 0.435 |

> **Description (verbatim):** "Free port at the junction of all trade winds. Everything passes through, nothing stays cheap."

## 1. Harbour Architecture & Salt Road Visual Grammar

Crosswind Isle is a lively island free-port at the meeting of the sea winds, and its harbour looks like the world shaken together: an eclectic mix of ochre limewash warehouses in the western manner standing shoulder to shoulder with teak timber piers in the eastern, crowded around a crescent bay. No single architecture rules — Mediterranean hoist gables, East Indies curved eaves, and plain honest plank sheds share the same waterfront, patched with whatever cargo last paid for the repairs.

Overhead is the port's true signature: pennants of every port and company snapping hard in the breeze, under towering bright trade-wind clouds that stack white into a blue zenith. The crescent quay below is a mosaic of stacked cargo crates of many nations — chalk-marked barrels beside bamboo baskets beside canvas-wrapped bales — with porters, factors, and crews of every coast threading between.

The light is open-ocean bright, wind-scrubbed, every colour at full saturation: turquoise bay, white cloud-towers, ochre walls, dark teak. Nothing here is old money and nothing is permanent; the isle reads as a place assembled by weather and traffic, which is exactly what it is. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Grain | 15 | 15 | 1.5 | 1.0 | 0.15 |
| Timber | 12 | 12 | 1.2 | 1.0 | 0.15 |
| Iron Ore | 10 | 10 | 1.0 | 1.0 | 0.15 |
| Cotton | 10 | 10 | 1.0 | 1.0 | 0.15 |
| Spice | 10 | 10 | 1.0 | 1.0 | 0.15 |
| Silk | 8 | 8 | 0.8 | 1.0 | 0.15 |
| Rum | 10 | 10 | 1.0 | 1.0 | 0.15 |
| Porcelain | 6 | 6 | 0.6 | 1.0 | 0.15 |
| Tea | 8 | 8 | 0.8 | 1.0 | 0.15 |
| Pelts | 6 | 8 | 1.0 | 0.9 | 0.15 |
| Tobacco | 8 | 8 | 0.8 | 1.0 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** none — no good reaches the 1.1 threshold

**Scarce / Import (affinity ≤ 0.7):** none — no good falls to the 0.7 threshold

**Captain's trade notes.** The ledger is the charter made arithmetic: eleven goods, nearly all pinned at exactly 1.0 affinity (pelts alone dips to 0.9) — everything passes through, nothing stays cheap. You will not make a fortune buying or selling here; you make it by using the isle as the fulcrum of longer levers `[invented]`. Westbound, this is where Long Crossing galleons from Sun Harbor (cotton 1.5, dyes 1.4 there) first touch the East; eastbound, it is the staging anchorage before The Porcelain Lane to Jade Port's kilns (porcelain 1.6 there) and the fan of lanes to Silk Haven (silk 1.7), Monsoon Reach (spice 1.4), and Dragon's Gate (tea 1.5) `[invented]`. Buy nothing here but time, water, and crew; sell only what you must to cover the fees `[invented]`. The `safe_harbor` feature is the real commodity: a corsair-free anchorage at the junction of every dangerous lane in the hemisphere. No contraband trades on the isle — and note the grounded smuggling lore that the Monsoon Syndicate controls every pipe of opium east of Crosswind Isle; the isle itself is the line on the map.

## 3. Walkable Harbour Doors

### Market
An open exchange square where eleven goods trade in eleven accents, prices chalked on a great slate the brokers call the Weathervane because it never points anywhere for long `[invented]`. **Rumor:** a Sun Harbor galleon is overdue on the Long Crossing, and the grain brokers are already — discreetly — adjusting tomorrow's chalk `[invented]` (grounded: the 64-distance, 0.18-danger lane; "many set out, fewer arrive"). **Mood:** fast, fair, and utterly unsentimental; the isle's only loyalty is the posted price `[invented]`.

### Tavern
The Junction `[invented]` is the crossroads of the crossroads: a sprawling plank hall where Long Crossing survivors drink beside Porcelain Lane regulars, and the house rule — all flags leave the rack at the door — is enforced by a one-eyed host who has heard every war story twice `[invented]`. **Rumor:** Rui Campos, the archipelago pilot, takes his winter berth here when not threading straits for hire (his East Indies/South Seas beat is canon), and the chair by the chart-wall is his by custom `[invented]`. **Mood:** polyglot, celebratory, the relief of arrival made audible `[invented]`.

### Shipyard
**No shipyard service here** — a famous irony for the East's busiest anchorage. The nearest working `shipyard` is at [Monsoon Reach](./monsoon_reach.md), 24 by sloop. The isle maintains a repair row along the crescent's southern horn: careening hard, sheer-legs, spar racks, and rigging lofts that can cure anything short of broken frames `[invented]`. Captains bound beyond patch here and build elsewhere `[invented]`. **Rumor:** the repair row's master keeps a salvage claim, never exercised, on a bleached caravel wreck high on a mid-ocean reef west of the isle — the old explorer's hull with the brass astrolabe, which every crew that sights it swears is unlucky to touch `[invented]` (the Wreck of the Santa Luciana is a grounded Central Ocean discovery). **Mood:** triage cheerfulness; the row has seen worse, whatever yours is `[invented]`.

### Merchant Guild
The free port's guild hall is a clearing-house more than a counting-house: contracts from five regions repost here, and the clerks' great game is matching inbound holds to outbound paper before the wind turns `[invented]`. **Rumor:** the guild quietly brokers the Syndicate boundary — east of the isle, Typhoon Mei's writ runs on certain cargoes; west of it, the guild's does — and the fee for forgetting which side you are on is posted nowhere `[invented]` (grounded seed: the Syndicate controls opium east of Crosswind Isle). **Mood:** neutral as a scale, and as exact `[invented]`.

### Harbour Pier
The crescent bay is the safest water in the hemisphere — the `safe_harbor` feature is the isle's charter and its fortune: corsairs do not hunt here, by a truce nobody signed and everybody keeps `[invented]` (the feature itself is grounded). Anchorage is assigned by the harbour master's famous board of wooden ship-tokens, shuffled hourly `[invented]`. **Rumor:** pilots say even Typhoon Mei's own junks have anchored here under plain pennants, unarmed and unbothered — the truce holding precisely because every flag, honest or not, needs one place the wind can be waited out `[invented]`. **Mood:** the deep calm of neutral ground, pennants thundering overhead `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Jade Port](./jade_port.md) | 28 | 0.1 | sloop | The Porcelain Lane | [East Indies lanes](../lanes/east_indies.md) |
| [Monsoon Reach](./monsoon_reach.md) | 24 | 0.09 | sloop | — | [East Indies lanes](../lanes/east_indies.md) |
| [Silk Haven](./silk_haven.md) | 32 | 0.12 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Dragon's Gate](./dragons_gate.md) | 30 | 0.11 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Sun Harbor](./sun_harbor.md) | 64 | 0.18 | galleon | The Long Crossing | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Iron Point](./iron_point.md) | 60 | 0.16 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Pearl Shallows](./pearl_shallows.md) | 56 | 0.15 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Ember Isle](./ember_isle.md) | 56 | 0.19 | galleon | — | [Inter-regional lanes](../lanes/inter_regional.md) |

Eight charted lanes — the most connected harbour in the world. Grounded lane lore: The Porcelain Lane — "From the free port to the kiln masters. Every piece of porcelain in the west passed through here." The Long Crossing — "Weeks of open water. The route that separates traders from merchants. Many set out. Fewer arrive."

## 5. History, Governance & Cultural Lore

Crosswind Isle is the free port at the junction of all trade winds — the hinge of the world's commerce, where everything passes through and nothing stays cheap. Eight charted lanes meet here, more than at any other harbour: the western galleon roads from Sun Harbor, Iron Point, and Pearl Shallows; the eastern sloop lanes to the kilns, looms, and spice wharves; and the southern passage to Ember Isle. The Porcelain Lane's lore gives the isle its epitaph in advance: every piece of porcelain in the west passed through here.

`[invented]` The isle has no king, guild-sovereign, or garrison commander; it is governed by the Wind Court, a council of whoever currently holds the port's twelve chartered wharf-rights, which are bought and sold like any other cargo. The constitution is the Free Anchorage Compact, three clauses long: all flags may anchor, no cargo may be seized, no wake may be fought in. The Compact's enforcement mechanism is the isle's entire existence — break it, and the junction closes to you, which for any trading nation or corsair fleet alike is a slow sentence of death by detour.

`[invented]` The `safe_harbor` truce is the Compact's miracle and its mystery. Chroniclers note that the isle has been "taken" four times in its history, each conqueror discovering within a season that a junction owned is a junction avoided, and quietly restoring the Compact with their own seal at the bottom. The Monsoon Syndicate is only the latest power to learn the arithmetic: Typhoon Mei's opium writ runs east of the isle (grounded in the smugglers' lore), stops at its horizon, and her captains anchor in the crescent as politely as any grain-master `[invented]`.

`[invented]` Isle culture is arrival culture. The year is counted not in months but in fleets — "Long Crossing season," "the porcelain tide" — and the port's single great holiday, Allflags, falls on the day the first western galleon of the year raises the crescent: every pennant on the isle is flown at once, every tavern pours the first round free, and the harbour master reads aloud, from the oldest ledger, the names of the ships that set out the year the isle was founded. No one knows anymore which ones arrived. The isle drinks to all of them equally, which is the whole of its philosophy.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Jade Port](./jade_port.md) · [Monsoon Reach](./monsoon_reach.md) · [Silk Haven](./silk_haven.md) · [Dragon's Gate](./dragons_gate.md) · [Sun Harbor](./sun_harbor.md) · [Iron Point](./iron_point.md) · [Pearl Shallows](./pearl_shallows.md) · [Ember Isle](./ember_isle.md)
- Lane atlases: [East Indies lanes](../lanes/east_indies.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

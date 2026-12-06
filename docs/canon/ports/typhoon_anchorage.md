# Typhoon Anchorage — the Storm Refuge

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `typhoon_anchorage` |
| name | Typhoon Anchorage |
| region | South Seas |
| map_x | 40 |
| map_y | 30 |
| port_fee | 4 |
| provision_cost | 1 |
| repair_cost | 2 |
| crew_cost | 4 |
| features | `shipyard` |
| chart u/v (world_map_data.gd) | 0.770 / 0.845 |

> **Description (verbatim):** "Storm-battered harbor that only the boldest captains visit. Pearls and rare goods reward the brave."

## 1. Harbour Architecture & Salt Road Visual Grammar

Typhoon Anchorage lies inside a curved rocky atoll — a storm-braced refuge harbour whose first architecture is the reef itself, extended by a thick stone breakwater against which the foaming outer surf spends itself in white explosions. Within that double shield the water gentles, and low, heavy, lashed-hardwood piers — the regional grammar of storm-braced timber, every joint rope-bound and replaceable — carry the port's business just above the chop.

The hulls alongside tell the port's story: battered trading ships sheltering from the open South Seas, rigging struck low, scars of weather still on their topsides. Ashore, everything is built squat and lashed down; nothing stands taller than it must, and every roofline is cabled to ringbolts in the rock. `[invented]` Above it all, the regional sky: towering grey sea clouds in mountainous ranges, split by dramatic sunlit breaks that sweep the anchorage like searchlights — brightness and threat in the same frame.

The palette is surf-white, storm-grey, hardwood-brown, and the sudden implausible turquoise of the atoll shallows when the sun finds them — the South Seas contrast of neon reef against ink-dark open water, here pressed into service as a fortress wall. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Pearls | 20 | 15 | 2.0 | 1.7 | 0.15 |
| Timber | 25 | 22 | 2.5 | 1.4 | 0.15 |
| Spice | 12 | 10 | 1.5 | 1.2 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.45 | 0.15 |
| Porcelain | 2 | 4 | 0.5 | 0.45 | 0.15 |
| Medicines | 8 | 10 | 1.0 | 0.8 | 0.15 |
| Rum | 5 | 8 | 0.8 | 0.6 | 0.15 |
| Pelts | 6 | 8 | 1.0 | 0.9 | 0.15 |
| Grain | 4 | 6 | 0.5 | 0.55 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Pearls (1.7), Timber (1.4), Spice (1.2)

**Scarce / Import (affinity ≤ 0.7):** Silk (0.45), Porcelain (0.45), Rum (0.6), Grain (0.55)

**Captain's trade notes.** The charter's promise — pearls and rare goods reward the brave — is the ledger's first line: pearls at 1.7 (with Pearl Shallows, the world's richest bed) and twenty in stock. As everywhere in the pearl trade, the great silver is in the guild's discreet royal charters rather than port-to-port hauling, since every pearl port holds high affinity `[invented]`. Storm-salvaged timber (1.4) is the practical export: one Typhoon Alley run north feeds Monsoon Reach's 0.45-affinity, shipyard-hungry market — the tightest timber arbitrage on the charts `[invented]`. Spice (1.2) tops off holds. Inbound, the anchorage pays for refinement it cannot make: silk and porcelain both at 0.45 (cheapest at Silk Haven 1.7 and Jade Port 1.6, one Alley run away), rum at 0.6 (Coral Throne next door holds 1.3), grain at 0.55 `[invented]`. Provisions cost 1 and repairs cost 2 — cheap for good reason: this is where the South Seas refits. No black market; contraband belongs to Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A storm-shuttered trading hall where pearl lots are shown in weather-glass light and timber is sold off the salvage racks, still smelling of the wrecks it outlived `[invented]`. **Rumor:** the last Alley convoy left a silk consignment unsold at double price — first bolt gone in an hour, the rest hoarded by the master's wife against the next captain's desperation `[invented]` (grounded in silk affinity 0.45, stock 3). **Mood:** quartermaster's bluntness; prices posted, never argued `[invented]`.

### Tavern
The Eye `[invented]` — so named because it sits dead centre of the atoll ring and stays calm in anything `[invented]` — serves hot food, scarce rum (0.6), and hammock-space to crews waiting out weather. **Rumor:** wayfinder stones ring a crystal atoll somewhere east of here, star-aligned, older than any guild chart — and the old pilots say the ring's alignments point the only safe heading through the Alley in the blind months `[invented]` (the Star-Carved Atoll Ring is a grounded South Seas discovery; the navigational claim is tavern talk). **Mood:** survivors' fellowship; nobody here brags about weather, having met it `[invented]`.

### Shipyard
Typhoon Anchorage carries a working `shipyard` feature — the only one in the South Seas. The yard works inside a stone-walled basin: slips cut into the atoll rock, lashed-hardwood sheer-legs, and shipwrights whose speciality is rebuilding what the Alley half-destroys `[invented]`. Repair_cost 2 makes it the refit stop for the whole region, and the timber stock (1.4 affinity, 25 units) feeds it `[invented]`. **Rumor:** the master shipwright salvage-logs every wreck the storms deliver to the outer reef, and his yard can tell a captain which lost ship a replacement plank once served — some captains pay extra for lucky timber, some pay extra to avoid it `[invented]`. **Mood:** unsentimental resurrection; the yard's motto is said to be "she'll float angrier" `[invented]`.

### Merchant Guild
A squat stone office double-shuttered against spray, where the clerk underwrites Alley passages and pays out on too few of them `[invented]`. South Seas expedition charters west post here (grounded contract family: "Few have returned with profit"). **Rumor:** the clerk keeps the Alley Book — every passage attempted, every ship lost, every captain's margin — and will show a page to any captain about to sail it, as warning or as challenge, depending on the face `[invented]`. **Mood:** actuarial grimness relieved by genuine respect for the bold `[invented]`.

### Harbour Pier
The lashed-hardwood piers flex with the swell like living things; mooring here means doubled lines, chafing gear, and the pier-master's inspection before the first rope goes ashore `[invented]`. Port fee is a modest 4 silver — the atoll wants ships to come `[invented]`. **Rumor:** pilots say Old Coral himself shelters his Deep Reef hulls in the atoll's lee during the worst blows, pays his fees in pearls, and has never once broken the refuge-peace — the anchorage being the one thing in the South Seas even corsairs will not foul `[invented]` (Old Coral's Deep Reef is the canon South Seas corsair; the refuge-truce is the invention). **Mood:** storm-watch discipline, gallows cheer `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Ember Isle](./ember_isle.md) | 24 | 0.14 | sloop | — | [South Seas lanes](../lanes/south_seas.md) |
| [Coral Throne](./coral_throne.md) | 22 | 0.13 | brigantine | — | [South Seas lanes](../lanes/south_seas.md) |
| [Monsoon Reach](./monsoon_reach.md) | 52 | 0.2 | galleon | Typhoon Alley | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: Typhoon Alley — "Named for obvious reasons. The monsoon winds funnel through here like a gauntlet. Timing is survival."

## 5. History, Governance & Cultural Lore

Typhoon Anchorage is the storm-battered harbor that only the boldest captains visit — the southern terminus of Typhoon Alley, the galleon gauntlet to Monsoon Reach where the monsoon winds funnel through like a gauntlet and timing is survival. It is also the South Seas' only shipyard port: the place the region's hulls are born and reborn.

`[invented]` The anchorage is governed by the Breakwater Watch, a council of the pier-master, the yard-master, and the keeper of the storm-glass tower, under a constitution a single sentence long: the refuge is never closed. Any hull, any flag, any cargo may enter when the cones are hoisted — a law written after the atoll's founders, themselves wrecked traders, were once refused shelter elsewhere in a blow. Harbour dues are waived entirely during declared storms, and the Watch recoups the cost in the one currency the anchorage never lacks: salvage.

`[invented]` Salvage law is the anchorage's deep culture. The storms deliver timber, cargo, and sometimes crews to the outer reef, and the Watch's salvage code — older than its charter — divides every recovery in fixed shares: one part to the finder, one to the yard, one to the storm-fund that feeds and berths wrecked sailors until they ship out again. Pearls dived from the atoll's own lagoon belong to whoever brings them up, which is why the anchorage's divers are the boldest and its pearl market (1.7) among the richest anywhere; the reef gives generously, the divers say, because it takes generously `[invented]`.

`[invented]` The year's solemnity is Cones Down, the day the last storm season's signals are struck: the Watch reads the names of ships lost in the Alley that year, the yard hammers one trenail into the memorial keel — an unfinished hull kept permanently on the oldest slip — and then the anchorage, having mourned efficiently, throws the loudest feast south of the Narrows. Boldness, the pier-master toasts yearly, is grief that learned to sail.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Ember Isle](./ember_isle.md) · [Coral Throne](./coral_throne.md) · [Monsoon Reach](./monsoon_reach.md)
- Lane atlases: [South Seas lanes](../lanes/south_seas.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

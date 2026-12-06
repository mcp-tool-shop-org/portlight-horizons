# Palm Cove — the Rum Lagoon

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `palm_cove` |
| name | Palm Cove |
| region | West Africa |
| map_x | 10 |
| map_y | 26 |
| port_fee | 3 |
| provision_cost | 1 |
| repair_cost | 5 |
| crew_cost | 3 |
| features | — |
| chart u/v (world_map_data.gd) | 0.175 / 0.695 |

> **Description (verbatim):** "A sheltered cove where rum barrels outnumber the inhabitants. Cheapest provisions on the coast."

## 1. Harbour Architecture & Salt Road Visual Grammar

Palm Cove is painted at its best hour: warm golden dusk over a sheltered West African lagoon, low limewashed rum storehouses and timber piers under swaying coconut palms. The buildings keep deliberately low profiles — single-storey, thick-walled, whitewash gone cream with age — tucked into the curve of the bight the charts name for the cove itself.

The quay furniture is the port's whole economy on display: stacked rum hogsheads in tiers along sandy stone steps, coiled mooring lines, and the day's last handcarts standing empty. As the light fails, glowing oil lanterns come out along the piers and the storehouse doors, each flame doubled in the calm warm water of the lagoon — the Salt Road's lantern-at-dusk register, soft amber against deepening blue.

Nothing here is fortified and nothing is tall; the cove hides by being modest, palms screening the storehouses from seaward so that a passing ship sees only beach and green until she is inside the bight. The crispest shadows belong to midday; the dusk belongs to lamplight, barrel-hoops glinting, and the smell of molasses on the land breeze. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Rum | 40 | 35 | 3.0 | 1.7 | 0.15 |
| Grain | 12 | 15 | 1.5 | 0.7 | 0.15 |
| Timber | 8 | 10 | 1.0 | 0.6 | 0.15 |
| Cotton | 15 | 18 | 1.5 | 1.1 | 0.15 |
| Tobacco | 18 | 15 | 2.0 | 1.3 | 0.15 |
| Pelts | 8 | 10 | 1.0 | 0.9 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Iron Ore | 5 | 8 | 0.8 | 0.6 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Rum (1.7), Cotton (1.1), Tobacco (1.3)

**Scarce / Import (affinity ≤ 0.7):** Grain (0.7), Timber (0.6), Silk (0.5), Iron Ore (0.6)

**Captain's trade notes.** Rum at 1.7 affinity and 40 barrels deep is the cove's name and fortune — the cheapest rum in the world. It sells spectacularly at Silk Haven (0.45), Stormwall (0.5), and across the whole rum-dry East Indies (Jade Port, Monsoon Reach, Dragon's Gate, Spice Narrows all 0.6) `[invented]`. Tobacco (1.3) pairs with it for the Dragon's Gate run (0.5 there) `[invented]`. Provisions at cost 1 make this the coast's favourite victualling stop before long lanes (grounded: "cheapest provisions on the coast"). Inbound, the cove wants what the lagoon cannot grow or forge: grain (0.7) from Porto Novo (1.4), timber (0.6) from Silva Bay (1.6) along the direct brigantine lane, iron (0.6) from Iron Point (1.7) one short hop east `[invented]`. Beware the repair bill — repair_cost 5, the world's highest together with Silk Haven and Spice Narrows; do not arrive leaking `[invented]`. No black market here, whatever the cove's reputation: contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
An open-sided palm-thatch hall where hogsheads are tapped for tasting straight off the tier, and the scale-master chalks proof-marks on the barrel heads `[invented]`. Half the stock never touches a ledger page until it is already aboard `[invented]`. **Rumor:** a rum-drought contract out of the north paid a visiting captain more per barrel than the whole cove earns in a market day — now every still inland is running hot `[invented]` (grounded in the rum-shortage contract family and restock 3.0). **Mood:** loose, laughing, sharper than it pretends `[invented]`.

### Tavern
The cove is one long tavern by dusk, but the house with the lantern-ring porch is the heart of it: rum at grower's prices, hammocks out back, and a standing rule that no one asks what cargo brought you `[invented]`. This is the home port of Vasco Duarte, the Coast Runner (canon), and the regulars still set a cup on the end of the bar for him on moonless nights — his sailing weather `[invented]`. **Rumor:** south in the bight, thousands of white herons nest on a crescent sandbar; the old coasters use the wheeling flocks at dawn as a fix no fog can hide `[invented]` (the Lagoon of White Herons is a grounded discovery sheltered inside the southern bight). **Mood:** warm, nocturnal, conspiratorial in the friendliest way `[invented]`.

### Shipyard
**No shipyard service here** — and the cove's brutal repair_cost of 5 says so in silver. The nearest working `shipyard` with a direct lane is [Silva Bay](./silva_bay.md), 44 north by brigantine. The cove itself offers a careening beach of soft sand and palm-trunk rollers where a hull can be heeled, scraped, and payed with local pitch — good enough for coasting, not for a crossing `[invented]`. **Rumor:** the beach-master salvages wrecks off the bight and swears one keel he pulled bore Silva Bay's hidden scribe-line under forty years of weed `[invented]`. **Mood:** barefoot competence, no hurry at all `[invented]`.

### Merchant Guild
The guild presence is one sun-bleached clerk in a one-room office who processes more cargo per head than any office on the coast and resents every form of it `[invented]`. **Rumor:** the clerk's manifest book and the cove's actual exports agree only in good years; guild inspectors who come to reconcile them tend to leave relaxed, sunburnt, and persuaded `[invented]` (grounded in the cove's smuggler reputation — Vasco Duarte's canon trade). **Mood:** paperwork-averse, hospitality-forward `[invented]`.

### Harbour Pier
Timber piers on palm piles reach into the lagoon, their lanterns the first thing a ship sees clearing the bight `[invented]`. Port fee is a friendly 3 silver and the pier-master collects it with a dipper of rum as receipt `[invented]`. **Rumor:** night fishermen say a darkened sloop threads the bight on the new moon without ever showing a lantern — and that the pier-master leaves one berth clear anyway `[invented]` (consistent with the canon Coast Runner's nocturnal trade). **Mood:** sleepy by day, humming by lantern-light `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Sun Harbor](./sun_harbor.md) | 20 | 0.1 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Iron Point](./iron_point.md) | 22 | 0.11 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Pearl Shallows](./pearl_shallows.md) | 20 | 0.09 | sloop | — | [West Africa lanes](../lanes/west_africa.md) |
| [Silva Bay](./silva_bay.md) | 44 | 0.13 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |

## 5. History, Governance & Cultural Lore

Palm Cove is the sheltered cove where rum barrels outnumber the inhabitants and provisions are the cheapest on the coast — the small, easy-going southern counterweight to Sun Harbor's great wharf, tucked in the bight that bears its name on the world charts. It is also, by canon, the home port of Vasco Duarte, the Coast Runner, nocturnal contraband captain of the Atlantic shore.

`[invented]` The cove has no court, no factor-assembly, and no garrison; it is governed, insofar as the word applies, by the Still-Keepers — the dozen families who own the inland distilleries — meeting under the oldest palm on the beach when something actually needs deciding. Their one standing law is the Dry Pier Act: all disputes are settled before drinking begins, because nothing agreed after sundown is enforceable. Visitors mock the arrangement until they notice the cove has not had a feud in living memory.

`[invented]` Palm Cove's history is a smuggler's history told as comedy. The cove supplied rum to every flag in every war the bigger ports fought, invoiced all sides impartially, and was burned for it exactly once — after which the Still-Keepers moved the stills inland, replanted the palm screen, and adopted their motto: "the sea forgets, the ledger forgives." Duarte's famous night-runs are only the newest verses of a very old song, and half the coasting pilots on the Gold Coast current learned their trade dodging the same revenue cutters his sloop still embarrasses `[invented]`.

`[invented]` The festival year peaks at Proofing Night, when the season's new rum is tasted barrel by barrel along the pier in strict silence — the cove's single solemn custom — until the Still-Keepers nod, the lanterns are lit all at once, and the silence ends emphatically until dawn.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Sun Harbor](./sun_harbor.md) · [Iron Point](./iron_point.md) · [Pearl Shallows](./pearl_shallows.md) · [Silva Bay](./silva_bay.md)
- Lane atlases: [West Africa lanes](../lanes/west_africa.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

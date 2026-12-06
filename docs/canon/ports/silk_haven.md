# Silk Haven — the Grand Eastern Emporium

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `silk_haven` |
| name | Silk Haven |
| region | East Indies |
| map_x | 42 |
| map_y | 8 |
| port_fee | 7 |
| provision_cost | 3 |
| repair_cost | 5 |
| crew_cost | 8 |
| features | — |
| chart u/v (world_map_data.gd) | 0.805 / 0.185 |

> **Description (verbatim):** "Premier silk market of the eastern waters. Rum and iron are scarce luxuries here."

## 1. Harbour Architecture & Salt Road Visual Grammar

Silk Haven at sunlit afternoon is the East's grandest composition: ornate curved-roof silk guild halls — the regional sweep of dark ceramic tile raised to palatial scale — above whitewashed stone quays that curve in a long crescent around a deep emerald bay. Where other ports stack cargo, Silk Haven drapes it: colourful canvas awnings shade open bales and bolts of silk, so the waterfront itself reads like a loom threaded in saffron, crimson, and jade.

Tall wooden merchant junks ride at anchor in the deep water, too stately for the inner quay, served by trains of lighters. The carved teak verandas of the guild halls overhang the promenade in tiers, lacquer lanterns spaced along them with imperial regularity, and the afternoon sun lays long warm bands across the white stone, striping shade and glare beneath the awnings.

Behind the halls the emerald hillsides climb in terraces — mulberry green, the eye assumes, whether or not it can tell from the harbour — and the whole scene balances opulence against order: the richest cargo in the world, displayed in the open, because no one here would dare. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Silk | 40 | 35 | 3.5 | 1.7 | 0.15 |
| Porcelain | 15 | 12 | 1.5 | 1.2 | 0.15 |
| Spice | 10 | 12 | 1.0 | 0.9 | 0.15 |
| Rum | 5 | 8 | 0.8 | 0.45 | 0.15 |
| Dyes | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Iron Ore | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Cotton | 5 | 8 | 0.8 | 0.55 | 0.15 |
| Grain | 4 | 6 | 0.5 | 0.55 | 0.15 |
| Pelts | 3 | 5 | 0.5 | 0.6 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Silk (1.7), Porcelain (1.2)

**Scarce / Import (affinity ≤ 0.7):** Rum (0.45), Dyes (0.5), Iron Ore (0.5), Cotton (0.55), Grain (0.55), Pelts (0.6)

**Captain's trade notes.** The deepest, cheapest silk in the world (1.7, stock 40) — and nearly everywhere else wants it: Coral Throne (0.4), Ironhaven (0.45), Typhoon Anchorage (0.45), and the whole Mediterranean and Atlantic at 0.5 `[invented]`. The Silk Road by Sea to Jade Port (18, danger 0.07 — the gentlest lane in the East) pairs the two oldest trades, silk against porcelain, for steady short-haul silver `[invented]`. Inbound is where fortunes compound: the charter calls rum and iron scarce luxuries, and the ledger agrees — rum at 0.45 is the single hungriest rum market in the world, fed cheapest from Palm Cove (1.7) or Corsair's Rest (1.5); iron at 0.5 rewards Ironhaven and Iron Point cargo (both 1.7) `[invented]`. West African dyes (1.4 at Sun Harbor and Pearl Shallows) land on a 0.5 market for the dye-hungry looms, and Thornport pelts (1.5) meet 0.6 `[invented]`. Budget for the overheads — crew_cost 8 and repair_cost 5 are the world's steepest — and note there is no black market: contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
The silk exchange fills the grandest of the curved-roof halls: bolts unrolled down polished counters in waterfalls of colour, graded by touch behind silk screens so no buyer can read another's face `[invented]`. **Rumor:** the guild has quietly embargoed its finest grade this season — every top bolt is spoken for by a southern king's tribute agents, paying in pearls `[invented]` (grounded seed: Coral Throne's king demands tribute in silk and trades pearls). **Mood:** sumptuous, silken-voiced, pitiless on price `[invented]`.

### Tavern
A lacquered veranda-house where the rum costs more than the silk — nearly literally, at 0.45 affinity — and sailors toast with rice wine while factors sip thimbles of imported spirit like medicine `[invented]`. **Rumor:** a gilded timber pagoda stands on a sheer sea needle somewhere south of the strait approaches, its bronze chimes audible a league out; junk crews becalmed nearby swear the chimes rang them a course through the fog `[invented]` (the Cliff of the Wind Pagoda is a grounded East Indies discovery). **Mood:** refined on the veranda, salt-plain in the snug, both overcharged `[invented]`.

### Shipyard
**No shipyard service here**, and the repair ledger is frank about it: repair_cost 5, the world's worst tied with Palm Cove and Spice Narrows. The nearest working `shipyard` is at [Monsoon Reach](./monsoon_reach.md), 22 by sloop, whose endurance-built slips serve the whole emporium fleet. Locally the guild tolerates only a cosmetic wharf — gilders, carvers, and sailmakers who will make a battered hull presentable for the silk quay without making her sound `[invented]`. **Rumor:** the gilders' wharf once repainted a corsair prize so beautifully that her own former crew failed to recognize — and tried to buy — her `[invented]`. **Mood:** artisans of appearances, cheerfully candid that it is only appearance `[invented]`.

### Merchant Guild
The Silk Guild is the port's true sovereign, and its counting hall is a palace of ledgers where luxury-discreet commissions arrive under seal — a governor's wedding here, a collector's quiet vanity there (grounded contract lore: "Only the finest silk will do. Speak of this to no one.") `[invented]`. **Rumor:** the guild pays a standing premium for captains who can deliver silk west without touching Crosswind Isle's open market — exclusivity being worth more than speed `[invented]`. **Mood:** velvet procedure over steel accounting `[invented]`.

### Harbour Pier
The whitewashed crescent quay is swept twice daily — silk suffers no tar — and porters wear soft-soled sandals by guild ordinance `[invented]`. Deep-water junks anchor out; everything crosses the emerald bay in canopied lighters `[invented]`. **Rumor:** the pilots' bench keeps a quiet book on which lighter-house smuggles bolts past the guild's tally — and the guild keeps a quieter one on the pilots `[invented]`. **Mood:** polished, perfumed, premium — like everything here, including the crew wages (8 silver, dearest in the world) `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Crosswind Isle](./crosswind_isle.md) | 32 | 0.12 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |
| [Jade Port](./jade_port.md) | 18 | 0.07 | sloop | The Silk Road by Sea | [East Indies lanes](../lanes/east_indies.md) |
| [Monsoon Reach](./monsoon_reach.md) | 22 | 0.1 | sloop | — | [East Indies lanes](../lanes/east_indies.md) |
| [Spice Narrows](./spice_narrows.md) | 20 | 0.11 | brigantine | — | [East Indies lanes](../lanes/east_indies.md) |

Grounded lane lore: The Silk Road by Sea — "Where porcelain meets silk. The two oldest trades in the East, connected by the shortest route."

## 5. History, Governance & Cultural Lore

Silk Haven is the premier silk market of the eastern waters, the grand emporium of the East Indies, where rum and iron — the charter notes with a straight face — are scarce luxuries. Its defining lane is The Silk Road by Sea to Jade Port: the two oldest trades in the East, silk and porcelain, connected by the shortest route.

`[invented]` The port is ruled outright by the Silk Guild, a merchant republic in all but name, whose Loom Council of twelve weaver-houses elects a First Factor to a seven-year term measured — by charming ancient custom — as "one bolt": the time a ceremonial loom in the guild hall takes to weave a single continuous length. Law here is contract law; the gravest civic punishment is the Unravelling, public cancellation of all one's contracts at once, which has ended houses faster than any fire.

`[invented]` Silk Haven's history is a long argument about exclusivity. The guild built its fortune on controlled scarcity, and its archives record three Thread Wars — trade conflicts fought entirely with embargoes, corners, and poached weavers — against the open market of Crosswind Isle, all of which the free port won by simply continuing to exist. The southern tribute trade is the current chapter: the reef king of Coral Throne demands tribute in silk (grounded), pays in pearls, and the Loom Council debates each season whether it is selling cloth to a customer or paying rent to a storm `[invented]`.

`[invented]` The city's gentlest custom belongs to its sailors rather than its merchants: a crew departing on a long lane buys a single silk ribbon, ties it to the backstay, and lets the wind take it somewhere over the horizon. Guild factors deplore the waste annually, in a report no one reads, written — of course — on silk.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Crosswind Isle](./crosswind_isle.md) · [Jade Port](./jade_port.md) · [Monsoon Reach](./monsoon_reach.md) · [Spice Narrows](./spice_narrows.md)
- Lane atlases: [East Indies lanes](../lanes/east_indies.md)
- [Sea Lane Atlas index](../lanes/README.md)

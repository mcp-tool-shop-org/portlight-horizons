# Thornport — the Whalers' Exchange

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `thornport` |
| name | Thornport |
| region | North Atlantic |
| map_x | 11 |
| map_y | 10 |
| port_fee | 5 |
| provision_cost | 1 |
| repair_cost | 3 |
| crew_cost | 3 |
| features | — |
| chart u/v (world_map_data.gd) | 0.220 / 0.275 |

> **Description (verbatim):** "Whaling town turned trading post. Tea and tobacco are the local currency. Medicines fetch gold."

## 1. Harbour Architecture & Salt Road Visual Grammar

Thornport is a weathered northern whaling and timber trading post, its waterfront a wet stone slipway polished black by generations of hauled keels. Steep dark-shingled timber warehouses lean out over the slipway, shoulder to shoulder, their gables pitched hard against snow and spray in the regional grammar of tarred black-brown framing and heavy roofs.

Along the quay the working clutter is the decoration: stacked oak casks, tar barrels, and handcarts queued between mooring posts, hemp lines coiled over bollards worn smooth. Behind the town, cold pine hills climb straight into coastal fog, so the upper edge of every view dissolves into silver-grey mist. The light is low and raking, the North Atlantic's thin chilly sun glancing off wet shingle and dark steel-blue water.

The old whaling bones still show through the trading-post skin: flensing ramps gone green at the tideline, a try-works chimney cold at the slipway's end, harpoon racks repurposed to hang drying nets — a town that changed cargoes without changing clothes. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Tea | 25 | 22 | 2.5 | 1.5 | 0.15 |
| Tobacco | 30 | 25 | 3.0 | 1.6 | 0.15 |
| Timber | 20 | 18 | 2.0 | 1.2 | 0.15 |
| Pelts | 18 | 15 | 2.0 | 1.5 | 0.15 |
| Medicines | 5 | 8 | 0.8 | 0.45 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Spice | 4 | 6 | 0.6 | 0.5 | 0.15 |
| Porcelain | 2 | 4 | 0.3 | 0.5 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Tea (1.5), Tobacco (1.6), Timber (1.2), Pelts (1.5)

**Scarce / Import (affinity ≤ 0.7):** Medicines (0.45), Silk (0.5), Spice (0.5), Porcelain (0.5)

**Captain's trade notes.** The port's own charter says it best: tea and tobacco are the local currency, and medicines fetch gold. In silver terms that means tobacco (1.6) and tea (1.5) load cheap here and sell high at Stormwall (tobacco 0.55) one short hop down The Tea and Tobacco Road, at Al-Manar (tea 0.6), and far south at Coral Throne (tea 0.5) `[invented]`. Pelts (1.5) are the sleeper cargo — they fetch strong prices at Silk Haven (0.6), Jade Port (0.7), and Dragon's Gate (0.7) for any captain already making the eastern run `[invented]`. Coming home, fill the hold with medicines from Stormwall (1.4) — an 18-distance lane for a 0.45-affinity market is the tightest arbitrage loop in the North Atlantic `[invented]`. Luxuries (silk, spice, porcelain, all 0.5) brought back from the East Indies land handsomely too. No black market here: contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A draughty shingled exchange hall that still smells faintly of whale oil under the newer scents of tea chests and tobacco leaf `[invented]`. Brokers price goods in pinches and twists as often as in coin — the factor's scales carry a brass caddy-spoon for exactly that purpose `[invented]`. **Rumor:** a chest of porcelain came in last season and sold before it cleared the scale; the factor has standing orders for any eastern ware, no questions about the route `[invented]` (grounded in porcelain affinity 0.5, stock 2). **Mood:** shrewd, neighbourly, allergic to haggling theatrics `[invented]`.

### Tavern
The warmest room in the north: pine logs in the hearth, tobacco smoke hanging in blue ribbons under the beams, tea served in whalebone-handled mugs alongside the ale `[invented]`. Provisions are famously cheap (provision_cost 1), so crews linger. **Rumor:** old harpooners claim the sea-carved runestones on the misty skerries to the south mark star bearings no guild chart carries — and that a navigator who reads them right can shave days off the western crossing `[invented]` (the Sunken Fjord Runestones are a grounded North Atlantic discovery). **Mood:** storytelling warmth; every third tale is about the whale that was never caught `[invented]`.

### Shipyard
**No shipyard service here.** Thornport hauls out small craft on its stone slipway, but real yard work means [Ironhaven](./ironhaven.md), 22 distant — the nearest port with the `shipyard` feature. What remains is a whaler's repair slip: two sawpits, a steam-box for planking, and a rigger who can turn a spare spar by eye `[invented]`. **Rumor:** the slip-master keeps a half-carved figurehead under canvas, commissioned by a captain who never returned from the Westerlies `[invented]`. **Mood:** patient make-do; "we'll get you to Ironhaven floating" is a promise, not a joke `[invented]`.

### Merchant Guild
A trim clapboard office at the quay head, its clerk keeping double ledgers — one in silver, one in the town's informal tea-and-tobacco credit `[invented]` (grounded in the port description's "local currency"). Tea-shortage contracts for the North Atlantic and Mediterranean post here regularly. **Rumor:** the clerk is quietly brokering a medicines charter at better-than-guild rates on behalf of the town's only physician `[invented]` (grounded in medicines affinity 0.45). **Mood:** practical, ledger-proud, softer than the guild manual allows `[invented]`.

### Harbour Pier
Handcarts rattle down the wet slipway to meet every tide; mooring here is cheap and quick, and the harbour master — a retired whaleboat steerer — logs arrivals from memory as much as from the book `[invented]`. **Rumor:** pelt hunters upriver are paying for passage east, convinced the Jade Port factors will pay triple for winter fur `[invented]` (grounded: pelts 1.5 here, 0.7 at Jade Port). **Mood:** easy-going, fog-patient, glad of any new face `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Ironhaven](./ironhaven.md) | 22 | 0.08 | sloop | — | [North Atlantic lanes](../lanes/north_atlantic.md) |
| [Stormwall](./stormwall.md) | 18 | 0.1 | sloop | The Tea and Tobacco Road | [North Atlantic lanes](../lanes/north_atlantic.md) |

Grounded lane lore: The Tea and Tobacco Road — "Thornport's warmth heading to Stormwall's cold. The northern comfort trade."

## 5. History, Governance & Cultural Lore

Thornport is a whaling town turned trading post — the charter's own words — and the gentler half of the northern comfort trade, sending its warmth down The Tea and Tobacco Road to Stormwall's cold. Where Ironhaven pours and Stormwall garrisons, Thornport brews, cures, and barters; tea and tobacco are the local currency, and medicines fetch gold.

`[invented]` The town is run by the Owners' Meeting, descended from the old whaleboat-share system: every household that once held a lay in a whaler holds a voice in the Meeting, and votes are still counted in "lays" rather than heads. When the whales thinned and the last try-works went cold, the Meeting voted to chase cargoes instead of leviathans, and the same share-arithmetic that once divided blubber now divides wharfage.

`[invented]` Thornport's culture is barter made ceremony. Debts are paid in twists of tobacco pressed into the creditor's palm; a betrothal is sealed with an exchange of tea caddies; and the gravest insult on the waterfront is to demand silver from a neighbour. Silver is for strangers — though the town is scrupulously fair to strangers, having learned from the Iron Wolves' raids further west that a port with no garrison survives on its reputation for square dealing. More than one crew mauled on the Westerlies has limped in here to find splints, fur blankets, and no bill they could not pay `[invented]`.

`[invented]` Each autumn the town keeps Last Flensing, a festival older than the trading post: a whaleboat crewed by the year's new apprentices rows the harbour's length against the tide while the quay sings the old hauling shanties, and the winner's lay is paid — of course — in tea.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Ironhaven](./ironhaven.md) · [Stormwall](./stormwall.md)
- Lane atlases: [North Atlantic lanes](../lanes/north_atlantic.md)
- [Sea Lane Atlas index](../lanes/README.md)

---
title: Fleet & Maritime Economy
description: All four playable hulls with exact sailing polars and upkeep, the eighteen trade goods and their regional corridors, unit-by-unit fair market pricing, and Merchant Guild charters.
sidebar:
  order: 6
---

Everything on this page is the live simulation truth from `data/world_content.json`, `scripts/ship_controller.gd`, and `scripts/economy_manager.gd` — the same numbers the CI economy gate verifies on every commit.

## The Four Hulls

| Hull | Price | Speed | Cargo | Hull HP | Crew | Supplies | Cannons | Storm Resist | Maneuver | Ship Wage |
|------|-------|-------|-------|---------|------|----------|---------|--------------|----------|-----------|
| **Coastal Sloop** | `280s` | `8` | `30t` | `60` | `3`–`12` | `16` days | `2` | `0%` | `0.9` | `1s`/day |
| **Swift Cutter** | `450s` | `9` | `50t` | `70` | `5`–`16` | `20` days | `2` | `15%` | `0.8` | `1s`/day |
| **Trade Brigantine** | `800s` | `6` | `80t` | `100` | `8`–`24` | `28` days | `6` | `30%` | `0.5` | `2s`/day |
| **Merchant Galleon** | `2,200s` | `4` | `150t` | `160` | `15`–`40` | `42` days | `12` | `60%` | `0.3` | `3s`/day |

**Storm Resist** is the hull's share of storm battering shrugged off (stacking with Diogo Mendes `-18%` and Rui Campos `-8%`, capped at `78%` total — see [storm survival](../world-atlas/#reading-a-storm)). **Maneuver** is the hull's agility rating; helm response also rises with the speed stat, so the Cutter spins while the Galleon carves slow arcs.

### Points of Sail & Polar Profiles

Sailing efficiency depends on the angle between your bow and the **eye of the wind**:

- **In Irons** — inside the hull's dead cone: sails luff at `18%` power. Tack out of it!
- **Close-Hauled** — from the cone's edge out to `68°`: beating upwind at the polar's close-hauled rating.
- **Beam Reach** — `68°`–`112°`: a steady `98%` for every rig.
- **Broad Reach** — `112°`–`156°`: every hull's best point of sail.
- **Running** — `156°`–`180°`: dead downwind, fast but not fastest.

| Hull | Rig | In-Irons Cone | Close-Hauled | Beam | Broad Reach | Running |
|------|-----|---------------|--------------|------|-------------|---------|
| **Coastal Sloop** | Fore-and-aft | `26°` | `0.80×` | `0.98×` | `1.22×` | `1.04×` |
| **Swift Cutter** | Fore-and-aft | `28°` | `0.78×` | `0.98×` | `1.26×` | `1.06×` |
| **Trade Brigantine** | Square | `36°` | `0.62×` | `0.98×` | `1.30×` | `1.14×` |
| **Merchant Galleon** | Square | `45°` | `0.44×` | `0.98×` | `1.38×` | `1.22×` |

Close-hauled ratings are the band's midpoint — efficiency actually sweeps from `×0.85` of the listed value at the cone's edge up to `×1.15` approaching the beam.

The lesson of the polar table: **fore-and-aft rigs own the upwind game** (the Sloop points within `26°` of the eye), while **square rigs own the downwind highways** (a Galleon on a broad reach at `1.38×` with a following current is the fastest cargo mover in the world). On top of the polar, boat speed scales with wind strength, crew morale (`55%`–`100%`), hull integrity (`65%`–`100%`), **Old Henry** (`+12%`), and **Rui Campos** (`+6%`).

### Shipyard Desk: Maintenance, Refits & Trade-Ins

Every harbour's Master Shipyard desk (`[4]`) offers three maintenance services at the port's ledger rates (see the [harbour directory](../world-atlas/#the-twenty-harbours)): provision top-ups (`15`–`65s` for a full refill), hull repairs per point, and crew signing per sailor. If you can't afford provisions, the harbourmaster grants emergency `10`-day rations rather than let you starve.

**Hull remodeling** costs `25s` per refit, up to `4` steps per track, with a free blueprint reset:

| Refit | Gain | Trade-Off |
|-------|------|-----------|
| **Expanded Cargo Hold** | `+10t` cargo | `-2.5` supply days; each step past the first also strips `1` cannon |
| **Provision Cabins** | `+5` supply days | `-6t` cargo |
| **Broadside Gunports** | `+2` cannons | `-8t` cargo |

Floors: the hold never shrinks below `16t`, supplies never below `10` days — and you must sell cargo first if a remodel would squeeze the hold under what you're carrying.

**Trading hulls:** any shipyard desk credits `65%` of your current hull's list price, resets refits, and hands over the new vessel fully repaired (your cargo must fit its hold). The classic ladder costs: Sloop → Cutter `268s` · Cutter → Brigantine `507s` · Brigantine → Galleon `1,680s`. Trading *down* pays out the difference as silver.

### Daily Upkeep at Sea

- **Wages:** ship wage + `1s` per `4` sailors (rounded up) + each mate's daily wage. A full-crew Sloop runs `4s`/day; a full-crew Galleon `13s`/day before officers. An empty purse means unpaid wages and sliding morale.
- **Provisions:** one day of Food and one of Water per day at sea. **Half Rations** (`R`) halve consumption at `-3.5` morale per day. Rain squalls catch `+1.5` days of water in the sails.
- **Running dry:** out of water costs `18` morale and `1`–`2` crew *per day*; out of food costs `12` morale and `1` crew. The HUD warns at `4` days remaining.
- **Recovery:** well-fed crews regain `+1.5` morale per day, docking resupply adds `+25`, and a `25s` tavern round adds `+15%`.

## The Eighteen Goods

| Category | Good | Base Price | Weight |
|----------|------|-----------|--------|
| **Commodities** | Pelts | `8s` | `0.5t` |
| | Grain | `12s` | `1t` |
| | Cotton | `15s` | `1t` |
| | Timber | `18s` | `1t` |
| | Dyes | `22s` | `1t` |
| | Iron Ore | `25s` | `1t` |
| **Provisions** | Rum | `20s` | `1t` |
| | Tobacco | `28s` | `1t` |
| **Medicine** | Medicines | `35s` | `1t` |
| **Military** | Weapons | `45s` | `1t` |
| **Luxuries** | Tea | `40s` | `1t` |
| | Spice | `55s` | `1t` |
| | Porcelain | `60s` | `1t` |
| | Silk | `70s` | `1t` |
| | Pearls | `95s` | `1t` |
| **Contraband** | Stolen Cargo | `40s` | `1t` |
| | Black Powder | `65s` | `1.5t` |
| | Opium | `85s` | `0.5t` |

Contraband is stocked openly only at the two **Black Markets** — Corsair's Rest and Spice Narrows — and otherwise moves via smuggling charters. Note the weights: Pelts and Opium ride at half a ton per unit, while Black Powder is a heavy `1.5t`.

### Regional Trade Corridors

Each port market defines a **local affinity** per good — above `1.0` the port produces it cheaply, below `1.0` it pays scarcity prices. The strongest corridors in the live data:

| Good | Load Cheap At | Sells Dear At |
|------|---------------|---------------|
| Grain | Porto Novo | Iron Point, Jade Port, Ember Isle, Spice Narrows, Al-Manar |
| Timber | Silva Bay, Typhoon Anchorage | Monsoon Reach, Ember Isle |
| Iron Ore | Ironhaven, Iron Point, Sun Harbor, Silva Bay | Jade Port, Silk Haven, Dragon's Gate |
| Cotton | Sun Harbor, Pearl Shallows | Ironhaven, Monsoon Reach, Silk Haven |
| Dyes | Ember Isle, Sun Harbor, Pearl Shallows | Silk Haven, Porto Novo |
| Pelts | Thornport, Sun Harbor, Silva Bay | Silk Haven, Jade Port, Dragon's Gate |
| Rum | Palm Cove, Corsair's Rest, Coral Throne | Silk Haven, Stormwall, the whole East Indies |
| Tobacco | Thornport, Coral Throne, Palm Cove | Dragon's Gate, Stormwall |
| Medicines | Ember Isle, Stormwall | Dragon's Gate (the steepest demand in the world), Thornport, Pearl Shallows |
| Weapons | Ironhaven, Corsair's Rest | Coral Throne, Ember Isle, Spice Narrows |
| Tea | Dragon's Gate, Thornport, Jade Port | Coral Throne, Al-Manar |
| Spice | Spice Narrows, Al-Manar, Monsoon Reach | Thornport, Sun Harbor |
| Porcelain | Jade Port, Dragon's Gate | Typhoon Anchorage, Coral Throne, Thornport, Porto Novo |
| Silk | Silk Haven, Jade Port | Coral Throne, Ironhaven, Typhoon Anchorage, the Atlantic & Gold Coast |
| Pearls | Pearl Shallows, Typhoon Anchorage, Coral Throne | Luxury charters & foreign demand everywhere |
| Opium | Spice Narrows | Corsair's Rest, smuggling charters west |
| Black Powder | Corsair's Rest | Spice Narrows, smuggling charters |
| Stolen Cargo | Taken in battle | Fenced at either Black Market |

**Foreign demand:** a port will buy *any* good even if its exchange never stocks it — unlisted goods sell against a standing scarcity quote (affinity `0.78`), so far-hauled luxuries always find a buyer; the ports listed above simply pay the most.

## Unit-by-Unit Fair Pricing

Portlight Horizons' exchange is strictly monotonic and arbitrage-proof (`arb_safe=true` on every CI run). The rules:

1. **The anchor quote.** Each good's local price is `base price × (target stock ÷ current stock) ÷ local affinity`. The market's `15%` spread is split across the book: buying pays `+7.5%` over the anchor, selling receives `-7.5%` under it — and the sell quote is always clamped at least `1s` below the buy quote.
2. **Depth in 5-ton blocks.** Your first `5` units trade at the posted quote. Every block of `5` after that re-simulates the stock one unit at a time — each block you *buy* gets dearer (never cheaper than the posted quote), each block you *sell* earns less (never more than the posted quote). Big lots move markets against you.
3. **Flooding.** Dumping a large sale adds a flood penalty of roughly `0.32 × (quantity ÷ target stock)`; at full flood, sell prices are halved. The glut drains away at `5%` per day — come back later, or spread sales across ports.
4. **The 3-day buy-back guard.** Cargo bought in this port within the last `3` days resells here at **no more than you paid** — the same-port round-trip can never print silver.
5. **FIFO cargo lots.** The hold tracks every lot's origin port, day, and unit cost, so the exchange always shows your true weighted-average cost basis and the exact margin before you confirm.
6. **The daily tick.** Stock drifts back toward target at the good's restock rate (gluts drain at half speed), every slot has a `7%` chance per day of a small ±`3` supply shock, and all twenty ports reprice daily and after every trade.
7. **Captain & mate thumbs on the scale.** Lorenzo `+10%` sell / `-5%` buy; Tariq `+8%` / `-4%`; Vasco `+6%` / `-6%`; Ernst `+5%` sell; and **Nasser Haddad** adds `+12%` to sell prices at every exchange in the world.
8. **Trade Fame** accrues at `+1` per `25s` of realized profit on every profitable sale.

**Worked example (live data):** Porto Novo grows Grain (base `12s`, stock `40`, target `35`, affinity `1.4`) — the anchor works out to `7.5s`, so you load at `8s`/ton. Iron Point starves for it (stock `8`, target `12`, affinity `0.5`) — anchor `36s`, selling at `33s`/ton. That's `+25s` per ton before bonuses; with Lorenzo and Nasser aboard the same ton sells at `41s`.

## Merchant Guild Charters

Every Guild desk (`[3]`) posts **4 charters**, rerolled every `6` days; you may hold **3 at once**. Delivering the named cargo to the destination Guild consumes it from your hold (FIFO) and pays instantly.

- **Payout:** roughly `1.5×`–`2×` the cargo's base value depending on distance, plus the charter family's bonus purse below.
- **Deadline:** about a fortnight of grace plus one day per league and a half of distance (never under `16` days). Expired charters simply lapse with a logbook warning — the cargo stays yours.
- **Trade Fame:** one point per `35s` of payout, minimum `12`.

| Charter Family | Boards | Goods Pool | Bonus Purse |
|----------------|--------|-----------|-------------|
| **Procurement** | 5 charters | Grain, Timber, Iron Ore, Medicines, Weapons | `30`–`60s` |
| **Shortage Relief** | 3 | Grain famines, Rum droughts, Tea crises | `45`–`60s` |
| **Discreet Luxury** | 4 | Silk, Porcelain, Spice, Pearls for quiet buyers | `70`–`100s` |
| **Return Freight** | 3 | Cotton, Spice, Dyes backhauls | `0`–`50s` |
| **Trade Circuits** | 3 | Prove the Med–Africa, East Indies, and South Seas loops | `80`–`120s` |
| **Reputation Charters** | 2 | Premium cargoes for trusted captains | `80`–`120s` |
| **Smuggling** | 4 | Opium, Black Powder, Stolen Cargo, faction weapons & rum | `40`–`120s` |

> *Pearls for a royal court: "These pearls will adorn a crown. The divers who found them will never know. That is the way of kings."*
>
> *Opium run: "The Monsoon Syndicate controls every pipe of opium east of Crosswind Isle. This shipment goes west. Don't get caught."*

Shortage and relief charters favour hungry regions (grain to the East Indies, West Africa, and South Seas; tea to the Atlantic and Mediterranean), so a charter in hand usually points along a corridor you'd profitably sail anyway — stack the Guild's purse on top of the market margin.

## Where Next

- Port ledgers, currents, and storm belts: **[The Five Seas & Twenty Harbours](../world-atlas/)**
- Turning cannons and cargo into Naval and Discovery Fame: **[Uncharted Wonders & Named Corsairs](../discoveries-and-corsairs/)**

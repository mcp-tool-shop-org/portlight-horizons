# Goods Almanac — All 18 Trade Goods Across All 20 Ports

- **Status:** Canonical. Every row is verified against `data/world_content.json` → `goods[]` and the per-port `market` slots in `ports[]`; tags follow the thresholds in `scripts/harbour_desk.gd` (market tab); derived prices follow `scripts/economy_manager.gd` (`_slot_buy_price()` / `_slot_sell_price()`).
- **See also:** [Trade Economy](./README.md) · [Guild Contracts](./contracts.md) · [Fleet Canon](../ships/README.md) · [Regions](../regions.md)

## How to Read These Tables

- **Stock** is `stock_current / stock_target` as authored (world start); the daily tick drifts stock toward target thereafter.
- **Restock** is `restock_rate` (units of pull per day toward target).
- **Affinity** is `local_affinity`; the **Tag** derives from it: **CHEAP EXPORT** ≥ 1.25, **HIGH DEMAND** ≤ 0.70, else **STANDARD**.
- **Eq. buy → sell** is *computed-at-equilibrium*: at stock = target, zero flood, neutral captain — `buy = round(base/affinity × 1.075)`, `sell = min(buy − 1, round(base/affinity × 0.925))`. Live prices move with stock (scarcity = target/stock) and your own trading.
- Ports absent from a good's table are **FOREIGN** for it: they still buy via the virtual slot (stock 6/target 8, affinity 0.78, spread 0.18), listed with its opening sell estimate `≈ round(base × 1.556)`.
- **Corridor notes** `[proposal]`: derived from the affinity data (buy at ≥ 1.25, sell at ≤ 0.70 or FOREIGN); named lanes are the lore routes of `data/world_content.json` → `routes[]`. Live margins shift with stock and flood — the tavern rumor always knows today's truth.

All 18 goods, by category: **commodity** (grain, timber, iron, cotton, dyes, pelts) · **luxury** (spice, silk, porcelain, tea, pearls) · **provision** (rum, tobacco) · **military** (weapons) · **medicine** (medicines) · **contraband** (opium, black_powder, stolen_cargo).

---

## Commodities

### Grain — `grain`
*commodity · base price 12 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 40 / 35 | 3.0 | 1.40 | CHEAP EXPORT | 9 → 8 |
| Al-Manar | Mediterranean | 10 / 15 | 1.5 | 0.50 | HIGH DEMAND | 26 → 22 |
| Silva Bay | Mediterranean | 15 / 18 | 1.5 | 0.90 | STANDARD | 14 → 12 |
| Corsair's Rest | Mediterranean | 8 / 10 | 1.0 | 0.70 | HIGH DEMAND | 18 → 16 |
| Ironhaven | North Atlantic | 10 / 15 | 1.0 | 0.55 | HIGH DEMAND | 23 → 20 |
| Stormwall | North Atlantic | 20 / 22 | 2.0 | 1.10 | STANDARD | 12 → 10 |
| Palm Cove | West Africa | 12 / 15 | 1.5 | 0.70 | HIGH DEMAND | 18 → 16 |
| Iron Point | West Africa | 8 / 12 | 1.0 | 0.50 | HIGH DEMAND | 26 → 22 |
| Pearl Shallows | West Africa | 10 / 12 | 1.0 | 0.70 | HIGH DEMAND | 18 → 16 |
| Jade Port | East Indies | 5 / 8 | 0.8 | 0.50 | HIGH DEMAND | 26 → 22 |
| Monsoon Reach | East Indies | 6 / 10 | 1.0 | 0.60 | HIGH DEMAND | 22 → 19 |
| Silk Haven | East Indies | 4 / 6 | 0.5 | 0.55 | HIGH DEMAND | 23 → 20 |
| Crosswind Isle | East Indies | 15 / 15 | 1.5 | 1.00 | STANDARD | 13 → 11 |
| Spice Narrows | East Indies | 5 / 8 | 0.5 | 0.50 | HIGH DEMAND | 26 → 22 |
| Ember Isle | South Seas | 5 / 8 | 0.5 | 0.50 | HIGH DEMAND | 26 → 22 |
| Typhoon Anchorage | South Seas | 4 / 6 | 0.5 | 0.55 | HIGH DEMAND | 23 → 20 |
| Coral Throne | South Seas | 4 / 6 | 0.5 | 0.55 | HIGH DEMAND | 23 → 20 |

**FOREIGN** (virtual sell ≈ 19): Thornport, Sun Harbor, Dragon's Gate.

**Corridors** `[proposal]`: the whole world is hungry and only Porto Novo truly grows grain. (1) Porto Novo → Al-Manar — **The Grain Road**, the classic opener. (2) Porto Novo → Iron Point or Jade Port (affinity 0.5) for bigger legs. (3) Any grain-famine shortage contract instantly pairs with this map — see [Guild Contracts](./contracts.md).

### Timber — `timber`
*commodity · base price 18 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 20 / 25 | 2.0 | 0.80 | STANDARD | 24 → 21 |
| Silva Bay | Mediterranean | 45 / 40 | 3.5 | 1.60 | CHEAP EXPORT | 12 → 10 |
| Ironhaven | North Atlantic | 15 / 18 | 1.5 | 0.80 | STANDARD | 24 → 21 |
| Stormwall | North Atlantic | 18 / 20 | 1.5 | 1.00 | STANDARD | 19 → 17 |
| Thornport | North Atlantic | 20 / 18 | 2.0 | 1.20 | STANDARD | 16 → 14 |
| Palm Cove | West Africa | 8 / 10 | 1.0 | 0.60 | HIGH DEMAND | 32 → 28 |
| Iron Point | West Africa | 12 / 15 | 1.5 | 0.80 | STANDARD | 24 → 21 |
| Monsoon Reach | East Indies | 5 / 8 | 0.8 | 0.45 | HIGH DEMAND | 43 → 37 |
| Crosswind Isle | East Indies | 12 / 12 | 1.2 | 1.00 | STANDARD | 19 → 17 |
| Ember Isle | South Seas | 5 / 8 | 0.5 | 0.50 | HIGH DEMAND | 39 → 33 |
| Typhoon Anchorage | South Seas | 25 / 22 | 2.5 | 1.40 | CHEAP EXPORT | 14 → 12 |

**FOREIGN** (virtual sell ≈ 28): Al-Manar, Corsair's Rest, Sun Harbor, Pearl Shallows, Jade Port, Silk Haven, Dragon's Gate, Spice Narrows, Coral Throne.

**Corridors** `[proposal]`: (1) Silva Bay → Monsoon Reach (0.45) — the shipyard crossroads pays top plank prices; its timber-procurement contracts point the same way. (2) Typhoon Anchorage → Ember Isle (0.50), a short South Seas shuttle. (3) **The Timber Run** (Porto Novo ↔ Silva Bay) is the buy-side feeder — load cheap at the shipwrights' bay, then haul east.

### Iron Ore — `iron`
*commodity · base price 25 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 15 / 15 | 1.5 | 1.00 | STANDARD | 27 → 23 |
| Al-Manar | Mediterranean | 5 / 8 | 0.8 | 0.55 | HIGH DEMAND | 49 → 42 |
| Silva Bay | Mediterranean | 20 / 18 | 2.0 | 1.30 | CHEAP EXPORT | 21 → 18 |
| Ironhaven | North Atlantic | 50 / 45 | 4.0 | 1.70 | CHEAP EXPORT | 16 → 14 |
| Sun Harbor | West Africa | 25 / 22 | 2.0 | 1.30 | CHEAP EXPORT | 21 → 18 |
| Palm Cove | West Africa | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 45 → 39 |
| Iron Point | West Africa | 50 / 45 | 4.0 | 1.70 | CHEAP EXPORT | 16 → 14 |
| Jade Port | East Indies | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 54 → 46 |
| Silk Haven | East Indies | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 54 → 46 |
| Crosswind Isle | East Indies | 10 / 10 | 1.0 | 1.00 | STANDARD | 27 → 23 |
| Dragon's Gate | East Indies | 5 / 8 | 0.8 | 0.50 | HIGH DEMAND | 54 → 46 |
| Ember Isle | South Seas | 15 / 12 | 1.5 | 1.20 | STANDARD | 22 → 19 |

**FOREIGN** (virtual sell ≈ 39): Corsair's Rest, Stormwall, Thornport, Pearl Shallows, Monsoon Reach, Spice Narrows, Typhoon Anchorage, Coral Throne.

**Corridors** `[proposal]`: (1) Ironhaven → Jade Port — **The Northern Passage**, "iron west, porcelain east. The longest profitable route in the world" per its own chart lore; equilibrium spread 16 → 46. (2) Iron Point → Silk Haven or Dragon's Gate (0.50) feeds the Indies from Africa. (3) Silva Bay → Al-Manar (0.55), a sloop-sized version of the same trade inside the Mediterranean.

### Cotton — `cotton`
*commodity · base price 15 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 10 / 12 | 1.0 | 0.60 | HIGH DEMAND | 27 → 23 |
| Silva Bay | Mediterranean | 8 / 10 | 1.0 | 0.60 | HIGH DEMAND | 27 → 23 |
| Ironhaven | North Atlantic | 8 / 12 | 1.0 | 0.50 | HIGH DEMAND | 32 → 28 |
| Sun Harbor | West Africa | 35 / 30 | 3.0 | 1.50 | CHEAP EXPORT | 11 → 9 |
| Palm Cove | West Africa | 15 / 18 | 1.5 | 1.10 | STANDARD | 15 → 13 |
| Pearl Shallows | West Africa | 20 / 18 | 2.0 | 1.20 | STANDARD | 13 → 12 |
| Jade Port | East Indies | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 27 → 23 |
| Monsoon Reach | East Indies | 5 / 8 | 0.8 | 0.50 | HIGH DEMAND | 32 → 28 |
| Silk Haven | East Indies | 5 / 8 | 0.8 | 0.55 | HIGH DEMAND | 29 → 25 |
| Crosswind Isle | East Indies | 10 / 10 | 1.0 | 1.00 | STANDARD | 16 → 14 |
| Dragon's Gate | East Indies | 5 / 8 | 0.8 | 0.65 | HIGH DEMAND | 25 → 21 |
| Ember Isle | South Seas | 4 / 6 | 0.5 | 0.55 | HIGH DEMAND | 29 → 25 |

**FOREIGN** (virtual sell ≈ 23): Al-Manar, Corsair's Rest, Stormwall, Thornport, Iron Point, Spice Narrows, Typhoon Anchorage, Coral Throne.

**Corridors** `[proposal]`: Sun Harbor is the world's only true cotton exporter. (1) Sun Harbor → Porto Novo — **The Cotton Crossing**, "the route that clothed an empire." (2) Sun Harbor → Ironhaven or Monsoon Reach (0.50) for longer legs. (3) The return-freight cotton contracts point to exactly these destinations — a natural pairing.

### Dyes — `dyes`
*commodity · base price 22 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 8 / 10 | 1.0 | 0.60 | HIGH DEMAND | 39 → 34 |
| Sun Harbor | West Africa | 20 / 18 | 2.0 | 1.40 | CHEAP EXPORT | 17 → 15 |
| Pearl Shallows | West Africa | 15 / 12 | 1.5 | 1.40 | CHEAP EXPORT | 17 → 15 |
| Silk Haven | East Indies | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 47 → 41 |
| Ember Isle | South Seas | 20 / 18 | 2.0 | 1.50 | CHEAP EXPORT | 16 → 14 |

**FOREIGN** (virtual sell ≈ 34): Al-Manar, Silva Bay, Corsair's Rest, Ironhaven, Stormwall, Thornport, Palm Cove, Iron Point, Jade Port, Monsoon Reach, Crosswind Isle, Dragon's Gate, Spice Narrows, Typhoon Anchorage, Coral Throne.

**Corridors** `[proposal]`: a sparse, high-spread map — only five ports stock it at all. (1) Ember Isle → Silk Haven (0.50): the dye vats of the silk trade, a short brigantine leg. (2) Sun Harbor or Pearl Shallows → Porto Novo (0.60), riding The Cotton Crossing's track home. (3) Everywhere else is FOREIGN at ≈ 34 — dyes are a reliable topping-off cargo for part-filled holds.

### Pelts — `pelts`
*commodity · base price 8 silver · **0.5 t per unit***

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 8 / 10 | 1.0 | 0.80 | STANDARD | 11 → 9 |
| Al-Manar | Mediterranean | 5 / 8 | 0.8 | 0.70 | HIGH DEMAND | 12 → 11 |
| Silva Bay | Mediterranean | 12 / 10 | 1.5 | 1.30 | CHEAP EXPORT | 7 → 6 |
| Corsair's Rest | Mediterranean | 10 / 8 | 1.0 | 1.10 | STANDARD | 8 → 7 |
| Ironhaven | North Atlantic | 10 / 12 | 1.5 | 1.20 | STANDARD | 7 → 6 |
| Stormwall | North Atlantic | 8 / 10 | 1.0 | 0.80 | STANDARD | 11 → 9 |
| Thornport | North Atlantic | 18 / 15 | 2.0 | 1.50 | CHEAP EXPORT | 6 → 5 |
| Sun Harbor | West Africa | 15 / 12 | 2.0 | 1.40 | CHEAP EXPORT | 6 → 5 |
| Palm Cove | West Africa | 8 / 10 | 1.0 | 0.90 | STANDARD | 10 → 8 |
| Iron Point | West Africa | 6 / 8 | 1.0 | 0.90 | STANDARD | 10 → 8 |
| Pearl Shallows | West Africa | 8 / 10 | 1.0 | 1.00 | STANDARD | 9 → 7 |
| Jade Port | East Indies | 4 / 6 | 0.8 | 0.70 | HIGH DEMAND | 12 → 11 |
| Monsoon Reach | East Indies | 5 / 8 | 0.8 | 0.80 | STANDARD | 11 → 9 |
| Silk Haven | East Indies | 3 / 5 | 0.5 | 0.60 | HIGH DEMAND | 14 → 12 |
| Crosswind Isle | East Indies | 6 / 8 | 1.0 | 0.90 | STANDARD | 10 → 8 |
| Dragon's Gate | East Indies | 4 / 6 | 0.5 | 0.70 | HIGH DEMAND | 12 → 11 |
| Spice Narrows | East Indies | 5 / 6 | 0.8 | 0.80 | STANDARD | 11 → 9 |
| Ember Isle | South Seas | 5 / 8 | 0.8 | 0.70 | HIGH DEMAND | 12 → 11 |
| Typhoon Anchorage | South Seas | 6 / 8 | 1.0 | 0.90 | STANDARD | 10 → 8 |
| Coral Throne | South Seas | 5 / 8 | 0.8 | 0.70 | HIGH DEMAND | 12 → 11 |

**FOREIGN:** none — all 20 ports stock pelts, the only universal good on the map.

**Corridors** `[proposal]`: margins are small in silver but pelts weigh **half a ton per unit** — tonnage filler. (1) Thornport → Silk Haven (0.60), furs to the silk lords. (2) Sun Harbor or Silva Bay → Jade Port / Dragon's Gate (0.70). (3) Think of pelts as ballast that pays a few silver a ton while a richer cargo does the real work.

---

## Luxuries

### Spice — `spice`
*luxury · base price 55 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Al-Manar | Mediterranean | 30 / 25 | 2.5 | 1.50 | CHEAP EXPORT | 39 → 34 |
| Thornport | North Atlantic | 4 / 6 | 0.6 | 0.50 | HIGH DEMAND | 118 → 102 |
| Sun Harbor | West Africa | 5 / 8 | 0.8 | 0.50 | HIGH DEMAND | 118 → 102 |
| Jade Port | East Indies | 15 / 18 | 1.5 | 1.10 | STANDARD | 54 → 46 |
| Monsoon Reach | East Indies | 25 / 22 | 2.5 | 1.40 | CHEAP EXPORT | 42 → 36 |
| Silk Haven | East Indies | 10 / 12 | 1.0 | 0.90 | STANDARD | 66 → 57 |
| Crosswind Isle | East Indies | 10 / 10 | 1.0 | 1.00 | STANDARD | 59 → 51 |
| Spice Narrows | East Indies | 45 / 40 | 4.0 | 1.80 | CHEAP EXPORT | 33 → 28 |
| Typhoon Anchorage | South Seas | 12 / 10 | 1.5 | 1.20 | STANDARD | 49 → 42 |

**FOREIGN** (virtual sell ≈ 86): Porto Novo, Silva Bay, Corsair's Rest, Ironhaven, Stormwall, Palm Cove, Iron Point, Pearl Shallows, Dragon's Gate, Ember Isle, Coral Throne.

**Corridors** `[proposal]`: Spice Narrows (1.80) is the most concentrated market in the world. (1) Spice Narrows → Thornport or Sun Harbor (0.50): equilibrium 33 → 102, the headline luxury run. (2) Spice Narrows → Corsair's Rest (FOREIGN ≈ 86) — **The Smuggler's Run**, direct and dangerous. (3) Al-Manar → anywhere west of it (FOREIGN ≈ 86 at Porto Novo and Silva Bay) is the sloop-scale taste of the trade; **The Monsoon Shortcut** links the two great source markets when you need to restock east.

### Silk — `silk`
*luxury · base price 70 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Al-Manar | Mediterranean | 8 / 10 | 1.0 | 0.90 | STANDARD | 84 → 72 |
| Silva Bay | Mediterranean | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Corsair's Rest | Mediterranean | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Ironhaven | North Atlantic | 3 / 5 | 0.5 | 0.45 | HIGH DEMAND | 167 → 144 |
| Stormwall | North Atlantic | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Thornport | North Atlantic | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Sun Harbor | West Africa | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Palm Cove | West Africa | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Pearl Shallows | West Africa | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 151 → 130 |
| Jade Port | East Indies | 25 / 22 | 2.5 | 1.30 | CHEAP EXPORT | 58 → 50 |
| Monsoon Reach | East Indies | 20 / 18 | 2.0 | 1.20 | STANDARD | 63 → 54 |
| Silk Haven | East Indies | 40 / 35 | 3.5 | 1.70 | CHEAP EXPORT | 44 → 38 |
| Crosswind Isle | East Indies | 8 / 8 | 0.8 | 1.00 | STANDARD | 75 → 65 |
| Spice Narrows | East Indies | 10 / 12 | 1.0 | 0.90 | STANDARD | 84 → 72 |
| Typhoon Anchorage | South Seas | 3 / 5 | 0.5 | 0.45 | HIGH DEMAND | 167 → 144 |
| Coral Throne | South Seas | 2 / 4 | 0.3 | 0.40 | HIGH DEMAND | 188 → 162 |

**FOREIGN** (virtual sell ≈ 109): Porto Novo, Iron Point, Dragon's Gate, Ember Isle.

**Corridors** `[proposal]`: the king of westbound cargo — nine ports sit at affinity ≤ 0.50. (1) Silk Haven → Ironhaven (0.45): equilibrium 44 → 144, with **The Northern Passage** charting the long diagonal. (2) Silk Haven → Coral Throne (0.40, "the king demands tribute in silk") — the single highest-affinity-spread destination in the game. (3) **The Silk Road by Sea** (Jade Port ↔ Silk Haven) consolidates stock at the source before the big crossing.

### Porcelain — `porcelain`
*luxury · base price 60 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 4 / 6 | 0.5 | 0.55 | HIGH DEMAND | 117 → 101 |
| Al-Manar | Mediterranean | 5 / 8 | 0.8 | 0.55 | HIGH DEMAND | 117 → 101 |
| Thornport | North Atlantic | 2 / 4 | 0.3 | 0.50 | HIGH DEMAND | 129 → 111 |
| Sun Harbor | West Africa | 3 / 5 | 0.5 | 0.55 | HIGH DEMAND | 117 → 101 |
| Iron Point | West Africa | 2 / 4 | 0.5 | 0.55 | HIGH DEMAND | 117 → 101 |
| Jade Port | East Indies | 35 / 30 | 3.0 | 1.60 | CHEAP EXPORT | 40 → 35 |
| Monsoon Reach | East Indies | 8 / 10 | 1.0 | 0.80 | STANDARD | 81 → 69 |
| Silk Haven | East Indies | 15 / 12 | 1.5 | 1.20 | STANDARD | 54 → 46 |
| Crosswind Isle | East Indies | 6 / 6 | 0.6 | 1.00 | STANDARD | 65 → 56 |
| Dragon's Gate | East Indies | 20 / 18 | 2.0 | 1.30 | CHEAP EXPORT | 50 → 43 |
| Typhoon Anchorage | South Seas | 2 / 4 | 0.5 | 0.45 | HIGH DEMAND | 143 → 123 |
| Coral Throne | South Seas | 2 / 4 | 0.3 | 0.45 | HIGH DEMAND | 143 → 123 |

**FOREIGN** (virtual sell ≈ 93): Silva Bay, Corsair's Rest, Ironhaven, Stormwall, Palm Cove, Pearl Shallows, Spice Narrows, Ember Isle.

**Corridors** `[proposal]`: (1) Jade Port → Porto Novo or Al-Manar (0.55): the kiln-to-limewash classic; **The Porcelain Lane** (Crosswind Isle ↔ Jade Port) is its eastern feeder — "every piece of porcelain in the west passed through here." (2) Jade Port → Typhoon Anchorage / Coral Throne (0.45), a shorter southern drop. (3) Westbound on **The Northern Passage**, porcelain is the return leg that pays for the iron.

### Tea — `tea`
*luxury · base price 40 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Al-Manar | Mediterranean | 6 / 8 | 0.8 | 0.60 | HIGH DEMAND | 72 → 62 |
| Thornport | North Atlantic | 25 / 22 | 2.5 | 1.50 | CHEAP EXPORT | 29 → 25 |
| Jade Port | East Indies | 20 / 18 | 2.0 | 1.30 | CHEAP EXPORT | 33 → 28 |
| Crosswind Isle | East Indies | 8 / 8 | 0.8 | 1.00 | STANDARD | 43 → 37 |
| Dragon's Gate | East Indies | 30 / 25 | 3.0 | 1.50 | CHEAP EXPORT | 29 → 25 |
| Coral Throne | South Seas | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 86 → 74 |

**FOREIGN** (virtual sell ≈ 62): Porto Novo, Silva Bay, Corsair's Rest, Ironhaven, Stormwall, Sun Harbor, Palm Cove, Iron Point, Pearl Shallows, Monsoon Reach, Silk Haven, Spice Narrows, Ember Isle, Typhoon Anchorage.

**Corridors** `[proposal]`: (1) Thornport → Stormwall (FOREIGN ≈ 62) — **The Tea and Tobacco Road**, "the northern comfort trade," short enough for a starting sloop. (2) Dragon's Gate or Jade Port → Al-Manar (0.60) westbound with the monsoon. (3) Jade Port → Coral Throne (0.50) pairs tea with the southern pearl loop.

### Pearls — `pearls`
*luxury · base price 95 silver · 1.0 t per unit — the highest base price in the game*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Pearl Shallows | West Africa | 15 / 12 | 1.5 | 1.70 | CHEAP EXPORT | 60 → 52 |
| Spice Narrows | East Indies | 8 / 6 | 1.0 | 1.30 | CHEAP EXPORT | 79 → 68 |
| Typhoon Anchorage | South Seas | 20 / 15 | 2.0 | 1.70 | CHEAP EXPORT | 60 → 52 |
| Coral Throne | South Seas | 12 / 10 | 1.5 | 1.50 | CHEAP EXPORT | 68 → 59 |

**FOREIGN** (virtual sell ≈ 148): Porto Novo, Al-Manar, Silva Bay, Corsair's Rest, Ironhaven, Stormwall, Thornport, Sun Harbor, Palm Cove, Iron Point, Jade Port, Monsoon Reach, Silk Haven, Crosswind Isle, Dragon's Gate, Ember Isle.

**Corridors** `[proposal]`: unique map — every stocking port is an exporter and the other sixteen are FOREIGN buyers at ≈ 148. (1) Pearl Shallows or Typhoon Anchorage (eq. buy 60) → any FOREIGN port: the fattest per-ton margin in honest trade. (2) **The Deep South Run** (Pearl Shallows ↔ Coral Throne) links "the divers of the shallows and the divers of the reef" — a consolidation lane between sources. (3) Mind the virtual slot's unit curve: dump more than a handful and the price steps down — spread pearl sales across ports.

---

## Provisions

### Rum — `rum`
*provision · base price 20 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Porto Novo | Mediterranean | 18 / 20 | 1.5 | 1.10 | STANDARD | 20 → 17 |
| Al-Manar | Mediterranean | 12 / 15 | 1.0 | 0.70 | HIGH DEMAND | 31 → 26 |
| Silva Bay | Mediterranean | 8 / 10 | 1.0 | 0.70 | HIGH DEMAND | 31 → 26 |
| Corsair's Rest | Mediterranean | 30 / 25 | 3.0 | 1.50 | CHEAP EXPORT | 14 → 12 |
| Ironhaven | North Atlantic | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Stormwall | North Atlantic | 10 / 12 | 1.0 | 0.50 | HIGH DEMAND | 43 → 37 |
| Sun Harbor | West Africa | 10 / 12 | 1.0 | 0.80 | STANDARD | 27 → 23 |
| Palm Cove | West Africa | 40 / 35 | 3.0 | 1.70 | CHEAP EXPORT | 13 → 11 |
| Iron Point | West Africa | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Pearl Shallows | West Africa | 6 / 8 | 0.8 | 0.70 | HIGH DEMAND | 31 → 26 |
| Jade Port | East Indies | 6 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Monsoon Reach | East Indies | 8 / 10 | 1.0 | 0.60 | HIGH DEMAND | 36 → 31 |
| Silk Haven | East Indies | 5 / 8 | 0.8 | 0.45 | HIGH DEMAND | 48 → 41 |
| Crosswind Isle | East Indies | 10 / 10 | 1.0 | 1.00 | STANDARD | 22 → 19 |
| Dragon's Gate | East Indies | 6 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Spice Narrows | East Indies | 6 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Ember Isle | South Seas | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Typhoon Anchorage | South Seas | 5 / 8 | 0.8 | 0.60 | HIGH DEMAND | 36 → 31 |
| Coral Throne | South Seas | 18 / 15 | 2.0 | 1.30 | CHEAP EXPORT | 17 → 14 |

**FOREIGN** (virtual sell ≈ 31): Thornport.

**Corridors** `[proposal]`: thirteen ports sit at HIGH DEMAND — rum sells itself. (1) Palm Cove (1.70, "rum barrels outnumber the inhabitants") → Silk Haven (0.45) or Stormwall (0.50). (2) Corsair's Rest → Ironhaven / Iron Point (0.60) keeps it short. (3) Rum-drought shortage contracts can land anywhere; whatever the destination, Palm Cove is the pickup.

### Tobacco — `tobacco`
*provision · base price 28 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Corsair's Rest | Mediterranean | 20 / 18 | 2.0 | 1.30 | CHEAP EXPORT | 23 → 20 |
| Ironhaven | North Atlantic | 12 / 15 | 1.0 | 0.90 | STANDARD | 33 → 29 |
| Stormwall | North Atlantic | 8 / 10 | 0.8 | 0.55 | HIGH DEMAND | 55 → 47 |
| Thornport | North Atlantic | 30 / 25 | 3.0 | 1.60 | CHEAP EXPORT | 19 → 16 |
| Palm Cove | West Africa | 18 / 15 | 2.0 | 1.30 | CHEAP EXPORT | 23 → 20 |
| Crosswind Isle | East Indies | 8 / 8 | 0.8 | 1.00 | STANDARD | 30 → 26 |
| Dragon's Gate | East Indies | 4 / 6 | 0.5 | 0.50 | HIGH DEMAND | 60 → 52 |
| Coral Throne | South Seas | 20 / 18 | 2.0 | 1.40 | CHEAP EXPORT | 22 → 19 |

**FOREIGN** (virtual sell ≈ 44): Porto Novo, Al-Manar, Silva Bay, Sun Harbor, Iron Point, Pearl Shallows, Jade Port, Monsoon Reach, Silk Haven, Spice Narrows, Ember Isle, Typhoon Anchorage.

**Corridors** `[proposal]`: (1) Thornport → Stormwall (0.55) — the other half of **The Tea and Tobacco Road**. (2) Coral Throne or Palm Cove → Dragon's Gate (0.50): equilibrium 22 → 52. (3) Twelve FOREIGN ports at ≈ 44 make tobacco a flexible mid-value filler out of any of its four export harbours.

---

## Military

### Weapons — `weapons`
*military · base price 45 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Silva Bay | Mediterranean | 5 / 8 | 0.8 | 0.55 | HIGH DEMAND | 88 → 76 |
| Corsair's Rest | Mediterranean | 25 / 20 | 2.5 | 1.50 | CHEAP EXPORT | 32 → 28 |
| Ironhaven | North Atlantic | 35 / 30 | 3.0 | 1.60 | CHEAP EXPORT | 30 → 26 |
| Stormwall | North Atlantic | 15 / 18 | 1.5 | 1.10 | STANDARD | 44 → 38 |
| Iron Point | West Africa | 8 / 10 | 1.0 | 0.60 | HIGH DEMAND | 81 → 69 |
| Spice Narrows | East Indies | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 97 → 83 |
| Ember Isle | South Seas | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 97 → 83 |
| Coral Throne | South Seas | 2 / 4 | 0.3 | 0.40 | HIGH DEMAND | 121 → 104 |

**FOREIGN** (virtual sell ≈ 70): Porto Novo, Al-Manar, Thornport, Sun Harbor, Palm Cove, Pearl Shallows, Jade Port, Monsoon Reach, Silk Haven, Crosswind Isle, Dragon's Gate, Typhoon Anchorage.

**Corridors** `[proposal]`: two arsenals — the forge and the fence. (1) Ironhaven → Coral Throne (0.40, "the king trades pearls for weapons"): equilibrium 30 → 104, the premier long-haul; load pearls for the return. (2) Corsair's Rest → Spice Narrows (0.50) rides **The Smuggler's Run**. (3) Ironhaven → Iron Point (0.60): guns to the mining coast, iron ore home. Note Dragon's Gate stocks no weapons at all — "weapons are contraband here," the market simply doesn't list them (FOREIGN sales still clear at ≈ 70).

---

## Medicine

### Medicines — `medicines`
*medicine · base price 35 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Al-Manar | Mediterranean | 10 / 12 | 1.0 | 1.10 | STANDARD | 34 → 29 |
| Corsair's Rest | Mediterranean | 4 / 6 | 0.5 | 0.50 | HIGH DEMAND | 75 → 65 |
| Stormwall | North Atlantic | 15 / 12 | 1.5 | 1.40 | CHEAP EXPORT | 27 → 23 |
| Thornport | North Atlantic | 5 / 8 | 0.8 | 0.45 | HIGH DEMAND | 84 → 72 |
| Iron Point | West Africa | 3 / 5 | 0.5 | 0.50 | HIGH DEMAND | 75 → 65 |
| Pearl Shallows | West Africa | 3 / 5 | 0.5 | 0.45 | HIGH DEMAND | 84 → 72 |
| Monsoon Reach | East Indies | 8 / 10 | 1.0 | 0.90 | STANDARD | 42 → 36 |
| Dragon's Gate | East Indies | 3 / 5 | 0.5 | 0.40 | HIGH DEMAND | 94 → 81 |
| Ember Isle | South Seas | 25 / 20 | 2.5 | 1.60 | CHEAP EXPORT | 24 → 20 |
| Typhoon Anchorage | South Seas | 8 / 10 | 1.0 | 0.80 | STANDARD | 47 → 40 |

**FOREIGN** (virtual sell ≈ 54): Porto Novo, Silva Bay, Ironhaven, Sun Harbor, Palm Cove, Jade Port, Silk Haven, Crosswind Isle, Spice Narrows, Coral Throne.

**Corridors** `[proposal]`: (1) Ember Isle (1.60, medicinal plants of the volcanic isle) → Dragon's Gate (0.40, "medicines are gold" per its own charter): equilibrium 24 → 81. (2) Stormwall → Thornport (0.45) — a tidy northern shuttle on The Tea and Tobacco Road's track. (3) Medicines-relief procurement contracts target Africa, the South Seas, and the Indies — Ember Isle supplies all three from the middle.

---

## Contraband

Contraband stocks **only at the two `black_market` ports** — Corsair's Rest and Spice Narrows (verified against `ports[].features` and every `market` list). Everywhere else these goods are FOREIGN: sellable at virtual-slot demand, no questions asked by the engine. The smuggling contract family (see [Guild Contracts](./contracts.md)) is built on exactly these two harbours.

### Opium — `opium`
*contraband · base price 85 silver · **0.5 t per unit***

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Corsair's Rest | Mediterranean | 3 / 4 | 0.3 | 0.70 | HIGH DEMAND | 131 → 112 |
| Spice Narrows | East Indies | 10 / 8 | 0.5 | 1.40 | CHEAP EXPORT | 65 → 56 |

**FOREIGN** (virtual sell ≈ 132): the other 18 ports.

**Corridors** `[proposal]`: (1) Spice Narrows → Corsair's Rest (0.70): equilibrium 65 → 112 along **The Smuggler's Run** — "pirate kings once controlled both ends." (2) At half a ton per unit, a cutter's hold carries a fortune; FOREIGN ports pay ≈ 132 but the unit curve steps down quickly on a virtual slot — sell in sips. (3) The opium-run contracts out of Spice Narrows pay far above open-market rates; take the charter when it appears.

### Black Powder — `black_powder`
*contraband · base price 65 silver · **1.5 t per unit** — the heaviest good afloat*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Corsair's Rest | Mediterranean | 8 / 6 | 0.5 | 1.30 | CHEAP EXPORT | 54 → 46 |
| Spice Narrows | East Indies | 3 / 4 | 0.3 | 0.60 | HIGH DEMAND | 116 → 100 |

**FOREIGN** (virtual sell ≈ 101): the other 18 ports.

**Corridors** `[proposal]`: the mirror of opium. (1) Corsair's Rest → Spice Narrows (0.60): equilibrium 54 → 100, eastbound on **The Smuggler's Run**. (2) Weight is the real cost — 1.5 t per unit devours hold space, so powder favors big hulls on direct legs. (3) Powder-delivery contracts spread destinations across four regions; the per-unit price makes even small quantities worth the manifest risk.

### Stolen Cargo — `stolen_cargo`
*contraband · base price 40 silver · 1.0 t per unit*

| Port | Sea | Stock | Restock | Affinity | Tag | Eq. buy → sell |
|---|---|---|---|---|---|---|
| Corsair's Rest | Mediterranean | 12 / 10 | 1.0 | 1.20 | STANDARD | 36 → 31 |
| Spice Narrows | East Indies | 8 / 6 | 0.8 | 1.00 | STANDARD | 43 → 37 |

**FOREIGN** (virtual sell ≈ 62): the other 18 ports.

**Corridors** `[proposal]`: no CHEAP EXPORT source exists — both fences price it STANDARD, so the structural margin is thin. (1) Buy at Corsair's Rest when its stock runs high (opening 12/10 already overshoots) and fence FOREIGN at ≈ 62. (2) The real money is the fence-the-take contracts, which pay to move it rather than margin it. (3) Treat it as opportunistic cargo between black markets, not a standing trade.

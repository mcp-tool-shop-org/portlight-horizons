# Trade Economy — Canon Overview

- **Status:** Canonical. Every formula below is verified against `scripts/economy_manager.gd`, `scripts/harbour_desk.gd`, and `scripts/ship_controller.gd`; all data against `data/world_content.json`.
- **Scope:** Pricing, the fair unit curve, cargo lots, foreign goods, market ticks, upkeep, contracts, and fame.
- **See also:** [Goods Almanac](./goods.md) · [Guild Contracts](./contracts.md) · [Fleet Canon](../ships/README.md) · [World Bible](../BIBLE.md) · [Regions](../regions.md)

Currency is **silver** throughout the live game.

---

## 1. The Price Engine

Each port market slot carries `stock_current`, `stock_target`, `restock_rate`, `local_affinity`, and `spread` (0.15 everywhere in authored data; 0.18 on virtual slots). Prices derive per unit (`_slot_buy_price()` / `_slot_sell_price()`):

```
scarcity = stock_target / max(1, stock)        # capped at 3.5 only in unit-stepping sims when stock hits 0
raw      = base_price × scarcity / local_affinity
buy      = round(raw × (1 + spread/2)) × buy_mult
sell     = round(raw × (1 − spread/2) × flood_mult) × sell_mult
sell is always clamped ≤ buy − 1               # recalculate_port_prices()
```

`buy_mult` and `sell_mult` are the captain/mate multipliers of §9. High `local_affinity` means the port *produces* the good (cheap); low affinity means it *craves* it (dear).

**Worked example — grain at Porto Novo** (base 12, affinity 1.4, target 35, opening stock 40): scarcity = 35/40 = 0.875, raw = 12 × 0.875 / 1.4 = 7.5 → **buy 8, sell 7**. At equilibrium (stock = target) raw = 8.57 → buy 9, sell 8. The same sack of grain at Al-Manar (affinity 0.5, opening stock 10/15): raw = 36 → **buy 39, sell 33**. Porto Novo → Al-Manar is The Grain Road, and the engine prices it at roughly +25 silver a sack before multipliers.

---

## 2. The Fair Unit-by-Unit Curve

Quotes are not flat (`quote_buy()` / `quote_sell()`). The first 5 units trade at the posted price; after that, every 5 units re-prices against simulated stock:

- **Buying** walks the price **up** — stock is simulated downward (`stepped = stock − u/5`), and each stepped unit pays `max(posted, stepped price)`. Cornering a market gets expensive fast; at simulated stock 0 the scarcity term caps at 3.5.
- **Selling** walks the price **down** — stock is simulated upward *and* flood is simulated upward (`sim_flood += (u/5)/target × 0.3`), each stepped unit earning `min(posted, stepped price)`. Big dumps self-depress.

The market tab's "+1 / +5 / Max" and "−1 / −5 / All" buttons quote this curve exactly before you commit (`scripts/harbour_desk.gd`, market tab).

---

## 3. Flood Penalty — Dumping Has a Memory

Executing a sale of `qty` into a stocked slot adds `qty / stock_target × 0.32` to that slot's `flood_penalty` (capped 1.0). Flood multiplies sell prices by `1 − flood/2`, so a fully flooded slot pays **half**. It decays **0.05 per day** (`tick_daily_markets()`), so a glutted market takes up to 20 days to forget you (`execute_sell()`).

---

## 4. FIFO Cargo Lots & Anti-Arbitrage

Every purchase becomes a lot `{good_id, qty, acquired_port, acquired_day, unit_cost}` (`execute_buy()`). Sales and contract deliveries consume lots **first-in, first-out**, preserving exact cost basis for profit (and fame) math. The exploit guard: re-selling at the **same port within 3 days** caps each unit's price at your acquisition cost (`quote_sell()`) — there is no buy-low-sell-back loop against a slot you just drained.

---

## 5. Foreign Goods — The Virtual Slot

Ports still buy goods they don't stock. `_get_or_virtual_slot()` fabricates a demand slot — stock 6, target 8, affinity **0.78**, spread **0.18** — which the market tab labels **FOREIGN**. Opening virtual sell ≈ `round(base_price × 1.556)` before multipliers (pearls fetch ~148 anywhere that doesn't dive for them). Two honest caveats: the unit curve still steps the price down within a single large sale, and virtual slots are **not persisted** — foreign sales leave no lasting stock or flood footprint because `execute_sell()` only writes back to stocked slots.

---

## 6. Market Tab Tags

From `scripts/harbour_desk.gd` (market tab), straight off `local_affinity`:

| Tag | Condition | Reading |
|---|---|---|
| **CHEAP EXPORT** | affinity ≥ 1.25 | the port produces it — buy here |
| **HIGH DEMAND** | affinity ≤ 0.70 | the port craves it — sell here |
| **STANDARD** | otherwise | fair middle |
| **FOREIGN** | not stocked | sellable at virtual-slot demand (§5) |

The [Goods Almanac](./goods.md) maps every tag for all 18 goods across all 20 ports.

---

## 7. The Daily World Tick

Once per in-game day, `tick_daily_markets()` touches every slot in every port:

1. **Restock drift** toward `stock_target`: if the gap exceeds `restock_rate`, pull = `restock_rate × (1 + |gap|/target × 0.5)`; overshoot (stock above target) bleeds at **half** that pull; small gaps snap straight to target.
2. **Random shock:** each slot has a 7% chance of a stock jolt uniformly in −3…+3.
3. **Flood decay** of 0.05 (§3).
4. **Reprice** the whole port.

Expired Guild contracts are also swept here with an alert (§10). Net effect: your price distortions are real but temporary, and shocks keep even untouched markets breathing.

---

## 8. The Hold — Tonnage & Weights

Cargo load = Σ `qty × weight_per_unit` against the effective cargo cap (refit-adjusted, see [Fleet Canon](../ships/README.md) §4). Weights are 1.0 for everything except **Pelts 0.5**, **Opium 0.5**, and **Black Powder 1.5** (`goods[]`; enforced in `execute_buy()` / `get_cargo_used_tons()`).

---

## 9. Wages, Supplies & Price Multipliers

- **Daily wages** = `ceil(crew × 0.25) + ship daily_wage + Σ mate daily wages` (`get_total_daily_wages()`), deducted each sea day in `consume_day_resources()`; an empty purse costs morale instead (−4.5 ÷ morale stability).
- **Supplies** burn 1.0 food-day and 1.0 water-day per sea day (0.5 on half rations at a morale cost). Out of water: −18 morale and −2 crew/day (−1 with morale stability ≥ 1.25). Out of food: −12 morale and −1 crew. Warnings at ≤ 4 days. Rain squalls catch +1.5 water-days.
- **Port maintenance** (`scripts/harbour_desk.gd`, shipyard tab): top-off = `clamp(need × provision_cost, 15, 65)` silver (+12 morale) with free emergency 10-day rations for broke captains; repair = `damage × repair_cost`; hiring = `missing × crew_cost`. Per-port rates in `ports[]`. (*Data note:* `ports[].port_fee` is authored but no script currently charges it.)
- **Tavern round:** 25 silver buys +15 morale and refreshes the live rumor — `build_live_tavern_rumor()` computes a *genuine* current best-margin route from the port's posted prices, plus a bearing hint toward the nearest uncharted wonder.
- **Price multipliers:** `sell_mult = 1 + captain sell_bonus + Σ mate sell bonuses` (`get_sell_price_mult()`); `buy_mult = max(0.75, 1 − captain buy_discount)` (`get_buy_price_mult()`) — buys can never be discounted below 75% of posted. See [characters](../characters.md).

---

## 10. The Guild Contract Loop

Full template canon in [Guild Contracts](./contracts.md); the live loop (`economy_manager.gd`):

- Each port's guild desk offers **4 contracts**, re-rolled every 6 days from a deterministic seed (`_generate_port_contracts()`).
- Hold at most **3 active** (`accept_contract()`); accept at the origin desk, deliver the good at the destination desk, where the cargo is consumed FIFO (`turn_in_contract()`).
- Payout = contract silver + **trade fame = max(12, reward ÷ 35)**; overdue contracts expire with an alert at the daily tick.
- Live reward = `round(qty × base_price × (1.28 + 0.35 × dist_mult)) + bonus_reward` with `dist_mult = clamp(distance/5200, 0.75, 2.2)`; live deadline = `max(16, round(distance/360) + 14)` days.

---

## 11. Fame & Rank

Three tracks — trade, discovery, naval — summed for rank (`get_rank_title()`):

| Total fame | Rank |
|---|---|
| < 120 | Apprentice Captain |
| 120 – 349 | Seasoned Skipper |
| 350 – 699 | Chartered Factor |
| 700 – 1199 | Master Navigator |
| ≥ 1200 | Grand Admiral of the Salt Road |

Trade fame accrues from contracts (§10) **and from any profitable sale**: `max(1, profit ÷ 25)` per transaction (`execute_sell()`), computed against true FIFO cost basis.

---

## 12. Discovery Patronage (in Brief)

Charting one of the 15 world wonders banks half its fame on the spot (`spyglass_scan()`); reporting at any Guild desk pays `reward_silver × captain discovery_mult` and the remaining discovery fame (`report_all_discoveries()`). It is the third income stream alongside margins and contracts — cutter captains live on it.

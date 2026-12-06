# Vessels of the Salt Road — Fleet Canon

- **Status:** Canonical. Every stat below is verified against `data/world_content.json` → `ships[]` and the sailing/economy scripts cited inline.
- **Scope:** The four purchasable hulls of **Portlight Horizons**, their rig polars, refit math, and progression economics.
- **See also:** [Trade Economy](../economy/README.md) · [Goods Almanac](../economy/goods.md) · [World Bible](../BIBLE.md) · [Regions](../regions.md)

---

## 1. The Fleet at a Glance

All fourteen data fields, verbatim from `data/world_content.json` → `ships[]`:

| Dossier | id | Name | ship_class | sprite_dir | Speed | Hull | Cargo (t) | Crew | Supplies (d) | Price (silver) | Daily wage | Storm resist | Cannons | Maneuver |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Coastal Sloop](./sloop.md) | `coastal_sloop` | Coastal Sloop | `sloop` | `ship_sloop` | 8 | 60 | 30 | 3–12 | 16.0 | 280 | 1 | 0.0 | 2 | 0.9 |
| [Swift Cutter](./cutter.md) | `swift_cutter` | Swift Cutter | `cutter` | `ship_cutter` | 9 | 70 | 50 | 5–16 | 20.0 | 450 | 1 | 0.15 | 2 | 0.8 |
| [Trade Brigantine](./brigantine.md) | `trade_brigantine` | Trade Brigantine | `brigantine` | `ship_brigantine` | 6 | 100 | 80 | 8–24 | 28.0 | 800 | 2 | 0.3 | 6 | 0.5 |
| [Merchant Galleon](./galleon.md) | `merchant_galleon` | Merchant Galleon | `galleon` | `ship_galleon` | 4 | 160 | 150 | 15–40 | 42.0 | 2,200 | 3 | 0.6 | 12 | 0.3 |

---

## 2. Progression Economics — Buying, Trading In, Swapping Back

The shipyard tab grants a **65% trade-in credit** on your current hull's list price when commissioning another vessel (`scripts/harbour_desk.gd`, shipyard tab: `trade_in = round(price × 0.65)`).

| Hull | List price | Trade-in credit when surrendered |
|---|---|---|
| Coastal Sloop | 280 | 182 |
| Swift Cutter | 450 | 293 |
| Trade Brigantine | 800 | 520 |
| Merchant Galleon | 2,200 | 1,430 |

**Net cost to swap** (row = current flagship, column = new hull; negative = silver refunded):

| From \ To | Sloop | Cutter | Brigantine | Galleon |
|---|---|---|---|---|
| **Sloop** | — | 268 | 618 | 2,018 |
| **Cutter** | −13 | — | 507 | 1,907 |
| **Brigantine** | −240 | −70 | — | 1,680 |
| **Galleon** | −1,150 | −980 | −630 | — |

Swap rules, all from `scripts/harbour_desk.gd` (shipyard tab) and `scripts/ship_controller.gd` (`set_ship_class()`):

- Downgrading pays you the **difference as credit** — a galleon captain stepping down to a sloop pockets 1,150 silver.
- The swap is refused unless your current cargo tonnage fits the new hull's **base** hold (all refits reset on swap via `reset_refits()`).
- The new hull arrives **fully repaired** (`repair_hull_full()` is called on purchase).
- Crew carries over, capped at the new `crew_max`; a skeleton crew below 4 hands is topped up to the new maximum. Food and water are raised to at least 85% of the new hull's supply capacity.

Starting captains begin on different rungs of this ladder — see each dossier's "Who sails this hull" and [the character canon](../characters.md).

---

## 3. The Polar Sailing System

Every hull carries a rig polar in `scripts/ship_controller.gd` (`_compute_polar_efficiency()`). The angle that matters is **degrees off the eye of the wind** (`upwind_deg = 180 − rel_angle`; 0° = pointing dead into the wind):

| Band | Off-wind angle | Efficiency |
|---|---|---|
| **IN IRONS** | inside the hull's dead zone | pinned 0.18 — sails luff and flutter; you must tack ~45° off the wind |
| **CLOSE-HAULED** | dead zone → 68° | lerps `close_eff × 0.85 → × 1.15` across the band (footing off is faster than pinching) |
| **BEAM REACH** | 68° → 112° | flat 0.98 for every hull |
| **BROAD REACH** | 112° → 156° | `broad_eff` — **every hull's fastest point of sail** |
| **RUNNING** | 156° → 180° | `run_eff` (dead downwind is never the fastest line) |

Per-hull polar coefficients:

| Hull | Dead zone | close_eff | broad_eff | run_eff |
|---|---|---|---|---|
| Coastal Sloop | 26° | 0.80 | 1.22 | 1.04 |
| Swift Cutter | 28° | 0.78 | 1.26 | 1.06 |
| Trade Brigantine | 36° | 0.62 | 1.30 | 1.14 |
| Merchant Galleon | 45° | 0.44 | 1.38 | 1.22 |

**Speed through water** (px/s) = `(82 + speed × 16.5) × sail_eff × wind_power × crew_factor × hull_factor × (1 + speed_bonus)`, where `wind_power = clamp(0.52 + wind_knots/18 × 0.68, 0.45, 1.55)`, `crew_factor` runs 0.55–1.0 with morale, `hull_factor` runs 0.65–1.0 with hull damage, and `speed_bonus` comes from mates. Displayed knots = px/s ÷ 18 (`step_sailing()`).

**Turn rate at sea** = `clamp(1.55 + (speed − 3) × 0.36, 1.55, 4.1)` rad/s — derived from the `speed` stat, so the Swift Cutter (3.71 rad/s) out-turns everything and the Merchant Galleon manages 1.91 rad/s. **Honesty note:** the `maneuver` field exists in `ships[]` but the sea-sailing and duel-arena turn formulas both derive from `speed`; the data stat is documented in each dossier for completeness but is not read by the current helm code.

**Storms** (`step_sailing()`): intensity above 0.36 batters the hull at `(I − 0.32) × (6.8 under sail / 1.2 anchored-reefed) × (1 − total_resist × 0.65) × time-compression` hp/s, with `total_resist = clamp(ship storm_resist + navigator bonus, 0, 0.78)`. Dropping anchor (Space) reefs sails — roughly 80% protection — and rain squalls catch **+1.5 water-days** in the canvas (`consume_day_resources()`).

---

## 4. Refits — The Cargo / Cabins / Guns Triangle

Shipyard remodelling shifts hull volume between three tracks, 25 silver per step, UI-capped at 4 steps per track, with a free "Reset Blueprint" (`scripts/harbour_desk.gd`; formulas in `scripts/economy_manager.gd`):

- **Cargo hold (t)** = `cargo_cap + 10 × cargo_steps − 6 × cabins_steps − 8 × guns_steps` (floor 16) — `get_effective_cargo_cap()`
- **Supplies (days)** = `max_supplies_days + 5 × cabins_steps − 2.5 × cargo_steps` (floor 10) — `get_effective_supplies_days()`
- **Cannons** = `cannons + 2 × guns_steps − max(0, cargo_steps − 1)` (floor 0) — `get_effective_cannons()`

A remodel is refused if your current cargo would no longer fit the shrunken hold, and all refit steps reset when you swap hulls. Each dossier carries three worked loadouts with exact numbers.

> **Canon footnote — stale comment:** a comment atop `scripts/economy_manager.gd` still describes "+8 tons per step, −3 supply days / −1 cannon". The executing code uses **+10 t / −2.5 d** and the staged cannon penalty above; this file documents code truth.

---

## 5. Upkeep Shared by All Hulls

- **Daily wages** = `ceil(crew × 0.25) + ship daily_wage + Σ mate wages`, deducted each sea day; an empty purse drains morale (`get_total_daily_wages()`, `consume_day_resources()`).
- **Supplies** burn 1.0 food-day and 1.0 water-day per sea day (0.5 each on half rations, at a morale cost). Out of water: −18 morale and −2 crew/day (−1 with morale stability ≥ 1.25); out of food: −12 morale and −1 crew. Warnings post at ≤ 4 days.
- **Port maintenance** (shipyard tab): topping off food and water costs `clamp(need × provision_cost, 15, 65)` silver — and a broke captain is granted free emergency 10-day rations; hull repair costs `damage × repair_cost`; hiring costs `missing crew × crew_cost`. The per-port rates live in `data/world_content.json` → `ports[]`.

---

## 6. Dossiers

- [Coastal Sloop](./sloop.md) — the nimble upwind tacker and starter coaster.
- [Swift Cutter](./cutter.md) — the fastest hull afloat, a courier with teeth.
- [Trade Brigantine](./brigantine.md) — the balanced mid-game freighter.
- [Merchant Galleon](./galleon.md) — the trade-wind leviathan of the long passages.

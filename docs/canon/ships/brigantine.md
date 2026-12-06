# Trade Brigantine — Hull Dossier

The working backbone of the Salt Road and the default flagship of a new expedition (`scripts/ship_controller.gd` starts the catalog at index 2). Square sails forward, fore-and-aft aft: a compromise rig that hauls 80 tons, mounts a real broadside, and still claws off a lee shore when handled with patience. `[invented]` flourish: harbor masters log her class simply as "merchants" — when the ledgers say *a ship came in*, they mean a brigantine.

---

## 1. Registry & Stat Block

Verbatim from `data/world_content.json` → `ships[]`:

| Field | Value |
|---|---|
| `id` | `trade_brigantine` |
| `name` | Trade Brigantine |
| `ship_class` | `brigantine` |
| `sprite_dir` | `ship_brigantine` (8 painted facings) |
| `speed` | 6 |
| `hull_max` | 100 |
| `cargo_cap` | 80 t |
| `crew_min` – `crew_max` | 8 – 24 |
| `max_supplies_days` | 28.0 |
| `price` | 800 silver |
| `daily_wage` | 2 silver |
| `storm_resist` | 0.3 |
| `cannons` | 6 |
| `maneuver` | 0.5 — data stat; current helm code derives turning from `speed` (see §2) |

---

## 2. Rig Polar & Handling

Polar coefficients from `scripts/ship_controller.gd` (`_compute_polar_efficiency()`), speeds at a reference breeze (`wind_power` = 1.0, ≈ 12.7-knot wind), full morale, sound hull:

| Point of sail | Off-wind angle | Efficiency | Speed |
|---|---|---|---|
| IN IRONS | < 36° | 0.18 (sails luff) | ~1.8 kn |
| CLOSE-HAULED | 36° – 68° | 0.53 → 0.71 | 5.3 – 7.2 kn |
| BEAM REACH | 68° – 112° | 0.98 | 9.9 kn |
| BROAD REACH | 112° – 156° | **1.30** | **13.1 kn** |
| RUNNING | 156° – 180° | 1.14 | 11.5 kn |

Base figure: `82 + 6 × 16.5 = 181 px/s` ≈ 10.1 kn at efficiency 1.0. Turn rate at sea = `clamp(1.55 + (6 − 3) × 0.36, 1.55, 4.1)` = **2.63 rad/s**.

**Where she wins.** Off the wind. Her 1.30 broad-reach coefficient beats both small hulls, and a 1.14 running figure makes her the best dead-downwind sailer short of the galleon. Plan voyages as circuits that keep the trade winds abaft the beam and she does 11–13 knots fully laden, with 28 days of stores and a 0.3 storm resist (full-intensity battering: **3.72 hp/s under sail**, 0.66 reefed) that forgives a mistimed passage. Six stock cannons mean corsair cutters think twice.

**Where she suffers.** Upwind. The 36° dead zone and 0.62 close coefficient make beating a chore — each tack swings through 72° at a modest 2.63 rad/s, and she crawls at 5–7 knots doing it. Against a dead headwind on a narrow lane, a sloop will beat her into port by a watch. Never let a destination sit in the eye of the monsoon; approach on a reach even if the track is longer.

---

## 3. Endurance & Upkeep

- **Supplies:** 28.0 days — enough for every named lane except the worst trans-ocean passages; half rations stretch to 56 sea days (`consume_day_resources()`).
- **Wages:** `ceil(24 × 0.25) + 2 = 8 silver/day` at full crew, before mates (`get_total_daily_wages()`) — double a cutter's payroll; keep the hold earning.
- 24 hands give her resilience to attrition: starvation and storm losses floor at 4 crew, and she sails adequately shorthanded down to her 8-hand minimum.

---

## 4. Gunnery & Boarding

From `scripts/naval_duel.gd`: volley = `clamp(ceil(guns/2), 2, 6)` balls at `(7.5 + 0.65 × guns) × combat_mult` damage each.

- Stock 6 cannons → **3 balls per broadside at 11.4 damage** (combat_mult 1.0).
- Duel-arena handling: speed `62 + 6 × 12 = 134 px/s` × wind trim; turn **1.94 rad/s**.
- Boarding strength ≈ `24 × (0.55 + morale/200) + 5.4` ≈ 30.6 at full morale — a real cutlass crew. With a combat captain or a master gunner mate she boards most corsairs with confidence.

---

## 5. Shipyard Loadouts `[proposal]`

Exact numbers from the refit formulas (`get_effective_cargo_cap/supplies_days/cannons`); 25 silver per step.

| Build | Steps | Hold | Supplies | Guns | Refit cost |
|---|---|---|---|---|---|
| **Guild Ledger** — max cargo | Cargo ×4 | **120 t** | 18.0 d | 3 | 100 s |
| **Monsoon Pilgrim** — expedition cabins | Cabins ×4 | 56 t | **48.0 d** | 6 | 100 s |
| **Iron Wolf Hunter** — gun deck | Guns ×4 | 48 t | 28.0 d | **14** | 100 s |

- *Guild Ledger* hauls 120 t — four-fifths of a stock galleon — on half a galleon's payroll. Supplies fall to 18 days and the battery thins to 3 guns (2-ball volley at 9.45): sail the protected mid-length lanes and let contracts stack.
- *Monsoon Pilgrim* carries 48 days of water and hardtack with the full 6-gun broadside intact — the cheapest hull that can genuinely attempt galleon-rated passages like The Monsoon Shortcut, trading tonnage (56 t) for certainty.
- *Iron Wolf Hunter* mounts 14 guns: a **6-ball volley at 16.6 damage per ball**, galleon-grade firepower at brigantine cost. With 48 t of hold she still pays her own way between fights.
- The classic journeyman fit is **Cargo ×2** (100 t / 23.0 d / 5 guns, 50 s): a hundred honest tons, three weeks of stores, and a 3-ball broadside — most of the benefit, none of the regret.

---

## 6. Market Position & Progression

List price **800 silver**; trade-in credit **520**. Upgrading to the Merchant Galleon nets **1,680**; stepping down refunds 70 (cutter) or 240 (sloop). Brigantine-rated lanes (`routes[]`, `min_ship_class`) add the longer inter-sea crossings to every sloop and cutter lane; she is the cheapest hull rated for the Spice Narrows approaches, where the contraband corridors of the [Goods Almanac](../economy/goods.md) begin.

---

## 7. Who Sails This Hull

- **Playable captains starting aboard:** Lorenzo Conti, the Guild Merchant of Porto Novo, and Henrik Lind, the Northern Privateer of Stormwall (see [characters](../characters.md)) — the trader and the fighter, both well served by the same hull.
- **AI merchants on brigantine hulls** (`scripts/ai_fleet.gd`): the *Levant Merchant* (Porto Novo–Al-Manar), the *Iron Guild Convoy* (Ironhaven–Thornport), the *Free Port Trader* (Crosswind Isle–Jade Port), and the *Reef Merchant* (Spice Narrows–Coral Throne).
- **Corsairs on brigantine hulls:** *Sergeant Kruze — Iron Wolves* (Stormwall–Thornport), the *Black Flag Brig* (Iron Point–Crosswind Isle), and *Old Coral — Deep Reef* (Ember Isle–Coral Throne) — the heavy hunters. They turn no better than you do; win the wind gauge and you dictate the fight.

---

## 8. Visual Identity `[invented]`

Two masts and an honest sheer: square topsails forward catching high light, a gaff spanker aft, sailcloth in warm parchment tones over a hull of weathered oak planking with a tarred wale and oxide-red strakes at the quarter. The eight `ship_brigantine` facings read broad-shouldered and settled in the water, deck cargo lashed under hemp nets, davits swung inboard. In port scenes she belongs against leaning limewashed warehouses — the same patchwork ochres — with her yards cockbilled clear of the hoist beams, every surface worked with visible brushstrokes per the saltroad-v4 contract in the [World Bible](../BIBLE.md).

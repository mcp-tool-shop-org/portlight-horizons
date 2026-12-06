# Merchant Galleon — Hull Dossier

The trade-wind freighter: 150 tons of hold, 42 days of stores, a twelve-gun broadside, and the highest storm resistance afloat. She cannot point, she cannot pivot, and she does not care — the galleon is sailed by planning the ocean, not fighting it. `[invented]` flourish: Salt Road insurers write her class into contracts as "weatherbearers," the hulls that make the far seas routine.

---

## 1. Registry & Stat Block

Verbatim from `data/world_content.json` → `ships[]`:

| Field | Value |
|---|---|
| `id` | `merchant_galleon` |
| `name` | Merchant Galleon |
| `ship_class` | `galleon` |
| `sprite_dir` | `ship_galleon` (8 painted facings) |
| `speed` | 4 |
| `hull_max` | 160 |
| `cargo_cap` | 150 t |
| `crew_min` – `crew_max` | 15 – 40 |
| `max_supplies_days` | 42.0 |
| `price` | 2200 silver |
| `daily_wage` | 3 silver |
| `storm_resist` | 0.6 |
| `cannons` | 12 |
| `maneuver` | 0.3 — data stat; current helm code derives turning from `speed` (see §2) |

---

## 2. Rig Polar & Handling

Polar coefficients from `scripts/ship_controller.gd` (`_compute_polar_efficiency()`), speeds at a reference breeze (`wind_power` = 1.0, ≈ 12.7-knot wind), full morale, sound hull:

| Point of sail | Off-wind angle | Efficiency | Speed |
|---|---|---|---|
| IN IRONS | < 45° | 0.18 (sails luff) | ~1.5 kn |
| CLOSE-HAULED | 45° – 68° | 0.37 → 0.51 | 3.1 – 4.2 kn |
| BEAM REACH | 68° – 112° | 0.98 | 8.1 kn |
| BROAD REACH | 112° – 156° | **1.38** | **11.3 kn** |
| RUNNING | 156° – 180° | 1.22 | 10.0 kn |

Base figure: `82 + 4 × 16.5 = 148 px/s` ≈ 8.2 kn at efficiency 1.0. Turn rate at sea = `clamp(1.55 + (4 − 3) × 0.36, 1.55, 4.1)` = **1.91 rad/s** — the slowest helm in the fleet.

**Where she wins.** On the long diagonal. Her 1.38 broad-reach and 1.22 running coefficients are the best sail efficiencies in the game: set her stern quarter to a monsoon and she holds 10–11 knots for weeks, fully laden, through weather that sinks lesser hulls. A 0.6 storm resist cuts full-intensity battering to **2.82 hp/s under sail** (0.50 reefed) against 160 hull points — add a navigator mate's bonus and she approaches the 0.78 resist cap (≈ 2.28 hp/s under sail, ≈ 0.40 reefed). Forty-two days of stores make The Long Crossing, The Northern Passage, and Typhoon Alley ordinary business.

**Where she suffers.** Within 45° of the wind her sails are dead cloth, and even close-hauled she makes a walking pace (3–4 kn) while tacking through a ponderous 90° at 1.91 rad/s. A destination dead to windward is effectively uphill freight — route around it, wait for the seasonal shift, or accept days of zig-zag. In the duel arena she is the slowest, least agile target on the water; her answer is weight of iron, not footwork.

---

## 3. Endurance & Upkeep

- **Supplies:** 42.0 days — the deepest larders afloat; half rations stretch to 84 sea days (`consume_day_resources()`), and rain squalls topping the casks (+1.5 water-days) matter on her timescale.
- **Wages:** `ceil(40 × 0.25) + 3 = 13 silver/day` at full crew, before mates (`get_total_daily_wages()`) — more than three sloops. An idle galleon bleeds; keep 150 tons working.
- 40 hands absorb attrition gracefully, but refilling a gutted crew at expensive hiring ports (7–8 silver per head in the East Indies, `ports[]` → `crew_cost`) stings. Provision where rates are kind.

---

## 4. Gunnery & Boarding

From `scripts/naval_duel.gd`: volley = `clamp(ceil(guns/2), 2, 6)` balls at `(7.5 + 0.65 × guns) × combat_mult` damage each.

- Stock 12 cannons → the **maximum 6-ball volley at 15.3 damage per ball** (combat_mult 1.0). Note the volley count caps at 6 balls from 11 guns upward; further guns raise only per-ball damage.
- Duel-arena handling: speed `62 + 4 × 12 = 110 px/s` × wind trim; turn clamps to the **1.50 rad/s floor**.
- Boarding strength ≈ `40 × (0.55 + morale/200) + 10.8` ≈ 52.8 at full morale — the heaviest cutlass crew afloat. If a corsair closes, that is usually their mistake.

---

## 5. Shipyard Loadouts `[proposal]`

Exact numbers from the refit formulas (`get_effective_cargo_cap/supplies_days/cannons`); 25 silver per step.

| Build | Steps | Hold | Supplies | Guns | Refit cost |
|---|---|---|---|---|---|
| **Treasure Fleet Flagship** — max cargo | Cargo ×4 | **190 t** | 32.0 d | 9 | 100 s |
| **World-Girdler** — expedition cabins | Cabins ×4 | 126 t | **62.0 d** | 12 | 100 s |
| **Salt Road Man-of-War** — gun deck | Guns ×4 | 118 t | 42.0 d | **20** | 100 s |

- *Treasure Fleet Flagship*: 190 tons — the largest hold achievable in the game — while keeping 32 days of range and a 9-gun battery (5-ball volley at 13.35). The default fit for The Northern Passage's iron-for-porcelain cycle.
- *World-Girdler*: 62 days of stores with the full 12-gun broadside intact. Circumnavigation-grade endurance for discovery sweeps of the South Seas, still hauling 126 profitable tons home.
- *Salt Road Man-of-War*: 20 guns — a 6-ball volley at **20.5 damage per ball**, the hardest-hitting broadside possible. 118 t of hold means she escorts herself and her own fortune through The Smuggler's Run.
- A pragmatic **Cargo ×2** (170 t / 37.0 d / 11 guns, 50 s) keeps the max 6-ball volley (at 14.65) and near-max endurance — arguably the best silver-per-step refit in the fleet.

---

## 6. Market Position & Progression

List price **2,200 silver**; trade-in credit **1,430**. Reaching her costs 2,018 net from a sloop, 1,907 from a cutter, 1,680 from a brigantine; stepping down refunds up to 1,150. She is the only hull rated for every lane in `routes[]` — the galleon-rated named passages (The Long Crossing, Typhoon Alley, The Volcanic Passage, The Monsoon Shortcut, The Smuggler's Run, The Northern Passage, The Deep South Run) are where the [Goods Almanac](../economy/goods.md) corridors pay double.

---

## 7. Who Sails This Hull

- **Playable captain starting aboard:** Tariq Al-Mansur, the Spice Factor of Al-Manar, who begins with this hull and 900 silver — the richest launch in the game (see [characters](../characters.md)).
- **AI merchants on galleon hulls** (`scripts/ai_fleet.gd`): the *Atlantic Indiaman* (Stormwall–Sun Harbor), the *Spice Carrack* (Al-Manar–Jade Port), and the *Silk Treasure Ship* (Monsoon Reach–Silk Haven) — the three richest-looking silhouettes on the sea.
- **Corsairs on galleon hulls:** none. No pirate band sails one; a galleon on the horizon is always either trade or you.

---

## 8. Visual Identity `[invented]`

She fills her eight `ship_galleon` facings the way a cathedral fills a square: towering stern castle with oxide-brick red and gilt-ochre trim, triple masts carrying stacked parchment-pale courses and topsails, a bow wave painted in thick confident foam strokes. Her sides show honest labor — weathered oak gone silver between tarred wales, lantern brackets of darkened brass, sailcloth patched in near-miss tones rather than flat white. At dusk the great stern lanterns burn like a tavern window a mile out to sea, raking warm light across her wake in keeping with the directional-light discipline of the [World Bible](../BIBLE.md).

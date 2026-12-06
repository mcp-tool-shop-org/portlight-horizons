# Swift Cutter — Hull Dossier

The fastest hull on the Salt Road. With the highest speed stat in the fleet (9) and the sharpest helm, the cutter is the courier, the blockade-slipper, and the rumor-chaser — a ship for captains who treat distance as a suggestion. `[invented]` flourish: guild clerks call cutter skippers "tide-thieves," because they always seem to arrive on a tide nobody else caught.

---

## 1. Registry & Stat Block

Verbatim from `data/world_content.json` → `ships[]`:

| Field | Value |
|---|---|
| `id` | `swift_cutter` |
| `name` | Swift Cutter |
| `ship_class` | `cutter` |
| `sprite_dir` | `ship_cutter` (8 painted facings) |
| `speed` | 9 |
| `hull_max` | 70 |
| `cargo_cap` | 50 t |
| `crew_min` – `crew_max` | 5 – 16 |
| `max_supplies_days` | 20.0 |
| `price` | 450 silver |
| `daily_wage` | 1 silver |
| `storm_resist` | 0.15 |
| `cannons` | 2 |
| `maneuver` | 0.8 — data stat; current helm code derives turning from `speed` (see §2) |

---

## 2. Rig Polar & Handling

Polar coefficients from `scripts/ship_controller.gd` (`_compute_polar_efficiency()`), speeds at a reference breeze (`wind_power` = 1.0, ≈ 12.7-knot wind), full morale, sound hull:

| Point of sail | Off-wind angle | Efficiency | Speed |
|---|---|---|---|
| IN IRONS | < 28° | 0.18 (sails luff) | ~2.3 kn |
| CLOSE-HAULED | 28° – 68° | 0.66 → 0.90 | 8.5 – 11.5 kn |
| BEAM REACH | 68° – 112° | 0.98 | 12.5 kn |
| BROAD REACH | 112° – 156° | **1.26** | **16.1 kn** |
| RUNNING | 156° – 180° | 1.06 | 13.6 kn |

Base figure: `82 + 9 × 16.5 = 230.5 px/s` ≈ 12.8 kn at efficiency 1.0. Turn rate at sea = `clamp(1.55 + (9 − 3) × 0.36, 1.55, 4.1)` = **3.71 rad/s** — the best helm in the game.

**Where she wins.** Everywhere the wind is fair and most places it isn't. Her 16.1-knot broad reach is the fastest point of sail of any hull, period. Upwind she is nearly a sloop — a 28° dead zone and 0.78 close coefficient keep her tacking in short, aggressive boards at 8.5–11.5 knots. The 3.71 rad/s turn means she can put her stern through the eye of the wind faster than a corsair brigantine can answer its helm; out-tacking a heavy pirate (`scripts/ai_fleet.gd` makes AI hulls obey wind alignment too) is her signature escape.

**Where she suffers.** Fifty tons is courier tonnage, not freighter tonnage — her silver-per-voyage ceiling is low unless the cargo is dense value (spice, silk, pearls, contraband). A 0.15 storm resist softens the gale (**4.17 hp/s under sail** at full intensity; 0.74 reefed) but 70 hull points still vanish quickly; she outruns weather rather than enduring it.

---

## 3. Endurance & Upkeep

- **Supplies:** 20.0 days — comfortable for every named lane except the trans-ocean galleon runs; half rations stretch her to 40 sea days (`consume_day_resources()`).
- **Wages:** `ceil(16 × 0.25) + 1 = 5 silver/day` at full crew, before mates (`get_total_daily_wages()`).
- Her speed is her economy: more port calls per season means more contract turn-ins and more tavern rumors converted into margins.

---

## 4. Gunnery & Boarding

From `scripts/naval_duel.gd`: guns floored at 2, volley = `clamp(ceil(guns/2), 2, 6)` balls at `(7.5 + 0.65 × guns) × combat_mult` damage each.

- Stock 2 cannons → **2 balls per broadside at 8.8 damage**.
- Duel-arena handling: speed `62 + 9 × 12 = 170 px/s` × wind trim — fastest in the arena; turn **2.60 rad/s**.
- Boarding strength ≈ `16 × (0.55 + morale/200) + 1.8` ≈ 18.6 at full morale — thin. Fight with the wind gauge and your heels, not with grapples.

---

## 5. Shipyard Loadouts `[proposal]`

Exact numbers from the refit formulas (`get_effective_cargo_cap/supplies_days/cannons`); 25 silver per step.

| Build | Steps | Hold | Supplies | Guns | Refit cost |
|---|---|---|---|---|---|
| **Spice Sprinter** — max cargo | Cargo ×4 | **90 t** | 10.0 d (floor engaged) | 0 | 100 s |
| **Horizon Chaser** — expedition cabins | Cabins ×4 | 26 t | **40.0 d** | 2 | 100 s |
| **Revenue Cutter** — gun deck | Guns ×4 | 18 t | 20.0 d | **10** | 100 s |

- *Spice Sprinter* turns the fastest hull into a 90-ton flyer — more hold than a stock brigantine, delivered at cutter speed. The cost is brutal range (10-day floor) and a naked broadside: run the short, rich lanes (The Silk Road by Sea, The Porcelain Lane) and provision at every quay.
- *Horizon Chaser* is the discovery platform: 40 days of stores on a hull fast enough to chase every spyglass hint across a sea. 26 t still fits a profitable luxury parcel for the trip home.
- *Revenue Cutter* fires a 5-ball volley at 14.0 per ball and still out-turns everything in the duel arena — a corsair-hunter's fit. Cargo shrinks to 18 t, so she patrols rather than trades.
- A gentler **Cargo ×2** (70 t / 15.0 d / 1 gun, 50 s) keeps enough range for the Cotton Crossing while nearly matching a brigantine's stock hold.

---

## 6. Market Position & Progression

List price **450 silver**; trade-in credit **293**. Upgrades net of credit: Trade Brigantine **507**, Merchant Galleon **1,907**; stepping down to a sloop refunds 13. Cutter-rated named lore lanes (`routes[]`, `min_ship_class`) open The Cotton Crossing on top of every sloop lane — her tonnage is small, but she reaches the West African run early.

---

## 7. Who Sails This Hull

- **Playable captains starting aboard:** Mateo Vale, the Chart Navigator of Silva Bay, and Ernst Vermeer, the Royal Cartographer of Jade Port — both explorers who buy speed before tonnage (see [characters](../characters.md)).
- **AI merchants on cutter hulls** (`scripts/ai_fleet.gd`): the *Pearl Lugger* (Palm Cove–Pearl Shallows) and the *Obsidian Runner* (Ember Isle–Typhoon Anchorage).
- **Corsairs on cutter hulls:** *Scarlet Ana — Crimson Tide* (Corsair's Rest–Al-Manar), the *Gold Coast Privateer* (Sun Harbor–Palm Cove), and *Typhoon Mei — Monsoon Syndicate* (Spice Narrows–Monsoon Reach). The three fastest hunters on the board sail this hull — remember that when you think you can outrun one with a full hold.

---

## 8. Visual Identity `[invented]`

Painted low and long: a single tall mast raked hard aft, an enormous white-bronze jib flying from a bowsprit nearly a third of her length, hemp-tan running rigging drawn in quick confident strokes. Her topsides carry pale sage-grey paint over weathered oak, salt-streaked at the chainplates; the eight `ship_cutter` facings show her heeled and hungry even at anchor. In storm scenes she is a sliver of sailcloth between ink-blue swells — one warm lantern at the stern the only still point, true to the saltroad-v4 light discipline of the [World Bible](../BIBLE.md).

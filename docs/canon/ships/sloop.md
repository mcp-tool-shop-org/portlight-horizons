# Coastal Sloop — Hull Dossier

The smallest purchasable hull on the Salt Road: a single-masted, fore-and-aft rigged coaster that points higher into the wind than anything else afloat. She is the short-lane specialist — cheap to crew, quick on the helm, and the natural home of smugglers who live between headlands. `[invented]` flourish: dockhands call her class "harbour mice" for the way they thread moorings under full way.

---

## 1. Registry & Stat Block

Verbatim from `data/world_content.json` → `ships[]`:

| Field | Value |
|---|---|
| `id` | `coastal_sloop` |
| `name` | Coastal Sloop |
| `ship_class` | `sloop` |
| `sprite_dir` | `ship_sloop` (8 painted facings) |
| `speed` | 8 |
| `hull_max` | 60 |
| `cargo_cap` | 30 t |
| `crew_min` – `crew_max` | 3 – 12 |
| `max_supplies_days` | 16.0 |
| `price` | 280 silver |
| `daily_wage` | 1 silver |
| `storm_resist` | 0.0 |
| `cannons` | 2 |
| `maneuver` | 0.9 — data stat; current helm code derives turning from `speed` (see §2) |

---

## 2. Rig Polar & Handling

Polar coefficients from `scripts/ship_controller.gd` (`_compute_polar_efficiency()`), speeds at a reference breeze (`wind_power` = 1.0, ≈ 12.7-knot wind), full morale, sound hull:

| Point of sail | Off-wind angle | Efficiency | Speed |
|---|---|---|---|
| IN IRONS | < 26° | 0.18 (sails luff) | ~2.1 kn |
| CLOSE-HAULED | 26° – 68° | 0.68 → 0.92 | 8.1 – 10.9 kn |
| BEAM REACH | 68° – 112° | 0.98 | 11.7 kn |
| BROAD REACH | 112° – 156° | **1.22** | **14.5 kn** |
| RUNNING | 156° – 180° | 1.04 | 12.4 kn |

Base figure: `82 + 8 × 16.5 = 214 px/s` ≈ 11.9 kn at efficiency 1.0. Turn rate at sea = `clamp(1.55 + (8 − 3) × 0.36, 1.55, 4.1)` = **3.35 rad/s** — second only to the Swift Cutter.

**Where she wins.** The 26° dead zone is the tightest in the fleet, and her 0.80 close-hauled coefficient is the best upwind figure on the water. Beating into a headwind, a sloop tacks through barely 52° of turn while a galleon must swing through 90°; each board is short, the helm answers at 3.35 rad/s, and she holds 8–11 knots where square-rigged hulls crawl. Work the lifted tack and pinch nothing — the close-hauled band *gains* efficiency as you bear away toward 68° off the wind.

**Where she suffers.** Her broad-reach ceiling (1.22) is the lowest in the fleet, so on a trade-wind sleigh ride every larger hull eventually walks away from her. With `storm_resist 0.0` and only 60 hull points, a full-intensity storm strips **4.62 hp/s under sail** — reef immediately (anchored-reefed: 0.82 hp/s) or run for a lee shore. She is a fair-weather coaster, not a typhoon boat.

---

## 3. Endurance & Upkeep

- **Supplies:** 16.0 days of food and water — the shortest legs in the fleet. On half rations that stretches to 32 sea days at a steady morale cost (`consume_day_resources()`).
- **Wages:** `ceil(12 × 0.25) + 1 = 4 silver/day` at full crew, before mate salaries (`get_total_daily_wages()`) — the cheapest payroll afloat.
- **Crew:** sails with as few as 3 hands; low morale hurts her less in absolute silver but the 0.55–1.0 crew speed factor bites the same.

---

## 4. Gunnery & Boarding

From `scripts/naval_duel.gd`: player guns are floored at 2, volley = `clamp(ceil(guns/2), 2, 6)` balls, each dealing `(7.5 + 0.65 × guns) × combat_mult` damage.

- Stock 2 cannons → **2 balls per broadside at 8.8 damage** (combat_mult 1.0).
- Duel-arena handling: speed `62 + 8 × 12 = 158 px/s` × wind trim; turn `clamp(1.5 + (8 − 4) × 0.22, 1.35, 2.75)` = **2.38 rad/s**.
- Boarding strength ≈ `crew × (0.55 + morale/200) + guns × 0.9` — at 12 hands and full morale, about 14.4 before captain multipliers. Grapple corsair sloops only; flee anything square-rigged.

---

## 5. Shipyard Loadouts `[proposal]`

Exact numbers from the refit formulas (`get_effective_cargo_cap/supplies_days/cannons`); 25 silver per step. Note how often the sloop's small frame hits the **16 t hold floor** and **10-day supply floor**.

| Build | Steps | Hold | Supplies | Guns | Refit cost |
|---|---|---|---|---|---|
| **Longshore Hauler** — max cargo | Cargo ×4 | **70 t** | 10.0 d (floor engaged: raw 6) | 0 | 100 s |
| **Blue-Water Wanderer** — expedition cabins | Cabins ×4 | 16 t (floor engaged: raw 6) | **36.0 d** | 2 | 100 s |
| **Mosquito Privateer** — gun deck | Guns ×4 | 16 t (floor engaged: raw −2) | 16.0 d | **10** | 100 s |

- *Longshore Hauler* more than doubles the hold — 70 t rivals a stock brigantine on a 280-silver hull — but 10 days of stores and zero cannons confine her to short, safe lanes (the floor is a gift: the −2.5 d/step penalty bottoms out).
- *Blue-Water Wanderer* exploits the 16 t floor: past two cabin steps the hold can't shrink further, so steps 3–4 are "free" tonnage-wise while stores climb to 36 days — a genuine discovery-hunting range on a dinghy budget.
- *Mosquito Privateer* mounts 10 guns for a 5-ball volley at 14.0 damage per ball — shocking from a sloop — at the price of a token 16 t hold. Pair with a combat captain and she stings well above her rate.
- A moderate **Cargo ×2** middle road gives 50 t / 11.0 d / 1 gun for 50 silver if you want tonnage without bottoming the larders.

---

## 6. Market Position & Progression

List price **280 silver**; trade-in credit **182** (65%, `scripts/harbour_desk.gd`). Upgrades net of credit: Swift Cutter **268**, Trade Brigantine **618**, Merchant Galleon **2,018**. She is also the fleet's cash-out: any captain stepping down to a sloop pockets the difference as silver.

Route charts in `data/world_content.json` → `routes[]` rate their lanes by `min_ship_class`; sloop-rated named lanes include The Grain Road, The Timber Run, The Shadow Lane, The Iron Strait, The Tea and Tobacco Road, The Porcelain Lane, and The Silk Road by Sea — the short coastal money-makers of the [Goods Almanac](../economy/goods.md).

---

## 7. Who Sails This Hull

- **Playable captain starting aboard:** Vasco Duarte, the Coast Runner of Palm Cove — the nocturnal contraband runner whose cut corsair-spot radius suits a hull this slippery (see [characters](../characters.md)).
- **AI merchants on sloop hulls** (`scripts/ai_fleet.gd`): the *Timber Coaster* (Silva Bay–Porto Novo), the *Gold Coast Trader* (Sun Harbor–Iron Point), and the *Channel Packet* (Thornport–Silva Bay).
- **Corsairs on sloop hulls:** the *Barbary Xebec*, prowling the Corsair's Rest–Silva Bay lane under Scarlet Ana's colors.

---

## 8. Visual Identity `[invented]`

On the painted sea she reads as a single raked mast and an oversized gaff main the color of old sailcloth, hull strakes in weathered oak with a tarred black wale, visible brushwork ragged along her waterline where limewash towns reflect. Her eight sprite facings (`ship_sloop`) keep the silhouette low and eager, bow lifting on the chop, a sliver of oxide-red tiller flashing when she tacks. At night a single lantern swings at the mast partners — a small warm stroke of ochre against the steel-blue swell, in keeping with the saltroad-v4 palette of the [World Bible](../BIBLE.md).

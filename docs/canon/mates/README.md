# Recruitable Tavern Mates — Officer Canon

Canonical dossiers for the six specialist officers recruitable in Harbour Taverns. All stats are ground truth from `data/world_content.json` → `mates[]`; recruitment and bonus mechanics from `scripts/economy_manager.gd` and `scripts/harbour_desk.gd`. One-line canon lives in [../characters.md](../characters.md) §3; regional tavern atmosphere in [../regions.md](../regions.md).

## Roster (`data/world_content.json` → `mates[]`)

| id | Name | Role | Regions | Hire Cost | Daily Wage | Bonuses (non-zero) |
|---|---|---|---|---|---|---|
| `comp_old_henry` | [Old Henry](comp_old_henry.md) | Bosun & Sailmaster | Mediterranean, North Atlantic | 180 | 4 | speed +0.12, storm resist +0.05 |
| `comp_nasser` | [Nasser Haddad](comp_nasser.md) | Supercargo | Mediterranean, East Indies | 220 | 5 | sell +0.12 |
| `comp_diogo` | [Diogo Mendes](comp_diogo.md) | Chief Navigator | Mediterranean, West Africa | 210 | 5 | speed +0.04, lookout +0.22, storm resist +0.18 |
| `comp_tomasz` | [Tomasz Vane](comp_tomasz.md) | Master Gunner | North Atlantic, Mediterranean | 240 | 6 | combat +0.28 |
| `comp_dr_brandt` | [Dr. Willem Brandt](comp_dr_brandt.md) | Ship's Surgeon | West Africa, Mediterranean | 200 | 5 | morale +0.3 |
| `comp_rui_campos` | [Rui Campos](comp_rui_campos.md) | Archipelago Pilot | East Indies, South Seas | 230 | 5 | speed +0.06, lookout +0.12, storm resist +0.08, stealth +0.28 |

Dockside legend insists all six once crewed the same ill-starred Indiaman and swore never to sail together again `[invented]` — none of them confirms it, the ship changes with the teller, and the story has bought rounds in five seas. What is true is that no tavern on the Salt Road ever holds all six at once: their regions see to that.

## Where They Drink (grounded: `ports[]` regions × mates' `regions`)

| Region | Ports whose taverns can host them | Mates available |
|---|---|---|
| Mediterranean | Porto Novo, Silva Bay, Al-Manar, Corsair's Rest | Old Henry, Nasser, Diogo, Tomasz, Dr. Brandt |
| North Atlantic | Ironhaven, Stormwall, Thornport | Old Henry, Tomasz |
| West Africa | Sun Harbor, Palm Cove, Iron Point, Pearl Shallows | Diogo, Dr. Brandt |
| East Indies | Jade Port, Monsoon Reach, Silk Haven, Crosswind Isle, Dragon's Gate, Spice Narrows | Nasser, Rui Campos |
| South Seas | Ember Isle, Typhoon Anchorage, Coral Throne | Rui Campos |

Mediterranean taverns are the hiring halls of the Salt Road — five of six specialists drink there; only Rui Campos never sails west of the Narrows. The South Seas offer exactly one recruit, and captains bound for the typhoon belt sign him early or sail it alone.

## Recruitment Rules (grounded)

- **Region-gated tavern appearance.** A mate drinks only in Harbour Taverns of ports whose `region` appears in the mate's `regions` list (`economy_manager.get_tavern_mates_for_port()`). The tavern tab lists them under "Specialist Mates Drinking at <port>" (`scripts/harbour_desk.gd`); already-recruited officers never reappear.
- **Three-officer cap.** `recruit_mate()` refuses a fourth signing: "Officer quarters full (max 3 specialist mates)."
- **Signing bonus, then wages.** Recruiting deducts the one-time `hire_cost` in silver on the spot; thereafter the mate's `daily_wage` joins the daily wage bill via `get_total_daily_wages()` = ceil(crew × 0.25) + ship's `daily_wage` + Σ mates' `daily_wage`. Unpaid wages bleed morale in `ship_controller.consume_day_resources()`.
- **Additive stacking.** Every mate bonus adds onto the captain's multiplier in the matching aggregation function: `get_sell_price_mult()`, `get_speed_bonus()`, `get_lookout_mult()`, `get_combat_mult()`, `get_storm_resist_bonus()`, `get_morale_stability()`, and (subtractively, as stealth) `get_pirate_spot_mult()` — the last clamped to [0.45, 1.15].

## Wage Math Example

Lorenzo Conti's starting Trade Brigantine with a full crew of 24 and ship daily wage 2:

- Base bill: ceil(24 × 0.25) + 2 = **8 silver/day**.
- Sign Old Henry (+4), Nasser (+5), Tomasz (+6): **23 silver/day** total.
- Those three cost 180 + 220 + 240 = **640 silver** in signing bonuses first — nearly Lorenzo's whole starting purse, which is why officers are a mid-game investment.

## Synergy Suggestions `[proposal]`

- **The Gunline** — Tomasz Vane + Henrik Lind: combat 1.3 + 0.28 = ×1.58 on every ball and boarding action; corsair prizes become a primary income.
- **The Ghost Runner** — Rui Campos + Vasco Duarte: spot multiplier 0.68 − 0.28 = 0.40, clamped to the **0.45 floor** (~279 px detection) — the quietest hull the engine allows.
- **The Long Glass** — Diogo Mendes + Mateo Vale: lookout 1.25 + 0.22 = ×1.47; wonders chart at ~941 px and hint from ~8.5 kpx.
- **The Iron Constitution** — Dr. Brandt + any 1.0-stability captain: 1.0 + 0.3 = 1.3 ≥ 1.25, halving out-of-water crew loss (2 → 1/day) and nearly neutralizing wage grumbles.
- **The Counting House** — Nasser Haddad + Lorenzo Conti: sell multiplier 1.0 + 0.10 + 0.12 = ×1.22 before market spread.
- **The Monsoon Express** — Old Henry + Rui Campos + Diogo Mendes under Ernst Vermeer: +22% speed, +31% storm resist, lookout ×1.52, morale 1.35 — a survey ship that laughs at weather.

## Dossiers

- [Old Henry — Bosun & Sailmaster](comp_old_henry.md)
- [Nasser Haddad — Supercargo](comp_nasser.md)
- [Diogo Mendes — Chief Navigator](comp_diogo.md)
- [Tomasz Vane — Master Gunner](comp_tomasz.md)
- [Dr. Willem Brandt — Ship's Surgeon](comp_dr_brandt.md)
- [Rui Campos — Archipelago Pilot](comp_rui_campos.md)

Related canon: [playable captains](../captains/README.md) · [port NPC archetypes](../npcs/README.md) · [rival corsairs](../corsairs/README.md).

# Rival Corsairs — The Rogues' Gallery

Canon for the four named corsair captains of **Portlight Horizons** and the seven hunting vessels they command. Names and factions are ground truth from [../characters.md](../characters.md) §4; fleet composition, patrol lanes, and pursuit AI from `scripts/ai_fleet.gd` (fleet specs + `step_fleet()`); duel behaviour and prizes from `scripts/naval_duel.gd`. Regional geography per [../regions.md](../regions.md).

## The Four Captains (`scripts/ai_fleet.gd`, fleet specs)

| Captain | Faction | Sea | Flagship Hull | base_speed | power | Patrol Lane |
|---|---|---|---|---|---|---|
| [Scarlet Ana](pirate_scarlet_ana.md) | Crimson Tide | Mediterranean | Cutter (`ship_cutter`) | 104.0 | 2 | Corsair's Rest ↔ Al-Manar |
| [Sergeant Kruze](pirate_sergeant_kruze.md) | Iron Wolves | North Atlantic | Brigantine (`ship_brigantine`) | 96.0 | 2 | Stormwall ↔ Thornport |
| [Typhoon Mei](pirate_typhoon_mei.md) | Monsoon Syndicate | East Indies | Cutter (`ship_cutter`) | 106.0 | 3 | Spice Narrows ↔ Monsoon Reach |
| [Old Coral](pirate_old_coral.md) | Deep Reef | South Seas | Brigantine (`ship_brigantine`) | 100.0 | 3 | Ember Isle ↔ Coral Throne |

Each hunting vessel is bound to its captain via the spec's `portrait_id` column; flagships carry the captain's name as the vessel display name (e.g. "Scarlet Ana — Crimson Tide" is the label that chases you across the chart and heads the duel HUD).

## The Three Unnamed Consorts

| Vessel | Faction (portrait_id) | Hull | base_speed | power | Patrol Lane |
|---|---|---|---|---|---|
| Barbary Xebec | Crimson Tide (`pirate_scarlet_ana`) | Sloop (`ship_sloop`) | 108.0 | 1 | Corsair's Rest ↔ Silva Bay |
| Black Flag Brig | Iron Wolves (`pirate_sergeant_kruze`) | Brigantine (`ship_brigantine`) | 98.0 | 3 | Iron Point ↔ Crosswind Isle |
| Gold Coast Privateer | Deep Reef (`pirate_old_coral`) | Cutter (`ship_cutter`) | 105.0 | 2 | Sun Harbor ↔ Palm Cove |

The Black Flag Brig is the Iron Wolves' long-range southern raider (West Africa to the East Indies' free port); the Gold Coast Privateer is a Deep Reef crew poaching West African waters far from home. The world fleet also sails 12 friendly merchants on fixed trade lanes — corsairs and traders share the same wind-aware movement model. One further faction name exists only in contract flavor: "The Brotherhood" (fencing stolen cargo, `data/world_content.json` → `contracts[]`); whose colours it answers to is uncharted `[invented]` — port rumor claims it fences for all four crews and swears loyalty to none.

## Shared Pursuit AI (`scripts/ai_fleet.gd`, `step_fleet()`)

- **Spotting:** a corsair begins the chase when the player is within **620 px × pirate_spot_mult**, and only outside harbour sanctuary. It breaks off beyond **980 px**.
- **Chase performance:** chase speed = base_speed × **1.16**; turn rate **2.6 rad/s** chasing vs 2.0 patrolling.
- **Honest sailing:** all AI hulls obey wind alignment — speed multiplier clamped **0.52–1.22** by heading·wind — and ride ocean currents at **65%** strength. A weatherly player hull tacking upwind can genuinely out-sail a heavy pirate.
- **Interception:** a chasing corsair closing within **64 px** triggers the boarding encounter (`pirate_intercepted`). After any encounter the vessel takes a cooldown (`set_vessel_cooldown()`) before it can re-aggro.
- **Tells:** corsairs render with a crimson pennant and red hull tint at all times, plus a pulsing red ring and name label while chasing. Vessels are only visible on explored fog (explored > 0.38) or within 560 px.

## Duel Scaling by `power` P (`scripts/naval_duel.gd`)

From `start_duel()`, `_fire_enemy_broadside()`, `_attempt_boarding()`, `_finish_duel()`:

| power | Hull HP (65+35P) | Crew (12+7P) | Volley (clamp(1+P,2,4)) × dmg (5.5+2.2P) | Arena speed (84+10P) | Prize silver (110+65P) | Naval fame (24P) | Loot (2+P) |
|---|---|---|---|---|---|---|---|
| 1 | 100 | 19 | 2 × 7.7 | 94 px/s | 175 | 24 | 3 |
| 2 | 135 | 26 | 3 × 9.9 | 104 px/s | 240 | 48 | 4 |
| 3 | 170 | 33 | 4 × 12.1 | 114 px/s | 305 | 72 | 5 |

- Enemy reload **3.3 s** vs player **2.4 s**; the corsair sails straight at you until inside **240 px**, then orbits at a ~210 px broadside offset (+0.44π) and fires whenever within **390 px** with ≥ 0.62 perpendicular alignment. Arena speeds are wind-modified.
- **Boarding** (player must close within 145 yds): player strength = (crew × (0.55 + morale/200) + cannons × 0.9) × combat_mult vs enemy strength = enemy_crew × (0.45 + 0.55 × hull fraction) ± rand(−3, 4). A repelled boarding costs max(1, P) crew and 8 hull, but deals 18 hull to the corsair.
- **Prizes:** boarding capture adds **+40 silver** over the sink prize; loot draws 2+P units from rum / spice / silk / weapons / tea.
- **Mercies:** F/Esc breaks contact; player "defeat" forces hull to 5 and breaks away through the smoke — no permadeath. Player guns in the arena = effective cannons, floored at 2.

## Sanctuary & Stealth Counterplay

- **Harbour sanctuary:** corsairs cannot begin a chase while the player sits in a harbour's sanctuary (`step_fleet()` checks `player_in_sanctuary`) — the Harbour Master's breakwater is absolute.
- **Stealth captains:** `pirate_stealth` multiplies the 620 px spot radius (`economy_manager.get_pirate_spot_mult()`): Vasco Duarte 0.68 (~422 px), Tariq Al-Mansur 0.9 (~558 px).
- **Stealth officer:** Rui Campos' `stealth_bonus 0.28` subtracts further; the final multiplier clamps to **[0.45, 1.15]**, so Vasco + Rui ride the 0.45 floor (~279 px).
- **Out-sail them:** the AI's honest wind model is the universal escape hatch — drag a chase upwind (pirate speed sags toward the 0.52 clamp) or across a favourable current, and hold the gap past 980 px until she breaks off.

## Dossiers

- [Scarlet Ana — Crimson Tide](pirate_scarlet_ana.md)
- [Sergeant Kruze — Iron Wolves](pirate_sergeant_kruze.md)
- [Typhoon Mei — Monsoon Syndicate](pirate_typhoon_mei.md)
- [Old Coral — Deep Reef](pirate_old_coral.md)

Related canon: [playable captains](../captains/README.md) · [recruitable mates](../mates/README.md) · [port NPC archetypes](../npcs/README.md).

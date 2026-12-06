# Playable Captains — Roster Canon

Canonical dossiers for the six playable captains of **Portlight Horizons**. Every stat in this directory is ground truth from `data/world_content.json` → `captains[]`; selection-screen behaviour comes from `scripts/captain_select.gd`. The one-line canon lives in [../characters.md](../characters.md) §1 — these dossiers expand it and never contradict it. Visual rules inherit from [../BIBLE.md](../BIBLE.md); regional atmosphere from [../regions.md](../regions.md).

## Roster (`data/world_content.json` → `captains[]`)

| id | Name — Title | Home Port (Region) | Start Ship | Start Silver | Signature Modifiers |
|---|---|---|---|---|---|
| `lorenzo_merchant` | [Lorenzo Conti — The Guild Merchant](lorenzo_merchant.md) | Porto Novo (Mediterranean) | Trade Brigantine | 750 | Sell +10% · Buy −5% |
| `joao_navigator` | [Mateo Vale — The Chart Navigator](joao_navigator.md) | Silva Bay (Mediterranean) | Swift Cutter | 600 | Lookout ×1.25 · Discovery ×1.35 · Morale ×1.05 |
| `henrik_privateer` | [Henrik Lind — The Northern Privateer](henrik_privateer.md) | Stormwall (North Atlantic) | Trade Brigantine | 650 | Combat ×1.30 · Morale ×1.10 · Lookout ×1.05 |
| `tariq_prince` | [Tariq Al-Mansur — The Spice Factor](tariq_prince.md) | Al-Manar (Mediterranean) | Merchant Galleon | 900 | Sell +8% · Buy −4% · Combat ×1.05 · Stealth 0.90 |
| `vasco_smuggler` | [Vasco Duarte — The Coast Runner](vasco_smuggler.md) | Palm Cove (West Africa) | Coastal Sloop | 700 | Sell +6% · Buy −6% · Stealth 0.68 · Lookout/Discovery ×1.10 |
| `ernst_scholar` | [Ernst Vermeer — The Royal Cartographer](ernst_scholar.md) | Jade Port (East Indies) | Swift Cutter | 700 | Morale ×1.35 · Lookout ×1.18 · Discovery ×1.20 · Sell +5% |

Canon quirk (keep as-is): the roster id `joao_navigator` carries the display name **Mateo Vale** in both `data/world_content.json` and [../characters.md](../characters.md). The art brief ids also differ in prefix from the game portrait ids: briefs use `cap_*` (`docs/canon/art_briefs.jsonl`) while game data uses `char_*` portrait ids.

Tavern talk calls the six "the harbour lanterns" `[invented]` — one lit in each kind of weather: Conti for fair trade winds, Vale for fog, Lind for war, Al-Mansur for plenty, Duarte for moonless nights, and Vermeer for the monsoon. Every quay on the Salt Road argues over which burns brightest.

## How Captain Selection Works (`scripts/captain_select.gd`)

- The title screen lays the six captains out as a **3×2 card grid** (`GridContainer`, `columns = 3`), each card showing a gold-framed portrait loaded from `res://assets/art/portraits/<portrait_id>.png`, name, title, home port with region, starting vessel, and starting silver, plus the exact JSON `bio` string.
- Selecting a card swaps the full-bleed painted backdrop to that captain's **home-port painting** (`res://assets/art/ports/port_<home_port>.png`), so Henrik auditions against Stormwall's fortress quay while Tariq stands before Al-Manar's domes.
- The charter footer renders the modifiers line in this exact format: `Modifiers:  Sell +X% · Lookout X% · Discovery X% · Combat X%`.
- A **Continue Voyage** button surfaces the freshest of the four save slots (`autosave`, `slot_1`, `slot_2`, `slot_3`) with captain name, day, silver, and location.
- The launch button reads **"Hoist Sails — Begin Voyage"** and emits the chosen captain id into the new voyage.

## How Modifiers Plug Into Live Systems

All aggregation happens in `scripts/economy_manager.gd`; mates stack additively on top of the captain (see [../mates/README.md](../mates/README.md)).

| Stat | Function | Effect |
|---|---|---|
| `sell_bonus` | `get_sell_price_mult()` | Sell price multiplier = 1 + captain bonus + mate bonuses, applied per unit sold. |
| `buy_discount` | `get_buy_price_mult()` | Buy multiplier = max(0.75, 1 − discount) — a hard floor at 25% off. |
| `lookout_mult` | `get_lookout_mult()` | Scales fog-of-war lookout, the spyglass charting radius (640 px × mult) and the wonder hint range (5800 px × mult) in `spyglass_scan()`. |
| `discovery_mult` | `get_discovery_reward_mult()` | Multiplies each wonder's `reward_silver` when reported at the Guild (`report_all_discoveries()`). |
| `combat_mult` | `get_combat_mult()` | Multiplies per-ball broadside damage and boarding strength in `scripts/naval_duel.gd`. |
| `morale_stability` | `get_morale_stability()` | Divides morale losses and scales daily regen in `ship_controller.consume_day_resources()`; at ≥ 1.25 the out-of-water crew loss halves from 2 to 1 per day. |
| `pirate_stealth` | `get_pirate_spot_mult()` | Multiplies the corsair 620 px spot radius in `ai_fleet.step_fleet()`; final value clamped to [0.45, 1.15]. |

## Difficulty & Playstyle Read `[proposal]`

- **Lorenzo Conti** — the tutorial-friendly all-rounder: fat margins on every trade, a balanced Trade Brigantine, no weaknesses. Recommended first voyage.
- **Tariq Al-Mansur** — the heavyweight opening: most silver and the biggest hold in the game, but the Merchant Galleon's slow hull punishes upwind lanes and lazy escape plans.
- **Mateo Vale** — the explorer's pick: wonders light up at extreme range and pay 35% more, but 600 silver is the thinnest purse on the roster.
- **Henrik Lind** — the fighting start: corsair duels become profit instead of peril; trade margins are strictly vanilla.
- **Vasco Duarte** — the expert's knife: tiny sloop, grey-market margins both ways, and a 0.68 spot radius that lets him ghost past patrol lanes other captains must fight through.
- **Ernst Vermeer** — the endurance voyager: morale 1.35 already clears the 1.25 attrition threshold solo, making long monsoon crossings far more forgiving.

## Dossiers

- [Lorenzo Conti — The Guild Merchant](lorenzo_merchant.md)
- [Mateo Vale — The Chart Navigator](joao_navigator.md)
- [Henrik Lind — The Northern Privateer](henrik_privateer.md)
- [Tariq Al-Mansur — The Spice Factor](tariq_prince.md)
- [Vasco Duarte — The Coast Runner](vasco_smuggler.md)
- [Ernst Vermeer — The Royal Cartographer](ernst_scholar.md)

Related canon: [recruitable mates](../mates/README.md) · [port NPC archetypes](../npcs/README.md) · [rival corsairs](../corsairs/README.md).

# Mateo Vale — The Chart Navigator

> "The sea is already drawn. Our work is only to copy it down without lying." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `joao_navigator`. **Canon quirk (keep as-is):** the roster id is `joao_navigator` but the display name is **Mateo Vale** — consistent across the JSON, [../characters.md](../characters.md) §1, and the art brief.

| Field | Value |
|---|---|
| id | `joao_navigator` |
| Name — Title | Mateo Vale — The Chart Navigator |
| Home port | `silva_bay` — Silva Bay (Mediterranean) |
| Starting vessel | `swift_cutter` — Swift Cutter |
| Starting treasury | 600 silver |
| sell_bonus | 0.0 |
| buy_discount | 0.0 |
| lookout_mult | 1.25 |
| discovery_mult | 1.35 |
| combat_mult | 1.0 |
| morale_stability | 1.05 |
| pirate_stealth | 1.0 |
| portrait_id | `char_joao_navigator` |

Exact JSON bio: *"Sun-bronzed Iberian cartographer sailing from Silva Bay. +25% fog lookout range and +35% discovery patronage."*

**Mechanical translation of non-neutral stats:**

- `lookout_mult 1.25` → `get_lookout_mult()` (`scripts/economy_manager.gd`) scales the fog-of-war lookout, stretches the spyglass charting radius to 640 px × 1.25 = **800 px**, and the wonder hint range to 5800 px × 1.25 = **7250 px** (`spyglass_scan()`).
  Wonders reveal themselves to Vale a full cable earlier than to anyone else.
- `discovery_mult 1.35` → `get_discovery_reward_mult()`; every wonder reported at the Guild pays `reward_silver` × **1.35** (`report_all_discoveries()`).
- `morale_stability 1.05` → `get_morale_stability()`; morale losses in `ship_controller.consume_day_resources()` are divided by 1.05 and daily regen is scaled up by it — a modest steadying hand.
- Selection card reads `Modifiers:  Sell +0% · Lookout 125% · Discovery 135% · Combat 100%`.

**Starting command** (`data/world_content.json` → `ships[]`, `swift_cutter`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 9 | 50 t | 70 | 16 | 2 | 1 silver | `ship_cutter` | 450 silver |

Day-one wage bill at full crew: ceil(16 × 0.25) + 1 = **5 silver/day** (`economy_manager.get_total_daily_wages()`) — a survey ship runs cheap, which is fortunate on the roster's thinnest purse.

## 2. Biography `[invented]`

Mateo Vale grew up where ships are born: Silva Bay, the forested shipwright bay of the Mediterranean, where dense timberland crowds down to the water and — as the port registry notes — the shipwrights are the best in the region.
His family cut compass timber for the yards; Mateo was the boy sent up the ridge to sight which oaks had grown the right curve.
He learned early that seeing accurately is a trade in itself.

A retired naval sailing-master who lodged above the family's saw-pit taught him the real alphabet: cross-staff and backstaff, dead reckoning, the discipline of the traverse board.
When a Guild survey brig put into Silva Bay short one chart-boy, Mateo talked his way aboard with a self-drawn chart of the bay's own anchorage — wrong in two soundings, honest in all the rest.
The master kept the chart and the boy.

Ten years of survey legs bronzed him and salted his eyes.
He has run the limestone coasts from Porto Novo to Al-Manar with a pencil behind his ear, and he keeps a private habit that has become superstition among his crews: every error he has ever made in a chart is copied into a little black book he calls the *Liar's Log*, so that no lie of his outlives him.
His Swift Cutter is rigged for sight, not freight — the lightest purse on the roster (600 silver) buys the clearest horizon.

What drives him is the blank.
Fifteen uncharted wonders sleep in the world's fog, and the Guild pays patronage for every one brought back as a verified bearing.
Vale wants them all — not for the silver, he says, though he takes the silver; for the unbearable itch of a map with white on it.

## 3. Three-Act Narrative Arc

Fame thresholds per `economy_manager.get_rank_title()`: Apprentice Captain < 120 → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — The Liar's Log (Apprentice → Seasoned Skipper).** `[invented]` Short survey hops out of Silva Bay, funding spyglass time with small cargo runs.
  The Barbary Xebec — the Crimson Tide's power-1 consort — patrols Corsair's Rest ↔ Silva Bay (`scripts/ai_fleet.gd`), so Vale's first lessons are in reading a chase before it starts and trusting his 800 px glass over his two cannons.
- **Act II — The Patronage Years (Chartered Factor).** `[invented]` Discovery Fame compounds: each charted wonder pays half its fame at the moment of charting (`spyglass_scan()`) and the rest with silver × 1.35 at the Guild desk.
  Vale pushes beyond the Mediterranean, selling corrected rutters to captains like Lorenzo Conti. `[proposal]` A chart-trading system — selling explored fog regions to NPC captains for silver — would make his middle game sing.
- **Act III — Master Navigator in fact (700+ → 1200+).** `[invented]` The last wonders lie in corsair water: the Monsoon Syndicate's narrows, the Deep Reef's typhoon belt.
  Vale must either befriend the pilots who know those seas (Rui Campos foremost) or chart straits while being hunted through them.
  The arc closes when the *Liar's Log* is finally empty — every error struck through, every white space inked — and the rank the Guild grants him is, word for word, the one the game tracks: Master Navigator.

## 4. Rivalries & Ties

- **Barbary Xebec / Crimson Tide** ([../corsairs/pirate_scarlet_ana.md](../corsairs/pirate_scarlet_ana.md)): the sloop-hulled consort (base_speed 108, power 1) works Corsair's Rest ↔ Silva Bay — Vale's front door. `[invented]` He has outrun her four times and charted her favourite ambush cove out of spite; Scarlet Ana reportedly keeps one of his stolen charts nailed to her cabin beam.
- **Ernst Vermeer** ([ernst_scholar.md](ernst_scholar.md)): the only colleague who checks Vale's sums. `[invented]` They exchange corrected soundings by Guild post and disagree, politely and permanently, on whether a chart is literature or instrument.
- **Diogo Mendes** ([../mates/comp_diogo.md](../mates/comp_diogo.md)): Chief Navigator, recruitable in Mediterranean and West African taverns; his `lookout_bonus 0.22` stacks Vale's glass to 1.47× (`get_lookout_mult()` adds mate bonuses). `[invented]` Mendes was once Vale's watch-partner on the survey brig; they still argue over who misread the star that put them on a sandbar off Pearl Shallows.
- **Lorenzo Conti** ([lorenzo_merchant.md](lorenzo_merchant.md)): `[invented]` patron and customer — Conti pays for first copies of every corrected chart, and Vale banks the retainer without ever quite admitting he needs it.

### Recommended Officer Pairings `[proposal]`

- **Diogo Mendes** — lookout 1.25 + 0.22 = **×1.47**: wonders chart at ~941 px and hint from ~8.5 kpx; the definitive survey pairing.
- **Dr. Willem Brandt** — morale stability 1.05 + 0.3 = 1.35, clearing the 1.25 attrition threshold for long legs between water stops.
- **Old Henry** — +12% speed stretches every day of supplies into more surveyed sea.
- All three recruit in Mediterranean taverns — though on 600 starting silver, Vale signs them one wonder at a time.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor:** "Anchor's aweigh. Course north-by-east, and if the chart disagrees with the coast, we believe the coast and correct the chart."
2. **Storm at sea:** "Strike the topsail and hold this bearing — a storm moves, a reef does not. I know where the reef is. Steady."
3. **Charting a discovery:** "There — hold the glass... mark it! Bearing logged, three cross-sights taken. Gentlemen, the world just got one lie smaller."
4. **Market bargain:** "I'm no haggler, so I'll trade you truth instead: fair price on these stores, and you get first look at my corrected approach to your own harbour."
5. **Corsair parley:** "You can have the cargo — it's ballast and biscuit. The charts go over the side before you board, and we both know which was worth more."
6. **Victory in a duel:** "Strike and stand off. Patch your hull at Corsair's Rest — south-southwest, nine leagues. Yes, I even chart the way home for thieves."
7. **After a loss:** "Into the Liar's Log it goes: I trusted speed over soundings. Never again in these waters."
8. **Low morale:** "I know the biscuit's bad. Look there instead — no crew alive has seen that coastline before tonight. You'll tell this watch to your grandchildren."
9. **In the tavern:** "Keep the rum, bring me the oldest sailor in the room. I buy memories by the bearing."
10. **Sighting a sail in fog:** "Masthead! Give me her rig and her angle before she has ours — the glass earns its keep tonight."
11. **Guild desk, reporting wonders:** "Patronage at one-and-a-third, as chartered. Count it twice, registrar — I measure everything."

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_joao_navigator`, loaded from `res://assets/art/portraits/char_joao_navigator.png` (`scripts/captain_select.gd`).
- **Approved art brief:** id `cap_joao_navigator` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768) — note the `cap_` vs `char_` prefix difference, and that the brief's prompt already names **Mateo Vale**, matching the id/name quirk.
- **Brief descriptors (approved):** sun-bronzed Iberian maritime navigator in his early thirties at chest height; weathered dark oiled storm coat and wide sea hat; holding a brass spyglass; steady far-seeing eyes; plain warm grey studio ground; natural coastal daylight.
- **characters.md visual identity:** weathered dark oiled storm-coat, wide sea hat, brass spyglass in hand, far-seeing eyes ([../characters.md](../characters.md) §1).
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; never pass canon IDs, game stats, or markdown into prompts; hard bans on anime, glossy 3D renders, and cartoon-pirate clichés; chest/half portraits in weathered early-modern maritime attire.

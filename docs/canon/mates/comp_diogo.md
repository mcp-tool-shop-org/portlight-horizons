# Diogo Mendes — Chief Navigator

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_diogo` |
| Name | Diogo Mendes |
| Role | Chief Navigator |
| Regions (tavern appearance) | Mediterranean, West Africa |
| Hire cost (one-time signing bonus) | 210 silver |
| Daily wage | 5 silver |
| speed_bonus | 0.04 |
| sell_bonus | 0.0 |
| lookout_bonus | 0.22 |
| storm_resist | 0.18 |
| combat_bonus | 0.0 |
| morale_bonus | 0.0 |
| stealth_bonus | 0.0 |
| portrait_id | `comp_diogo` |

Exact JSON bio: *"Astronomer-navigator reading starlight and barometer pressure. +22% lookout radius and -18% storm hull wear."*

**Mechanical translation:** `lookout_bonus 0.22` adds onto the captain's multiplier in `get_lookout_mult()` (`scripts/economy_manager.gd`) — a neutral captain reaches ×1.22 (spyglass charting ~781 px, hints ~7076 px via `spyglass_scan()`); under Mateo Vale it stacks to ×1.47. `storm_resist 0.18` is the roster's biggest single storm bonus via `get_storm_resist_bonus()`; `speed_bonus 0.04` adds a quiet 4% through `get_speed_bonus()`. Mediterranean and West Africa taverns only; 210 silver to sign, 5 silver/day.

## Tavern Recruitment Vignette `[invented]`

Sun Harbor's waterfront drinks under canvas: shade awnings stretched between whitewashed trade-factors' houses, high equatorial sun cutting hard shadows, cotton bales stacked to the eaves beyond ([../regions.md](../regions.md), West African Coast).
At the awning's edge, where the shade gives way to glare, a hooded wool weather cloak lies folded on a bench — far too heavy for this latitude — and its owner sits beside it with a battered brass spyglass and a glass of water he has not touched.

"The cloak confuses people," Diogo Mendes says, not looking up from the horizon.
"I keep it because I remember what the weather is, even when the weather forgets.
Especially then."

He is Portuguese, keen-eyed, thirty-something going on timeless; he talks the way a log reads — position, conditions, remarks.
He'll tell you he has crossed from Silva Bay to Pearl Shallows eleven times and lost a spar only once, and that the once was the making of him: dismasted in a white squall no cloud had announced, he spent the drift home building the barometer habit that borders, now, on liturgy.
Pressure at every bell.
Stars whenever the sky will give them.
"The sea posts her letters early, captain.
Most men just won't pay the postage."

The terms are stated like a fix: two hundred ten to sign, five a day.
"For that you get my eyes at the masthead and my glass on the sky.
I will show you coasts before the lookout calls them, and I will have your canvas short before the squall knows its own name.
Ask in this harbour who Mendes is.
Then ask what the storms here do to captains who sail without one."

## Shipboard Banter `[invented]`

1. (Stars) "Polar height says we're a half-degree north of the reckoning. Small lie, easily forgiven — but I forgive nothing in a logbook."
2. (Barometer) "Glass has dropped twice since noon, captain. The sky is still smiling. The sky is lying. Shorten sail by the first watch."
3. (Lookout) "Land! Fine on the port bow — you'll see it in a quarter-hour, the rest of them in a half. That interval, captain, is my wage."
4. (Storm aftermath) "Hull's groaning but whole — we took the sea on the quarter as I asked. Eighteen parts in a hundred, saved by turning the cheek."
5. (To Dr. Brandt) "Doctor, you keep the crew breathing, I keep the hull around the crew. Between us the captain need only steer — try not to tell him how easy we make it."
6. (Night watch) "No moon, high haze, swell from the west. A smuggler's sky. Somewhere out there a man in a sloop is thanking it."
7. (On wonders) "Uncharted means unwritten, nothing more. The reef has always known where it is. We're just late to the introduction."
8. (To the captain) "I can give you four parts more speed by sailing the pressure line instead of the pencil line. The chart will sulk. Charts always do."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_diogo` matches the approved brief id `comp_diogo` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`).
- **Brief descriptors (approved):** keen-eyed Portuguese male chief navigator in his thirties at chest height; dark weathered oiled coat and wide-brimmed rain hat; holding a brass spyglass; calm focused gaze; plain cool muted grey ground; soft coastal light.
- **characters.md visual identity:** keen-eyed Portuguese astronomer-navigator in hooded wool weather cloak ([../characters.md](../characters.md) §3). Note the brief dresses him in oiled coat and rain hat rather than the hooded cloak — the cloak remains his described kit in characters.md; the approved portrait shows the rain-hat rig.
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): `saltroad style, <visual prose>, visible brushstrokes, painterly worked surface`; prompts carry no IDs/stats/markdown; weathered early-modern maritime attire only.

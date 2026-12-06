# Vasco Duarte — The Coast Runner

> "Loud men own the day. The night belongs to whoever doesn't need to be seen." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `vasco_smuggler`.

| Field | Value |
|---|---|
| id | `vasco_smuggler` |
| Name — Title | Vasco Duarte — The Coast Runner |
| Home port | `palm_cove` — Palm Cove (West Africa) |
| Starting vessel | `coastal_sloop` — Coastal Sloop |
| Starting treasury | 700 silver |
| sell_bonus | 0.06 |
| buy_discount | 0.06 |
| lookout_mult | 1.1 |
| discovery_mult | 1.1 |
| combat_mult | 1.0 |
| morale_stability | 1.0 |
| pirate_stealth | 0.68 |
| portrait_id | `char_vasco_smuggler` |

Exact JSON bio: *"Nocturnal Atlantic contraband runner out of Palm Cove. Nimble upwind tacker with -32% corsair spot radius."*

**Mechanical translation of non-neutral stats:**

- `pirate_stealth 0.68` → `get_pirate_spot_mult()` (`scripts/economy_manager.gd`); hunting corsairs in `ai_fleet.step_fleet()` spot the player within 620 px × mult, so Vasco is seen at **~422 px** instead of 620 — the −32% of his bio.
  With Rui Campos aboard (`stealth_bonus 0.28`) the raw value 0.40 hits the clamp floor of **0.45**, the smallest spot radius the game allows (~279 px).
- `sell_bonus 0.06` and `buy_discount 0.06` → `get_sell_price_mult()` 1.06 / `get_buy_price_mult()` 0.94: grey-market margins on both ends of every run.
- `lookout_mult 1.1` → spyglass charting radius 704 px, hint range 6380 px (`spyglass_scan()`); `discovery_mult 1.1` → wonders report at 110% silver.
  A man who hunts quiet coves finds other things hidden in them.
- Starting hull is the Coastal Sloop — the smallest, cheapest, most weatherly starter; the JSON bio's "nimble upwind tacker" is the sloop's character, and the sailing model rewards it: AI pursuit hulls obey wind alignment (speed multiplier clamped 0.52–1.22 by heading·wind in `ai_fleet.step_fleet()`), so a clean upwind tack genuinely out-sails heavier pirates.
- Selection card reads `Modifiers:  Sell +6% · Lookout 110% · Discovery 110% · Combat 100%`.

**Starting command** (`data/world_content.json` → `ships[]`, `coastal_sloop`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 8 | 30 t | 60 | 12 | 2 | 1 silver | `ship_sloop` | 280 silver |

Day-one wage bill at full crew: ceil(12 × 0.25) + 1 = **4 silver/day** (`economy_manager.get_total_daily_wages()`) — the leanest payroll in the game. Thirty tons is a smuggler's hold: small cargoes, fast turnarounds, no fat targets.

## 2. Biography `[invented]`

Palm Cove is a sheltered West African bay where — the port registry says it plainly — rum barrels outnumber the inhabitants, and provisions are the cheapest on the coast.
It is the kind of harbour that exists because other harbours have rules.
Vasco Duarte was not born there; nobody important is born in Palm Cove.
He arrived at eight, ship's boy on an Atlantic trader that lost its licence mid-voyage and simply kept sailing, and the cove raised him the way it raises everyone: on tide tables, lantern codes, and the firm local principle that a manifest is a form of fiction.

He learned the water first — every bar, swash channel and false beacon from Sun Harbor to Pearl Shallows — and the dark second.
Running rum past the excise cutters taught him that speed is good but *silence is better*: a sloop with tarred spars and a hooded stern lantern, timed to the moonset, beats any press of canvas.
His signature iron signal-lamp has three shutters; the cove's fishermen know all three signs, the excise men know none.

Duarte's reputation rests on a single famous season.
When a blockade closed Sun Harbor's roadstead, the cotton factors watched their warehouses rot — until a sloop began threading the inshore passage at night, two days in three, moving bales out and medicines in.
He never once names that season except to say the price was fair.
Sun Harbor's factors still pay his landing fees without counting.

He is not, he insists, a pirate; he has never taken a ship, only taxes' pride.
The distinction matters to him with surprising heat.
The Brotherhood's fences know his sail and leave it be — moving what others "liberate" is work he weighs case by case, and lately the cases trouble him.
Somewhere between the third rum run and the thirtieth, the Coast Runner started wanting his name said in daylight.

## 3. Three-Act Narrative Arc

Fame thresholds per `economy_manager.get_rank_title()`: Apprentice Captain < 120 → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — The Inshore Trade (Apprentice → Seasoned Skipper).** `[invented]` Rum out of Palm Cove, pearls from Pearl Shallows, quiet margins both ways on his 6%/6% spread.
  The Gold Coast Privateer — a Deep Reef cutter, power 2 — hunts his home lane Sun Harbor ↔ Palm Cove (`scripts/ai_fleet.gd`), and Vasco's whole early game is the duel-that-never-happens: 422 px detection, night legs, upwind tacks a brigantine cannot follow.
- **Act II — The Fence's Dilemma (Chartered Factor).** `[invented]` Smuggling-family contracts (the Guild board carries them: powder runs, fenced cargo for "The Brotherhood", Syndicate opium moving west from Spice Narrows) pay fortunes and cost sleep.
  Vasco starts choosing: powder for a garrison, yes; opium, once, and never again. `[proposal]` A heat/suspicion meter per port — rising with contraband deliveries, cooling with legitimate trade — would make his double life a real dial.
- **Act III — Daylight (Master Navigator → Grand Admiral).** `[invented]` The runner who knows every black channel becomes the one man who can chart them for the Guild — amnesty in exchange for the inshore pilot-book of three coasts.
  The Deep Reef brands him a traitor; the excise service never quite stops watching him; and Vasco Duarte finally sails into Sun Harbor at noon, flags up, under his own name.
  He finds he has missed the dark only a little.

## 4. Rivalries & Ties

- **Gold Coast Privateer — Deep Reef** ([../corsairs/pirate_old_coral.md](../corsairs/pirate_old_coral.md)): the cutter (base_speed 105, power 2) poaching West African waters on the Sun Harbor ↔ Palm Cove beat is the shadow over his home cove. `[invented]` Old Coral considers Palm Cove's trade his by right of salt seniority; Vasco considers Old Coral loud.
- **Scarlet Ana — Crimson Tide** ([../corsairs/pirate_scarlet_ana.md](../corsairs/pirate_scarlet_ana.md)): `[invented]` professional acquaintances from Corsair's Rest, the Mediterranean's lawless cliff-harbour; she once offered him a consort's berth and he declined so politely she lets his sloop pass unexamined — usually.
- **Rui Campos** ([../mates/comp_rui_campos.md](../mates/comp_rui_campos.md)): the Archipelago Pilot's `stealth_bonus 0.28` drives Vasco to the game's stealth floor (spot mult clamped at 0.45). `[invented]` They have never needed a chart in the same room: Rui draws the strait, Vasco draws the hour.
- **Henrik Lind** ([henrik_privateer.md](henrik_privateer.md)): `[invented]` the privateer's commission covers corsairs, not smugglers — a legal nicety Vasco repeats to himself whenever Stormwall's silhouette crosses the horizon.
  He does not test it.
- **Lorenzo Conti** ([lorenzo_merchant.md](lorenzo_merchant.md)): `[invented]` buys Vasco's harbour gossip, refuses his cargo space, and tips him off exactly once a year, on no fixed date, for reasons neither explains.

### Recommended Officer Pairings `[proposal]`

- **Rui Campos** — stealth 0.68 − 0.28 = 0.40, clamped to the **0.45 floor** (~279 px spot radius): the quietest ship the engine permits. The catch: Rui drinks only in East Indies and South Seas taverns, so the ghost-runner build requires an eastern voyage first.
- **Diogo Mendes** — lookout ×1.32 plus +18% storm resist: see the hunter before the hunter sees you, and survive the weather you hide in.
- **Dr. Willem Brandt** — morale 1.3 for the long, nervous night legs; recruits on Vasco's own West African coast.
- A 30-ton sloop earns slowly — at 4 silver/day base wages, every officer signed is a real bet on future runs.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor (night departure):** "Lamps hooded, voices down. We slip on the ebb — if the cove hears us leave, we've already failed."
2. **Storm at sea:** "Good. Excise men hate weather. Ease her two points, keep the land-smell to starboard, and let the storm do the hiding for free."
3. **Charting a discovery:** "Well now. Not on any chart I've stolen. Log it quiet, boys — the Guild pays for wonders, and they don't ask how you were in those waters."
4. **Market bargain:** "Board price is for people who arrive by daylight. I loaded before your competitors woke — six parts off, and I'm gone before the ink dries."
5. **Corsair parley:** "You've caught a sloop full of ballast and bad luck. But catch me *listening*: I know which convoy sails heavy on Thursday. Trade you the when for the way out."
6. **Victory in a duel:** "Didn't want this. Take your boats and row for the cove — and tell the Reef the inshore passage is *mine* after dark."
7. **After a loss:** "Cargo's gone. Cargo was insured the moment I memorized who took it. Set a course for Palm Cove — I need to speak to some fishermen."
8. **Low morale:** "I know, lads — no flag, no glory, half our runs we can't even brag about. So: double rum tonight, and the bragging we do to each other."
9. **In the tavern:** "I'll stand the round if the house forgets my sail was ever in. To absent friends and blind harbourmasters."
10. **Evading a chase (upwind tack):** "She's heavy and the wind's our side of the compass. Hard on the bowline, close as she'll point — watch the big hull wallow. Beautiful."
11. **On the Brotherhood's cargo:** "I move goods, not grief. If it's got blood on the bill of lading, find another sloop."

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_vasco_smuggler`, loaded from `res://assets/art/portraits/char_vasco_smuggler.png` (`scripts/captain_select.gd`).
- **Approved art brief:** id `cap_vasco_smuggler` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768) — `cap_` brief prefix vs `char_` game prefix, recorded continuity fact. His brief's negative prompt uniquely adds `floating object, lantern near face` — the iron signal lantern is canon kit but must not hover in the portrait.
- **Brief descriptors (approved):** nocturnal Atlantic coast-running male smuggler captain in his thirties at chest height; weathered bearded jaw; dark hooded oiled sea cloak; warm golden rim lighting across one side of his weathered face; sharp watchful eyes; plain dark evening harbour slate ground; dusk light.
- **characters.md visual identity:** dark hooded oiled sea-cloak, iron signal lantern, sharp watchful gaze ([../characters.md](../characters.md) §1).
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; prompts carry no canon IDs, stats, or markdown; bans on anime, glossy 3D, fantasy glow, cartoon-pirate clichés; chest/half portraits in weathered early-modern maritime attire.

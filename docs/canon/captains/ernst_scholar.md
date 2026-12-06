# Ernst Vermeer — The Royal Cartographer

> "Panic is merely data arriving faster than discipline. We will slow it down and file it." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `ernst_scholar`.

| Field | Value |
|---|---|
| id | `ernst_scholar` |
| Name — Title | Ernst Vermeer — The Royal Cartographer |
| Home port | `jade_port` — Jade Port (East Indies) |
| Starting vessel | `swift_cutter` — Swift Cutter |
| Starting treasury | 700 silver |
| sell_bonus | 0.05 |
| buy_discount | 0.0 |
| lookout_mult | 1.18 |
| discovery_mult | 1.2 |
| combat_mult | 1.0 |
| morale_stability | 1.35 |
| pirate_stealth | 1.0 |
| portrait_id | `char_ernst_scholar` |

Exact JSON bio: *"Sharp-eyed Dutch hydrographer stationed at Jade Port. Unshakable crew morale and monsoon navigation mastery."*

**Mechanical translation of non-neutral stats:**

- `morale_stability 1.35` → `get_morale_stability()` (`scripts/economy_manager.gd`) is the roster's best.
  In `ship_controller.consume_day_resources()` every morale loss divides by 1.35 (unpaid wages −4.5 → −3.3; dry water casks −18 → −13.3; empty food hold −12 → −8.9), daily morale regen scales up ×1.35, and because 1.35 ≥ the 1.25 threshold, running out of water costs **1 crewman per day instead of 2** — before hiring a single mate.
- `lookout_mult 1.18` → spyglass charting radius 640 px × 1.18 ≈ **755 px**, wonder hint range ≈ 6844 px (`spyglass_scan()`).
- `discovery_mult 1.2` → wonders report at the Guild for `reward_silver` × **1.2** (`report_all_discoveries()`).
- `sell_bonus 0.05` → `get_sell_price_mult()` 1.05 — a royal survey stipend's worth of commercial sense.
- Selection card reads `Modifiers:  Sell +5% · Lookout 118% · Discovery 120% · Combat 100%`.

**Starting command** (`data/world_content.json` → `ships[]`, `swift_cutter`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 9 | 50 t | 70 | 16 | 2 | 1 silver | `ship_cutter` | 450 silver |

Day-one wage bill at full crew: ceil(16 × 0.25) + 1 = **5 silver/day** (`economy_manager.get_total_daily_wages()`) — and with morale 1.35 steadying the books, even an unpaid week barely dents the crew's temper.

## 2. Biography `[invented]`

Jade Port's waterfront is a line of porcelain kilns under curved dark-ceramic eaves, lantern light doubling itself on jade-green water ([../regions.md](../regions.md)).
At the trade factory's upper window, behind brass-rimmed spectacles, sits the East Indies station's most unlikely fixture: Ernst Vermeer, royal cartographer, a Dutch hydrographer who arrived nine years ago for a two-season posting and simply never sailed home.

He was trained in the low-country school of water: polder surveys, tide tables, the patient arithmetic of a nation that argues with the sea for its own ground.
The crown sent him east to correct the factory's approach charts after two Indiamen grounded in a season.
Vermeer corrected the charts, then the sailing calendar, then — to the lasting profit of everyone who paid attention — the entire understanding of the monsoon: his wind-tables, compiled from nine years of kiln-smoke observations and masters' logs, turn the seasonal gales from a wall into a door.
"Monsoon navigation mastery" is the bio's phrase; his own is drier: *the wind keeps appointments; most captains simply fail to read the diary.*

At sea he is a quiet revolution.
He does not shout; he schedules.
Water is rationed before it is short, watches rotated before men are tired, grievances heard at a fixed bell with a fixed pot of tea.
Crews that have sailed with Vermeer speak of hard passages with a strange calm — that unshakable morale is not charisma but *method*, the knowledge that someone aboard has already thought three days ahead.
Sailors who would jump ship from a shouting captain will cross the South Seas for a punctual one.

His one extravagance is the goose quill he is never without, and his one secret is the manuscript it serves: a general hydrography of all five seas, from Stormwall's fog-banks to the coral trenches of the Coral Throne.
The fifteen uncharted wonders are its missing plates.
The crown believes he is finishing a survey.
Vermeer is finishing a *book* — and a book, unlike a survey, cannot be finished from a window.

## 3. Three-Act Narrative Arc

Fame thresholds per `economy_manager.get_rank_title()`: Apprentice Captain < 120 → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — The Factory's Clerk-Errant (Apprentice → Seasoned Skipper).** `[invented]` Short survey-and-trade legs out of Jade Port — porcelain and tea against iron and grain, which the port registry prices at a desperate premium — funding instrument time.
  Typhoon Mei's flagship hunts the Spice Narrows ↔ Monsoon Reach lane (`scripts/ai_fleet.gd`), and the Syndicate's tolls sit squarely across his survey grounds; Vermeer's answer is the monsoon table, sailing legs timed to winds the heavier corsair cannot profitably chase.
- **Act II — The Wind Diary (Chartered Factor).** `[invented]` Discovery work in earnest: lookout 1.18 and reward 1.2 turn each wonder into both a plate for the manuscript and a season's funding.
  With Rui Campos piloting, the Narrows themselves open. `[proposal]` A seasonal wind-shift system the player can predict (and corsairs cannot) would mechanize his mastery honestly.
- **Act III — The General Hydrography (Master Navigator → Grand Admiral).** `[invented]` The last plates lie in the South Seas typhoon belt — Old Coral's water.
  Vermeer must take his method where method frays: towering cumulus, neon shoals, a buccaneer who has survived everything the sky ever did.
  The book is finished in Jade Port under lantern light; the crown offers him passage home to present it, and the Royal Cartographer, for the first time in his orderly life, declines an appointment.
  He is stationed at Jade Port.
  It says so in his book.

## 4. Rivalries & Ties

- **Typhoon Mei — Monsoon Syndicate** ([../corsairs/pirate_typhoon_mei.md](../corsairs/pirate_typhoon_mei.md)): her power-3 cutter patrols Spice Narrows ↔ Monsoon Reach, athwart every eastern survey leg; the Syndicate's opium writ runs east of Crosswind Isle (contract flavor, `data/world_content.json`). `[invented]` Mei has twice returned his captured instruments untouched, with corrections.
  Both find this unbearable and continue.
- **Mateo Vale** ([joao_navigator.md](joao_navigator.md)): `[invented]` his western mirror — they trade corrected soundings by Guild post and keep a running wager (settled in ink, never silver) over whose coastlines need fewer revisions.
- **Rui Campos** ([../mates/comp_rui_campos.md](../mates/comp_rui_campos.md)): the Archipelago Pilot recruits in East Indies and South Seas taverns; his lookout and storm bonuses stack onto Vermeer's method, and his channel-lore is the one manuscript source Vermeer cannot verify — only trust. `[invented]`
- **Dr. Willem Brandt** ([../mates/comp_dr_brandt.md](../mates/comp_dr_brandt.md)): `[invented]` countryman and correspondent; Brandt's `morale_bonus 0.3` would push stability to a serene 1.65, but Brandt recruits only in West African and Mediterranean taverns — so their joint voyages must begin half a world from home.
- **Tariq Al-Mansur** ([tariq_prince.md](tariq_prince.md)): `[invented]` an anonymous stipend in ochre ink has part-funded the monsoon tables for years; Vermeer files it under *patron, unknown, punctual* and suspects nothing, which would delight the factor enormously.

### Recommended Officer Pairings `[proposal]`

- **Rui Campos** — recruits in Vermeer's own East Indies: lookout ×1.30, +8% storm resist, and a 0.72 spot multiplier that keeps the Syndicate guessing.
- **Nasser Haddad** — also drinks in East Indies taverns: sell ×1.17 funds the survey without a single detour west.
- **Dr. Willem Brandt** — stability 1.35 + 0.3 = **1.65**, the calmest ship possible in the engine; the pairing of countrymen requires a Mediterranean or West African recruiting voyage.
- Rui + Nasser means Vermeer can staff a complete expedition without ever leaving monsoon waters — 450 silver in bonuses, 10 extra silver/day.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor:** "Departure at the turn of the tide, as entered in the log yesterday. Punctuality, gentlemen, is how a small ship apologizes for her size."
2. **Storm at sea:** "Barometer's been falling since breakfast — this is expected weather behaving expectedly. Storm canvas, sea-anchor ready, and tea at the usual bell."
3. **Charting a discovery:** "Hold her steady... bearing, cross-bearing, sketch. Another plate for the book. Do you see, bosun? The world rewards the prepared eye."
4. **Market bargain:** "I have the factory's price tables for three seasons in my coat. Shall we skip the theatre and proceed to the figure we both know is fair — plus five parts for my patience?"
5. **Corsair parley:** "Madam, your cutter outsails me and we both know it. But the monsoon turns in six days, and only one of us has it in writing. Terms?"
6. **Victory in a duel:** "Cease firing and log the time. Fish their people out — drowned men correct no charts and pay no ransoms."
7. **After a loss:** "Recorded: out-gunned, out-manoeuvred, instruments intact. An expensive observation, but an observation nonetheless."
8. **Low morale:** "The water ration holds for eleven more days; I have counted. Grievances at the second dog watch, with tea. We are inconvenienced, not endangered."
9. **In the tavern:** "A round for any sailor who can describe last month's winds off Dragon's Gate. I pay in silver; details fetch a premium."
10. **To a panicking helmsman:** "Breathe. The reef is four hundred yards off and we are making six knots. You have ninety seconds in which to be excellent. Begin."
11. **On the monsoon:** "Captains curse the monsoon as a tyrant. Nonsense. It is a civil servant — rigid, predictable, and extremely useful once you learn its office hours."

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_ernst_scholar`, loaded from `res://assets/art/portraits/char_ernst_scholar.png` (`scripts/captain_select.gd`).
- **Approved art brief:** id `cap_ernst_scholar` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768) — `cap_` brief prefix vs `char_` game prefix, recorded continuity fact.
- **Brief descriptors (approved):** composed Dutch royal cartographer and mariner in his thirties at chest height; round brass-rimmed spectacles; dark tailored wool coat over crisp white linen collar; holding a goose quill; observant scholarly gaze; plain cool grey studio ground; calm overcast light.
- **characters.md visual identity:** brass spectacles, dark wool coat over stiff linen collar, goose quill in hand ([../characters.md](../characters.md) §1).
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; prompts are pure visual prose — no canon IDs, stats, or markdown; no anime, no glossy 3D plastic, no cartoon-pirate clichés; chest/half portraits in weathered early-modern attire.

# Old Henry — Bosun & Sailmaster

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_old_henry` |
| Name | Old Henry |
| Role | Bosun & Sailmaster |
| Regions (tavern appearance) | Mediterranean, North Atlantic |
| Hire cost (one-time signing bonus) | 180 silver |
| Daily wage | 4 silver |
| speed_bonus | 0.12 |
| sell_bonus | 0.0 |
| lookout_bonus | 0.0 |
| storm_resist | 0.05 |
| combat_bonus | 0.0 |
| morale_bonus | 0.0 |
| stealth_bonus | 0.0 |
| portrait_id | `comp_old_henry` |

Exact JSON bio: *"Salt-bearded veteran sailmaster. Trims canvas for +12% sailing speed across every point of sail."*

**Mechanical translation:** `speed_bonus 0.12` feeds `get_speed_bonus()` (`scripts/economy_manager.gd`), a flat +12% on hull speed at sea and in the duel arena (`naval_duel.step_duel()` multiplies player speed by 1 + speed bonus). `storm_resist 0.05` adds to `get_storm_resist_bonus()`, shaving 5% off storm hull wear. He appears only in Mediterranean and North Atlantic taverns (`get_tavern_mates_for_port()`); signing costs 180 silver once, then 4 silver/day joins `get_total_daily_wages()`. Cheapest officer on the roster — and the one whose bonus is always working.

## Tavern Recruitment Vignette `[invented]`

Thornport in the forenoon is a whaling town pretending to be a trading post: dark-slate roofs shedding drizzle, tarred timber, the tavern's windows fogged from the inside ([../regions.md](../regions.md), North Atlantic).
He is at the corner table with a pot of small beer he has made last two hours, mending — of all things — the tavern's own window-curtain, needle and palm moving like he was born with them threaded.

"Your tops'l's cut wrong," he says, before you have said anything at all.
He nods through the fogged glass at the harbour, where your ship is a grey smudge among grey smudges.
"Watched her come in.
Luff shivers on the fetch, did it?
Aye.
Whoever bent that canvas measured a dry sail for a wet life."

He is seventy if he is a day — salt-white beard, knit watch cap, hands like weathered oak blocks — and the tavern host treats him the way harbours treat lighthouses.
He names no past ships unless pressed, and then names so many, so casually, that you stop pressing.
Kings of the sail-loft retire ashore; sailmasters do not retire at all.

"A hundred and eighty, signed proper, and four a day." He bites the thread, folds the curtain, and finally looks at you straight.
"And I'll tell you what you're buying, captain: every point of sail, an eighth more ship.
Wind's free.
Reading it — that's what costs."

## Shipboard Banter `[invented]`

1. (Sail trim) "Ease the sheet a hand's width... there. Hear her? She stops arguing when you dress her right."
2. (Weather eye) "Cap'n, that cloud's been chewing the same headland for an hour. We'll have the wind veer by the dog watch — I'd tack now and look clever later."
3. (To a green hand) "Don't fight the helm, boy, *converse* with it. Fifty years I've been having this conversation and I've not won yet, but I've never lost either."
4. (Storm) "Reef early, shake out early. Canvas forgives the cautious and buries the proud — I've sewn shrouds both ways and I know which needle I prefer."
5. (To Tomasz Vane) "Your guns put holes in ships, Vane. My canvas decides which ships are *in range*. We'll call it a partnership, but we both know the order of it."
6. (Night watch) "Twelve knots o' breeze and a dry deck. Men pay silver for worse heavens than this."
7. (On wages) "Four a day and worth eight — but tell the purser I said four. A cheap legend works harder than a dear one."
8. (Making port) "Smartly on the brails, lads! A sloppy harbour furl shames every mile we sailed to get here."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_old_henry` matches the approved brief id `comp_old_henry` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`) — mate ids keep the `comp_` prefix in both places, unlike captains' `cap_`/`char_` split.
- **Brief descriptors (approved):** deeply wrinkled seventy-year-old bosun and sailmaster at chest height; thick salt-white beard; knitted dark wool watch cap; patched tarred sea jacket; crinkling wise sea-blue eyes; plain overcast grey ground; cold northern daylight.
- **characters.md visual identity:** deep-wrinkled sea dog with salt-white beard and knit watch cap ([../characters.md](../characters.md) §3).
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): `saltroad style, <visual prose>, visible brushstrokes, painterly worked surface`; no IDs/stats in prompts; weathered early-modern attire, no cartoon-pirate clichés.

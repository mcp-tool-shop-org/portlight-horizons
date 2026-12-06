# Tomasz Vane — Master Gunner

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_tomasz` |
| Name | Tomasz Vane |
| Role | Master Gunner |
| Regions (tavern appearance) | North Atlantic, Mediterranean |
| Hire cost (one-time signing bonus) | 240 silver |
| Daily wage | 6 silver |
| speed_bonus | 0.0 |
| sell_bonus | 0.0 |
| lookout_bonus | 0.0 |
| storm_resist | 0.0 |
| combat_bonus | 0.28 |
| morale_bonus | 0.0 |
| stealth_bonus | 0.0 |
| portrait_id | `comp_tomasz` |

Exact JSON bio: *"Soot-smudged veteran artillerist. Adds +28% broadside and boarding strength against corsairs."*

**Mechanical translation:** `combat_bonus 0.28` stacks into `get_combat_mult()` (`scripts/economy_manager.gd`), which `scripts/naval_duel.gd` applies to per-ball broadside damage in `_fire_player_broadside()` (base 7.5 + 0.65 × guns per ball) and to boarding strength in `_attempt_boarding()`. A neutral captain reaches ×1.28; Henrik Lind stacks to ×1.58. The most expensive officer on the roster — 240 silver to sign, 6 silver/day — and worth every coin the moment a crimson pennant turns toward you.

## Tavern Recruitment Vignette `[invented]`

Ironhaven's tavern smells of the town: coal smoke, hot metal, wet wool.
Forge chimneys stain the silver-grey overcast beyond the window, and the harbour's iron crane davits creak like gulls ([../regions.md](../regions.md), North Atlantic).
Tomasz Vane has the big table by the hearth, not because he asked for it but because nobody else sits there — a heavy-built man in a buckled leather jerkin, powder-smudge worked so deep into one cheek it might as well be a tattoo, dismantling and reassembling a gunlock blindfolded.
The blindfold is a bar rag.
There is a wager involved.
He is winning.

"Six seconds," he says to the room, pulling the rag off, and collects his coins without hurry.
Then, to you, because a captain's boots sound different on a plank floor: "You fire high on the roll, I'd stake this table on it.
Everyone does.
Everyone's wrong."

Buy him an ale and you get the sermon: a broadside is not a noise, it is a *sentence* — subject, verb, and splinters — and most crews fire punctuation.
He has served batteries from Stormwall's granite casemates to a merchant convoy's stern-chasers, and he can tell within two rounds whether a gun crew drills or merely rehearses.
"Rate matters.
Weight matters.
But *laying* — putting iron where the ship will be, on the breath between rolls — that's the twenty-eight parts in a hundred nobody else sells."

He names the figure without blinking: two hundred forty, and six a day.
"Guns are honest, captain.
You pay for powder or you pay for pity.
I've carried both bills and mine's cheaper."

## Shipboard Banter `[invented]`

1. (Gun drill) "Again! Worm, sponge, charge, shot, run out — you're not tired, you're *slow*, and slow is a kind of sinking."
2. (Before action) "Matches lit and tubs full, captain. Give me a clean quarter-roll and I'll open her like a ledger."
3. (On powder) "Keep the powder dry and the grudges drier. Only one of them wins fights."
4. (After a broadside) "Three hits at two hundred yards on a falling tide — that, children, is why the captain feeds me."
5. (To Old Henry) "Henry, lay her half a point off the wind when I call the roll. Your canvas aims my iron — I just pull the trigger on both our wages."
6. (Boarding) "Pikes to the waist, pistols to the tops, and nobody swings across until her swivels are answered. Brave is what we call the ones who listened."
7. (Quiet watch) "No, I don't miss the navy batteries. Granite doesn't roll. Where's the craft in a gun that holds still?"
8. (On corsairs) "The Wolves fire two in three minutes and call it gunnery. We'll fire three in two and call it arithmetic."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_tomasz` matches the approved brief id `comp_tomasz` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`).
- **Brief descriptors (approved):** heavy-built veteran male ship master gunner in his forties at chest height; thick beard with faint powder smudge on cheek; buckled brown leather jerkin over russet wool shirt; fierce dependable expression; plain dark slate-grey ground; overcast light.
- **characters.md visual identity:** heavy-built veteran artillerist with soot-smudged brow and buckled leather jerkin ([../characters.md](../characters.md) §3).
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): generation formula `saltroad style, <visual prose>, visible brushstrokes, painterly worked surface`; prompts are concrete visual prose only; weathered early-modern attire; no anime, glossy 3D, or cartoon-pirate clichés.

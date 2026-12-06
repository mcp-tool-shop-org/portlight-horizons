# Dr. Willem Brandt — Ship's Surgeon

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_dr_brandt` |
| Name | Dr. Willem Brandt |
| Role | Ship's Surgeon |
| Regions (tavern appearance) | West Africa, Mediterranean |
| Hire cost (one-time signing bonus) | 200 silver |
| Daily wage | 5 silver |
| speed_bonus | 0.0 |
| sell_bonus | 0.0 |
| lookout_bonus | 0.0 |
| storm_resist | 0.0 |
| combat_bonus | 0.0 |
| morale_bonus | 0.3 |
| stealth_bonus | 0.0 |
| portrait_id | `comp_dr_brandt` |

Exact JSON bio: *"Composed Dutch ship's physician who keeps scurvy and fever at bay. Reduces crew attrition and restores morale fast."*

**Mechanical translation:** `morale_bonus 0.3` stacks into `get_morale_stability()` (`scripts/economy_manager.gd`). In `ship_controller.consume_day_resources()` that stability divides every morale loss (unpaid wages, empty casks, empty hold) and multiplies the daily regen — and the attrition threshold is the key: a 1.0-stability captain reaches 1.3 ≥ 1.25, which **halves out-of-water crew loss from 2 to 1 per day**. That is the mechanical form of the bio's "reduces crew attrition": the doctor keeps men alive when the casks run dry. Under Ernst Vermeer the stack hits a serene 1.65. West Africa and Mediterranean taverns; 200 silver to sign, 5 silver/day.

## Tavern Recruitment Vignette `[invented]`

Pearl Shallows is a quiet port where fortunes are made by the patient — a warm lagoon, red-earth cliffs, divers' pirogues drawn up on bright sand ([../regions.md](../regions.md), West African Coast; port registry).
The tavern is an open-sided arcade of sun-baked sandstone, and the doctor is easy to find because the queue points at him: a diver with a bound shoulder, a cabin boy with a splinted finger, a tavern cat with opinions.
Dr. Willem Brandt treats all three with the same unhurried courtesy, in a dark wool coat that should be unbearable at this latitude and somehow is not.

"Sit.
Not you, captain — the man behind you, he's been standing on a bad ankle out of politeness." Only when the queue is finished does he fold his hands and consider you, a composed Dutch gentleman with a stiff white collar and the gaze of a man who has watched fevers break at four in the morning and taken notes.

He will tell you, if asked, why a physician of his training works harbour arcades for fish and gratitude: a chartered Indiaman, a captain who rationed water by rank, and twenty-two names Brandt still writes out each year on the anniversary.
He resigned the grand commission on the quay that same week.
"Ships do not die of cannon fire, captain, as a rule.
They die of arithmetic — water, sleep, lime juice, hope.
I audit that arithmetic."

Terms, stated as gently as a prognosis: two hundred silver, five a day.
"For which your men will grumble at half volume, mend at double speed, and — should the casks ever run dry, which with me aboard they will not — die at half the rate.
Forgive the bluntness.
It is the only part of medicine that always works."

## Shipboard Banter `[invented]`

1. (Sickbay) "Three days of rest, lime juice, and no heroics. You may have two of the three — I know your trade — so we will double the juice."
2. (Rationing) "Captain, a word: cut the water now, by choice, while it is policy and not catastrophe. Men obey policy. Catastrophe they take personally."
3. (After battle) "Splinter wounds, two burns, one fool who caught a swivel-ball with his hat still on his head. All mending. The hat is lost."
4. (Morale) "A crew is a patient with ninety hearts, captain. Today the patient is sulking. Feed it something hot and let it sing — doctor's orders."
5. (To Diogo Mendes) "Navigator, your barometer and my sick-list agree: falling glass, rising complaints. Between our two sciences we nearly make one weather."
6. (Scurvy watch) "Gums, gentlemen. Show me your gums. Yes, every man. Vanity heals; scurvy does not."
7. (Storm) "I have lashed the sick to their berths and dosed the fearful with duty. Fear is a fever, bosun — it breaks fastest when the hands are busy."
8. (Quiet night) "No patients tonight, captain. I consider an empty sickbay the finest entry a ship's log can carry — write it in."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_dr_brandt` matches the approved brief id `comp_dr_brandt` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`; the prompt styles him "Dr Willem Brandt").
- **Brief descriptors (approved):** poised Dutch ship surgeon in his forties at chest height; neatly combed greying hair; dark tailored wool coat over crisp white linen collar; steady compassionate eyes; plain warm grey studio ground; natural daylight.
- **characters.md visual identity:** composed Dutch ship's physician in dark wool coat & stiff white linen collar ([../characters.md](../characters.md) §3). Note characters.md glosses his perk as "-25% crew attrition & faster morale recovery"; the implemented mechanic is `morale_bonus 0.3` → stability ≥ 1.25 halving water-shortage attrition, as translated above.
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): generation formula with pure visual prose; no canon IDs/stats/markdown in prompts; weathered early-modern attire; hard bans on anime, glossy 3D, cartoon-pirate clichés.

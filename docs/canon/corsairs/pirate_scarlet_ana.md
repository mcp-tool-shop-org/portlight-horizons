# Scarlet Ana — Crimson Tide

> "The Guild sells safety by the season. I sell it by the hour, and my prices are honest." `[invented]`

## Grounded Block

Sources: `scripts/ai_fleet.gd` (fleet specs, `step_fleet()`), `scripts/naval_duel.gd`, [../characters.md](../characters.md) §4.

| Field | Value |
|---|---|
| Captain / portrait_id | Scarlet Ana / `pirate_scarlet_ana` |
| Faction / Sea | Crimson Tide / Mediterranean |
| Flagship display name | "Scarlet Ana — Crimson Tide" |
| Flagship hull | Cutter (`sprite_dir: ship_cutter`) |
| base_speed / power | 104.0 / 2 |
| Patrol lane | Corsair's Rest ↔ Al-Manar (both Mediterranean) |
| Consort | "Barbary Xebec" — Sloop (`ship_sloop`), base_speed 108.0, power 1, patrols Corsair's Rest ↔ Silva Bay (Mediterranean) |

**Derived duel stats (power 2 flagship):** hull 135 HP, crew 26, broadside 3 balls × 9.9 damage, arena speed 104 px/s (wind-modified), reload 3.3 s.
Prize for beating her: 240 silver (+40 if boarded and carried), 48 naval fame, 4 units of loot.
The Xebec at power 1: 100 HP, 19 crew, 2 × 7.7, 175 silver, 24 fame, 3 loot.

**Chase profile:** spots at 620 px × your stealth, pursues at 104 × 1.16 ≈ **121 px/s**, breaks off past 980 px.
A cutter hull points well — out-dragging her upwind is harder than against any brigantine skipper; beat her with sanctuary timing, stealth, or iron.

**Counterplay (grounded):**

- Both her lane ends are sanctuaries — Al-Manar's breakwater and Corsair's Rest itself end any chase instantly (`step_fleet()` skips pursuit in sanctuary).
- Her cutter weakens the classic upwind escape; stealth is stronger here — Vasco Duarte is seen at ~422 px, and any captain carrying Rui Campos shaves the 620 px cone further.
- Fighting pays: at power 2 she is the gallery's most forgiving flagship duel for a 240-silver, 48-fame prize — many captains' first named kill.

## Faction Lore — The Crimson Tide `[invented]`

Corsair's Rest is a lawless harbour tucked between cliffs — smugglers, pirates, and those who trade with them, says the port registry — and the Crimson Tide is the closest thing that cove has to a government.
The Tide is less a fleet than a *toll system*: one famous cutter, one fast xebec, and a web of watchers in every tavern from Silva Bay to Al-Manar.
Its business is the Grain Road — the fat, ancient exchange between Porto Novo's wheat and Al-Manar's spice — and its doctrine, drilled by Ana herself, is that a dead merchant pays once but a frightened one pays forever.
Tide crews burn as little as possible.
They prefer the arithmetic of reputation.

The faction's colours — salt-faded crimson, flown from the masthead pennant every corsair in the game shows — are dyed in the cove's own madder vats, and taking the red is a contract: equal shares, no cruelty past necessity, and no raiding the fishing fleets that feed Corsair's Rest.
Merchants whisper that the Tide's parley terms are the most predictable on the Salt Road.
Predictability, Ana says, is the whole product.

## Flagship — the cutter `[invented]`

Her cutter is a Mediterranean greyhound: low freeboard, raked mast, an absurd press of canvas for her tonnage, tiller ropes led aft so Ana can con her from the stern rail with a cup in one hand.
Light-built as all cutters are, she cannot trade broadsides with a war hull — three guns a side, worked fast — so her fights are fought in the approach: wind gauge seized early, quarter kept to the enemy's bow, boarding before the victim finds their rhythm.
Tide crews call her *the Needle* for the way she threads the cliff channels off Corsair's Rest `[invented]`; her papers, when she bothers to show any, name her a pilot boat.

## Captain Biography `[invented]`

Ana was a grain-fleet pilot's daughter out of the Corsair's Rest cliffs, raised translating between honest cargo and dishonest water.
The thin scar on her cheek is older than her flag: a press-gang's bosun laid it there when she was seventeen, the night a chartered convoy decided the cove's pilots could be taken rather than paid.
The pilots disagreed.
Ana disagreed most effectively, came home with the bosun's cutter, and discovered that command sat on her like a coat cut to measure.

She built the Tide in a decade, on two insights.
First, that the Grain Road's merchants would rather budget for a known toll than gamble against an unknown storm — so she made herself knowable: fixed rates, flawless word, theatrical manners.
Second, that the Mediterranean forgives a corsair who spends ashore — Tide silver paves Corsair's Rest, pays its one physician, and quietly buys grain in bad winters for the cliff villages that watch the water for her.
Al-Manar's factors post her description; Al-Manar's sailors drink to her health.
Tariq Al-Mansur has paid her toll three times with a compliment sharp enough to cut; Lorenzo Conti routes around her like weather.
She takes both as tribute.

She keeps one trophy nailed to her cabin beam: a stolen survey chart of the Silva Bay approaches, corrected in another captain's precise hand.
The Barbary Xebec's master has standing orders that the chart's author, if ever taken, sails free.
Cartography, Ana holds, is the one honest trade afloat.

## Voice Sheet `[invented]`

**Parley (hailing / offering terms):**
1. "Heave to, Captain, and let's be civilized — my rates are posted in every tavern worth drinking in. Today you're a toll, not a prize."
2. "The Tide takes a tenth and your story travels free. Fight, and the Tide takes the ship and the story writes itself. Choose while the wind's still polite."
3. "Al-Manar's factors insure against me by name. Be flattered, pay the tenth, and sail on — flattery's included."

**Chase / battle taunts:**
4. "Run! The Needle loves a stern chase — she sews fastest through fleeing cloth!"
5. "Your wake's as crooked as your manifest, merchant!"
6. "Three guns a side and every one of them patient — strike before they lose their manners!"
7. "The red pennant's not a warning, darling — it's a receipt!"
8. "Mind your helm — you're spilling wind like a drunk spills truth!"

**Defeat / striking colours:**
9. "Enough! Colours struck — the Tide pays its debts too, Captain. Take your due and tell it honestly: Ana fought you fair."
10. "Well sailed, well shot. The cove will hear your name tonight, and that's worth more than what you've taken."

**Victory over the player:**
11. "Hold your people, hold your pride — the Tide doesn't drown what it can tax. A tenth, your rum, and your story. Sail on, Captain, and advertise."

## Portrait Continuity (saltroad-v4)

- **Approved brief:** id `pirate_scarlet_ana` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768); the same id binds her vessels in `ai_fleet.gd`. **The brief specifies a woman captain — keep that canon**; its negative prompt explicitly excludes beard/mustache/male.
  The prompt names no name, only the figure — the flag names her.
- **Brief descriptors (approved):** fierce Mediterranean woman pirate captain in her early thirties at chest height; smooth weathered olive skin; dark windswept wavy hair past her shoulders; faint thin cheek scar; salt-faded crimson wool sea coat over cream linen shirt and dark neckerchief; fierce dark eyes; plain brooding dark slate ground; dramatic side light.
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): `saltroad style, <pure visual prose>, visible brushstrokes, painterly worked surface`; no canon IDs/stats/markdown in prompts; no anime, glossy 3D, or cartoon-pirate clichés; chest/half portrait in weathered early-modern attire.

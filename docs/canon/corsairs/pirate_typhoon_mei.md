# Typhoon Mei — Monsoon Syndicate

> "The monsoon asks no permission and keeps perfect accounts. I am merely its clerk." `[invented]`

## Grounded Block

Sources: `scripts/ai_fleet.gd` (fleet specs, `step_fleet()`), `scripts/naval_duel.gd`, `data/world_content.json` → `contracts[]`, [../characters.md](../characters.md) §4.

| Field | Value |
|---|---|
| Captain / portrait_id | Typhoon Mei / `pirate_typhoon_mei` |
| Faction / Sea | Monsoon Syndicate / East Indies |
| Flagship display name | "Typhoon Mei — Monsoon Syndicate" |
| Flagship hull | Cutter (`sprite_dir: ship_cutter`) |
| base_speed / power | 106.0 / 3 |
| Patrol lane | Spice Narrows ↔ Monsoon Reach (both East Indies) |
| Consorts | None — the Syndicate hunts with a single flagship |

**Derived duel stats (power 3):** hull 170 HP, crew 33, broadside 4 balls × 12.1 damage, arena speed 114 px/s (wind-modified), reload 3.3 s.
Prize for beating her: 305 silver (+40 if boarded and carried), 72 naval fame, 5 units of loot — the richest flagship prize in the gallery, shared only with Old Coral.

**Chase profile:** the fastest flagship afloat — spots at 620 px × your stealth and pursues at 106 × 1.16 ≈ **123 px/s** with a cutter's weatherliness.
The deadliest pursuit in the game pairs the heaviest duel scaling with the fastest legs; the counterplay is not outrunning her but never being seen (Rui Campos was made for these straits) or never leaving sanctuary timing to chance.

**Grounded contract tie-in:** the opium smuggling contract's flavor text names her faction outright — *"The Monsoon Syndicate controls every pipe of opium east of Crosswind Isle.
This shipment goes west.
Don't get caught."* (`data/world_content.json` → `contracts[]`, `smug_opium_run`, sourced from Spice Narrows).
Running that contract is, canonically, stealing from Mei's ledger inside Mei's own patrol lane.

**Counterplay (grounded):**

- Do not plan to outrun her: 123 px/s on a weatherly cutter hull is the gallery's best chase. Plan not to be seen — stealth captains and Rui Campos' −0.28 shrink her 620 px cone decisively.
- Spice Narrows and Monsoon Reach are both sanctuaries; her lane is a corridor between two safe doors for a captain who times the transit.
- If it comes to iron: her 4 × 12.1 broadsides punish the 240 px approach — stay wide of her 390 px/0.62-alignment firing window and board only after her hull fraction (and so her boarding strength) has been shot down.

## Faction Lore — The Monsoon Syndicate `[invented]`

The East Indies registry reads like the Syndicate's balance sheet: Spice Narrows holds the most concentrated spice market in the world; Monsoon Reach funnels the seasonal trade through one crossroads; Crosswind Isle's free port passes everything and cheapens nothing.
The Syndicate is what happens when pirates stop robbing a trade and start *administering* it.
Mei's organization holds no cove and flies no fleet — it holds schedules.
Harbour clerks on retainer, tide-watchers on jetties, a share in half the godowns of the Narrows, and one terrifying cutter to make the arithmetic persuasive.

Its monopoly is the poppy: every pipe of opium east of Crosswind Isle moves on Syndicate paper, and westbound shipments that skip the levy are the precise cargo Mei's flagship exists to find.
But opium is only the sharpest line in a wide ledger — the Syndicate takes its percentage of spice, silk, and porcelain in "escort subscriptions" sold through tavern brokers, and a subscriber's pennant genuinely is safer water.
Captains who pay sail the Narrows untouched.
Captains who don't meet the weather the Syndicate is named for.

## Flagship — the cutter `[invented]`

A power-3 punch in a cutter's silhouette: she is an archipelago-built hull, teak on teak, lacquer-black, rigged tall and cut low, with more guns worked into her than any honest cutter should bear — the Narrows' shipwrights (who build for endurance at Monsoon Reach, per the registry) reinforced her scantlings until she could take the recoil.
Crews call her *the Receipt* `[invented]`: when she appears, an account has come due.
She fights like the monsoon she's named for — arriving with the weather gauge already decided, four-ball broadsides on a drillmaster's rhythm, gone before the squall clears.

## Captain Biography `[invented]`

Mei was born on a spice junk in the Narrows, third generation of a family that paid protection to three different flags for the same water.
She kept the family books from age eleven — and the books radicalized her.
By seventeen she could prove on paper that the straits' "protectors" cost more than the storms they invoked; by twenty-five, after a toll crew took her family's junk for a season's shortfall, she stopped proving and started collecting.
The old protectors retired at various depths `[invented]`.
Their subscribers found the new management's rates lower, its word exact, and its audits inescapable.

She is in her late thirties now, sharp-angled and unhurried, an admiral in fact commanding a fleet of ledgers and one ship.
She reads everything — manifests, barometers, people — and is said to return captured instruments to a certain Jade Port hydrographer with corrections, a courtesy both parties find unbearable and continue.
Her discipline is absolute but bloodless where blood is bad business: the Syndicate's enforcement of choice is not the broadside but the *schedule* — a captain who crosses Mei discovers no pilot will take him, no godown will hold his cargo, and no tide-watcher saw anything.
The cutter is for the slow learners.

What she wants, in the end, is the thing no corsair before her thought to want: not plunder but *standing*.
The Syndicate's final audit `[invented]` is a chartered trade company with Mei's seal on lawful paper — the monsoon, incorporated.

## Voice Sheet `[invented]`

**Parley (hailing / offering terms):**
1. "Good day, Captain. You are carrying cargo through subscribed waters without a subscription. This is an administrative matter. Let us keep it one."
2. "The rate is a tenth, payable in cargo or silver, and your name enters the protected register — the monsoon's own bookkeeping. Decline, and you deal with the weather."
3. "You move poppy west of the Narrows on someone else's paper. Surrender the shipment and sail on whole; the Syndicate quarrels with ledgers, not sailors."

**Chase / battle taunts:**
4. "The account is open, Captain — the Receipt is coming alongside to close it!"
5. "You cannot outrun the monsoon in its own season!"
6. "Four guns a side, balanced like my books — stand by for the audit!"
7. "Every tide-watcher from here to Crosswind Isle has already sold me your course!"
8. "Strike now and keep your masts — the next volley itemizes them!"

**Defeat / striking colours:**
9. "Colours struck. Noted, witnessed, entered. You have beaten the Syndicate's ship, Captain — the Syndicate itself will simply adjust your premium."
10. "Well fought. Take your prize; the ledger absorbs a loss gracefully. We will not meet on these terms twice."

**Victory over the player:**
11. "Take the levy and the poppy, nothing else — leave them water and canvas. Captain: consider this invoice settled, and the next one avoidable. The Syndicate prefers subscribers to salvage."

## Portrait Continuity (saltroad-v4)

- **Approved brief:** id `pirate_typhoon_mei` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768); the same id binds her flagship in `ai_fleet.gd`. **The brief specifies a female pirate admiral — keep that canon.**
- **Brief descriptors (approved):** commanding East Indies female pirate admiral in her late thirties at chest height; sharp angular features; dark lacquer-trimmed storm cloak over armored leather collar; piercing gaze; plain stormy dark teal-grey ground; dramatic raking light.
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): `saltroad style, <pure visual prose>, visible brushstrokes, painterly worked surface`; prompts carry no canon IDs/stats/markdown; no anime, glossy 3D plastic, fantasy glow, or cartoon-pirate clichés; chest/half portrait in weathered early-modern attire.

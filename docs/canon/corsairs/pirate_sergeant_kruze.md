# Sergeant Kruze — Iron Wolves

> "I kept every oath they let me keep. Ask Stormwall which of us broke first." `[invented]`

## Grounded Block

Sources: `scripts/ai_fleet.gd` (fleet specs, `step_fleet()`), `scripts/naval_duel.gd`, [../characters.md](../characters.md) §4.

| Field | Value |
|---|---|
| Captain / portrait_id | Sergeant Kruze / `pirate_sergeant_kruze` |
| Faction / Sea | Iron Wolves / North Atlantic |
| Flagship display name | "Sergeant Kruze — Iron Wolves" |
| Flagship hull | Brigantine (`sprite_dir: ship_brigantine`) |
| base_speed / power | 96.0 / 2 |
| Patrol lane | Stormwall ↔ Thornport (both North Atlantic) |
| Consort | "Black Flag Brig" — Brigantine (`ship_brigantine`), base_speed 98.0, power 3, patrols Iron Point (West Africa) ↔ Crosswind Isle (East Indies) — the Wolves' long-range southern raider |

**Derived duel stats (power 2 flagship):** hull 135 HP, crew 26, broadside 3 balls × 9.9 damage, arena speed 104 px/s, reload 3.3 s.
Prize: 240 silver (+40 boarded), 48 naval fame, 4 loot. **The Black Flag Brig outguns her own admiral** at power 3: 170 HP, 33 crew, 4 × 12.1, arena speed 114 px/s — worth 305 silver (+40), 72 fame, 5 loot.

**Chase profile:** spots at 620 px × your stealth; pursues at 96 × 1.16 ≈ **111 px/s** — the slowest flagship in the gallery, but a brigantine hull that punishes anyone who lets her get a broadside window.
She is the corsair most cleanly beaten by the wind model: drag her upwind toward the 0.52 clamp and she wallows.

**Counterplay (grounded):**

- The textbook upwind escape: a brigantine beating dead to windward sags toward the 0.52 wind clamp while a weatherly player hull keeps way — hold the gap past 980 px and she breaks off.
- Stormwall and Thornport bracket her lane with sanctuaries; the strait is short, and timing a sanctuary-to-sanctuary dash defeats her without a shot.
- In the arena she is slow (104 px/s) but durable; keep outside her 390 px firing window during her 3.3 s reloads and feed her the player's faster 2.4 s cycle.

## Faction Lore — The Iron Wolves `[invented]`

The North Atlantic's trade is iron, timber, pelts, and whale-oil, moving under silver-grey overcast between Ironhaven's forges, Stormwall's fortress strait, and Thornport's flensing yards.
The Iron Wolves grew in that cold water out of the one institution it trusts and resents in equal measure: the garrison.
Kruze's crews drill like soldiers because most of them were soldiers — deserters, flogged men, prize crews never paid their prize money.
The Wolves' discipline is their terror: boarding parties that hold ranks, broadsides on the sergeant's whistle, watch bells kept to the minute aboard a pirate.

Where the Crimson Tide taxes, the Wolves *requisition*.
They take convoys ruthlessly and completely, sell through Thornport's grey wharves and — rumor insists — through the Brotherhood's fences further south, and leave behind printed notices of grievance against the Stormwall admiralty, itemized like a quartermaster's indent.
The Black Flag Brig's long southern beat (a West African mining quay to the East Indies' free port) is the faction's second act: gun-running the north's weapons to waters where the registry prices them scarce, which is why the Wolves' heaviest hull sails farthest from the wolf's own den.

## Flagship — the brigantine `[invented]`

She is a garrison escort brigantine taken whole in the mutiny and never renamed in any book Kruze will show: square-rigged forward for power, fore-and-aft aft for handling, bulwarks raised and reinforced until she sits in the water like a floating redoubt.
Slow by corsair standards — the Wolves do not deny it — she is sailed like artillery is marched: positioned early, never hurried, guns worked by crews who treat the 3.3-second swell between rolls as sacred drill time.
Her decks are kept navy-clean.
Kruze inspects on Sundays.
Nobody laughs.

## Captain Biography `[invented]`

Kruze was a sergeant of marines in the Stormwall garrison — the port the registry calls a fortress of strict inspections — and by every surviving account a good one: twenty years, three commendations, a whistle-code the strait's convoys still use.
The mutiny came aboard a prize vessel in a winter gale, when an aristocrat lieutenant ordered the prize crew to hold course past a foundering whaler because salvage law muddied the prize claim.
Kruze put the lieutenant in irons, saved the whaler's crew, and learned at the court-martial that the law had more to say about irons than about drowned men.
The sentence was the lash and dismissal.
The strait's long memory supplied the rest: within five years, the man the garrison discarded commanded more disciplined guns than the garrison itself.

He is in his forties now, cold-eyed, the jagged chin scar a souvenir of the court's justice, still wearing the navy greatcoat with its buttons cut away — he removed them himself, one per man of his old squad the admiralty refused to pension `[invented]`.
He hunts his own former waters, Stormwall to Thornport, with a professional's contempt for cruelty and an unprofessional patience for one ship in particular: Henrik Lind's brigantine flies the commission Kruze believes he earned, and their running duel is the strait's grimmest weather.
He does not hate Lind.
He hates that Stormwall got to choose which of them wears the warrant.

## Voice Sheet `[invented]`

**Parley (hailing / offering terms):**
1. "Heave to and muster your crew on deck. This is a requisition, conducted in good order. Resistance is logged as refusal, and refusal is expensive."
2. "Terms, Captain: your cargo manifest, honestly rendered, and a tenth of your hold. My people do not touch your crew. The Wolves keep discipline — can Stormwall say the same?"
3. "You fly a merchant flag under a navy's protection. The navy isn't here. I always am. Let's discuss the difference in premiums."

**Chase / battle taunts:**
4. "Hold your line, merchant — you'll only die tired!"
5. "On the whistle, lads — volley by the book! Show them what the garrison threw away!"
6. "Your escort's in harbour, your wind's in my teeth, and your schedule just became mine!"
7. "I drilled the gunners who missed you — count yourself lucky I drill mine better!"
8. "Steady... steady... fire! Discipline, Captain — it's the only cargo that never spoils!"

**Defeat / striking colours:**
9. "Cease fire. Strike the colours — smartly, like you've drilled it. You've beaten soldiers today, Captain; you're owed a soldier's respect."
10. "Well fought. Take the prize and log it true — Kruze's Wolves struck to a better crew. The admiralty will choke on the sentence."

**Victory over the player:**
11. "Secure their wounded, salvage by the manifest, nothing wanton. You sailed well and lost to drill, Captain. File your grievance with Stormwall — tell them the sergeant keeps better order than their court ever did."

## Portrait Continuity (saltroad-v4)

- **Approved brief:** id `pirate_sergeant_kruze` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768); the same id binds both Wolf hulls in `ai_fleet.gd`.
- **Brief descriptors (approved):** cold-eyed North Atlantic mutineer pirate captain in his forties at chest height; jagged scar across chin; battered salt-stained dark navy officer greatcoat with missing brass buttons; ruthless expression; plain stormy grey ground; hard overcast light.
- The brief's "mutineer" and the coat's missing buttons are the biography's grounded seeds; the pension-button count above is `[invented]` embroidery on that approved image.
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): `saltroad style, <pure visual prose>, visible brushstrokes, painterly worked surface`; prompts carry no canon IDs/stats/markdown; no anime, glossy 3D, or cartoon-pirate clichés; chest/half portrait in weathered early-modern attire.

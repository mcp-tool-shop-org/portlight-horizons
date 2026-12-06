# Old Coral — Deep Reef

> "The sea's drowned better men than you for less cargo than that. Let's not make her choose." `[invented]`

## Grounded Block

Sources: `scripts/ai_fleet.gd` (fleet specs, `step_fleet()`), `scripts/naval_duel.gd`, [../characters.md](../characters.md) §4.

| Field | Value |
|---|---|
| Captain / portrait_id | Old Coral / `pirate_old_coral` |
| Faction / Sea | Deep Reef / South Seas |
| Flagship display name | "Old Coral — Deep Reef" |
| Flagship hull | Brigantine (`sprite_dir: ship_brigantine`) |
| base_speed / power | 100.0 / 3 |
| Patrol lane | Ember Isle ↔ Coral Throne (both South Seas) |
| Consort | "Gold Coast Privateer" — Cutter (`ship_cutter`), base_speed 105.0, power 2, patrols Sun Harbor ↔ Palm Cove (West Africa) — a Deep Reef crew poaching West African waters |

**Derived duel stats (power 3 flagship):** hull 170 HP, crew 33, broadside 4 balls × 12.1 damage, arena speed 114 px/s (wind-modified), reload 3.3 s.
Prize: 305 silver (+40 if boarded and carried), 72 naval fame, 5 units of loot.
The Gold Coast Privateer at power 2: 135 HP, 26 crew, 3 × 9.9, 104 px/s — 240 silver (+40), 48 fame, 4 loot.

**Chase profile:** spots at 620 px × your stealth; pursues at 100 × 1.16 = **116 px/s**.
A heavy brigantine among reefs: his water is full of currents the AI rides at 65% strength, so a chase near the shoals becomes a contest of local knowledge — which is exactly how he likes it.
Upwind, his hull sags toward the 0.52 wind clamp like any brigantine; typhoon-belt squalls are his friend, not yours.

**Counterplay (grounded):**

- A brigantine upwind is a brigantine upwind: drag him toward the weather side of his lane and the 0.52 wind clamp does the rest; break contact past 980 px.
- Currents cut both ways — he rides them at 65% strength, so crossing a current's set at an angle he must follow straight widens the gap.
- Ember Isle and Coral Throne are sanctuary bookends on his patrol; the Gold Coast Privateer's West African beat likewise runs between safe harbours at Sun Harbor and Palm Cove.

## Faction Lore — The Deep Reef `[invented]`

The South Seas are the Salt Road's edge: volcanic Ember Isle with its obsidian beaches, storm-hammered Typhoon Anchorage, and the coral-stone island kingdom of Coral Throne, whose king trades pearls for weapons and demands tribute in silk.
The Deep Reef is older than any of their harbour registries — a loose brotherhood of wreckers, pearl-poachers, and typhoon-salvagers who claim, with a straight face, that everything beneath the storm belt's waves reverts to the Reef by right of survival.
Their law is the *diver's share*: whoever goes deepest keeps most, and nobody keeps what he can't carry up.

Unlike Mei's ledgers or Ana's tolls, the Reef's economy is salvage-first: they shadow the pearl and dye convoys between Ember Isle and Coral Throne, take what the typhoons soften, and sell through the Throne's tribute markets, where the king's factors ask no questions a pearl can't answer.
The Gold Coast Privateer is the Reef's one act of open ambition — a crew sent half a world west to poach the warm, rich inshore trade between Sun Harbor and Palm Cove, on Old Coral's theory that the West African coast is just the South Seas with better bookkeeping `[invented]`.
Palm Cove's resident smugglers regard the poachers as tourists with cannon, and relations are precisely as warm as that suggests.

## Flagship — the brigantine `[invented]`

She is a typhoon survivor rebuilt so many times that Reef hands argue whether any original timber remains — storm-knees doubled, rig cut down and re-stepped after each great blow, hull sheathed against coral with sacrificial planking the crew replaces on beaches between cruises.
Heavy, weatherly in a seaway, indifferent to the chop that staggers lighter hulls: in the typhoon belt's leftover swell she is the steadiest gun platform south of anywhere, and her four-ball broadsides arrive with a shipwright's patience.
Her figurehead is a lump of storm-thrown brain coral lashed to the stem `[invented]` — the crew touch it going into weather, and Old Coral pretends not to.

## Captain Biography `[invented]`

Nobody now sailing remembers his birth name, including, he claims, himself.
He was a pearl diver off the Coral Throne shallows half a century ago — the braided, grey-streaked beard and dark-tanned hide are the record of every season since — and he earned the name the day a typhoon put his lugger on the outer reef and the reef, for once, gave something back: he surfaced from the wreck gripping the salvage that staked his first command.
He has been trading blows and courtesies with the storm belt ever since, and his crews' arithmetic is simple — fifty years of typhoons have tried to kill him and failed, which makes his luck the most seaworthy hull in the South Seas.

He is the gallery's gentlest monster: a buccaneer in a salt-crusted canvas vest who would genuinely rather salvage your wreck than make one of you, who sends green crews home with a warning and a story, and who has drowned, by his own placid account, every man who ever mistook the gentleness for softness.
He drinks with the king's harbourmasters at Coral Throne, owes the Monsoon Syndicate a debt neither will describe `[invented]`, and regards the Iron Wolves' discipline as a northern superstition.
His one law aboard: the sea collects all debts eventually, so a wise captain keeps hers small.

He knows the fifteen wonders' waters better than any chartered surveyor — he simply sees no profit in telling the Guild where the sea keeps her valuables.
Hydrographers who ask nicely, he feeds dinner and lies to magnificently.

## Voice Sheet `[invented]`

**Parley (hailing / offering terms):**
1. "Afternoon, Captain! Fine hull. Terrible weather coming — I can smell it. Lighten her by a fifth and you'll ride it out; the Reef'll even haul the taking honestly."
2. "No need for iron, friend. Pearls, dyes, or rum — the sea's share, handed over calm, and you sail off with your luck intact. Luck matters more than cargo down here. I'm proof."
3. "The Throne's water is the Reef's water, whatever the king's clerks stamp. Pay the diver's share and I'll tell you which anchorage holds when the sky turns green."

**Chase / battle taunts:**
4. "Run for the shoals, go on! The coral and I are old partners — ask it who gets the splinters!"
5. "Fifty years of typhoons couldn't sink me, child — what've you got in *your* hold?"
6. "That's it, tack again — the current under you runs my way, always has!"
7. "Four balls a broadside and the swell on my side — the Reef collects!"
8. "You sail like a man who's never been wrecked! I'll fix that education!"

**Defeat / striking colours:**
9. "Hold! Colours down, lads — she's beaten us fair on our own swell. Take your prize, Captain, and mind the weather going home. I mean that kindly. Mostly."
10. "Ha! Fifty years and the sea finally sends someone worth striking to. Log it proud — Old Coral struck, and the Reef pays what the diver owes."

**Victory over the player:**
11. "Easy now, easy — boats over, take them off before she settles. Nobody drowns today; the sea's share is cargo, not crew. You'll float again, Captain — and when you do, sail wider of the Reef."

## Portrait Continuity (saltroad-v4)

- **Approved brief:** id `pirate_old_coral` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768); the same id binds both Reef hulls in `ai_fleet.gd`.
- **Brief descriptors (approved):** sun-baked veteran South Seas buccaneer captain in his fifties at chest height; weathered dark-tanned skin; braided grey-streaked beard; salt-crusted open canvas vest and faded bandana; tough weathered grin; plain warm dark storm-grey ground; directional sunlight.
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): `saltroad style, <pure visual prose>, visible brushstrokes, painterly worked surface`; prompts are concrete visual prose only — no canon IDs, stats, or markdown; no anime, glossy 3D, fantasy glow, or cartoon-pirate clichés; chest/half portrait in weathered early-modern maritime attire.

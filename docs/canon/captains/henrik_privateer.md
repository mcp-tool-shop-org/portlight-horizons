# Henrik Lind — The Northern Privateer

> "Trade protects nothing. Guns protect trade. Mind the order of that." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `henrik_privateer`.

| Field | Value |
|---|---|
| id | `henrik_privateer` |
| Name — Title | Henrik Lind — The Northern Privateer |
| Home port | `stormwall` — Stormwall (North Atlantic) |
| Starting vessel | `trade_brigantine` — Trade Brigantine |
| Starting treasury | 650 silver |
| sell_bonus | 0.0 |
| buy_discount | 0.0 |
| lookout_mult | 1.05 |
| discovery_mult | 1.0 |
| combat_mult | 1.3 |
| morale_stability | 1.1 |
| pirate_stealth | 1.0 |
| portrait_id | `char_henrik_privateer` |

Exact JSON bio: *"Iron-jawed North Atlantic captain from Stormwall. +30% naval broadside & boarding prowess against corsairs."*

**Mechanical translation of non-neutral stats:**

- `combat_mult 1.3` → `get_combat_mult()` (`scripts/economy_manager.gd`) feeds `scripts/naval_duel.gd` twice: per-ball broadside damage (base 7.5 + 0.65 × guns, ×1.3 in `_fire_player_broadside()`) and boarding strength (crew × (0.55 + morale/200) + guns × 0.9, ×1.3 in `_attempt_boarding()`).
  Henrik hits 30% harder with iron and with steel.
- `morale_stability 1.1` → `get_morale_stability()`; morale losses divide by 1.1 and daily regen scales up in `ship_controller.consume_day_resources()` — a disciplined ship rattles slower.
- `lookout_mult 1.05` → `get_lookout_mult()`; spyglass charting radius 640 px × 1.05 = 672 px, hint range 6090 px — a watch-keeper's edge, nothing more.
- Selection card reads `Modifiers:  Sell +0% · Lookout 105% · Discovery 100% · Combat 130%`.

**Starting command** (`data/world_content.json` → `ships[]`, `trade_brigantine`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 6 | 80 t | 100 | 24 | 6 | 2 silver | `ship_brigantine` | 800 silver |

Day-one wage bill at full crew: ceil(24 × 0.25) + 2 = **8 silver/day** (`economy_manager.get_total_daily_wages()`). Six guns × 1.3 is already a serious broadside: his opening volley throws 3 balls at (7.5 + 6 × 0.65) × 1.3 ≈ **14.8 damage each** (`naval_duel._fire_player_broadside()`).

## 2. Biography `[invented]`

Stormwall is the fortress port guarding the northern straits — strict military inspections, granite quays, a sky the colour of gun-metal ([../regions.md](../regions.md)).
Henrik Lind was born inside its walls, son of a garrison gunner's mate and a sailmaker.
His lullabies were the evening gun and the whistle codes of the watch; the scar through his brow came at nine, from a parted hawser that killed the man standing next to him.
He learned then what he has repeated to every green hand since: the sea does not warn twice.

He went to sea in convoy escorts at fifteen, a powder-boy on the Stormwall–Thornport run, carrying timber and whale-oil south and tea north through fog like wet slate.
By twenty-five he was a sailing-master with a bosun's whistle of his own; by thirty he held a letter of marque — a privateer's commission from the Stormwall admiralty to take corsairs where the navy's frigates could not linger.

The commission has a name on it.
Years ago a sergeant of the Stormwall garrison mutinied aboard a prize crew, drowned his officers, and raised a wolf's-head flag — the man the straits now call Sergeant Kruze.
Henrik served in the squadron that failed to catch him, and he keeps the failure the way he keeps his whistle: close, polished, and used daily.
Every Iron Wolf hull he takes is a payment on that old debt.

For all the iron in his jaw, Lind is no berserker.
He fights like Stormwall itself — patiently, from prepared positions, with the weather gauge if it can possibly be had.
His crews eat before he does and are paid before he is, which is why they stand to the guns when other crews would strike.
He trades honestly and without talent, holds no margin tricks, and privately envies men like Conti the ease of it.
His brigantine's margins are vanilla; her broadsides are not.

## 3. Three-Act Narrative Arc

Fame thresholds per `economy_manager.get_rank_title()`: Apprentice Captain < 120 → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — Home Waters (Apprentice → Seasoned Skipper).** `[invented]` The Iron Wolves patrol Henrik's own strait — Kruze's brigantine works Stormwall ↔ Thornport (`scripts/ai_fleet.gd`, fleet specs).
  Early duels against the power-2 flagship pay 240 silver and 48 naval fame a time (`naval_duel._finish_duel()`: 110 + 65×P, fame 24×P), + 40 more silver when he boards — and Henrik always tries to board.
- **Act II — The Long Hunt (Chartered Factor).** `[invented]` The Black Flag Brig — the Wolves' power-3 southern raider on the Iron Point ↔ Crosswind Isle lane — proves Kruze's reach now spans three seas.
  Henrik follows, funding the hunt with weapons runs from Ironhaven to ports where they're scarce. `[proposal]` A bounty ledger at Guild desks (standing silver rewards per named corsair driven off) would formalize his privateer economy.
- **Act III — The Wolf Himself (Master Navigator → Grand Admiral).** `[invented]` With Tomasz Vane at the guns (combat stacked to 1.58) Henrik forces the duel he has rehearsed for a decade.
  Victory is not a sinking — it is bringing Kruze's battered navy greatcoat back through Stormwall's water-gate to the garrison that still remembers the mutiny.
  Whether the straits are safer afterward, or merely quieter, is the question the epilogue leaves on the quay.

## 4. Rivalries & Ties

- **Sergeant Kruze — Iron Wolves** ([../corsairs/pirate_sergeant_kruze.md](../corsairs/pirate_sergeant_kruze.md)): the defining rivalry.
  Kruze's flagship (brigantine hull, base_speed 96, power 2) patrols Stormwall ↔ Thornport — Henrik's birth waters; the Black Flag Brig (power 3) extends the feud south. `[invented]` Mutineer and commissioned hunter, two products of the same garrison.
- **Tomasz Vane** ([../mates/comp_tomasz.md](../mates/comp_tomasz.md)): Master Gunner, recruitable in North Atlantic and Mediterranean taverns; `combat_bonus 0.28` stacks Henrik to ×1.58 (`get_combat_mult()`). `[invented]` They served the same batteries; Vane calls Henrik "Whistles," the only man allowed to.
- **Old Henry** ([../mates/comp_old_henry.md](../mates/comp_old_henry.md)): `[invented]` the old sailmaster taught a teenage Lind to hand, reef and steer on the Thornport packet; aboard, his +12% speed turns Henrik's brigantine from fort into predator.
- **Lorenzo Conti** ([lorenzo_merchant.md](lorenzo_merchant.md)): `[invented]` mutual professional respect with zero overlap — Conti hires escorts, Henrik *is* one.
  They have a standing joke about merging and ruling the sea in a fortnight.
- **Vasco Duarte** ([vasco_smuggler.md](vasco_smuggler.md)): `[invented]` Henrik's commission says smugglers are not his business; his face says otherwise.
  Vasco stays out of the North Atlantic anyway.

### Recommended Officer Pairings `[proposal]`

- **Tomasz Vane** — combat 1.3 + 0.28 = **×1.58**: per-ball damage ≈ 18.0 with the starting six guns, and boarding strength to carry any power-2 deck on the first grapple.
- **Old Henry** — +12% speed closes chases; a privateer who cannot catch corsairs is a trade ship with opinions.
- **Dr. Willem Brandt** — stability 1.1 + 0.3 = 1.4: a crew that shrugs off blood and short rations. Note he recruits in West African/Mediterranean taverns, so the hunt must detour south to sign him.
- Tomasz and Old Henry both drink in North Atlantic taverns — Henrik's war band assembles in home waters for 420 silver in bonuses.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor:** "Stations. Stormwall gives no second salute — we leave on the gun and we come back worth the powder."
2. **Storm at sea:** "This? This is the strait saying good morning. Storm canvas up, guns double-lashed, and nobody walks the weather deck without a line."
3. **Charting a discovery:** "Log the bearing and sketch the headland. If we can find it again, we can defend it. That's what a discovery is."
4. **Market bargain:** "I don't haggle. State the price. If it's robbery I'll pay it once and never berth here again — your harbourmaster can weigh which costs more."
5. **Corsair parley (offering terms):** "Strike now and I'll land your crew unhurt at the next quay. Fight, and I will teach you what Stormwall teaches. You have until my glass turns."
6. **Corsair parley (refusing tribute):** "Toll? This strait already has a toll-keeper, wolf. You're speaking to him."
7. **Victory in a duel:** "Cease fire! Boats away — take her crew off before she settles. We sink ships, not sailors."
8. **Boarding call:** "Grapnels! Over the rail with me, Stormwall — whistle signals only, take the quarterdeck first!"
9. **After a loss:** "We were out-sailed, not out-fought. Patch the hull, learn the lesson, and we'll collect the interest later."
10. **Low morale:** "Hot food at eight bells and wages squared at Thornport, my word on it. Now show me a taut ship, because Kruze is watching for a slack one."
11. **In the tavern:** "One mug, no more — I keep my head clear in any port where wolves drink. Landlord, who's been asking after convoy times?"

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_henrik_privateer`, loaded from `res://assets/art/portraits/char_henrik_privateer.png` (`scripts/captain_select.gd`).
- **Approved art brief:** id `cap_henrik_privateer` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768) — `cap_` brief prefix vs `char_` game prefix is a recorded continuity fact.
- **Brief descriptors (approved):** iron-jawed North Atlantic male privateer captain in his late thirties at chest height; faint brow scar; dark tricorne hat; heavy brass-buttoned navy storm coat with upturned collar; brass bosun whistle on leather cord; steady fearless gaze; plain cool slate-grey studio ground; overcast light.
- **characters.md visual identity:** heavy tarred storm-coat with high upturned collar, scarred brow, weathered wind-swept hair, brass bosun's whistle ([../characters.md](../characters.md) §1). Note the brief adds the dark tricorne; both remain canon for the portrait.
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; prompts carry zero canon IDs/stats/markdown; no anime, no glossy 3D plastic, no cartoon-pirate clichés; chest/half portraits in weathered early-modern attire.

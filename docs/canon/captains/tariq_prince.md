# Tariq Al-Mansur — The Spice Factor

> "Haste is a tax the young pay gladly. I stopped paying it years ago." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `tariq_prince`.

| Field | Value |
|---|---|
| id | `tariq_prince` |
| Name — Title | Tariq Al-Mansur — The Spice Factor |
| Home port | `al_manar` — Al-Manar (Mediterranean) |
| Starting vessel | `merchant_galleon` — Merchant Galleon |
| Starting treasury | 900 silver |
| sell_bonus | 0.08 |
| buy_discount | 0.04 |
| lookout_mult | 1.0 |
| discovery_mult | 1.0 |
| combat_mult | 1.05 |
| morale_stability | 1.0 |
| pirate_stealth | 0.9 |
| portrait_id | `char_tariq_prince` |

Exact JSON bio: *"Dignified Levantine merchant prince of Al-Manar. Commands a massive Merchant Galleon and 900 silver from day one."*

**Mechanical translation of non-neutral stats:**

- `sell_bonus 0.08` → `get_sell_price_mult()` = 1.08 before mates (`scripts/economy_manager.gd`); `buy_discount 0.04` → `get_buy_price_mult()` = max(0.75, 0.96).
  Softer than Conti's spread, but applied across a galleon-sized hold.
- `combat_mult 1.05` → `get_combat_mult()`; +5% per-ball broadside damage and boarding strength in `scripts/naval_duel.gd` — house guards earn their bread.
- `pirate_stealth 0.9` → `get_pirate_spot_mult()`; corsairs spot him at 620 px × 0.9 = **558 px** (`ai_fleet.step_fleet()`), roughly −10% detection.
  A famous hull that nonetheless pays for discreet pilots.
- Richest start on the roster: 900 silver and the Merchant Galleon — the slowest, biggest, best-armed starting hull in the game; the price is laboured upwind sailing and an escape plan that must be written before the chase starts.
- Selection card reads `Modifiers:  Sell +8% · Lookout 100% · Discovery 100% · Combat 105%`.

**Starting command** (`data/world_content.json` → `ships[]`, `merchant_galleon`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 4 | 150 t | 160 | 40 | 12 | 3 silver | `ship_galleon` | 2200 silver |

Day-one wage bill at full crew: ceil(40 × 0.25) + 3 = **13 silver/day** (`economy_manager.get_total_daily_wages()`) — the costliest payroll on the roster, floated by the biggest hold. Twelve guns means a 6-ball player broadside volley (clamped maximum) in the duel arena.

## 2. Biography `[invented]`

Al-Manar is the ancient domed spice bazaar of the Mediterranean — arched covered markets, minarets over a stone quay, merchants bidding fiercely for grain and iron ([../regions.md](../regions.md) and the port registry).
The Khoury trade houses have weighed spice there for generations, and Tariq Al-Mansur was raised in their counting-rooms ([../characters.md](../characters.md) names him a merchant prince of the Khoury houses): a boy who learned pepper grades before letters and letters in four tongues before he was twelve.

He is called a prince, and lets the word work for him, but his royalty is of the ledger: factorship of the eastern trade passed to him not by blood alone but because, at twenty-six, he salvaged the houses' credit after a rival factor cornered that year's grain.
Tariq broke the corner without raising his voice — he simply knew, three weeks before anyone else, that the Ironhaven convoys would arrive early, and sold the rumour's fear back to the man who started it.

The Merchant Galleon he commands is a floating counting-house: 150 tons of hold, twelve guns, forty hands, and a silver-streaked factor on the quarterdeck who has never once been seen to run.
He pays the Crimson Tide's informants for silence and the harbour pilots for shadows — the −10% spot radius is purchased, not sailed.
When pirates do come alongside, they find the house guards drilled and the factor unhurried: a galleon that cannot flee learns to negotiate from behind twelve gunports.

What the bazaar does not see is the restlessness under the kaftan.
Tariq has read every rutter of the eastern route — Al-Manar to Jade Port, the Spice Carrack's old track — and he means to close his career not as the richest man on one sea, but as the factor who bound five seas into one exchange, with Al-Manar at its centre and his signature on the standard weights.

## 3. Three-Act Narrative Arc

Fame thresholds per `economy_manager.get_rank_title()`: Apprentice Captain < 120 → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — The Grain Road (Apprentice → Seasoned Skipper).** `[invented]` The galleon works the fat, short legs: Al-Manar spice west to Porto Novo, grain and iron back — straight across Scarlet Ana's patrol lane (Corsair's Rest ↔ Al-Manar, `scripts/ai_fleet.gd`).
  With 900 silver and a 150-ton hold, Tariq's problem is never margin; it is that a galleon at base speed 4 cannot out-tack a cutter at 104, so Act I is mastering sanctuary timing, wind gauge, and the paid blindness of his 0.9 spot multiplier.
- **Act II — The Eastern Ledger (Chartered Factor).** `[invented]` Tariq reopens the long route east — Al-Manar to Jade Port and Silk Haven — stacking three Guild contracts a voyage and seeding factors in every port.
  Nasser Haddad, a Khoury-trained supercargo, pushes his sell multiplier to 1.20. `[proposal]` A warehousing mechanic (buy low, store at a port, sell on a later call) would let the Spice Factor play the patient game he was written for.
- **Act III — The Peace of the Scales (Master Navigator → Grand Admiral).** `[invented]` Having out-earned every rival, Tariq attempts what no fleet has managed: buying the sea lanes safe.
  Tribute treaties with the Crimson Tide, chartered escorts from Henrik Lind, grain price floors for the ports that renounce the black market.
  The final reckoning is with Scarlet Ana herself — the one captain who will not sell him her flag, because what she wants, his ledgers cannot weigh.

## 4. Rivalries & Ties

- **Scarlet Ana — Crimson Tide** ([../corsairs/pirate_scarlet_ana.md](../corsairs/pirate_scarlet_ana.md)): her cutter hunts the Corsair's Rest ↔ Al-Manar lane — the approach to his own bazaar. `[invented]` They have parleyed thrice; each time she raised her price, and each time he paid it with a compliment sharp enough to draw blood.
- **Lorenzo Conti** ([lorenzo_merchant.md](lorenzo_merchant.md)): the Grain Road rival. `[invented]` Tariq regards Conti as the finest small-margin man alive — "a jeweller," he says, "where I am an architect." They bid against each other at Porto Novo and dine together afterward, splitting the bill to the copper.
- **Nasser Haddad** ([../mates/comp_nasser.md](../mates/comp_nasser.md)): `[invented]` trained in the Khoury counting-rooms; recruiting him is less a hire than a homecoming, and his +12% sell bonus stacks the house's edge to 1.20.
- **Ernst Vermeer** ([ernst_scholar.md](ernst_scholar.md)): `[invented]` Tariq part-funded the hydrographer's monsoon tables purely to shave four days off the Jade Port run; Vermeer has never learned that the stipend's "anonymous patron" signs in ochre ink.
- **Vasco Duarte** ([vasco_smuggler.md](vasco_smuggler.md)): `[invented]` the factor officially deplores smuggling and unofficially knows the rum-runner's schedule to the tide, because knowing is cheaper than guessing.

### Recommended Officer Pairings `[proposal]`

- **Nasser Haddad** — sell multiplier 1.08 + 0.12 = **×1.20** across a 150-ton hold: the single most profitable signature on the Salt Road.
- **Tomasz Vane** — combat 1.05 + 0.28 = ×1.33 behind twelve guns; the galleon stops negotiating and starts dictating.
- **Old Henry** — +12% of a slow hull is still the cheapest speed a galleon will ever buy.
- All three recruit in Mediterranean taverns; with 900 starting silver, Tariq is the one captain who can plausibly sign two officers before his first cargo clears the bazaar.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor:** "Cast off with dignity — a galleon leaves harbour the way a judge enters court. Let the small hulls scurry."
2. **Storm at sea:** "Shorten sail and bear away. We are forty men and a thousand promises; the storm may have the schedule, never the ship."
3. **Charting a discovery:** "Enter it in the log with the hour and the light. Wonders appreciate, gentlemen — the Guild pays today, the story pays forever."
4. **Market bargain (buying):** "Your price assumes I need this cargo. Walk with me to the window — count the sails inbound — and tell me again what need looks like."
5. **Market bargain (selling):** "Eight parts in a hundred above the board price, friend. Not greed — reputation. You are buying the Khoury seal on every sack."
6. **Corsair parley:** "Come aboard under truce and drink coffee. You may leave with a toll and my respect, or with twelve broadsides and neither. The coffee is excellent."
7. **Victory in a duel:** "Hold your fire — she has struck. Take their wounded aboard and weigh their cargo honestly. Even a defeated account must balance."
8. **After a loss:** "We lost the hold, not the house. Note the cost, pay the crew, and remember the lesson was bought at full price."
9. **Low morale:** "Tonight, the good dates and the last of the sweet wine. A man who sails for the Khoury houses dines like one — even on a bad sea."
10. **In the tavern:** "The round is mine. Drink, and let your tongues loosen about harbour prices — generosity is the cheapest intelligence I buy."
11. **On his slow hull:** "Fast ships flee trouble. Mine persuades trouble to reconsider. Twelve guns is a form of eloquence."

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_tariq_prince`, loaded from `res://assets/art/portraits/char_tariq_prince.png` (`scripts/captain_select.gd`).
- **Approved art brief:** id `cap_tariq_prince` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768) — `cap_` brief prefix vs `char_` game prefix, a recorded continuity fact.
- **Brief descriptors (approved):** dignified middle-aged Levantine spice merchant captain at chest height; neatly trimmed silver-streaked beard; ochre and deep burgundy woven wool kaftan coat over pale linen collar; shrewd warm eyes; plain warm parchment-grey studio ground; soft directional daylight.
- **characters.md visual identity:** ochre-and-burgundy woven kaftan coat, silver-streaked beard, shrewd warm gaze ([../characters.md](../characters.md) §1).
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; prompts are concrete visual prose only — no canon IDs, stats, or markdown; hard bans on anime, glossy 3D, fantasy glow, cartoon-pirate clichés; chest/half portraits in weathered early-modern attire.

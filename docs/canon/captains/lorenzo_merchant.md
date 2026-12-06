# Lorenzo Conti — The Guild Merchant

> "A cargo is a promise with a weight in tons. I keep my promises." `[invented]`

## 1. Charter Block (ground truth)

Source: `data/world_content.json` → `captains[]`, id `lorenzo_merchant`.

| Field | Value |
|---|---|
| id | `lorenzo_merchant` |
| Name — Title | Lorenzo Conti — The Guild Merchant |
| Home port | `porto_novo` — Porto Novo (Mediterranean) |
| Starting vessel | `trade_brigantine` — Trade Brigantine |
| Starting treasury | 750 silver |
| sell_bonus | 0.1 |
| buy_discount | 0.05 |
| lookout_mult | 1.0 |
| discovery_mult | 1.0 |
| combat_mult | 1.0 |
| morale_stability | 1.0 |
| pirate_stealth | 1.0 |
| portrait_id | `char_lorenzo_merchant` |

Exact JSON bio: *"Sharp-eyed Mediterranean merchant captain from Porto Novo. Commands +10% sell margins, -5% buy costs, and 750 silver."*

**Mechanical translation of non-neutral stats:**

- `sell_bonus 0.1` → `get_sell_price_mult()` returns 1.10 before mates (`scripts/economy_manager.gd`); every unit Lorenzo sells pays 10% over the fair market curve.
- `buy_discount 0.05` → `get_buy_price_mult()` = max(0.75, 1 − 0.05) = **0.95**; every unit bought costs 5% less.
- Everything else sits at the neutral 1.0 baseline — the selection card (`scripts/captain_select.gd`) reads `Modifiers:  Sell +10% · Lookout 100% · Discovery 100% · Combat 100%`.

**Starting command** (`data/world_content.json` → `ships[]`, `trade_brigantine`):

| Speed | Cargo | Hull | Crew | Guns | Ship daily wage | Sprite | List price |
|---|---|---|---|---|---|---|---|
| 6 | 80 t | 100 | 24 | 6 | 2 silver | `ship_brigantine` | 800 silver |

Day-one wage bill at full crew: ceil(24 × 0.25) + 2 = **8 silver/day** (`economy_manager.get_total_daily_wages()`) — comfortably covered by a single grain run's margin.

## 2. Biography `[invented]`

Lorenzo Conti was born over a chandlery on the grain quay of Porto Novo, the bustling harbour city that [../regions.md](../regions.md) paints in warm-ochre limewash and terracotta — a port where, as the harbour registry puts it, grain ships fill the docks.
His father weighed sacks for the Merchant Guild; his mother kept the chandlery's books in a hand so small and exact that Guild clerks paid to copy her ledger style.
Lorenzo learned both trades before he learned to swim: the heft of honest cargo, and the arithmetic hiding inside it.

At fourteen he was a tally-boy on the weighbridge, calling out hundredweights of wheat while factors argued over scarcity and spread.
At nineteen he was a supercargo on the Porto Novo–Al-Manar grain run, the oldest exchange on the Salt Road, carrying Mediterranean wheat east to the domed spice bazaar and bidding iron and spice back west.
There he watched a senior factor lose a season's profit by flooding a market with one over-eager sale, and he quietly wrote the lesson into his book: *the second fifty tons are never worth what the first fifty were.*

His brigantine came the hard way.
When a Guild convoy's lead ship ran aground off the limestone headlands, Lorenzo — then a junior charter clerk — bought the stranded grain at salvage price on his own signature, hired lighters out of his own purse, and had it dockside in Porto Novo before the price broke.
The Guild censured him for exceeding his warrant, then paid him his margin, then offered him a captaincy.
He named no ship after himself; he says a vessel should be named for what she carries, not who commands her.

Now in his mid-thirties, Conti is the Guild's favourite kind of captain: unromantic, punctual, and profitable.
He carries no grudge against corsairs — "a storm with a flag," he calls them — but he routes around Corsair's Rest the way a careful man routes around a tavern brawl.
His coin pouch, worn smooth at the drawstring, was his father's; he has never once let it sit empty overnight.

## 3. Three-Act Narrative Arc

Fame rank thresholds are ground truth from `economy_manager.get_rank_title()`: Apprentice Captain < 120 total fame → Seasoned Skipper 120+ → Chartered Factor 350+ → Master Navigator 700+ → Grand Admiral of the Salt Road 1200+.

- **Act I — The Weighbridge Captain (Apprentice Captain → Seasoned Skipper).** `[invented]` Lorenzo works the home triangle — Porto Novo grain to Al-Manar, Al-Manar spice west — stacking Guild delivery contracts (max 3 active, `accept_contract()`) and letting his +10%/−5% margins compound.
  The Crimson Tide's patrol lane (Corsair's Rest ↔ Al-Manar, `scripts/ai_fleet.gd`) shadows his best route; Act I is learning to read the crimson pennant and sail wide.
- **Act II — The Chartered Factor (350+ fame).** `[invented]` With a Merchant Galleon-class hold financed from grain margins, Lorenzo pushes the long legs: iron west out of Ironhaven, silk and porcelain back from Jade Port.
  A string of fulfilled contracts makes him the Guild's instrument against price-gouging factors `[proposal]` — a reputation system where repeated deliveries to one port soften its spread would give this act mechanical teeth.
- **Act III — Grand Admiral of the Salt Road (1200+ fame).** `[invented]` The merchant who never wanted a fight finds that commerce at his scale *is* the fight: Scarlet Ana names his convoys by his pennant, and Lorenzo must finally decide whether to buy her off, out-sail her, or hire gunners and end the Crimson Tide's grip on the Grain Road.
  His last ledger line is the one he cannot price: what Porto Novo owes the boy from the chandlery, paid back as a grain exchange that never again fears a crimson sail.

## 4. Rivalries & Ties

Grounded overlaps:

- **Scarlet Ana — Crimson Tide** ([../corsairs/pirate_scarlet_ana.md](../corsairs/pirate_scarlet_ana.md)): her flagship patrols Corsair's Rest ↔ Al-Manar (`scripts/ai_fleet.gd`, fleet specs) — squarely across Lorenzo's founding grain run.
- **Tariq Al-Mansur** ([tariq_prince.md](tariq_prince.md)): both ply the Grain Road between Porto Novo and Al-Manar; Tariq sells what Lorenzo ships. `[invented]` Their rivalry is courteous and total — each believes the other overpays for safety: Tariq buys escorts, Lorenzo buys speed and timing.
- **Nasser Haddad** ([../mates/comp_nasser.md](../mates/comp_nasser.md)): the Supercargo recruits in Mediterranean taverns and stacks +12% onto Lorenzo's sell multiplier (`get_sell_price_mult()`) — mechanically his perfect officer. `[invented]` Lorenzo calls him "the only man whose arithmetic I check twice, out of admiration."
- **Vasco Duarte** ([vasco_smuggler.md](vasco_smuggler.md)): `[invented]` Lorenzo refuses manifest fraud but quietly buys Vasco's harbour gossip; each considers the other half of an honest man.
- **Mateo Vale** ([joao_navigator.md](joao_navigator.md)): `[invented]` Lorenzo funded one of Vale's survey legs for exclusive first copies of corrected charts — the cheapest insurance he ever bought.

### Recommended Officer Pairings `[proposal]`

- **Nasser Haddad** — sell multiplier 1.10 + 0.12 = **×1.22**; the purest amplifier of Lorenzo's whole game.
- **Old Henry** — +12% hull speed turns the Porto Novo ↔ Al-Manar grain circuit measurably tighter per season.
- **Diogo Mendes** — +18% storm resist insures the cargo that *is* Lorenzo's margin.
- All three drink in Mediterranean taverns — Lorenzo can assemble his full counting-house without leaving home waters (`get_tavern_mates_for_port()`), for 610 silver in signing bonuses and a 22 silver/day wage bill.

## 5. Voice Sheet `[invented]`

1. **Weighing anchor:** "Manifests signed, hatches battened. Porto Novo keeps our names in the ledger — let's go make them worth reading."
2. **Storm at sea:** "Reef the canvas and lash the grain — wet wheat is a loss, drowned crew is a bankruptcy. Move!"
3. **Charting a discovery:** "Mark it in the log and mark it true. The Guild pays for wonders, but only the ones we can find twice."
4. **Market bargain (buying):** "Your scarcity is three days old, friend. I can see the relief convoy from your own window. Shall we try that price again?"
5. **Market bargain (selling):** "First fifty tons at the board price. The next fifty — well, that depends how much you still like bread."
6. **Corsair parley:** "I'll not insult you with heroics. Here is what the cargo is worth, here is what my hull is worth, and here is why chasing me costs you more than both."
7. **Victory in a duel:** "Strike your colours and keep your lives. I'm a merchant — even victory has to balance."
8. **After a loss:** "Note it down: cargo lost, lesson purchased. We do not pay for the same lesson twice."
9. **Low morale:** "Double rations tonight and wages squared at the next quay. A crew is credit, and I do not default."
10. **In the tavern:** "A round for the house — and whoever tells me what Al-Manar is paying for iron drinks twice."
11. **Sighting the crimson pennant:** "That's Ana's cutter. Helm two points off the wind; we'll sell her nothing today, least of all ourselves."

## 6. saltroad-v4 Portrait Continuity

- **Game asset:** `portrait_id: char_lorenzo_merchant`, loaded from `res://assets/art/portraits/char_lorenzo_merchant.png` by `scripts/captain_select.gd` (`_load_art`).
- **Approved art brief:** id `cap_lorenzo_merchant` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`, 768×768). **Continuity fact:** the brief prefix is `cap_` while game data uses `char_` — both refer to the same canonical portrait.
- **Brief descriptors (approved):** sharp-eyed Italian Mediterranean male merchant captain in his mid-thirties at chest height; weathered warm tanned skin; neatly trimmed dark beard; heavy dark wool sea coat over cream linen shirt; leather coin pouch; calm appraising gaze; plain warm grey studio ground; overcast harbour daylight.
- **characters.md visual identity:** trimmed dark beard, heavy dark wool coat over cream linen collar, leather coin pouch, calm appraising gaze ([../characters.md](../characters.md) §1).
- **BIBLE rules in force** ([../BIBLE.md](../BIBLE.md)): generation formula `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`; prompts are 100% concrete visual prose — never canon IDs, stats, or markdown; no anime, no glossy 3D, no cartoon-pirate clichés; chest/half portraits keep weathered early-modern maritime attire.

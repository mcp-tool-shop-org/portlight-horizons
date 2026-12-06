# Nasser Haddad — Supercargo

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_nasser` |
| Name | Nasser Haddad |
| Role | Supercargo |
| Regions (tavern appearance) | Mediterranean, East Indies |
| Hire cost (one-time signing bonus) | 220 silver |
| Daily wage | 5 silver |
| speed_bonus | 0.0 |
| sell_bonus | 0.12 |
| lookout_bonus | 0.0 |
| storm_resist | 0.0 |
| combat_bonus | 0.0 |
| morale_bonus | 0.0 |
| stealth_bonus | 0.0 |
| portrait_id | `comp_nasser` |

Exact JSON bio: *"Quick-witted Levantine bookkeeper. Negotiates +12% higher sell prices at every port exchange."*

**Mechanical translation:** `sell_bonus 0.12` stacks additively into `get_sell_price_mult()` (`scripts/economy_manager.gd`) — with a neutral captain, every unit sold pays ×1.12; under Lorenzo Conti it compounds to ×1.22, under Tariq Al-Mansur ×1.20. The bonus is applied inside `_slot_sell_price()` on each unit, so it also raises the FIFO anti-arbitrage cap's headroom on legitimate routes. Appears only in Mediterranean and East Indies taverns; 220 silver to sign, 5 silver/day thereafter (`get_total_daily_wages()`).

## Tavern Recruitment Vignette `[invented]`

In Al-Manar the tavern is less a room than a shaded ledge of the bazaar: arches of warm sandstone, copper lamps, the spice-dust light of late afternoon coming through hung carpets ([../regions.md](../regions.md), Mediterranean).
Nasser Haddad holds his corner like a stall — tiny cups of coffee, a wax tablet, and three separate conversations in two languages, all of which he is winning.

He clocks your flagship before you reach his table.
"Captain of the vessel at the third berth — sit, sit.
I took the liberty of learning your draught and your last three cargoes.
Professional habit.
Terrible manners.
Coffee?"

The pitch takes exactly as long as the cup.
He was raised in the counting-rooms of the great Al-Manar houses — he will not say which, and the omission is its own letter of reference — and he can tell you from memory what grain fetched in Porto Novo any week this year, what the kilns at Jade Port pay for iron when the monsoon is late, and precisely how much a harbour factor pads his scales when a captain looks hurried.
"Twelve parts in a hundred, captain.
That is what the hurry is costing you.
I remove the hurry."

He turns the wax tablet around: the figure 220 written neat, and under it, 5.
"The first number buys my books and my loyalty — both are in order.
The second keeps them.
You will make it back," he smiles, entirely sincere, "before you have finished regretting it."

## Shipboard Banter `[invented]`

1. (Ledgers) "Captain, the hold manifest and my ledger disagree by one cask of rum. The ledger is never wrong, so I have opened an investigation and several conversations."
2. (Before making port) "Give me ten minutes ashore before you open the hatches. Prices soften wonderfully when they think we are in no hurry to sell."
3. (On the market) "Scarcity is theatre, captain. The factor sighs, I sigh deeper. He mentions pirates, I mention warehouses. Then we trade like honest men."
4. (To Old Henry) "Master sailmaster, every knot you add puts my cargo to market a day fresher. I have calculated your worth to the copper and it embarrasses us both, so I will say nothing."
5. (Storm) "I have wrapped the silk in oilcloth twice and my books three times. The sea may have the deck; the margin stays dry."
6. (On wages) "Yes, I cost five a day. A bad sale costs fifty and has the decency to happen only once — I prevent several per port."
7. (Tavern rumor) "The whisper in that taproom was worth more than the round it cost. Sailors tell a bookkeeper everything, provided he buys and never writes while they watch."
8. (To the captain, quietly) "A principle, captain: we sell into want, never into friendship. Friends buy at the fair price — that is how you keep the friends *and* the principle."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_nasser` matches the approved brief id `comp_nasser` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`) — mate ids are identical across game data and briefs.
- **Brief descriptors (approved):** quick-witted Levantine male supercargo in his thirties at chest height; neatly trimmed dark beard; dark wool waistcoat over cream linen collar; sharp calculating eyes; plain warm parchment-grey ground; afternoon daylight.
- **characters.md visual identity:** quick-witted Levantine bookkeeper in ochre-trimmed wool vest ([../characters.md](../characters.md) §3). Note the brief renders the vest as a dark wool waistcoat over cream linen; both describe the same approved portrait.
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): generation formula with pure visual prose; no canon IDs or stats in prompts; weathered early-modern attire; no anime/3D/cartoon-pirate.

# Merchant Guild Contracts — Template Canon & Live Rules

- **Status:** Canonical. All 24 templates verbatim from `data/world_content.json` → `contracts[]`; live behavior verified against `scripts/economy_manager.gd` (`_generate_port_contracts()`, `get_available_contracts()`, `accept_contract()`, `turn_in_contract()`, `tick_daily_markets()`).
- **See also:** [Trade Economy](./README.md) · [Goods Almanac](./goods.md) · [Fleet Canon](../ships/README.md)

> **⚠ Data-vs-code divergence (read first):** every template carries authored `reward_per_unit` and `deadline_days` fields, but the current generator **does not read them**. Live rewards derive from the good's `base_price` and the actual sailing distance; live deadlines derive from distance alone (§ Live Generation). The authored values are kept below as designer reference — treat them as the templates' *intended* price ladder, not the paid one. `[proposal]` A future pass could reconcile them by seeding `reward_per_unit` into the live formula.

Columns marked **†** are those authored-but-unread reference fields. `qty` is `quantity_min–quantity_max` (live quantity rolls uniformly in this range). Empty **Destinations** = any port anywhere (except the origin).

---

## Family: `procurement` (5 templates)

Staple logistics — the Guild's bread and butter. Single-good hauls to regions that structurally lack the good.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `proc_grain_feed` | Grain for {destination} | grain | 8–20 | 16 | 30 | 25 | East Indies, West Africa, South Seas |
| `proc_timber_shipyard` | Timber for {destination} shipyard | timber | 10–25 | 22 | 40 | 30 | East Indies, South Seas |
| `proc_iron_forge` | Iron for {destination} | iron | 6–15 | 30 | 35 | 28 | Mediterranean, East Indies |
| `proc_medicines_relief` | Medicines for {destination} | medicines | 5–12 | 42 | 50 | 22 | West Africa, South Seas, East Indies |
| `proc_weapons_garrison` | Weapons for {destination} garrison | weapons | 4–10 | 55 | 60 | 25 | North Atlantic, South Seas |

- `proc_grain_feed` — "A port needs grain shipments to feed its population."
  > "The granaries are nearly empty. Without this shipment, the city faces a hungry winter."
- `proc_timber_shipyard` — "A shipyard needs timber to fill construction orders."
- `proc_iron_forge` — "Forges and workshops need iron ore delivered."
- `proc_medicines_relief` — "A port urgently needs medical supplies."
  > "The fever wards are full. Healers work without rest. Every crate of medicine is a life saved."
- `proc_weapons_garrison` — "A military outpost needs arms delivered. Discretion optional."
  > "The fortress needs arms. Don't ask what they're for. The garrison pays well and asks no questions."

## Family: `shortage` (3 templates)

Urgency freight — larger quantities, tighter authored deadlines, open or northern destinations.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `short_grain_famine` | Famine relief: grain to {destination} | grain | 12–30 | 24 | 60 | 18 | *(any)* |
| `short_rum_drought` | Rum drought at {destination} | rum | 8–18 | 28 | 45 | 20 | *(any)* |
| `short_tea_crisis` | Tea shortage at {destination} | tea | 6–15 | 50 | 55 | 20 | North Atlantic, Mediterranean |

- `short_grain_famine` — "Stocks are critically low. Urgent grain delivery needed."
- `short_rum_drought` — "The port's rum stocks are dangerously low. Sailors are restless."
- `short_tea_crisis` — "Tea supplies have dried up. The population demands resupply."

## Family: `luxury_discreet` (4 templates)

Quiet money for quiet captains — small parcels of the four great luxuries, any destination.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `lux_silk_collector` | Silk for a private buyer at {destination} | silk | 4–10 | 90 | 80 | 22 | *(any)* |
| `lux_porcelain_estate` | Porcelain for {destination} estate | porcelain | 3–8 | 80 | 70 | 25 | *(any)* |
| `lux_spice_monopolist` | Spice consignment for {destination} | spice | 5–12 | 75 | 90 | 20 | *(any)* |
| `lux_pearls_crown` | Pearls for a royal court at {destination} | pearls | 3–6 | 120 | 100 | 25 | *(any)* |

- `lux_silk_collector` — "A wealthy collector wants silk delivered quietly."
  > "The governor's daughter is to be married. Only the finest silk will do. Speak of this to no one."
- `lux_porcelain_estate` — "A noble estate requires fine porcelain. Discretion expected."
- `lux_spice_monopolist` — "A spice monopolist needs off-the-books supply. High scrutiny."
  > "The Spice Lords control every legal channel. This shipment goes around them. They will not be pleased."
- `lux_pearls_crown` — "A crowned head seeks the finest pearls. The reward is as magnificent as the risk."
  > "These pearls will adorn a crown. The divers who found them will never know. That is the way of kings."

## Family: `return_freight` (3 templates)

Backhaul economics — move regional surpluses toward the manufacturing seas so your homeward leg isn't empty.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `ret_cotton_return` | Return freight: cotton to {destination} | cotton | 10–22 | 18 | 0 | 20 | Mediterranean, East Indies, North Atlantic |
| `ret_spice_restock` | Spice restock run to {destination} | spice | 5–12 | 60 | 50 | 25 | Mediterranean, West Africa, North Atlantic |
| `ret_dyes_textile` | Dyes for {destination} textile mills | dyes | 8–18 | 28 | 35 | 22 | Mediterranean, North Atlantic |

- `ret_cotton_return` — "Cotton surplus needs to move. Pays for the backhaul." (The only template with **zero** bonus reward.)
- `ret_spice_restock` — "A merchant house needs spice moved from origin stockpile."
- `ret_dyes_textile` — "Textile manufacturers need dyes from the African coast."

## Family: `circuit` (3 templates)

Route-proving expeditions — the Guild pays you to demonstrate an inter-sea loop; authored deadlines are the longest in the book.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `circ_med_africa` | Trade circuit: {good} to {destination} | grain, timber, iron | 10–20 | 25 | 80 | 35 | West Africa |
| `circ_indies_loop` | Eastern circuit: {good} to {destination} | silk, porcelain, spice | 5–12 | 70 | 100 | 40 | Mediterranean, West Africa |
| `circ_south_seas` | South Seas expedition: {good} to {destination} | pearls, medicines, tobacco | 4–10 | 85 | 120 | 45 | Mediterranean, North Atlantic |

- `circ_med_africa` — "Complete a Mediterranean-West Africa trade loop. Deliver goods to prove the route."
- `circ_indies_loop` — "Prove the East Indies trade route with a delivery run."
- `circ_south_seas` — "Blaze a trade route to the South Seas. Few have returned with profit."
  > "The South Seas are uncharted profit. Bring back their treasures and your name will be legend."

## Family: `reputation_charter` (2 templates)

Prestige freight for established names — premium goods pools and the heaviest authored bonuses outside smuggling.

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `rep_charter_luxury` | Charter: {good} to {destination} | silk, porcelain, spice, pearls | 8–15 | 85 | 120 | 30 | *(any)* |
| `rep_charter_atlantic` | Atlantic charter: {good} to {destination} | weapons, tea, iron | 6–12 | 65 | 80 | 28 | North Atlantic, Mediterranean |

- `rep_charter_luxury` — "A premium charter for an established captain. Trust and standing required."
  > "The Exchange Guild only charters captains they trust absolutely. This contract is a mark of honor."
- `rep_charter_atlantic` — "A prestigious North Atlantic trade charter. Only for captains of proven reputation."

## Family: `smuggling` (4 templates)

The black ledger — contraband and grey cargo at the highest authored rates in the book. Sourcing runs through the two black-market ports (see the contraband section of the [Goods Almanac](./goods.md)).

| id | title_pattern | goods_pool | qty | reward/unit † | bonus | deadline † | Destinations |
|---|---|---|---|---|---|---|---|
| `smug_opium_run` | Opium run to {destination} | opium | 3–8 | 150 | 120 | 35 | Mediterranean, North Atlantic, East Indies |
| `smug_powder_delivery` | Black powder for {destination} | black_powder | 4–10 | 100 | 80 | 25 | South Seas, West Africa, East Indies, Mediterranean |
| `smug_fence_the_take` | Fence stolen goods at {destination} | stolen_cargo | 5–15 | 60 | 40 | 20 | *(any)* |
| `smug_faction_supply` | Faction supply: {good} to {destination} | weapons, rum | 6–12 | 80 | 60 | 30 | *(any)* |

- `smug_opium_run` — "The Syndicate needs opium moved from Spice Narrows. Inspection means prison. Success means fortune."
  > "The Monsoon Syndicate controls every pipe of opium east of Crosswind Isle. This shipment goes west. Don't get caught."
- `smug_powder_delivery` — "Military-grade powder, no questions asked. Deliver to the specified port before the garrison gets suspicious."
  > "Someone needs powder and they need it quiet. The fewer questions you ask, the higher you get paid."
- `smug_fence_the_take` — "Liberated cargo needs a buyer. Move it to a black market port and make it disappear."
  > "The Brotherhood took a merchant's cargo last week. Now it needs to vanish. That's where you come in."
- `smug_faction_supply` — "A pirate faction needs weapons and rum delivered to their territory. Official channels won't touch this."
  > "The faction that controls these waters needs resupply. Help them, and you'll have friends where others have enemies."

---

## Live Generation & Completion Rules

From `scripts/economy_manager.gd`, stated exactly:

1. **Offer board:** every port's guild desk shows **4 contracts** (`_generate_port_contracts()`), cached and re-rolled every **6 days** (`get_available_contracts()`), from a deterministic seed `hash(port_id) ^ (day ÷ 6 × 7919)` — the same port in the same 6-day window always rolls the same board.
2. **Template & good:** template drawn uniformly from all 24; the good drawn uniformly from its `goods_pool` (unknown ids fall back to grain).
3. **Destination:** a port drawn from the template's `destination_regions` (never the origin port); if the filter leaves nothing, any other port qualifies. Empty list = any port anywhere.
4. **Quantity:** uniform in `[quantity_min, quantity_max]`.
5. **Live reward** = `round(qty × good base_price × (1.28 + 0.35 × dist_mult)) + bonus_reward`, with `dist_mult = clamp(distance / 5200, 0.75, 2.2)` over the straight-line town-to-town distance in world pixels. Effective pay runs ≈ 1.54× to 2.05× base price per unit, plus the flat bonus.
6. **Live deadline** = `max(16, round(distance / 360) + 14)` days. Given the world layout (closest pair of towns ≈ 2,200 px, farthest ≈ 21,100 px), live deadlines span roughly **20 to 73 days** — generous at every range.
7. **Title placeholders:** `{destination}`, `{good}`, `{origin}`, and `{source}` are all substituted (`{origin}`/`{source}` map to the origin port's name; no authored title currently uses them).
8. **Acceptance:** at most **3 active** contracts (`accept_contract()`); an accepted offer leaves the port's board until the next re-roll.
9. **Delivery:** turn in **at the destination port only**, with the full quantity in the hold; cargo is consumed FIFO from your lots (`turn_in_contract()`). Payout = reward silver + **trade fame = max(12, reward ÷ 35)** (integer division).
10. **Expiry:** past `deadline_day`, the daily tick drops the contract with an alert (`tick_daily_markets()`). There is no silver or fame penalty — only the lost work and whatever cargo you staged for it.

### Additional data-vs-code footnotes

- **`reward_per_unit` / `deadline_days` are not read** by the generator (see the banner note at the top). Comparing the two ladders: authored rates roughly track 1.3–1.8× base price, while the live formula pays 1.54–2.05× base price plus bonus — live contracts generally pay *better* than the authored reference, especially at long range.
- **Flavor display:** the live contract stores `cultural_flavor` with `description` only as a *missing-key* fallback — and since every authored template includes the key (sometimes empty), templates with empty flavor show **no** flavor text in play rather than their description.
- **`smug_fence_the_take`** says "move it to a black market port," but its `destination_regions` is empty — the live generator can legally send stolen cargo to any harbour in the world, fortress ports included.

### Worked examples (computed with the live formulas)

| Origin → Destination | Template / good | Qty | Distance | dist_mult | Live reward | Live deadline | Fame |
|---|---|---|---|---|---|---|---|
| Porto Novo → Al-Manar | `short_grain_famine`, grain | 20 | ≈ 2,513 px | 0.75 (floor) | **430** | 21 d | 12 |
| Corsair's Rest → Spice Narrows | `smug_opium_run`, opium | 6 | ≈ 7,879 px | 1.515 | **1,043** | 36 d | 29 |
| Ironhaven → Jade Port | `proc_iron_forge`, iron | 10 | ≈ 12,817 px | 2.2 (cap) | **548** | 50 d | 15 |
| Jade Port → Porto Novo | `circ_indies_loop`, silk | 8 | ≈ 6,843 px | 1.316 | **1,075** | 33 d | 30 |

---

## Contract Strategy by Career Stage `[proposal]`

- **Apprentice (Coastal Sloop / Swift Cutter).** Work `procurement` and `shortage` boards on short legs: the 0.75 distance floor means a nearby delivery still pays 1.54× base price, and small quantities fit a 30–50 t hold. Favor high base-price goods — a 10-crate medicines relief beats a 20-sack grain run for the same tonnage. Fame floor of 12 per contract makes even cheap deliveries efficient rank progress toward Seasoned Skipper (120).
- **Journeyman (Trade Brigantine).** Chain `return_freight` and `luxury_discreet` into your corridor runs from the [Goods Almanac](./goods.md): haul your own silk westbound on The Northern Passage, and let a silk-collector charter ride along as guaranteed margin on the same leg. With 3 active slots, stack two contracts sharing one destination region and fill the rest of the hold with speculative cargo.
- **Master (Merchant Galleon).** The 2.2 distance cap is your business model: `circuit`, `reputation_charter`, and `smuggling` boards at maximum range pay ~2.05× base price plus the largest bonuses (100–120). An opium run or luxury charter across the world clears four figures in one landing, and the ≥ 50-day deadlines are trivial for a hull with 42+ days of stores.
- **Board shopping.** Boards re-roll every 6 days per port — if an offer board is poor, trade elsewhere and return; if it's rich, remember that accepting removes the offer, so take the best before sailing. And buy the contract good *at the origin* only when the origin exports it cheap; otherwise source it at a CHEAP EXPORT port en route — the Guild only checks your hold at the destination.

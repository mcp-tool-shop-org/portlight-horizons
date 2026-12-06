# Al-Manar — the Spice Beacon of the Ancient Shore

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `al_manar` |
| name | Al-Manar |
| region | Mediterranean |
| map_x | 24 |
| map_y | 6 |
| port_fee | 8 |
| provision_cost | 3 |
| repair_cost | 4 |
| crew_cost | 6 |
| features | — |
| chart u/v (world_map_data.gd) | 0.505 / 0.170 |

> **Description (verbatim):** "Ancient port famed for its spice markets. Merchants bid fiercely for grain and iron."

## 1. Harbour Architecture & Salt Road Visual Grammar

Al-Manar meets the sea as an ancient sandstone spice port glowing in golden afternoon light: long, low domed bazaar arches rise rank upon rank behind a busy stone quay, the covered markets of the regional canon crowned here and there by slender minarets. The whole city reads as one warm material — sun-cut sandstone — worked over centuries until its edges have gone soft.

The quay itself is a theatre of woven saffron and terracotta canvas awnings stretched over spice stalls, their colours doubled in the clear turquoise water below. Lateen-rigged dhows moor stern-to along the wharf, sails furled on their long yards, while porters thread between sacks whose scent carries past the breakwater. The warm raking Mediterranean sun drops long violet shadows from every arch and awning pole.

Inside the domed bazaar the light falls in dusty shafts through roof oculi, striping the spice mounds — ochre turmeric, rust cinnamon, green cardamom — like a painter's loaded palette; brass scale-pans flash in the gloom at every stall `[invented]`.

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Spice | 30 | 25 | 2.5 | 1.5 | 0.15 |
| Silk | 8 | 10 | 1.0 | 0.9 | 0.15 |
| Grain | 10 | 15 | 1.5 | 0.5 | 0.15 |
| Porcelain | 5 | 8 | 0.8 | 0.55 | 0.15 |
| Rum | 12 | 15 | 1.0 | 0.7 | 0.15 |
| Tea | 6 | 8 | 0.8 | 0.6 | 0.15 |
| Medicines | 10 | 12 | 1.0 | 1.1 | 0.15 |
| Iron Ore | 5 | 8 | 0.8 | 0.55 | 0.15 |
| Pelts | 5 | 8 | 0.8 | 0.7 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Spice (1.5), Medicines (1.1)

**Scarce / Import (affinity ≤ 0.7):** Grain (0.5), Porcelain (0.55), Rum (0.7), Tea (0.6), Iron Ore (0.55), Pelts (0.7)

**Captain's trade notes.** Al-Manar is the western world's spice counter: affinity 1.5, bettered only by the East Indies sources themselves (Spice Narrows 1.8, Monsoon Reach 1.4). Spice bought in the east and landed here still profits, but the richer play is selling western staples into Al-Manar's fierce bidding — the charter says it plainly: merchants bid fiercely for grain and iron. Grain from Porto Novo (1.4) down The Grain Road meets a 0.5 market; iron from Ironhaven (1.7) or Silva Bay (1.3) meets 0.55 `[invented]`. Thornport tea (1.6 there, 0.6 here) and Palm Cove rum (1.7 there, 0.7 here) round out a northern-comfort cargo `[invented]`. For the bold, the Monsoon Shortcut runs 72 straight to Monsoon Reach — catch the monsoon right and you fly; catch it wrong and you drown. No contraband trades here; black-market business belongs to Corsair's Rest and Spice Narrows alone.

## 3. Walkable Harbour Doors

### Market
The great domed bazaar is the port's beating heart: shafts of afternoon sun through the oculi, spice dust hanging gold in the air, and an auction din in half the tongues of the middle sea `[invented]`. The market factor presides from a raised kiosk, spectacles fogged with cinnamon dust, running three bidding rings at once `[invented]`. **Rumor:** a grain fleet is late, the public granary is down to weeks, and the factor's buyers have orders to pay almost any price for sacks — quietly `[invented]` (grounded in grain affinity 0.5). **Mood:** fierce, theatrical, courteous the instant the deal closes `[invented]`.

### Tavern
A shaded courtyard house behind the bazaar serving coffee, sherbet, and discreetly, imported rum at import prices (0.7) `[invented]`. Merchants' touts drift table to table trading bidding intelligence for cups `[invented]`. **Rumor:** divers out by the old trade strait have been bringing up barnacle-crusted wine jars by the basketful — hundreds more still glimmer on the shoal, free to whoever charts it first `[invented]` (the Phoenician Amphora Shoal is a grounded Mediterranean discovery). **Mood:** hushed, deal-making, every conversation half-coded `[invented]`.

### Shipyard
**No shipyard service here.** Al-Manar's repair costs run high (repair_cost 4) because real yard work means sailing on: the nearest `shipyard` ports are [Silva Bay](./silva_bay.md), 20 distant, and [Porto Novo](./porto_novo.md), 24 down The Grain Road. The harbour keeps only a caulkers' wharf by the eastern mole — pitch kettles, spare lateen yards, and dhow-wrights who work by eye and inheritance `[invented]`. **Rumor:** the caulkers say the sandstone quay stones themselves came off ships — ballast of a fleet so old no guild ledger names it `[invented]`. **Mood:** unhurried craftsmen amused by captains in a hurry `[invented]`.

### Merchant Guild
A dressed-stone counting-house with a shaded arcade, where the guild's clerks share their hall — by ancient arrangement — with the factors of the Khoury trade houses, the dynasty of Tariq Al-Mansur, the Spice Factor, whose home port this is (canon). **Rumor:** a spice monopolist's agents are posting off-the-books consignments at premium rates, routing around the legal channels the Spice Lords control `[invented]` (grounded in the spice-consignment contract lore). **Mood:** silken formality over knife-edge competition `[invented]`.

### Harbour Pier
Stern lines of lateen dhows creak along the busy stone quay while tally-boys chalk manifests on slates and runners sprint samples up to the bazaar `[invented]`. The harbour master holds court under a saffron awning, whistle unused, voice never raised — the quay obeys his eyebrows `[invented]`. **Rumor:** pilots mutter that the Crimson Tide shadows the Grain Road's eastern mouth at the dark of the moon, and that Scarlet Ana prices her "escort fee" just below the guild's insurance rate — a professional courtesy `[invented]` (Scarlet Ana is the canon Mediterranean corsair). **Mood:** ceremonious, ancient, faintly amused by newer ports `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Porto Novo](./porto_novo.md) | 24 | 0.12 | sloop | The Grain Road | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Silva Bay](./silva_bay.md) | 20 | 0.1 | sloop | — | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Sun Harbor](./sun_harbor.md) | 48 | 0.15 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Monsoon Reach](./monsoon_reach.md) | 72 | 0.22 | galleon | The Monsoon Shortcut | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Grain Road — "The oldest trade route in the Mediterranean. Grain ships have sailed this lane since before memory." The Monsoon Shortcut — "Timing is everything. Catch the monsoon right and you fly. Catch it wrong and you drown."

## 5. History, Governance & Cultural Lore

Al-Manar is the ancient port famed for its spice markets, eastern terminus of The Grain Road — the oldest trade route in the Mediterranean, sailed since before memory — and western gate of The Monsoon Shortcut, the 72-distance galleon run to Monsoon Reach. Its hunger is as old as its fame: a city of domes and spice that has never grown enough grain or dug enough iron, so its merchants bid fiercely for both.

`[invented]` The name means "the beacon," and the harbour light that gave it has burned, the keepers claim, without a single dark night for nine hundred years; the city's charter dates civic acts "in the year of the Lamp." Rule belongs to the Council of Scales, one seat per chartered trade house, with the Khoury houses — Tariq Al-Mansur's dynasty — holding the spice seat for eleven unbroken generations. Council sessions open with the ritual weighing of a grain sack against a spice sack, a reminder that the city lives only so long as the two trades balance.

`[invented]` Al-Manar's deepest institution is the bidding ring itself: open outcry under the great dome, where a verbal bid is as binding as a sealed bond and a merchant who reneges is "unweighed" — barred from every scale in the city. Fortunes, marriages, and feuds are all conducted in auction cant. The Spice Lords who dominate the legal channels tolerate no private dealing inside the walls, which is precisely why so much of it happens on the water, in anchored dhows beyond the beacon's reach `[invented]`.

`[invented]` Once a year at the Festival of the Lamp, the bazaar trades by lantern light from dusk to dawn and every contract struck that night is sealed at half-fee — the Council's old device for luring winter shipping, now simply the city's proudest party. Crews paid off that night are warned: the sherbet is innocent, the bidding is not.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Porto Novo](./porto_novo.md) · [Silva Bay](./silva_bay.md) · [Sun Harbor](./sun_harbor.md) · [Monsoon Reach](./monsoon_reach.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

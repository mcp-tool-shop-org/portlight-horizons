# Coral Throne — the Reef Kingdom

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `coral_throne` |
| name | Coral Throne |
| region | South Seas |
| map_x | 44 |
| map_y | 26 |
| port_fee | 7 |
| provision_cost | 1 |
| repair_cost | 4 |
| crew_cost | 5 |
| features | — |
| chart u/v (world_map_data.gd) | 0.875 / 0.705 |

> **Description (verbatim):** "Island kingdom built on coral reefs. The king trades pearls for weapons and demands tribute in silk."

## 1. Harbour Architecture & Salt Road Visual Grammar

Coral Throne is the radiant harbour of the South Seas: an island kingdom whose quays are pale carved coral-stone, cut from the reef the kingdom stands on, curving in white crescents around a brilliant turquoise coral lagoon. Above the quays rise open-air pavilions of woven hardwood — the regional palm-hall grammar made royal, posts carved, roofs airy, walls replaced by sea breeze.

The water does half the painting: clear, sun-dappled shallows where outrigger trading boats and pearl skiffs lie at float over their own shadows, the lagoon banded from glass-pale aquamarine to the deep ink-blue of the trench beyond the reef. The light is tropical full-sun broken by the region's towering cumulus, which drift their shadows across the lagoon like slow sails.

Everything is pale, carved, and open — coral-white stone, bleached hardwood, woven matting — so that the port reads as the inverse of Ember Isle's black basalt: a kingdom of brightness, with the fierce southern weather kept, for now, at the horizon. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Pearls | 12 | 10 | 1.5 | 1.5 | 0.15 |
| Tobacco | 20 | 18 | 2.0 | 1.4 | 0.15 |
| Rum | 18 | 15 | 2.0 | 1.3 | 0.15 |
| Weapons | 2 | 4 | 0.3 | 0.4 | 0.15 |
| Silk | 2 | 4 | 0.3 | 0.4 | 0.15 |
| Tea | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Grain | 4 | 6 | 0.5 | 0.55 | 0.15 |
| Pelts | 5 | 8 | 0.8 | 0.7 | 0.15 |
| Porcelain | 2 | 4 | 0.3 | 0.45 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Pearls (1.5), Tobacco (1.4), Rum (1.3)

**Scarce / Import (affinity ≤ 0.7):** Weapons (0.4), Silk (0.4), Tea (0.5), Grain (0.55), Pelts (0.7), Porcelain (0.45)

**Captain's trade notes.** The charter is a trading manual in one sentence: the king trades pearls for weapons and demands tribute in silk. The ledger agrees exactly — weapons at 0.4 and silk at 0.4 are the two hungriest markets in the world for their goods, and pearls at 1.5 are the payment `[invented]`. Load weapons at Ironhaven (1.6) or Corsair's Rest (1.5), silk at Silk Haven (1.7, one region north), and sell both into royal demand; the grounded weapons-procurement contracts for South Seas garrisons ride the same manifest `[invented]`. The kingdom's own exports — tobacco (1.4) and rum (1.3) alongside the pearls — serve the island circuit: rum to Ember Isle (0.6), tobacco north to Dragon's Gate (0.5) `[invented]`. The Deep South Run west to Pearl Shallows is kinship more than arbitrage — pearl to pearl, same craft, different kingdoms — but a returning galleon fills profitably with West African cotton and dyes for the East `[invented]`. Porcelain (0.45) and tea (0.5) from Jade Port and Dragon's Gate complete the luxury book `[invented]`. No black market here, royal appetites notwithstanding; contraband trades only at Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A grand open pavilion where trade is conducted seated, on mats, at the pace of the tide `[invented]`. Pearl lots are presented in carved shell caskets; tobacco and rum sell from the quay directly `[invented]`. **Rumor:** the royal factors have doubled the standing price on silk bolts — tribute season approaches, and the king's wardrobe is a matter of state `[invented]` (grounded in the charter's silk tribute and 0.4 affinity). **Mood:** gracious, unhurried, and iron underneath — every bargain here is also diplomacy `[invented]`.

### Tavern
A breezy palm-hall on the water's edge pouring the kingdom's own dark rum (1.3) over shaved ice hauled, the host claims, from a mountain nobody believes in `[invented]`. **Rumor:** beyond the eastern reef lies a sunlit shelf where giant cobalt-mantled clams rest in ranks — the divers call it the garden, hold it half-sacred, and will guide no stranger there for any silver `[invented]` (the Garden of Giant Tridacna is a grounded South Seas discovery; the divers' reticence is the invention). **Mood:** festive, musical, with the particular ease of a port where provisions cost almost nothing (provision_cost 1) `[invented]`.

### Shipyard
**No shipyard service here.** The kingdom builds exquisite outriggers and pearl skiffs on the beach, but deep-sea hulls must make for [Typhoon Anchorage](./typhoon_anchorage.md), the South Seas' only `shipyard`, 22 north-west by brigantine. The royal boatwrights keep a coral-stone ramp where a trader can be careened and her seams payed with breadfruit-resin pitch — beautiful work, slow as ceremony, priced accordingly (repair_cost 4) `[invented]`. **Rumor:** the king has twice offered the Typhoon Anchorage yard-master a pavilion, a title, and a pearl the size of an eye to relocate; the yard-master has twice sent back the same answer — "ships are built where storms are honest" `[invented]`. **Mood:** artistry over urgency `[invented]`.

### Merchant Guild
The guild operates from a pavilion annexed to the royal customs — a polite fiction, since every manifest is read first by the king's tally-masters `[invented]`. Pearl charters for royal courts post here at the world's richest rates (grounded in the pearls-for-a-crown contract lore: "That is the way of kings"). **Rumor:** the tally-masters privately discount any cargo that has touched Spice Narrows — the kingdom's old grudge against the Smuggler's Run powers runs deeper than its ledgers show `[invented]`. **Mood:** courtly bookkeeping; the sums are exact and the bows are measured `[invented]`.

### Harbour Pier
The coral-stone quay receives deep-draught ships at its seaward horn; the lagoon within belongs to skiffs and outriggers, and pilots thread the reef passage by stake-marks and water-colour `[invented]`. Arriving captains are met with a cup of rum and a question — cargo or tribute? — asked, these days, mostly in ceremony `[invented]`. **Rumor:** the reef-watch reports Old Coral's Deep Reef sails loitering beyond the trench line; the old buccaneer, they say, was born on this reef, named for it, and has never once raided it — the king and the corsair maintaining a silence older than either's title `[invented]` (Old Coral's Deep Reef is the canon South Seas corsair; the connection is the invention). **Mood:** regal welcome over coiled vigilance `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Ember Isle](./ember_isle.md) | 28 | 0.15 | sloop | — | [South Seas lanes](../lanes/south_seas.md) |
| [Typhoon Anchorage](./typhoon_anchorage.md) | 22 | 0.13 | brigantine | — | [South Seas lanes](../lanes/south_seas.md) |
| [Pearl Shallows](./pearl_shallows.md) | 68 | 0.2 | galleon | The Deep South Run | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Deep South Run — "Pearl to pearl. The divers of the shallows and the divers of the reef — same craft, different kingdoms."

## 5. History, Governance & Cultural Lore

Coral Throne is the island kingdom built on coral reefs at the world's south-eastern edge — the only crowned port on any chart. Its policy is stated in its charter with royal bluntness: the king trades pearls for weapons and demands tribute in silk. Its western lane is The Deep South Run to Pearl Shallows, pearl to pearl — the divers of the shallows and the divers of the reef, same craft, different kingdoms.

`[invented]` The crown is the Coral Throne itself: a seat carved from a single fossil reef-head, added to by each sovereign with one new branch of worked coral, so the throne grows as the reef grows and the dynasty counts its reigns in accretions. The present king styles himself Keeper of the Reef, and kingship here is literal stewardship — royal law closes diving beds in rotation, fixes the pearl tithe, and holds the reef passage as the crown's own road, pilotage being a royal monopoly and the pilots royal officers.

`[invented]` The weapons-for-pearls policy is the dynasty's hard lesson learned. The kingdom's chronicles — chanted, not written — tell of the Unarmed Years, when the reef's wealth drew raiders from three seas and the pavilions burned twice in a generation. The king who rebuilt them swore the reef would never again be rich and defenceless; since then the crown has bought steel with nacre, armed the reef-watch, and treated silk tribute as the visible proof that the world's great trades acknowledge the kingdom's standing. Foreign factors call it vanity; the tally-masters call it deterrence with a dress code `[invented]`.

`[invented]` For all its commerce, the kingdom's heart remains the dive. Every subject, royal or common, learns breath and depth as children; the sovereign's coronation ends with a solo descent to place the old king's last pearl in the reef's keeping; and the great festival of the year, the Long Breath, crowns whichever diver — islander or foreign sailor, the law is proudly blind — brings up the season's finest pearl from the open beds. More than one visiting deckhand has surfaced into brief, genuine royalty, feasted in the pavilions until the next tide sailed. That, as the pearl charters say, is the way of kings.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Ember Isle](./ember_isle.md) · [Typhoon Anchorage](./typhoon_anchorage.md) · [Pearl Shallows](./pearl_shallows.md)
- Lane atlases: [South Seas lanes](../lanes/south_seas.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

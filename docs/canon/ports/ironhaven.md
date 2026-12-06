# Ironhaven — the Forge on the Grey Water

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `ironhaven` |
| name | Ironhaven |
| region | North Atlantic |
| map_x | 8 |
| map_y | 4 |
| port_fee | 6 |
| provision_cost | 2 |
| repair_cost | 1 |
| crew_cost | 4 |
| features | `shipyard` |
| chart u/v (world_map_data.gd) | 0.165 / 0.135 |

> **Description (verbatim):** "Industrial port city wreathed in forge smoke. Weapons and iron flow out, everything else flows in."

## 1. Harbour Architecture & Salt Road Visual Grammar

Ironhaven announces itself before its rooftops clear the horizon: a wisp of foundry smoke smeared against misty headlands under a cool silver-grey overcast sky. The harbour front is a massive wet granite quay, dark and slick with spray, where heavy iron crane davits lean out over the water like gallows for cargo. Behind them rise dark slate-roofed brick foundries and tarred-timber warehouses, their black-brown framing streaked with soot, their smoking brick chimneys crowding the rocky headland in the North Atlantic manner.

Along the quay the trade is laid out in plain view — stacks of iron ingots catching what low, raking, chilly sun breaks through, and coiled anchor chains heaped beside the mooring bollards. The water is dark steel-blue swell, chopped by the harbour wall, and the light stays thin and silver even at midday. Every surface reads as worked material: wet granite, tarred plank, oxide brick, cold iron.

There is no softness in the palette and no ornament on the façades; Ironhaven's beauty is industrial mass under maritime fog, the painterly contrast of orange forge-glow seen through a warehouse door against the grey of sky, stone, and sea. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Iron Ore | 50 | 45 | 4.0 | 1.7 | 0.15 |
| Weapons | 35 | 30 | 3.0 | 1.6 | 0.15 |
| Timber | 15 | 18 | 1.5 | 0.8 | 0.15 |
| Grain | 10 | 15 | 1.0 | 0.55 | 0.15 |
| Cotton | 8 | 12 | 1.0 | 0.5 | 0.15 |
| Tobacco | 12 | 15 | 1.0 | 0.9 | 0.15 |
| Pelts | 10 | 12 | 1.5 | 1.2 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.45 | 0.15 |
| Rum | 5 | 8 | 0.8 | 0.6 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Iron Ore (1.7), Weapons (1.6), Pelts (1.2)

**Scarce / Import (affinity ≤ 0.7):** Grain (0.55), Cotton (0.5), Silk (0.45), Rum (0.6)

**Captain's trade notes.** Ironhaven is the cheapest iron and weapons market in the world alongside Iron Point. Iron bought here sells dear at Jade Port (affinity 0.5) at the far end of The Northern Passage — the longest profitable run on the charts — and closer to home at Al-Manar (0.55) and Silva Bay's weapon-hungry yards (weapons 0.55). Feed the city on the backhaul: grain is cheap at Porto Novo (1.4) and Stormwall (1.1), cotton at Sun Harbor (1.5), rum at Palm Cove (1.7), and silk fetched from Silk Haven (1.7) or Jade Port (1.3) lands on a 0.45-affinity market here. A galleon captain who pairs iron-out with silk-and-porcelain-back on the Northern Passage can double silver both ways `[invented]`. Note: contraband (Opium, Black Powder, Stolen Cargo) does not trade here — black-market business belongs to Corsair's Rest and Spice Narrows only.

## 3. Walkable Harbour Doors

### Market
A covered exchange floor wedged between two foundry yards, where the brass beam-scales hang grey with ingot dust and every ledger line smells of coal `[invented]`. The market factor keeps his spectacles low and his sums fast; demand here is constant, and he knows it `[invented]`. **Rumor:** grain barges are running thin again, and the factor quietly pays over the odds to any hull carrying sacks instead of steel `[invented]` (grounded in grain affinity 0.55). **Mood:** brisk, transactional, impatient with browsers `[invented]`.

### Tavern
Low beams blackened by pipe smoke, a hearth banked with foundry coke, and pewter mugs that never quite lose the taste of iron filings `[invented]`. The tavern host waters nothing down but charges accordingly — rum is scarce up here (affinity 0.6). **Rumor:** sailors off the Iron Strait swear Sergeant Kruze's Iron Wolves have been shadowing the weapon convoys, flying false colours until the last mile `[invented]` (Kruze's Iron Wolves are the canon North Atlantic corsair threat). **Mood:** loud, soot-streaked, generous to anyone buying a round of scarce rum `[invented]`.

### Shipyard
Ironhaven carries a working `shipyard` feature — one of only five in the world. The yard sits downwind of the foundries, where curved oak ribs rise under high timber rafters and the ring of hammers never stops; hull repairs here are the cheapest anywhere (repair_cost 1, tied with Silva Bay). The master shipwright, sawdust on his shoulders and iron burns on his apron, prefers plating hulls to fairing them pretty `[invented]`. **Rumor:** the yard is rumoured to be laying down a reinforced hull for a buyer who pays in weapons rather than silver `[invented]`. **Mood:** gruff pride; the shipwright trusts calluses, not manifests `[invented]`.

### Merchant Guild
A granite counting-house with iron-barred windows, its chart room papered with manifests for the Northern Passage `[invented]`. The guild clerk stamps weapons charters for the garrisons (the Atlantic charter trade runs through here) with crisp, formal efficiency. **Rumor:** a standing Northern Passage charter to Jade Port has gone unclaimed for a season — the distance frightens off all but galleon masters `[invented]` (grounded: the route demands min class galleon). **Mood:** formal, measured, quietly ambitious `[invented]`.

### Harbour Pier
The great granite pier groans under crane davits swinging ingot pallets into holds; the harbour master paces it in a salt-stained greatcoat, whistle on a leather cord, logging every keel that crosses the mole `[invented]`. Port fee is a moderate 6 silver. **Rumor:** pilots say the mist off the headlands has been hiding more sail than usual this season — westbound hulls riding the Prevailing Westerlies straight into ambush water `[invented]`. **Mood:** vigilant, weather-bitten, unhurried `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Stormwall](./stormwall.md) | 20 | 0.09 | sloop | The Iron Strait | [North Atlantic lanes](../lanes/north_atlantic.md) |
| [Thornport](./thornport.md) | 22 | 0.08 | sloop | — | [North Atlantic lanes](../lanes/north_atlantic.md) |
| [Porto Novo](./porto_novo.md) | 36 | 0.12 | cutter | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Silva Bay](./silva_bay.md) | 32 | 0.11 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Jade Port](./jade_port.md) | 76 | 0.22 | galleon | The Northern Passage | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Iron Strait — "Iron from the foundries, soldiers from the fortress. This lane never sleeps." The Northern Passage — "Iron west, porcelain east. The longest profitable route in the world."

## 5. History, Governance & Cultural Lore

Ironhaven is the industrial heart of the North Atlantic: a port city wreathed in forge smoke whose entire economy is stated plainly in its charter — weapons and iron flow out, everything else flows in. Its foundries feed the Iron Strait, the lane to Stormwall's fortress that, by the old pilots' saying, never sleeps: iron from the foundries, soldiers from the fortress.

`[invented]` The city is governed by the Foundry Council, a cartel of smelter-masters who hold their seats by tonnage poured rather than by birth. Council law is short and practical: no open flame on the quay without a licence, no weapons sold off-manifest, and every furnace tithes a share of silver to the harbour dredge. The council's enforcers are respected less for their truncheons than for their power to shut off a debtor's coke supply in midwinter.

`[invented]` Ironhaveners speak of the sea the way other ports speak of harvest — the Prevailing Westerlies that drive hulls east are called "the bellows," and the North Atlantic Drift that carries them along the top of the world is "the long conveyor." The dream every foundry apprentice shares is a berth on a Northern Passage galleon: iron west, porcelain east, and a lifetime's silver in two crossings. The sober ones remember that Sergeant Kruze was once a garrison man on that same convoy run before he turned his Iron Wolves against it, and that his mutineers still know every foggy headland between here and the strait.

`[invented]` The city's one festival, Quenching Day, marks the winter solstice: the foundries bank their fires for a single night, the harbour goes dark, and apprentices float lantern-rafts of scrap tin out on the ebb — a silver coin pressed into each one for the sailors the grey water has kept.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Stormwall](./stormwall.md) · [Thornport](./thornport.md) · [Porto Novo](./porto_novo.md) · [Silva Bay](./silva_bay.md) · [Jade Port](./jade_port.md)
- Lane atlases: [North Atlantic lanes](../lanes/north_atlantic.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

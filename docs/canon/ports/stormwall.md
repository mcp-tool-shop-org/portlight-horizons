# Stormwall — Fortress of the Northern Straits

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `stormwall` |
| name | Stormwall |
| region | North Atlantic |
| map_x | 4 |
| map_y | 8 |
| port_fee | 10 |
| provision_cost | 2 |
| repair_cost | 2 |
| crew_cost | 3 |
| features | — |
| chart u/v (world_map_data.gd) | 0.088 / 0.250 |

> **Description (verbatim):** "Fortress port guarding the northern straits. Military outpost with strict inspections."

## 1. Harbour Architecture & Salt Road Visual Grammar

Stormwall is a fortified headland harbour guarding rough slate-blue northern straits — thick weathered grey stone bastions stacked against the sea, crowned by a beacon tower that watches the channel in every weather. Below the walls a sheltered timber pier huddles in the bastions' lee, and heavy tarred-timber storehouses stand lashed down against the constant sea spray, their black planking glistening wet.

The sky does most of the painting here: dramatic brooding coastal clouds piled over the straits, split now and then by a single shaft of cold sunlight that falls across the grey stone like a signal. The palette is the North Atlantic canon — dark slate, tarred black-brown timber, weathered granite — with mist clinging to the pine cliffs behind the fortress and dark steel-blue swells breaking white against the outer mole.

Everything in Stormwall's silhouette is defensive mass: squat walls over squat storehouses, iron davits folded in close, nothing tall or delicate except the beacon flame. Even the moored hulls ride short-scoped to their anchors, bows to the weather, as if the whole port were braced for inspection or for siege. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Weapons | 15 | 18 | 1.5 | 1.1 | 0.15 |
| Grain | 20 | 22 | 2.0 | 1.1 | 0.15 |
| Timber | 18 | 20 | 1.5 | 1.0 | 0.15 |
| Medicines | 15 | 12 | 1.5 | 1.4 | 0.15 |
| Rum | 10 | 12 | 1.0 | 0.5 | 0.15 |
| Tobacco | 8 | 10 | 0.8 | 0.55 | 0.15 |
| Pelts | 8 | 10 | 1.0 | 0.8 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Weapons (1.1), Grain (1.1), Medicines (1.4)

**Scarce / Import (affinity ≤ 0.7):** Rum (0.5), Tobacco (0.55), Silk (0.5)

**Captain's trade notes.** Stormwall's garrison surgeons keep medicines flowing (1.4) — the cheapest in the north — and those crates sell brilliantly at Thornport (0.45), Dragon's Gate (0.4), Pearl Shallows (0.45), and Ember Isle's fever ports are richer still in the other direction `[invented]`. The comfort trade runs the other way on The Tea and Tobacco Road: rum (0.5 here) loaded cheap at Palm Cove (1.7) or Corsair's Rest (1.5), and tobacco (0.55 here) from Thornport (1.6), one short lane east. Grain and weapons both sit at 1.1, so Stormwall also works as a secondary arming-and-provisioning stop for captains who find Ironhaven's docks crowded `[invented]`. Mind the books: the 10-silver port fee is the stiffest in the world, and the strict inspections mean contraband has no market here at all — Opium, Black Powder, and Stolen Cargo trade only at the black markets of Corsair's Rest and Spice Narrows.

## 3. Walkable Harbour Doors

### Market
A stone-vaulted commissary built into the fortress wall itself, where goods are weighed under the eye of a garrison quartermaster as much as a broker `[invented]`. Every crate is chalked, probed, and logged before silver changes hands — the inspections are canon, and merchants grumble accordingly. **Rumor:** the garrison is quietly stockpiling medicines beyond its own needs, as if expecting wounded `[invented]` (grounded in the 15-crate stock and 1.4 affinity). **Mood:** correct, suspicious, incorruptible — mostly `[invented]`.

### Tavern
A low stone hall warmed by a peat fire, where off-duty soldiers and merchant crews drink at separate benches and the rum runs out before the night does `[invented]` (rum affinity 0.5). The host chalks garrison tabs on one beam and sailors' tabs on another and lets neither grow long `[invented]`. **Rumor:** fishermen swear the drowned abbey bell out in the western swells has been tolling again before the winter gales — and Sergeant Kruze's Iron Wolves use its sound to time their runs through the fog `[invented]` (the bell is a grounded North Atlantic discovery; Kruze is the canon North Atlantic corsair). **Mood:** watchful good cheer; nobody toasts the Iron Wolves twice `[invented]`.

### Shipyard
**No shipyard service here.** Stormwall's walls hold no slipway — the nearest working shipyard is at [Ironhaven](./ironhaven.md), 20 along The Iron Strait. The garrison keeps only a careening hard below the east bastion where a hull can be heeled and scraped between tides under an officer's supervision, strictly for patching, never for building `[invented]`. **Rumor:** the fortress engineers once drew plans for a naval yard, shelved when the silver went to thickening the walls instead `[invented]`. **Mood:** the old hard-master shrugs at every request — "Ironhaven builds, we hold" `[invented]`.

### Merchant Guild
A clerk's office annexed to the fortress gatehouse, half counting-house and half customs post `[invented]`. The guild clerk here countersigns every manifest twice — once for the guild, once for the garrison — and his wax seals are famously unforgeable `[invented]`. **Rumor:** premium Atlantic charters for weapons and tea move through this office to captains of proven reputation; lately one charter keeps returning unclaimed, its destination scratched out by the censor `[invented]`. **Mood:** starched, procedural, with a dry sympathy for honest captains `[invented]`.

### Harbour Pier
The sheltered timber pier sits in the bastions' shadow, boarding parties mustered at its head: every arriving hull is met, every hold opened. The harbour master is a garrison appointee, greatcoat buttoned to the chin, whistle used as an order rather than a greeting `[invented]`. **Rumor:** the beacon keepers log a brigantine that stands off the straits each new moon, showing no colours, making no approach — the corsair watch has a standing bounty on her name `[invented]`. **Mood:** clipped, formal, faintly weary of merchant complaints about the 10-silver fee `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Ironhaven](./ironhaven.md) | 20 | 0.09 | sloop | The Iron Strait | [North Atlantic lanes](../lanes/north_atlantic.md) |
| [Thornport](./thornport.md) | 18 | 0.1 | sloop | The Tea and Tobacco Road | [North Atlantic lanes](../lanes/north_atlantic.md) |
| [Corsair's Rest](./corsairs_rest.md) | 40 | 0.15 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Iron Strait — "Iron from the foundries, soldiers from the fortress. This lane never sleeps." The Tea and Tobacco Road — "Thornport's warmth heading to Stormwall's cold. The northern comfort trade."

## 5. History, Governance & Cultural Lore

Stormwall exists for one purpose, declared in its very charter: a fortress port guarding the northern straits, a military outpost with strict inspections. It is the northern anchor of the Iron Strait, the lane that pairs Ironhaven's foundries with Stormwall's garrison — iron from the foundries, soldiers from the fortress — and the cold terminus of the Tea and Tobacco Road, down which Thornport's warmth travels to Stormwall's cold.

`[invented]` Command rests with the Warden of the Straits, a rotating commission whose holder answers to no town council because there is no town — only the fortress, its quays, and the licensed sutlers' row between them. The Warden's law is published on a single board at the pier head: declare all cargo, surrender all powder to the magazine while moored, and strike colours to the beacon by dusk. Captains who comply find the garrison scrupulously fair; captains who do not find the strait very narrow indeed.

`[invented]` It is a sore irony, much enjoyed in the taverns of other ports, that the fortress sworn against piracy was also its nursery: Sergeant Kruze served on these walls before his mutiny, and his Iron Wolves still fly cut-down garrison signal flags as a taunt. The Warden keeps Kruze's old service record under glass in the gatehouse, the page turned to his oath. Playable canon crosses the wall too — Henrik Lind, the Northern Privateer, calls Stormwall home port, and his letters of marque bear the Warden's seal.

`[invented]` Stormwall's one civic tenderness is the Beacon Vigil: on the first hard gale of each winter, the garrison fires the tower at double brightness and every soul in the fortress stands one silent watch for the hulls that will not come home. Sailors passing the straits dip their ensigns to the flame, whatever flag they fly.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Ironhaven](./ironhaven.md) · [Thornport](./thornport.md) · [Corsair's Rest](./corsairs_rest.md)
- Lane atlases: [North Atlantic lanes](../lanes/north_atlantic.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

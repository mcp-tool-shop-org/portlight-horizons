# Corsair's Rest — the Lawless Cove

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `corsairs_rest` |
| name | Corsair's Rest |
| region | Mediterranean |
| map_x | 21 |
| map_y | 13 |
| port_fee | 3 |
| provision_cost | 2 |
| repair_cost | 3 |
| crew_cost | 2 |
| features | `black_market` |
| chart u/v (world_map_data.gd) | 0.445 / 0.365 |

> **Description (verbatim):** "A lawless harbor tucked between cliffs. Smugglers, pirates, and those who trade with them."

## 1. Harbour Architecture & Salt Road Visual Grammar

Corsair's Rest is a dramatic hidden smuggler cove tucked beneath steep, dark limestone sea cliffs — the craggy central island of the Mediterranean charts (per the world chart data, a fortified pirate isle in the middle sea). The entrance reveals nothing; only past the cliff shadow does the harbour open, a pocket of shadowed emerald water where low, dark-sailed cutters lie moored with their yards cockbilled, ready to run.

The quay is narrow and rocky, and the architecture clings rather than stands: weathered ochre stone storehouses stacked up the cliff foot wherever a ledge allows, joined by stairs cut straight into the rock. Above them leans a crooked stone watchtower, the cove's one tall thing, its lookout platform patched with ship's timber. The late-afternoon slant light is the cove's hour — sun clearing the cliff rim to lay copper stripes across the water while the quay below stays in blue shadow.

Everything is half-hidden by design: mooring rings set in cliff clefts, tackle slung from natural overhangs, canvas the colour of stone. The Salt Road palette is here — ochre limewash, weathered oak, hemp — but worn criminal-quiet, nothing whitewashed brighter than it must be. `[invented]`

## 2. Market & Trade Specialties

| Good | stock_current | stock_target | restock_rate | local_affinity | spread |
|---|---|---|---|---|---|
| Weapons | 25 | 20 | 2.5 | 1.5 | 0.15 |
| Rum | 30 | 25 | 3.0 | 1.5 | 0.15 |
| Tobacco | 20 | 18 | 2.0 | 1.3 | 0.15 |
| Silk | 3 | 5 | 0.5 | 0.5 | 0.15 |
| Medicines | 4 | 6 | 0.5 | 0.5 | 0.15 |
| Pelts | 10 | 8 | 1.0 | 1.1 | 0.15 |
| Grain | 8 | 10 | 1.0 | 0.7 | 0.15 |
| Black Powder | 8 | 6 | 0.5 | 1.3 | 0.15 |
| Stolen Cargo | 12 | 10 | 1.0 | 1.2 | 0.15 |
| Opium | 3 | 4 | 0.3 | 0.7 | 0.15 |

**Abundant / Export (affinity ≥ 1.1):** Weapons (1.5), Rum (1.5), Tobacco (1.3), Pelts (1.1), Black Powder (1.3), Stolen Cargo (1.2)

**Scarce / Import (affinity ≤ 0.7):** Silk (0.5), Medicines (0.5), Grain (0.7), Opium (0.7)

**Captain's trade notes.** Corsair's Rest is one of only two `black_market` ports in the world (the other is Spice Narrows), the only places where Opium, Black Powder, and Stolen Cargo trade at all. The grounded long game is The Smuggler's Run: 80 distance, danger 0.25, galleon-only, straight to Spice Narrows — black powder sails east (1.3 here, 0.6 there), opium sails west (1.4 there, 0.7 here), a two-way contraband pump for captains with nerve `[invented]`. Legitimate-ish cargo works too: cheap weapons (1.5) and rum (1.5) supply any hold, and stolen cargo fenced here (1.2) converts loot to silver. Inbound, the cove starves for what honest ports take for granted — grain from Porto Novo (1.4) at 0.7, medicines from Stormwall (1.4) at 0.5, silk at 0.5 for whoever dares bring luxury into a den of thieves `[invented]`. Crew costs 2, the cheapest muster in the world; ask few questions about the hands you sign `[invented]`.

## 3. Walkable Harbour Doors

### Market
The black market proper (grounded feature) fills a cliff-foot vault behind a false storehouse wall: contraband weighed by shuttered lantern, prices chalked and wiped, and a standing rule that buyers do not ask where cargo came from `[invented]`. Stolen cargo moves across the same scarred counter as salt fish `[invented]`. **Rumor:** a fresh haul from a Brotherhood prize is coming in piecemeal to keep prices firm — twelve crates on the books, more in the cliff caves `[invented]` (grounded in stolen_cargo stock 12). **Mood:** hooded, courteous, permanently armed `[invented]`.

### Tavern
The cove's true parliament: a smoke-black den built into the cliff, rum at famine-cheap prices (1.5 affinity), tobacco in every pipe (1.3), and a knife-scarred table where captains divide shares `[invented]`. **Rumor:** Scarlet Ana of the Crimson Tide holds her winter court here, and the chair at the long table's head stays empty when she is at sea — even visiting captains know not to sit in it `[invented]` (Scarlet Ana is the canon Mediterranean corsair; the cove's piratical character is grounded). **Mood:** raucous, watchful underneath, loyal to its own `[invented]`.

### Shipyard
**No shipyard service here.** The cove builds nothing — tellingly, its hulls come from elsewhere, and the nearest true `shipyard` is at [Silva Bay](./silva_bay.md), a mere 14 distance north. What the Rest offers instead is a careening beach in a side-cleft: hulls heeled against the cliff, barnacles burned off by night, repainted transoms a speciality, no names asked and none given `[invented]`. **Rumor:** the careening crew can change a ship's face in three tides — rig, paint, figurehead — for captains whose ships have become too famous `[invented]`. **Mood:** fast hands, flat eyes, cash in advance `[invented]`.

### Merchant Guild
No chartered guild hall stands in the cove — instead a fencer's exchange run by a broker the regulars call the Clerk, who keeps guild-perfect ledgers of perfectly illegal trades `[invented]`. Smuggling work posts here: powder runs, opium consignments, fencing contracts for the Brotherhood's takes (grounded in the smuggling contract family). **Rumor:** the Clerk pays double for intact guild seals and manifests taken with their cargoes — paper being the hardest thing to forge `[invented]`. **Mood:** scrupulously dishonest; the Clerk's word is iron precisely because nothing else here is `[invented]`.

### Harbour Pier
A narrow rocky quay where moorings are assigned by the watchtower's lantern signals and every arriving hull is glassed twice before the chain across the cove mouth drops `[invented]`. Port fee is a token 3 silver — the cove earns its keep other ways. **Rumor:** south of the cove the sea stacks rise blinding white — the salt pillars carved by centuries of corsair-channel spray — and pilots say the Rest's fleets use them as a rally mark before a hunt `[invented]` (the Pillars of the Salt Kings are a grounded Mediterranean discovery "south of the central sea"). **Mood:** terse challenge softening to rough welcome once your silver is seen `[invented]`.

## 4. Connected Sea Lanes

| Other End | distance | danger | min_ship_class | lore_name | Lane Atlas |
|---|---|---|---|---|---|
| [Porto Novo](./porto_novo.md) | 18 | 0.18 | sloop | The Shadow Lane | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Silva Bay](./silva_bay.md) | 14 | 0.15 | sloop | — | [Mediterranean lanes](../lanes/mediterranean.md) |
| [Stormwall](./stormwall.md) | 40 | 0.15 | brigantine | — | [Inter-regional lanes](../lanes/inter_regional.md) |
| [Spice Narrows](./spice_narrows.md) | 80 | 0.25 | galleon | The Smuggler's Run | [Inter-regional lanes](../lanes/inter_regional.md) |

Grounded lane lore: The Shadow Lane — "Every merchant denies using it. Every merchant uses it. The line between trade and smuggling runs through these waters." The Smuggler's Run — "Only the desperate or the bold sail this direct. Pirate kings once controlled both ends."

## 5. History, Governance & Cultural Lore

Corsair's Rest is the Mediterranean's lawless harbor tucked between cliffs — smugglers, pirates, and those who trade with them — and one of the world's two black-market ports. Its two famous lanes define it: The Shadow Lane to respectable Porto Novo, which every merchant denies using and every merchant uses, and The Smuggler's Run, the 80-distance galleon passage to Spice Narrows whose both ends, the lore records, pirate kings once controlled.

`[invented]` The cove has no law but it has rules, and the rules have a keeper: the Harbourright, an office older than any living memory, held by whoever can keep it. The Harbourright's code fits on a slate — no fighting on the quay, no cheating the Clerk, no selling the cove's approaches to any navy — and its one punishment is the Ebb Walk: rule-breakers are rowed to the cove mouth at high water and invited to swim wherever else will have them. Everything not on the slate is permitted, which is the cove's whole economy.

`[invented]` History here is told in dynasties of flags. The old pirate kings who once held both ends of the Smuggler's Run are two centuries gone, but their cisterns, their watchtower, and their chain-mounts still serve, and every ambitious captain who winters in the Rest dreams the same dream of restoring that empire. The current claimant by common consent is Scarlet Ana, whose Crimson Tide takes tithe on the Shadow Lane; she has never taken the Harbourright, preferring — her crews say — a throne that floats `[invented]` (Scarlet Ana and the Crimson Tide are canon; her tithe and ambitions are invented).

`[invented]` The cove keeps one feast, Quiet Water, on the first windless night of summer: every lantern in the Rest is doused, the chain is raised, and the cove drinks in total darkness to "the ones the lanterns failed" — drowned smugglers, hanged friends, and ships that never made the cliff shadow. Strangers who keep the darkness respectfully are cove-kin by morning; strangers who light a match are remembered differently.

## 6. Cross-Links

- [Regional canon](../regions.md)
- [Design & visual bible](../BIBLE.md)
- Connected ports: [Porto Novo](./porto_novo.md) · [Silva Bay](./silva_bay.md) · [Stormwall](./stormwall.md) · [Spice Narrows](./spice_narrows.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-regional lanes](../lanes/inter_regional.md)
- [Sea Lane Atlas index](../lanes/README.md)

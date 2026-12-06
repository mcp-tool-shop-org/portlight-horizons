# Port NPC Archetypes — The Six Faces of Every Harbour

Canon for the six recurring port archetypes of **Portlight Horizons**. Ids and one-line looks are ground truth from [../characters.md](../characters.md) §2; desk behaviour from `scripts/harbour_desk.gd` (`_update_illustrated_header()`, tavern/shipyard/guild tabs); street layout from `scripts/port_town.gd`; regional dress and light from [../regions.md](../regions.md); port personalities from the `ports[]` descriptions in `data/world_content.json`. Portrait rules inherit from [../BIBLE.md](../BIBLE.md).

**The walkable street (`scripts/port_town.gd`):** every port is a fixed oblique quay with glowing doorway plaques — **Market Exchange [1]**, **Harbour Tavern [2]**, **Merchant Guild [3]**, **Master Shipyard [4]**, plus the harbour pier door **"Board Ship & Sail"**; walk with A/D or click the quay, press **E** (or click a door) to enter, **[5]** opens the Harbour Master's save ledger, **Esc** sets sail. Inside, the Harbour Desk shows a gold-framed NPC portrait and greeting per tab (`_update_illustrated_header()`).

**Portrait continuity fact:** the desk header loads `npc_market.png`, `npc_guild.png`, `npc_tavern.png`, `npc_shipwright.png`, `npc_harbour_master.png` from `res://assets/art/portraits/`, while the approved briefs in `docs/canon/art_briefs.jsonl` are id'd `npc_market_factor`, `npc_guild_clerk`, `npc_tavern_keeper`, `npc_shipwright`, `npc_harbour_master` — three of the five filenames are shortened forms of the brief ids. The Chandler & Provisioner (`npc_quartermaster`) has an approved brief but no desk-header portrait; he is the archetype behind the shipyard tab's maintenance row.

---

## 1. Market Factor — `npc_market_factor`

- **Door/desk (grounded):** Market Exchange, door **[1]**; Market tab. Exact desk greeting: *"Scales are balanced and casks are tallied, Captain. What's in the hold?"* Runs the 18-good exchange — fair unit-by-unit pricing, scarcity against stock targets, spread, and the flood penalty that punishes dumping a hold into one market.
- **Look (characters.md):** astute middle-aged commodity broker; brass spectacles, dark wool coat, ink-stained fingers.
- **Voice & register `[invented]`:** dry, decimal, faintly amused; speaks of cargo as character witness. Sample lines:
  - "Sixty tons of grain says more about a captain than any letter of introduction."
  - "The price moved while you were walking from the quay. Brisk, isn't it?"
  - "Flood my market and I'll remember it longer than you'll enjoy the silver."
  - "Scarcity is the only honest poet, Captain. Everything else on this exchange is prose."
- **Regional variation `[invented]`:** North Atlantic — fur-trimmed coat, chalk board of iron and pelt prices under silver-grey overcast; Mediterranean — ledger desk in an arched bazaar aisle at Al-Manar where merchants bid fiercely for grain and iron; West Africa — cotton factor under canvas awnings, deep shadow and glare at Sun Harbor; East Indies — porcelain broker at Jade Port, where iron and grain command a desperate premium; South Seas — pearl assessor in a coral-stone pavilion at Coral Throne, weighing tribute for a king who trades pearls for weapons. Port hooks: Crosswind Isle's factor shrugs that everything passes through and nothing stays cheap; Thornport's counts tea and tobacco as the local currency.

## 2. Merchant Guild Registrar — `npc_guild_clerk`

- **Door/desk (grounded):** Merchant Guild, door **[3]**; Guild tab. Exact greeting: *"Sign a charter or report uncharted wonders for Guild patronage."* Issues up to four delivery charters per board (hold max 3 active, `economy_manager.accept_contract()`), pays out wonder reports (`report_all_discoveries()`: reward_silver × captain's discovery multiplier + Discovery Fame), and keeps the fame ledger that grants rank titles up to Grand Admiral of the Salt Road.
- **Look (characters.md):** crisp senior registrar in dark collared greatcoat, stamping manifests, wax-sealed charters.
- **Voice & register `[invented]`:** formal, procedural, secretly romantic about exploration. Sample lines:
  - "Sign here, initial the deadline, and may the wind respect your schedule."
  - "A wonder reported is a wonder owned, Captain — by civilization. You merely collect the patronage."
  - "Three charters is the Guild's limit. Ambition is not."
  - "The seal is wax. The obligation is not."
- **Regional variation `[invented]`:** Stormwall's registrar stamps under a fortress arch beside the inspection queue; Porto Novo's works a high desk above the grain weighbridge; Sun Harbor's seals charters under an awning with cotton-dust on the greatcoat; Silk Haven's desk is black teak inlaid with mother-of-pearl; at Corsair's Rest the "registrar" is a man with excellent penmanship and no questions `[invented]`. Free-port Crosswind Isle keeps the busiest board of all — every flag signs there.

## 3. Master Shipwright — `npc_shipwright`

- **Door/desk (grounded):** Master Shipyard, door **[4]**; Shipyard tab. Exact greeting: *"Oak timbers, canvas, or broadside ports — name your refit, Captain."* Sells hull remodels at 25 silver a step (shift hull space between cargo hold, provision cabins, and broadside guns), repairs hull at the port's `repair_cost` per hull point, and brokers vessel purchase with 65% trade-in credit.
- **Look (characters.md):** weathered oak-built master carpenter; leather apron, sawdust on shoulders, thick calloused forearms.
- **Voice & register `[invented]`:** slow, tactile, speaks for the ship as if translating. Sample lines:
  - "Your hull's been talking. Shall I tell you what she said, or just the bill?"
  - "Ten more tons of hold means two fewer days of water. Hulls don't do favors, Captain — they do trades."
  - "Caulked, patched, and honest to the waterline. She'll forgive you. Once."
  - "I can give her more guns. The question is whether you've the crew to deserve them."
- **Regional variation `[invented]`:** Silva Bay is the craft's cathedral — the registry itself calls its shipwrights the best in the region, working under timber hoist beams with forest to the tide-line; North Atlantic yards tar over granite slips in the mist; Monsoon Reach builds for endurance (per the registry) with lashed teak and storm-knees; Typhoon Anchorage's wright rebuilds the same storm-braced piers each season and respects nothing that hasn't survived one; Ember Isle's works black basalt slipways with volcanic ore close at hand; Palm Cove's yard charges dearly (repair 5/point) because wreck-salvage is the local alternative.

## 4. Tavern Host — `npc_tavern_keeper`

- **Door/desk (grounded):** Harbour Tavern, door **[2]**; Tavern tab. Exact greeting: *"Step inside out of the spray! Buy a round and hear the latest lanes."* Sells the round — **25 silver, +15% crew morale** — which also refreshes the live rumor: the genuine best-margin route from this port right now, often with a compass bearing toward the nearest uncharted wonder (`economy_manager.build_live_tavern_rumor()`). Hosts the mate-recruitment benches: specialist officers drink only in taverns of their listed regions, max 3 aboard, one-time signing bonus (see [../mates/README.md](../mates/README.md)).
- **Look (characters.md):** cheerful weathered dockside host; kerchief, rolled linen sleeves, canvas apron, warm lantern light.
- **Voice & register `[invented]`:** loud, generous, transactionally sentimental; every sentence half toast, half invoice. Sample lines:
  - "Wet your crew's throats and I'll wet your ears — that's the oldest exchange rate on the Salt Road!"
  - "The corner table knows which strait the wolves are hunting this week. The corner table drinks."
  - "No fighting, no false charts, and nobody tells the excise man anything. House rules!"
  - "You look like a captain short one officer and two rounds. I can fix both."
- **Regional variation `[invented]`:** North Atlantic — peat fire, whale-oil lamps, steam off wet wool at Thornport; Mediterranean — vine-shaded terrace over the quay at Porto Novo, copper dusk light; West Africa — open arcade under awnings at Palm Cove, where rum is cheaper than the mugs and the host of the lawless cove keeps two ledgers; East Indies — lacquered veranda with paper lanterns on jade water; South Seas — woven palm hall at Coral Throne under towering cumulus. At Corsair's Rest the host's hospitality is universal and his memory, famously, is not.

## 5. Harbour Master — `npc_harbour_master`

- **Door/desk (grounded):** fronts port arrival and the save ledger — Saves tab, key **[5]**. Exact greeting: *"Every voyage deserves a clean logbook before the tide turns."* Collects each port's berth fee (`port_fee` in `ports[]`, from 3 silver at Palm Cove or Corsair's Rest to 10 at Stormwall and Jade Port) and keeps the harbour **sanctuary**: while the player sits in it, hunting corsairs cannot begin a chase (`ai_fleet.step_fleet()` skips pursuit when `player_in_sanctuary`). The save slots (`autosave`, `slot_1`–`slot_3`) are canonically his logbook copies.
- **Look (characters.md):** grizzled grey-haired port official; heavy tarred coat, brass bosun's whistle.
- **Voice & register `[invented]`:** unhurried officialdom; the tide is his superior and everyone else's too. Sample lines:
  - "Berth fee's posted at the stair. The tide sets the schedule; I only read it aloud."
  - "Inside my breakwater, no flag hunts another. Past the light, Captain, you're weather."
  - "Logbook squared? Then whatever happens out there, this harbour remembers you right."
  - "Pay the fee with a smile. It's the cheapest wall you'll ever anchor behind."
- **Regional variation `[invented]`:** Stormwall's wears a tarred greatcoat under silver-grey overcast and runs the registry's famously strict military inspections — manifests read twice, holds opened; Coral Throne's is a pavilion warden under towering cumulus, collecting the king's tribute terms alongside the fee; Corsair's Rest keeps a harbour master in name only — fee 3, questions none `[invented]`; Crosswind Isle's runs the free port's open roadstead where every flag anchors equally; Typhoon Anchorage's chief duty is deciding when the storm-moorings close.

## 6. Chandler & Provisioner — `npc_quartermaster`

- **Door/desk (grounded):** no door of his own — he is the archetype behind the **shipyard tab's maintenance row** (`harbour_desk._build_shipyard_tab()`): tops off food and water casks at the port's `provision_cost` per unit (total clamped 15–65 silver; fresh casks also lift morale +12); when a captain is broke, grants **emergency 10-day rations** free — the toast credits the Harbourmaster's warrant; signs on replacement sailors at the port's `crew_cost` per head.
- **Look (characters.md):** sturdy dockside quartermaster; canvas shirt, leather apron, coiled hemp line over his shoulder.
- **Voice & register `[invented]`:** blunt inventory arithmetic with a dockhand's kindness buried in it. Sample lines:
  - "Water, biscuit, line, and lamp-oil — the four boring reasons crews come home."
  - "Casks topped and sweet. Taste it yourself, Captain; I drink from every barrel I sell."
  - "Skint, are you? Ten days of rations on the Harbourmaster's warrant. Pay it forward to some other fool at sea."
  - "I can sign you six hands by the evening tide. Strong backs, short papers — same as everywhere."
- **Regional variation `[invented]`:** Palm Cove's chandler is the coast's cheapest (provision 1/unit) and proudest of it; Al-Manar, Jade Port, and Spice Narrows provision dear (3/unit) because every cask competes with cargo space; Thornport's man packs whale-oil and winter biscuit; Coral Throne's provisioner (1/unit) trades abundance under the king's eye; crew is dearest at Silk Haven (8 a head) and nearly free among the tide-wise idlers of Corsair's Rest (2 a head).

---

Related canon: [playable captains](../captains/README.md) · [recruitable mates](../mates/README.md) · [rival corsairs](../corsairs/README.md).

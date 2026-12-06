# Sunken Banyan Sanctuary — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_banyan_temple` |
| name | Sunken Banyan Sanctuary |
| category | Ancient Wonder |
| region | East Indies |
| u | 0.598 |
| v | 0.612 |
| fame | 100 |
| reward_silver | 390 |
| description | "Moss-draped stone stupas clasped by giant banyan roots rising directly from an emerald tidal inlet." |

## 1. The Marvel

The inlet is barely wider than a junk's beam, walled in jungle green, its water the deep emerald of the Indies after rain — and out of that water rise the stupas. Dome upon carved stone dome, stepped spires furred with moss, each one caught and cradled in the grey arms of a giant banyan whose roots pour down the masonry like slow water. Tide moves through the sanctuary twice a day: at the ebb, carved thresholds and drowned stairways surface streaming; at the flood, only the upper domes and the banyan crowns stand above the water, and the inlet goes so still the temple seems to float on its own reflection. `[invented]` Lantern-light carried in by boat sets the wet moss glowing like green embers, and the humid mist that follows monsoon showers hangs in the banyan galleries for hours.

## 2. Expedition Field Lore

`[invented]` The sanctuary hides at the very southern hem of the Monsoon belt — a hull's length further south and its airs would belong to the Roaring Trades, and indeed at monsoon peak the surge drives squalls down the inlet mouth like shot down a barrel. The Monsoon & Coral Gyre sweeps past just to the south, outside its corridor here but close enough that the approach from Ember Isle's water carries a westward set. The site resisted surveyors for years because the inlet shows no entrance from seaward: it was an Ember Isle dye-gatherer, hunting moss pigments by canoe, who first paddled in at the ebb and came out white-faced and rich. The formal expedition that followed — two sloops out of Crosswind Isle, a monsoon-calendar in hand — timed its entry for the turning weeks between monsoons, warped in by kedge against the tide, and spent its silver mostly on incense, left burning on the thresholds at the crew's own insistence. Hazards: the tidal bore in the narrows, falling masonry after heavy rain, and the strong local opinion that some doors below the waterline are better left shut.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the inlet (u 0.598, v 0.612) lies nearest Ember Isle (u 0.655, v 0.760) to the southeast, Crosswind Isle (u 0.625, v 0.435) to the north, and Spice Narrows (u 0.735, v 0.550) to the east — the southbound Ash Crossing between Crosswind Isle and Ember Isle passes close by this water.

- `[invented]` Crosswind Isle, free-port taproom: "Southbound on the Ash Crossing, watch the western shore past the belt line. There's a green slit in the jungle where the tide breathes in and out of something built. Crews hear a bell in there. There is no bell."
- `[invented]` Ember Isle, obsidian-quay bar: "The dye-wife who found it paid for her house with one sack of temple moss. She still rows out at the dark of the moon with incense. Nobody jokes about it twice."
- `[invented]` Spice Narrows, drying-shed den: "A syndicate crew tried to lift a carved lintel at the ebb. The flood came early, they say. They know spice and they know tides, and they left that lintel where it stood."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.598, v 0.612) snaps to the nearest open water if it falls on jungle or stone — the mark rides the navigable water at the inlet.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Sanctuary renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **100 fame** and **390 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Ember Isle](../ports/ember_isle.md) · [Crosswind Isle](../ports/crosswind_isle.md) · [Spice Narrows](../ports/spice_narrows.md)
- Lane atlases: [East Indies lanes](../lanes/east_indies.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

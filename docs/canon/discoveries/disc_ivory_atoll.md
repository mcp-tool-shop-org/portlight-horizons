# Lagoon of White Herons — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_ivory_atoll` |
| name | Lagoon of White Herons |
| category | Fauna |
| region | West Africa |
| u | 0.19 |
| v | 0.778 |
| fame | 80 |
| reward_silver | 300 |
| description | "Thousands of snowy coastal herons nesting across a crescent sandbar sheltered inside the southern bight." |

## 1. The Marvel

Inside the southern bight, where the coast curls around warm turquoise water, a crescent sandbar rises barely a man's height above the tide — and every foot of it is feathered. Thousands upon thousands of snowy herons nest wing to wing along the crescent: a white dune of birds that lifts in slow silk sheets when a sail passes, wheels once against the hard blue sky, and settles again like falling blossom. The lagoon inside the bar runs glass-calm and knee-deep, printed everywhere with arrow-toed tracks. `[invented]` At first light the flock fishes the shallows in silent ranks, a thousand white hooks poised over their own reflections; the sound of the colony reaches a becalmed ship before the sandbar ever shows.

## 2. Expedition Field Lore

`[invented]` The lagoon lies in the NE Trades' water just inshore of the Canary & Gold Coast Current — the south-going stream sweeps past seaward of the bar, which is why the colony's fish-rich eddy exists at all, and why a careless approach from seaward arrives with ≈2.9 knots of unwanted way on. Pearl Shallows divers knew the place for generations as a weather oracle (herons streaming inland meant a squall on the trades) and kept it from the charts to keep the egg-poachers off. The survey that finally fixed it was conducted under the colony's terms: a Palm Cove sloop anchored outside the bar, the naturalist waded in towing a sketch-board on a float, and the expedition's full accounting ran to three silver in twine, one ruined hat, and a written promise — still honored — that no chart would mark a landing place.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the lagoon (u 0.19, v 0.778) sits almost exactly between Palm Cove (u 0.175, v 0.695) to the north and Pearl Shallows (u 0.235, v 0.840) to the southeast — the coastwise lane between them passes within sight of the bar.

- `[invented]` Palm Cove, rum wharf: "Sail the Ladder south and watch the western water. When the sea turns white and starts flying, that's not spray. Dip your colors to the birds; the old crews do."
- `[invented]` Pearl Shallows, divers' shade-bench: "The herons fish our grounds and we fish theirs, and the bargain's held longer than any guild paper. If they're flying inland by noon, haul your skiff — the trades are bringing weather."
- `[invented]` Palm Cove, chandler's step: "An egg-man out of the north asked after the bar last season. We sold him a chart with the lagoon drawn two leagues seaward. The reef he found instead was very educational."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.19, v 0.778) snaps to the nearest open water if it falls on the sandbar — the mark rides the navigable water off the crescent.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Lagoon renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **80 fame** and **300 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Palm Cove](../ports/palm_cove.md) · [Pearl Shallows](../ports/pearl_shallows.md)
- Lane atlas: [West Africa lanes](../lanes/west_africa.md)

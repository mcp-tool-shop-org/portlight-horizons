# Shattered Harbour Colossus — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_colossus_foot` |
| name | Shattered Harbour Colossus |
| category | Ancient Wonder |
| region | Mediterranean |
| u | 0.296 |
| v | 0.392 |
| fame | 70 |
| reward_silver | 260 |
| description | "Weathered bronze toes and fluted marble drums tumbled half into the turquoise surf of an uncharted islet." |

## 1. The Marvel

A statue that once bestrode a harbour now lies in pieces on an islet no harbour ever grew around. The bronze foot — toes taller than a standing sailor, skin gone green-gold and streaked white with gull-chalk — still grips a marble plinth at the waterline, while the fluted column drums that formed the legs lie tumbled down the strand and into the bright turquoise shallows, each drum a perfect circle of pale stone under two fathoms of sunlit water. In the warm golden Mediterranean light the wreckage glows; at copper dusk the bronze catches fire. `[invented]` Of the figure above the ankles nothing remains but a scatter of hand-sized bronze shards, and a single colossal ear, found full of nesting swallows.

`[invented]` No quay, no cistern, no road: whoever raised the colossus raised *only* the colossus, as if the statue itself had been the city.

## 2. Expedition Field Lore

`[invented]` The islet sits in the light, shifty Mediterranean Breezes near the basin's southwestern edge, inside the southern margin of the North Atlantic Drift — the eastbound stream brushes the site, and small boats working the shallows must mind the set. A Silva Bay shipwright-turned-antiquarian mounted the first measured survey: two sloops, a summer of calms, and a standing offer of five silver to any crewman who could lift a bronze shard unaided (none could; the offer stands). The work was gentle by northern standards — the belt's ~11.5-knot airs rarely threaten — but the islet's fringing shelf breaks steep in any westerly swell rolling in with the Drift, and two of the expedition's anchors remain among the column drums as a lesson about swinging room.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the islet (u 0.296, v 0.392) lies in the open water south of the basin, nearest Thornport (u 0.220, v 0.275) to the northwest, Silva Bay (u 0.320, v 0.230) to the north, and Sun Harbor (u 0.275, v 0.555) to the south — a three-tavern triangle of rumor.

- `[invented]` Silva Bay, slipway tavern: "Due south of the bay, past the last pine headland, there's an islet with a god's foot on it. Marble rounds in the shallows like a spilled purse. The old masters carved their calipers' marks into one — measuring a dead giant for a coffin nobody could build."
- `[invented]` Sun Harbor, arcade wine-stall: "Northbound crews on the cotton run swear the dusk flashes gold off something metal two points east of the rhumb line. Not wreck-fire. Older."
- `[invented]` Thornport, tryworks bar: "A southern trader paid his bar debt with a green bronze toe-nail the size of a serving plate. Said where he pried it loose. Wouldn't say what he heard while he did."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.296, v 0.392) snaps to the nearest open water if it falls on the islet itself — expect the mark just off the strand.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) marks the site, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Colossus renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **70 fame** and **260 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Silva Bay](../ports/silva_bay.md) · [Thornport](../ports/thornport.md) · [Sun Harbor](../ports/sun_harbor.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

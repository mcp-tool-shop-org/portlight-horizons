# Wreck of the Santa Luciana — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_lost_caravel` |
| name | Wreck of the Santa Luciana |
| category | Shipwreck |
| region | Central Ocean |
| u | 0.532 |
| v | 0.515 |
| fame | 90 |
| reward_silver | 340 |
| description | "The bleached oak ribs of an early explorer's caravel wedged high on a mid-ocean reef, its brass astrolabe still intact." |

## 1. The Marvel

In the loneliest water on the chart — the open Central Ocean between all five seas — a low reef breaks the horizon, and on it, thrown high and dry by some enormous forgotten sea, lies the *Santa Luciana*. Her oak ribs stand bleached silver-white against the blue, a whale's skeleton with a keel; her stem still points stubbornly east. Sand has drifted through her like snow. And in the stern castle's shadow, lashed in its box exactly where a drowned navigator left it, the brass astrolabe waits — green with age, intact, its alidade still swinging true. `[invented]` Scratched into the box's lid, a single line of old script that traders render as: *the sea carried us farther than the wind ever promised.*

## 2. Expedition Field Lore

`[invented]` The wreck's chart position tells the whole story of her loss: she lies dead on the axis of the Equatorial Trade Current, the ≈3.4-knot eastbound stream that runs mid-ocean toward the Indies — an early explorer riding the great conveyor east with no chart to warn of the one reef in a hundred leagues. The same geometry governs every modern visit. Eastbound hulls on the current road between Iron Point and Crosswind Isle pass nearly over her; the stream sets a surveying ship down on the reef at three knots and does not care whether the ship has noticed. The Crosswind Isle hydrographers who confirmed her (after a free-port gambler sold the bearing for forty silver and a clean bar tab) hove-to up-current, sent the longboat down-stream on a long line, and hauled it back hand over hand. The astrolabe they left in place, by vote. Hazards: the current's set, monsoon-season squalls (the site's winds belong to the monsoon belt's western fringe), and the reef's habit of hiding under three feet of glassy swell.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the reef (u 0.532, v 0.515) lies in open ocean nearest Crosswind Isle (u 0.625, v 0.435) to the northeast, with Corsair's Rest (u 0.445, v 0.365) far northwest and Iron Point (u 0.395, v 0.640) far southwest — the eastbound crossings thread right past her.

- `[invented]` Crosswind Isle, free-port taproom: "Southwest on the great current, where the stream runs truest, there's a reef wearing a ship's bones. Every eastbound crew swears they'll stop and lift the brass. Every one of them is doing four knots over ground when she goes by."
- `[invented]` Iron Point, jetty canteen: "Ore captains call her the Signpost of the Current Road — when the white ribs pass to starboard, you're in the fairway and halfway there."
- `[invented]` Corsair's Rest, cliff tavern: "A pilot king once offered a chest of silver for her astrolabe, sight unseen. The crew that went came back empty-handed and wouldn't say why. The chest is still in the tavern wall, still full, still waiting."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.532, v 0.515) snaps to the nearest open water if it falls on the reef — the mark rides the navigable water beside the wreck.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the wreck renders as a warm golden astrolabe star with its name label, visible within 2200 px — a brass astrolabe marking a brass astrolabe.
- Reporting the charted discovery earns **90 fame** and **340 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Crosswind Isle](../ports/crosswind_isle.md) · [Corsair's Rest](../ports/corsairs_rest.md) · [Iron Point](../ports/iron_point.md)
- Lane atlas: [Inter-Regional lanes](../lanes/inter_regional.md)

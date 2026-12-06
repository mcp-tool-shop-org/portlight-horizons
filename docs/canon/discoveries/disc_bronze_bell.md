# The Drowned Abbey Bell — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_bronze_bell` |
| name | The Drowned Abbey Bell |
| category | Maritime Ruin |
| region | North Atlantic |
| u | 0.056 |
| v | 0.335 |
| fame | 55 |
| reward_silver | 210 |
| description | "Local fishermen swear the submerged bronze bell still tolls beneath the swells before a winter gale breaks." |

## 1. The Marvel

In the far northwestern water, where the dark steel-blue swells of the North Atlantic run long and cold under a silver overcast, the sea covers what was once dry ground. `[invented]` A ragged line of drowned masonry — the footings of an abbey tower — shows as a paler shadow beneath the surface at slack water, and at its heart hangs the bell: a great green-black bronze dome, canted in its fallen frame, its rim furred with weed. In most weathers it is only a darkness below the hull. But when a long ground-swell arrives ahead of worse weather, the water column moves the clapper, and a slow, muffled toll rises through the planking — felt in the feet as much as heard.

`[invented]` Fishermen treat the toll as a working barometer with a conscience: one stroke, look to your gear; three strokes, run for Stormwall.

## 2. Expedition Field Lore

`[invented]` The bell lies squarely in the Prevailing Westerlies, and — per the chart — almost exactly on the axis of the North Atlantic Drift, whose ≈3.1-knot eastbound stream runs right over the ruin. That geometry is the whole difficulty: a survey boat anchoring over the site rides to the current as much as the wind (even at anchor the stream drags a hull), and a careless approach from the west arrives fast and leaves faster. The crew that finally fixed its position — a Stormwall pilot and two whaleboat oarsmen hired for their nerve — came up from the southeast against the Drift, dead slow, sounding as they went, and paid out double anchor rode before the listening watch began. Their expenses, logged to the guild in silver, included a new church-donation line the pilot refused to explain. The hazards: the Drift's set, winter gales with no shelter westward, and the unsettling habit of the bell to begin tolling while you are directly above it.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the bell (u 0.056, v 0.335) lies nearest Stormwall (u 0.088, v 0.250) — a short run southwest of the fortress — with Thornport (u 0.220, v 0.275) and Ironhaven (u 0.165, v 0.135) further off to the east and northeast.

- `[invented]` Stormwall, seawall tavern: "West-southwest of the bastion, past the last pot-buoys. You don't find the bell. You wait where the current sets strongest, and before a blow, it finds you."
- `[invented]` Thornport, tryworks bar: "A whaler out of here heard it toll through the hull in dead calm. By midnight it was blowing a full gale. He gave the sea his catch and kept his boat. Fair trade, he reckons."
- `[invented]` Stormwall, pilot's corner: "Ride the Drift west out of the roads and you'll overshoot — everyone does. Come back at it against the stream and count your soundings."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.056, v 0.335) snaps to the nearest open water if it falls on land; the mark rides the navigable water over the ruin.
- Within ~1100 px, the uncharted site betrays itself with a golden sea shimmer — pulsing ring and small gold star — growing stronger as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** runs the 2.8-second brass sweep (ring expanding ~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the site renders as a warm golden astrolabe star with its name label, drawn within 2200 px.
- Reporting the charted discovery earns **55 fame** and **210 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Stormwall](../ports/stormwall.md) · [Thornport](../ports/thornport.md) · [Ironhaven](../ports/ironhaven.md)
- Lane atlas: [North Atlantic lanes](../lanes/north_atlantic.md)

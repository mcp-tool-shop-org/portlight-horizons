# Monolith of the Baobab Cape — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_baobab_cape` |
| name | Monolith of the Baobab Cape |
| category | Natural Marvel |
| region | West Africa |
| u | 0.14 |
| v | 0.538 |
| fame | 75 |
| reward_silver | 280 |
| description | "A solitary thousand-year-old baobab crowning an ochre sea arch, used as a secret landmark by gold-coast navigators." |

## 1. The Marvel

Off the red-earth coast a single sea arch stands in the surf — ochre sandstone bored clean through by a thousand years of swell, the opening wide enough to pass a longboat at a dare. And on its crown, impossibly, grows the baobab: a vast grey-barked barrel of a tree, older than every flag on the ocean, its root-knuckles gripping the arch like a hand on a rail. Under the high equatorial sun the stone glows furnace-orange and the tree throws the only shade for a league. `[invented]` In the dry months its crown stands bare as antlers; after rain it leafs out overnight, and crews who pass often enough learn to read the coast's seasons from one tree.

`[invented]` Carved into the bark, palm-high rows of tally marks and fish-hook sigils — generations of pilots signing the register.

## 2. Expedition Field Lore

`[invented]` The cape stands in the NE Trade Winds' steady ~15-knot flow, and — by the chart — directly on the axis of the Canary & Gold Coast Current: the ≈2.9-knot south-going stream runs right past the arch, which is exactly why the old gold-coast pilots prized it. A ship riding the current south sights the baobab fine on the bow, alters nothing, and knows she is in the fairway; the tree is a current-mark, not merely a landmark. It stayed "secret" for generations because the pilots' guild at Sun Harbor taxed the knowledge — apprentice navigators paid twelve silver and an oath for the bearing. The first open survey (a Palm Cove rum factor with cartographic ambitions) anchored up-current, rowed down through the arch on the stream, and nearly lost the boat when the trades piped up against the current and stood the swell on end — the standing hazard of the place.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the cape (u 0.14, v 0.538) lies nearest Palm Cove (u 0.175, v 0.695) to the south-southeast and Sun Harbor (u 0.275, v 0.555) to the east — both an easy coastwise sail.

- `[invented]` Palm Cove, rum wharf: "North of the cove, seaward of the red cliffs. Ride the stream and the arch comes to you. Pass through it once for luck, never twice — the second time you're showing off, and the surf grades harshly."
- `[invented]` Sun Harbor, arcade wine-stall: "The old pilots called it the Signpost. If you can see the tree, you're in the current; if you can read the bark, you're too close in."
- `[invented]` Sun Harbor, factor's table: "A thousand-year tree on a stone bridge the sea built. The guild sold that bearing for twelve silver a head and called it tuition."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.14, v 0.538) snaps to the nearest open water if it falls on the arch or coast — the mark rides the navigable water off the cape.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Monolith renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **75 fame** and **280 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Palm Cove](../ports/palm_cove.md) · [Sun Harbor](../ports/sun_harbor.md)
- Lane atlases: [West Africa lanes](../lanes/west_africa.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

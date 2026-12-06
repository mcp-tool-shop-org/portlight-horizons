# Phoenician Amphora Shoal — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_amphora_reef` |
| name | Phoenician Amphora Shoal |
| category | Shipwreck |
| region | Mediterranean |
| u | 0.562 |
| v | 0.285 |
| fame | 60 |
| reward_silver | 220 |
| description | "Hundreds of barnacle-crusted wine jars glimmer through crystal Mediterranean shallows along an ancient trade strait." |

## 1. The Marvel

The ship is long gone — eaten to a stain of dark timber and a line of ballast stones — but her cargo lies where she spilled it, fanned across a pale shoal in water so clear the jars seem to hang in air. Hundreds of amphorae: tall, two-handled, crusted white and rose with barnacle and coralline growth, some shattered to crescents, dozens still whole and stoppered, their clay the warm ochre of an older world. On bright days the sun lays a lattice of light over them and the whole shoal glimmers like a drowned cellar. `[invented]` Divers report that a few jars, raised and broached, held not wine but murex dye gone to black glass, and one held honey that still smelled faintly of thyme.

`[invented]` The wreck lies in the funnel between seas, where every age's traffic has passed — her sisters likely lie deeper, in water that keeps its secrets.

## 2. Expedition Field Lore

`[invented]` The shoal sits at the Mediterranean's eastern door, and by the chart it lies within the eastern terminus of the North Atlantic Drift — the old eastbound stream dies out almost exactly over the wreck, which may be how she came here, running the strait with current under her keel and no water under her bow. More curious still: the site's winds belong to the monsoon system, not the basin's breezes — its chart position stands just east of the belt line at u 0.52, so the airs over the jars reverse with the ~60-day monsoon cycle. The Al-Manar sponge-divers who first worked the shoal time their visits to the turning weeks between monsoons, when the strait lies quietest; their hazards are glare, sunburn, a shoal that grounds a laden brigantine at the worst spring tides, and the guild tax on anything with handles.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the shoal (u 0.562, v 0.285) lies nearest Al-Manar (u 0.505, v 0.170) to the northwest, with Jade Port (u 0.680, v 0.240) and Crosswind Isle (u 0.625, v 0.435) next across the strait to the east and southeast.

- `[invented]` Al-Manar, bazaar coffee bench: "East-southeast of the minarets, where the old current gives out. My grandfather paid his bride-price with four whole jars off that shoal. The marks on the clay were older than the bazaar, and the bazaar is older than the faith."
- `[invented]` Crosswind Isle, free-port taproom: "Westbound crews see the bottom flash tawny where the strait shallows. Jars, they say — a whole merchantman's lading set out neat as a market stall. Nobody agrees whose flag she flew. Everybody agrees she was full."
- `[invented]` Jade Port, kiln-quay teahouse: "Our potters would trade a season's porcelain for one unbroken jar of that clay. Ask the monsoon which week it will let you anchor there."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.562, v 0.285) snaps to the nearest open water if it falls on land — the mark rides the navigable water over the shoal.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, strengthening as range closes.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears over the site.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the shoal renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **60 fame** and **220 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Al-Manar](../ports/al_manar.md) · [Jade Port](../ports/jade_port.md) · [Crosswind Isle](../ports/crosswind_isle.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

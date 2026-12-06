# Sunken Fjord Runestones — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_fjord_runestones` |
| name | Sunken Fjord Runestones |
| category | Ancient Relic |
| region | North Atlantic |
| u | 0.112 |
| v | 0.422 |
| fame | 65 |
| reward_silver | 240 |
| description | "Sea-carved granite monoliths rising from a mist-shrouded northern skerry, inscribed with forgotten star bearings." |

## 1. The Marvel

Grey granite teeth stand out of a cold, slate-blue swell, each monolith taller than a sloop's mast and worn to a sheen by centuries of North Atlantic spray. Where the mist thins, long rows of carved lines show on the seaward faces — not decoration, but bearings: angles cut between dots that match no living chart's stars. The silver-grey light of the region (crisp overcast, mist clinging to the surrounding rocks) renders the inscriptions legible only at low raking sun, `[invented]` when the shadows pool in the grooves and the whole skerry briefly reads like a stone almanac.

`[invented]` The stones lean seaward in a loose arc, as if the carvers meant the array to be read from the deck of a passing ship rather than from land — a lighthouse of mathematics for a people who left no harbour behind.

## 2. Expedition Field Lore

`[invented]` The site sits in the Prevailing Westerlies' water (its chart position lies inside the belt's bounds), in the fog country south of the fortress straits. A guild hydrographer out of Stormwall spent two seasons seeking it after a fisher's sketch reached the chart-room: the first season the Westerlies drove her cutter past the skerry three times in white-out mist; the second she approached from the west with the ~16.5-knot belt wind astern, hove-to upwind, and let the ship drift down on the rocks under bare poles. Her log prices the venture plainly — a cracked rudder gudgeon, nine days of water, and sixty silver in pilotage — against the survey fee the guild paid out, and calls it the best bargain of her career. The hazards remain what they were: bad visibility, a lee shore of granite, and swell that stands up steeply on the skerry's shoal apron.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the runestones (u 0.112, v 0.422) lie nearest Stormwall (u 0.088, v 0.250), with Thornport (u 0.220, v 0.275) a close second — both a run south-southwest from the fortress or southwest from the whaling town.

- `[invented]` Stormwall, garrison taproom: "South of the wall there's a skerry that sings when the swell works the stones. Carved all over, the fisher-folk say. Nobody lands. The bearings on it point at stars that aren't there."
- `[invented]` Thornport, whalers' bench: "Old flensing crews used the mist-stones as a fog mark — you hear surf on granite and sheer off west. One mate swears he read numbers in the rock. He also swears the mist read them back."
- `[invented]` Stormwall, pilot's corner: "Take the Westerlies astern out of the strait and count your watches. When the fog smells of wet stone instead of salt, you're closer than you want to be."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The site's chart anchor (u 0.112, v 0.422) snaps to the nearest open water if it falls on land — expect the mark on the skerry's navigable fringe.
- Within ~1100 px of the ship, an uncharted golden sea shimmer appears over the site (pulsing ring and small golden star), strengthening as range closes.
- Within ~660 px, the prompt **"? Uncharted Wonder [Q] Spyglass"** appears over the water.
- Pressing **[Q]** triggers a 2.8-second brass sweep — a ring expanding from ~45 px to ~505 px — with a golden bearing arrow when a hint is near.
- Once charted, the Runestones render as a warm golden astrolabe star with their name label, drawn whenever the ship is within 2200 px.
- Reporting the charted discovery earns **65 fame** and **240 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Stormwall](../ports/stormwall.md) · [Thornport](../ports/thornport.md)
- Lane atlas: [North Atlantic lanes](../lanes/north_atlantic.md)

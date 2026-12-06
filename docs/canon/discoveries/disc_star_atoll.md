# The Star-Carved Atoll Ring — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_star_atoll` |
| name | The Star-Carved Atoll Ring |
| category | Ancient Wonder |
| region | South Seas |
| u | 0.916 |
| v | 0.778 |
| fame | 135 |
| reward_silver | 520 |
| description | "Wayfinder stone alignments encircling a crystal-clear southern atoll — proof of oceanic voyages older than any guild chart." |

## 1. The Marvel

At the far southeastern edge of the known sea lies a perfect ring of coral sand around a lagoon of impossible clarity — and standing upon the ring, pillar after squared pillar of dark stone, set by hands that owned no compass and needed none. The alignments run true: pairs and triplets of stones that frame risings and settings, notched crowns that bracket particular stars, long sight-lines across the lagoon that catch the solstice sun like a bead in a gun-sight. This is a wayfinder's instrument the size of an island, and it still works. `[invented]` On windless nights the lagoon mirrors the sky so faithfully that the stones seem to float in a second heaven, ringed by their own reflections, and a navigator standing at the center can read bearings off the water as easily as off the sky.

`[invented]` Whoever raised it crossed the widest water on earth in open hulls, steering by this — centuries before any guild inked a chart. The atoll is the proof, and the proof is the monument.

## 2. Expedition Field Lore

`[invented]` The ring stands deep in the Roaring Trades, the fiercest belt on the chart — ~18-knot east-to-west wind without season or mercy — and clear of every named current; the approach is pure sailing, and almost all of it hard. From Coral Throne the passage runs east-southeast, close-hauled against the trades the whole way out and a flying run home; the king's wayfinder families have made that beat for generations as a rite, sailing by the old marks their ancestors cut. The one guild expedition to measure the ring — a galleon out of Typhoon Anchorage, provisioned deep, costing its backers over six hundred silver before a single sight was taken — spent more days hove-to than surveying, and its sailing master's log ends in uncharacteristic humility: *they steered here by memory and stone; we barely managed it with everything.* Hazards: the trades at full roar on a lee reef, cyclone season with no shelter in a hundred leagues, and the fierce courtesy of the wayfinder families, who permit measurement but not removal.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the atoll (u 0.916, v 0.778) lies at the chart's far southeastern reach, nearest Coral Throne (u 0.875, v 0.705) to the northwest, with Typhoon Anchorage (u 0.770, v 0.845) a long beat west.

- `[invented]` Coral Throne, pavilion shade: "Southeast, past the last pearl grounds, where the trades argue with the reef. The stones were old when our kings were young. Our navigators still sail out to take their oaths at the center of the ring."
- `[invented]` Typhoon Anchorage, breakwater tavern: "A galleon's master came back from out east swearing the ancients had charted the stars in rock before anyone charted water on paper. He drank for a week on that story and never once embellished it. That's how you know."
- `[invented]` Coral Throne, quay-end firepit: "The wayfinder families say every stone is a voyage someone finished. They also say there's room on the ring for more stones. Take that however you like, captain."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.916, v 0.778) snaps to the nearest open water if it falls on the ring — the mark rides the navigable water by the atoll.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Ring renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **135 fame** and **520 silver** — the richest single survey prize on the chart.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Coral Throne](../ports/coral_throne.md) · [Typhoon Anchorage](../ports/typhoon_anchorage.md)
- Lane atlas: [South Seas lanes](../lanes/south_seas.md)

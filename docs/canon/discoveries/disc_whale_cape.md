# Cape of Singing Leviathans — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_whale_cape` |
| name | Cape of Singing Leviathans |
| category | Fauna |
| region | West Africa |
| u | 0.486 |
| v | 0.75 |
| fame | 95 |
| reward_silver | 360 |
| description | "Great southern right whales breaching in pods where the cold southern current meets the warm equatorial drift." |

## 1. The Marvel

Far down the southern water, where the coastal sea gives way to true ocean, the whales gather. Great southern rights — barnacle-crowned, broad as hulls — rise in pods of a dozen and more, breaching in slow thunder, the spray of each fall hanging golden in the late sun. Their calls carry through planking for leagues: long, bending notes that crews feel in the deck before anyone sights a blow. `[invented]` On still evenings the pods lie log-quiet at the surface in rafts, flukes lifting one after another as the feeding dives begin, and the sea for a mile around smells green with the small life they come to harvest.

`[invented]` No one hunts here. The ground is too far from any tryworks to pay, and the old sailors say worse things than bankruptcy find ships that strike a singer on its own ground.

## 2. Expedition Field Lore

`[invented]` The cape's waters sit at the bottom edge of the NE Trade Winds, in open sea between the named streams — by the chart, the Monsoon & Coral Gyre passes to the east and the Equatorial Trade Current away to the northwest, and the whale-ground lies in the slack between them, which squares with the description's meeting of cold and warm waters: a convergence that concentrates feed. It was fixed by a Thornport whaling master who had given up the trade — he came south as a passenger aboard an Iron Point ore barque, heard the singing through the hull at night, and spent his savings (two hundred silver and a brass chronometer) chartering the return passage to take bearings. His journal's hazards read strangely for a whaler: *do not close under sail at night; they sleep at the surface and so might you end there.* Collision, not weather, is the peril — the trades blow fair and steady, but the sea here has traffic of its own.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the ground (u 0.486, v 0.75) lies far offshore, nearest Iron Point (u 0.395, v 0.640) to the northwest and Ember Isle (u 0.655, v 0.760) across the belt line to the east; the great Deep South Run between Pearl Shallows and Coral Throne passes close by this water.

- `[invented]` Iron Point, jetty canteen: "Southeast of the river, two days out, the sea sings. Ore crews won't steer through the rafts after dark — you don't bump something that outweighs the cargo."
- `[invented]` Pearl Shallows, divers' shade-bench: "Captains on the long eastern run talk of whales thick as moored boats, right on the road. One swears a pod paced his galleon through the whole middle watch, singing against the hull like a choir in the bilge."
- `[invented]` Ember Isle, obsidian-quay bar: "The westbound rollers carry their song to our side some nights. The old divers say the whales map the meeting of the waters better than any guild chart — fish where they sing, and you eat."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.486, v 0.75) snaps to the nearest open water if needed — open ocean here, so the mark rides the whale-ground itself.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Cape renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **95 fame** and **360 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Iron Point](../ports/iron_point.md) · [Ember Isle](../ports/ember_isle.md) · [Pearl Shallows](../ports/pearl_shallows.md)
- Lane atlases: [West Africa lanes](../lanes/west_africa.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

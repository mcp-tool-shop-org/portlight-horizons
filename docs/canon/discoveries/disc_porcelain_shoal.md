# Blue-and-White Kiln Wreck — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_porcelain_shoal` |
| name | Blue-and-White Kiln Wreck |
| category | Shipwreck |
| region | East Indies |
| u | 0.728 |
| v | 0.278 |
| fame | 85 |
| reward_silver | 330 |
| description | "A sunken imperial junk resting upright on pale sand, its open hold glittering with intact celadon and cobalt vases." |

## 1. The Marvel

She went down on an even keel and never knew it. The imperial junk sits upright on pale sand in clear jade-green water, masts gone but hull whole, as composed below the sea as she ever was above it. Her hatches stand open, and the hold is the wonder: tier upon tier of packed porcelain — celadon bowls green as the water that keeps them, cobalt-and-white vases still nested in the ghosts of their straw — all of it glittering when the sun stands high and the light reaches down the companionways. `[invented]` Reef fish patrol the deck in lacquer colors, as if the cargo had dissolved into the sea's own livery, and the great carved stern — some say it bears a dragon, some a chrysanthemum — grows a soft fur of weed that divers refuse to clean, calling it her mourning coat.

## 2. Expedition Field Lore

`[invented]` The wreck lies in the kilns' own home water, square in the Monsoon belt and clear of every named current — which is the puzzle, for no stream drove her ashore and no reef shows within a cable. The Jade Port kiln masters' guild, who claim her cargo by pattern if not by law, hold that she foundered at a monsoon peak, swamped by the surge-driven chop that piles up when the belt's winds reach their hardest, and settled gently where she filled. Divers out of Jade Port work her in the turning weeks between monsoons when the water lies clearest; their tally-board prices a raised celadon bowl at thirty silver sound, three silver chipped, and a flogging for anyone who fins up the sand. Hazards are modest and mortal: depth at the edge of a working breath, monsoon squalls arriving in minutes, and the guild's licensed wreck-wardens, who ask to see your papers *after* you surface.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the wreck (u 0.728, v 0.278) lies nearest Jade Port (u 0.680, v 0.240) — a short sail east-southeast of the kiln quays — with Monsoon Reach (u 0.750, v 0.390) to the south and Silk Haven (u 0.805, v 0.185) to the northeast; the Jade Port–Monsoon Reach shuttle passes close aboard the site.

- `[invented]` Jade Port, kiln-quay teahouse: "East of the harbour, where the shuttle lane bends. On a high-sun day you can lean over the rail and see her whole — a ship-shaped shadow full of sky-blue stars. The old painters row out just to study the glaze."
- `[invented]` Monsoon Reach, crossroads tavern: "Northbound crews call her the Glitter. Steersmen hate her — half the watch crowds the lee rail when she passes under the hull, and the trim goes to ruin."
- `[invented]` Silk Haven, guild veranda: "An emporium buyer offered the kiln guild a fortune in silver for salvage rights entire. They served him tea and told him the sea had outbid him."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.728, v 0.278) snaps to the nearest open water if needed — the mark rides the navigable water over the sand flat.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the wreck renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **85 fame** and **330 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Jade Port](../ports/jade_port.md) · [Monsoon Reach](../ports/monsoon_reach.md) · [Silk Haven](../ports/silk_haven.md)
- Lane atlas: [East Indies lanes](../lanes/east_indies.md)

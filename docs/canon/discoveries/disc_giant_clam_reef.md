# Garden of Giant Tridacna — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_giant_clam_reef` |
| name | Garden of Giant Tridacna |
| category | Fauna |
| region | South Seas |
| u | 0.824 |
| v | 0.606 |
| fame | 110 |
| reward_silver | 420 |
| description | "Iridescent cobalt-mantled giant clams resting across a sunlit coral shelf far from any chartered shipping lane." |

## 1. The Marvel

The shelf lies drowned in sunlight: a shallow coral plain of cream and rose, and set across it in loose procession, the clams. Giant tridacna broader than a longboat's beam, each shell a fluted fortress, each open mantle a banner of living color — cobalt shot with turquoise, peacock-eyed, no two patterned alike. They feed on light itself, and at high sun the whole garden flickers like stained glass laid on the seabed. `[invented]` When a hull's shadow crosses them the mantles withdraw in a slow wave, shell after shell closing with a felt thump, and the reef goes grey — then, patience rewarded, blooms back open in blue.

`[invented]` Among them stand pearl-bearing elders the divers name like ships, and leave unworked: a pearl the size of a fist is worth less, they say, than knowing where one grows.

## 2. Expedition Field Lore

`[invented]` The garden's water is a borderland: its chart position sits just north of the Roaring Trades' line, in the Monsoon belt's last reach, and squarely inside the Monsoon & Coral Gyre — the ≈3.2-knot stream slides southwest over the shelf, so a boat that stops pulling is quietly somewhere else a glass later. True to its description, no charted lane passes near; the nearest keels belong to Coral Throne's pearl fleet, two days northwest-about. The king's divers found the garden generations back, chasing the gyre's drift-lines, and the court has managed it since with a shrewdness traders respect: a fixed number of shells worked each season, tribute pearls paid in silver-weight, and exile from the reef for any crew that takes a mantle for its shell alone. The expedition hazards are gentle and absolute — current set, sun-blindness off the pale coral, and the long empty sail home if the king's wardens find your permit imaginative.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the shelf (u 0.824, v 0.606) lies nearest Coral Throne (u 0.875, v 0.705) to the southeast and Spice Narrows (u 0.735, v 0.550) to the west-northwest — open water in every other direction.

- `[invented]` Coral Throne, pavilion shade: "Northwest of the kingdom, where the gyre runs over the pale shelf. The court calls it the Blue Garden and counts every shell. Ask leave before you anchor; the wardens ask after, and less kindly."
- `[invented]` Spice Narrows, drying-shed den: "A syndicate diver came back from the east talking of clams you could sleep in, blue as lamp-glass. He also came back short his skiff and his permit, so weigh the story with the fine."
- `[invented]` Coral Throne, quay-end firepit: "The old divers say the garden dreams the sea's colors and wears what it dreams. Cross it at noon under bare steerage and you'll believe them."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.824, v 0.606) snaps to the nearest open water if needed — the mark rides the navigable water over the shelf.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Garden renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **110 fame** and **420 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Coral Throne](../ports/coral_throne.md) · [Spice Narrows](../ports/spice_narrows.md)
- Lane atlases: [South Seas lanes](../lanes/south_seas.md) · [East Indies lanes](../lanes/east_indies.md)

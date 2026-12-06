# Cliff of the Wind Pagoda — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_golden_pagoda` |
| name | Cliff of the Wind Pagoda |
| category | Ancient Wonder |
| region | East Indies |
| u | 0.858 |
| v | 0.478 |
| fame | 95 |
| reward_silver | 370 |
| description | "A seven-tiered gilded timber spire balanced atop a sheer sea needle, its bronze chimes audible a league offshore." |

## 1. The Marvel

A needle of dark rock stands sheer out of the eastern sea, no wider at its crown than a junk is long — and balanced upon it, impossibly, a seven-tiered pagoda of gilded timber, its upswept eaves stacked like wings about to open. No stair climbs the needle. No landing serves it. Yet the gilding is kept: it burns at dawn and smoulders at dusk, and under the full monsoon sun the spire is a lit candle visible from the deep channel. From every tier hang bronze chimes, and the belt's winds play them without rest — a shifting, bell-metal music that carries a league or more downwind, changing key when the monsoon changes quarter. `[invented]` Sailors claim you can hear the season turn in it: the chimes ring bright and climbing in the southwest airs, low and tolling in the northeast.

## 2. Expedition Field Lore

`[invented]` The needle stands in open Monsoon-belt water east of the archipelago, outside every current corridor — the Monsoon & Coral Gyre gathers just to the south, so a ship drifting too far down-channel finds a westward set waiting. Who gilds the pagoda is the standing mystery of the eastern sea. The Dragon's Gate garrison, whose patrols pass within sight on the fortress's southern rounds, has watched the spire for a generation and logged no boat, no ladder, no light but the sun's. The one scholarly expedition — a hydrographer's cutter out of Monsoon Reach, in the gentle weeks between monsoons — circled the needle for six days, sketched every tier, paid out ninety silver in crew bonuses for mast-head watches, and recorded only this: the chimes never once fell silent, even in a flat calm. Hazards: the needle's bare-rock surge, monsoon-peak squalls that turn the channel white, and the strict attention of fortress patrols toward anyone who anchors too long and stares too hard.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the needle (u 0.858, v 0.478) stands nearest Dragon's Gate (u 0.890, v 0.320) to the north, with Monsoon Reach (u 0.750, v 0.390) northwest and Spice Narrows (u 0.735, v 0.550) west — the Warden's Slant between the fortress and the Narrows passes through the waters nearby.

- `[invented]` Dragon's Gate, garrison canteen: "South of the fortress rounds there's a gold tooth in the sea's jaw. The warden's standing order: log the chimes' key at every passing. Nobody will say why the log matters."
- `[invented]` Monsoon Reach, crossroads tavern: "When the wind turns and the whole harbour smells of rain, the old pilots say the pagoda rang it first. One swears he beat the monsoon home by a full day once, sailing on nothing but the change in that music."
- `[invented]` Spice Narrows, drying-shed den: "A syndicate crew rowed in by night to scrape a handful of gilding. They came back with their paint pots full of seawater and won't be questioned about the ringing."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.858, v 0.478) snaps to the nearest open water if it falls on the needle — the mark rides the navigable water beneath the spire.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Pagoda renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **95 fame** and **370 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Dragon's Gate](../ports/dragons_gate.md) · [Monsoon Reach](../ports/monsoon_reach.md) · [Spice Narrows](../ports/spice_narrows.md)
- Lane atlas: [East Indies lanes](../lanes/east_indies.md)

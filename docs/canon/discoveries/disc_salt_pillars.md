# Pillars of the Salt Kings — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_salt_pillars` |
| name | Pillars of the Salt Kings |
| category | Natural Marvel |
| region | Mediterranean |
| u | 0.488 |
| v | 0.402 |
| fame | 65 |
| reward_silver | 230 |
| description | "Blinding white hexagonal salt sea-stacks carved by centuries of corsair-channel spray south of the central sea." |

## 1. The Marvel

South of the central sea the water turns a deep working blue, and out of it rise the Pillars: clustered hexagonal sea-stacks of crystalline salt-rock, white past white, so bright under the Mediterranean sun that helmsmen steer by their glare with eyes averted. Spray has fluted their flanks into organ-pipe columns; each winter's storms shave them and each summer's heat bakes a fresh glittering rind. `[invented]` At dawn and dusk they go rose and amber like heated glass, and in rain they weep brine in sheets, so a becalmed crew can hear the archipelago hiss.

`[invented]` The name is older than any living flag: cove tradition holds that the corsair captains once crowned their elected "salt kings" on the tallest stack, the throne dissolving a little under every reign — which the corsairs considered the entire point.

## 2. Expedition Field Lore

`[invented]` The Pillars stand in light Mediterranean Breezes, clear of every named current — still water by the chart, dangerous water by the company it keeps, for they rise a short sail southeast of Corsair's Rest, and the great Smuggler's Run to the east passes nearly over them. Honest surveyors have therefore always traveled in borrowed colors. The one formal expedition — a Porto Novo chartmaster with a corsair pilot under paid truce — fixed the stacks' positions by triangulating from the masthead at noon, the only hour the glare allows measurement at all. Costs ran to smoked glass for every observer, double water rations (the salt air raises a thirst), and a diplomatic cask of rum for the cove. Hazards: snow-blind glare, razor salt ledges just awash to the south, and hosts who regard the Pillars as their own front gate.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the Pillars (u 0.488, v 0.402) stand nearest Corsair's Rest (u 0.445, v 0.365) — barely a watch's sail to the northwest — with Crosswind Isle (u 0.625, v 0.435) far east and Al-Manar (u 0.505, v 0.170) far north.

- `[invented]` Corsair's Rest, cliff tavern: "Southeast, within a glass of the tower. White teeth in blue water. We don't chart them for outsiders — a reef that blinds is worth three that don't."
- `[invented]` Corsair's Rest, quay-end bench: "Smugglers on the long eastern run set their departure by the glare on the horizon. When the Pillars burn rose at your back, you're on the line for the Narrows."
- `[invented]` Al-Manar, bazaar coffee bench: "A salt merchant swore the stacks are sweet salt through and through — a mountain of money standing in free water. He fitted out a barque to quarry them. The cove explained the tariff."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.488, v 0.402) snaps to the nearest open water if it falls on rock — the mark rides the navigable water beside the stacks.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) betrays the site, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Pillars render as a warm golden astrolabe star with their name label, visible within 2200 px.
- Reporting the charted discovery earns **65 fame** and **230 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Corsair's Rest](../ports/corsairs_rest.md) · [Al-Manar](../ports/al_manar.md) · [Crosswind Isle](../ports/crosswind_isle.md)
- Lane atlases: [Mediterranean lanes](../lanes/mediterranean.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

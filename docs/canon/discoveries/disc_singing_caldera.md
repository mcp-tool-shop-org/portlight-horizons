# Caldera of Singing Ash — Discovery Dossier

## 0. At a Glance (Grounded Stats)

| Field | Value |
|---|---|
| id | `disc_singing_caldera` |
| name | Caldera of Singing Ash |
| category | Natural Marvel |
| region | South Seas |
| u | 0.635 |
| v | 0.805 |
| fame | 115 |
| reward_silver | 440 |
| description | "A half-drowned obsidian volcanic crater venting turquoise mineral plumes beneath a perpetual halo of steam." |

## 1. The Marvel

The crater's seaward wall collapsed in some ancient convulsion, and the ocean moved in: what remains is a black obsidian amphitheater half-full of sea, its glassy walls rising sheer from water that should be ink-blue and instead glows an unearthly mineral turquoise, fed by vents that smoke along the drowned floor. Over it all hangs the halo — a standing crown of steam that the Roaring Trades comb into a long white banner streaming west, visible from leagues out. And the caldera sings. `[invented]` Wind crossing the broken rim, vents breathing below, ash-fine cinder hissing down the inner slopes — together they make a low, fluting chord that swells and fades with the trades, as if the mountain were being played.

`[invented]` Nothing grows on the glass walls, yet the hot turquoise water teems: pale shrimp in drifts, and fish found nowhere else, blind and bright as coins.

## 2. Expedition Field Lore

`[invented]` The caldera stands in the Roaring Trades' water a short sail west of Ember Isle — close enough that the island's dive-crews treat it as their own back shrine, and its steam banner serves half the south as a weather vane (when the halo lies flat and shredded, the trades are at their worst; when it climbs, a rare easing is coming). The Monsoon & Coral Gyre passes just north of the site, outside its corridor but near enough that a drifting boat finds a westward set. Ember Isle's medicine-gatherers were first in: the turquoise water, worked carefully, yields mineral salts their healers prize, and the island's ledgers show the trade in silver going back generations. The one guild expedition to sound the inner basin lost no lives but two thermometers and a longboat's worth of nerve: the hazards are glass-sharp ledges at the breach, scalding vent-water in patches, cinder squalls off the rim in a hard blow, and the standing rule that you do not sing back.

## 3. Tavern Rumor Leads

Port proximity derived from chart coordinates: the caldera (u 0.635, v 0.805) lies hard by Ember Isle (u 0.655, v 0.760) — the closest port-to-marvel pairing in the south — with Typhoon Anchorage (u 0.770, v 0.845) a longer run east.

- `[invented]` Ember Isle, obsidian-quay bar: "West-southwest, under the steam crown. Our healers' best salts come out of that blue water. Go at slack, keep off the glass ledges, and if the mountain's singing loud, it isn't asking for company."
- `[invented]` Ember Isle, net-menders' fire: "The old divers say the caldera is the volcano's widow — still warm, still singing, wearing the sea for mourning. They pour a cup of rum off the breach before they work. Cheap rent, all considered."
- `[invented]` Typhoon Anchorage, breakwater tavern: "Westbound crews steer on the steam banner when the cloud sits low. The day the halo ever stops, the pilots say, make for deep water and don't ask questions."

## 4. Survey Notes

Grounded in `discovery_layer.gd` and `world_map_data.gd`:

- The chart anchor (u 0.635, v 0.805) snaps to the nearest open water if it falls on the crater rim — the mark rides the navigable water at the breach.
- Within ~1100 px, the uncharted golden sea shimmer (pulsing ring, small gold star) appears, brightening as you close.
- Within ~660 px, the **"? Uncharted Wonder [Q] Spyglass"** prompt appears.
- Pressing **[Q]** triggers the 2.8-second brass sweep ring (~45 px to ~505 px) with a golden bearing arrow when a hint is near.
- Charted, the Caldera renders as a warm golden astrolabe star with its name label, visible within 2200 px.
- Reporting the charted discovery earns **115 fame** and **440 silver**.

## 5. Cross-Links

- [Regional canon](../regions.md) · [BIBLE](../BIBLE.md)
- Nearest ports: [Ember Isle](../ports/ember_isle.md) · [Typhoon Anchorage](../ports/typhoon_anchorage.md)
- Lane atlases: [South Seas lanes](../lanes/south_seas.md) · [Inter-Regional lanes](../lanes/inter_regional.md)

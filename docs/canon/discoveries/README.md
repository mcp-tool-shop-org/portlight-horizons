# Uncharted Discoveries — 15 World Marvels

Fifteen uncharted **World Discoveries** lie hidden in the fog of war across the five seas (and one in the open water between them). Each is a one-of-a-kind marvel — ancient wonders, shipwrecks, natural spectacles, and living fauna — placed at a fixed chart position (u, v) and snapped to the nearest open water if its coordinates fall on land.

**How charting works (grounded in `discovery_layer.gd` / `world_map_data.gd`):** sail near an uncharted site and the sea itself betrays it — a golden shimmer (a pulsing ring and small gold star) appears on the water within ~1100 px of the ship, brightening as you close. Inside ~660 px a prompt rises over the site: **"? Uncharted Wonder [Q] Spyglass"**. Pressing **[Q]** sweeps a brass spyglass ring outward for 2.8 seconds (expanding from ~45 px to ~505 px radius), and when a hint is near, a golden bearing arrow points the way. Once charted, the marvel is drawn (within 2200 px) as a warm golden astrolabe star with its name on a dark label. Reporting a charted discovery earns its listed **fame** and **reward in silver**.

## Index — by Region

| Discovery | Category | Fame | Reward (silver) |
|---|---|---|---|
| **North Atlantic** | | | |
| [Sunken Fjord Runestones](./disc_fjord_runestones.md) | Ancient Relic | 65 | 240 |
| [The Drowned Abbey Bell](./disc_bronze_bell.md) | Maritime Ruin | 55 | 210 |
| **Mediterranean** | | | |
| [Shattered Harbour Colossus](./disc_colossus_foot.md) | Ancient Wonder | 70 | 260 |
| [Phoenician Amphora Shoal](./disc_amphora_reef.md) | Shipwreck | 60 | 220 |
| [Pillars of the Salt Kings](./disc_salt_pillars.md) | Natural Marvel | 65 | 230 |
| **West Africa** | | | |
| [Monolith of the Baobab Cape](./disc_baobab_cape.md) | Natural Marvel | 75 | 280 |
| [Lagoon of White Herons](./disc_ivory_atoll.md) | Fauna | 80 | 300 |
| [Cape of Singing Leviathans](./disc_whale_cape.md) | Fauna | 95 | 360 |
| **Central Ocean** | | | |
| [Wreck of the Santa Luciana](./disc_lost_caravel.md) | Shipwreck | 90 | 340 |
| **East Indies** | | | |
| [Sunken Banyan Sanctuary](./disc_banyan_temple.md) | Ancient Wonder | 100 | 390 |
| [Blue-and-White Kiln Wreck](./disc_porcelain_shoal.md) | Shipwreck | 85 | 330 |
| [Cliff of the Wind Pagoda](./disc_golden_pagoda.md) | Ancient Wonder | 95 | 370 |
| **South Seas** | | | |
| [Caldera of Singing Ash](./disc_singing_caldera.md) | Natural Marvel | 115 | 440 |
| [Garden of Giant Tridacna](./disc_giant_clam_reef.md) | Fauna | 110 | 420 |
| [The Star-Carved Atoll Ring](./disc_star_atoll.md) | Ancient Wonder | 135 | 520 |
| **Totals (15 discoveries)** | | **1295** | **4910** |

## Cross-Links

- [Regional architecture & atmosphere canon](../regions.md)
- [Master Design & Visual Canon Bible](../BIBLE.md)
- [Port dossiers](../ports/README.md)
- [Sea Lanes Atlas](../lanes/README.md)

# Port Dossier Canon — The 20 Harbours of Portlight Horizons

The painted sea of **Portlight Horizons** spans a vast `24,576 × 18,432` px ocean divided into five interconnected regions — **North Atlantic**, **Mediterranean**, **West Africa**, **East Indies**, and **South Seas** — stitched together by 43 charted sea lanes. Twenty walkable harbours anchor that world: each one a fixed, viewer-facing oblique Salt Road street of stone quays and leaning warehouses, with five enterable doors (Market, Tavern, Shipyard, Merchant Guild, Harbour Pier). Every price, fee, wage, and cargo manifest in this canon is paid in **silver**, the sole currency of the world.

Each dossier below grounds one port in its exact simulation stats from `world_content.json`, its approved `b1_ports` panorama imagery, its full market table, its walkable doors, its connected lanes, and its cultural lore. Grounded numbers are copied verbatim from data; anything imaginative is tagged `[invented]` inline.

**Derivation rule used throughout this canon:** a port's **Specialty Exports** are the market goods with `local_affinity >= 1.1` (locally abundant, cheap to buy here), and its **Scarce Imports** are the goods with `local_affinity <= 0.7` (locally scarce, in high demand, sell high here). Goods are listed by display name (e.g. `iron` → Iron Ore). Contraband goods (Opium, Black Powder, Stolen Cargo) trade only at `black_market` ports: Corsair's Rest and Spice Narrows.

---

## North Atlantic

| Port | port_fee | provision_cost | repair_cost | crew_cost | features | Specialty Exports | Scarce Imports |
|---|---|---|---|---|---|---|---|
| [Ironhaven](./ironhaven.md) | 6 | 2 | 1 | 4 | shipyard | Iron Ore, Weapons, Pelts | Grain, Cotton, Silk, Rum |
| [Stormwall](./stormwall.md) | 10 | 2 | 2 | 3 | — | Weapons, Grain, Medicines | Rum, Tobacco, Silk |
| [Thornport](./thornport.md) | 5 | 1 | 3 | 3 | — | Tea, Tobacco, Timber, Pelts | Medicines, Silk, Spice, Porcelain |

## Mediterranean

| Port | port_fee | provision_cost | repair_cost | crew_cost | features | Specialty Exports | Scarce Imports |
|---|---|---|---|---|---|---|---|
| [Porto Novo](./porto_novo.md) | 5 | 1 | 2 | 4 | shipyard | Grain, Rum | Cotton, Dyes, Porcelain |
| [Al-Manar](./al_manar.md) | 8 | 3 | 4 | 6 | — | Spice, Medicines | Grain, Porcelain, Rum, Tea, Iron Ore, Pelts |
| [Silva Bay](./silva_bay.md) | 4 | 2 | 1 | 5 | shipyard | Timber, Iron Ore, Pelts | Cotton, Weapons, Rum, Silk |
| [Corsair's Rest](./corsairs_rest.md) | 3 | 2 | 3 | 2 | black_market | Weapons, Rum, Tobacco, Pelts, Black Powder, Stolen Cargo | Silk, Medicines, Grain, Opium |

## West Africa

| Port | port_fee | provision_cost | repair_cost | crew_cost | features | Specialty Exports | Scarce Imports |
|---|---|---|---|---|---|---|---|
| [Sun Harbor](./sun_harbor.md) | 5 | 2 | 4 | 3 | — | Cotton, Iron Ore, Dyes, Pelts | Silk, Spice, Porcelain |
| [Palm Cove](./palm_cove.md) | 3 | 1 | 5 | 3 | — | Rum, Cotton, Tobacco | Grain, Timber, Silk, Iron Ore |
| [Iron Point](./iron_point.md) | 4 | 3 | 3 | 4 | — | Iron Ore | Grain, Porcelain, Weapons, Rum, Medicines |
| [Pearl Shallows](./pearl_shallows.md) | 4 | 2 | 4 | 4 | — | Pearls, Cotton, Dyes | Medicines, Grain, Silk, Rum |

## East Indies

| Port | port_fee | provision_cost | repair_cost | crew_cost | features | Specialty Exports | Scarce Imports |
|---|---|---|---|---|---|---|---|
| [Jade Port](./jade_port.md) | 10 | 3 | 3 | 7 | — | Porcelain, Silk, Tea, Spice | Grain, Iron Ore, Rum, Pelts, Cotton |
| [Monsoon Reach](./monsoon_reach.md) | 8 | 2 | 2 | 6 | shipyard | Spice, Silk | Cotton, Timber, Rum, Grain |
| [Silk Haven](./silk_haven.md) | 7 | 3 | 5 | 8 | — | Silk, Porcelain | Rum, Dyes, Iron Ore, Cotton, Grain, Pelts |
| [Crosswind Isle](./crosswind_isle.md) | 6 | 2 | 3 | 5 | safe_harbor | — | — |
| [Dragon's Gate](./dragons_gate.md) | 9 | 2 | 3 | 7 | — | Tea, Porcelain | Medicines, Iron Ore, Tobacco, Rum, Cotton, Pelts |
| [Spice Narrows](./spice_narrows.md) | 5 | 3 | 5 | 6 | black_market | Spice, Pearls, Opium | Weapons, Grain, Rum, Black Powder |

## South Seas

| Port | port_fee | provision_cost | repair_cost | crew_cost | features | Specialty Exports | Scarce Imports |
|---|---|---|---|---|---|---|---|
| [Ember Isle](./ember_isle.md) | 6 | 2 | 4 | 5 | — | Medicines, Dyes, Iron Ore | Grain, Timber, Weapons, Rum, Pelts, Cotton |
| [Typhoon Anchorage](./typhoon_anchorage.md) | 4 | 1 | 2 | 4 | shipyard | Pearls, Timber, Spice | Silk, Porcelain, Rum, Grain |
| [Coral Throne](./coral_throne.md) | 7 | 1 | 4 | 5 | — | Pearls, Tobacco, Rum | Weapons, Silk, Tea, Grain, Pelts, Porcelain |

---

## See Also

- [Regional Architecture, Climate & Trade Canon](../regions.md)
- [Master Design & Visual Canon Bible](../BIBLE.md)
- [Sea Lane Atlas](../lanes/README.md)
- [World Discoveries Canon](../discoveries/README.md)

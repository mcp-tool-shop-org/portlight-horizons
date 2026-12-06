# Sea Lanes Atlas — 43 Charted Trade Lanes

The grounded navigation canon for every charted trade lane in **Portlight Horizons**. All route numbers (distance, danger, minimum ship class, lore) come verbatim from `data/world_content.json`; all winds, currents, and sailing physics come from `scripts/world_map_data.gd` and `scripts/ship_controller.gd`. Anything beyond those sources is tagged `[invented]` inside the atlases.

Routes whose two endpoints share a region live in that region's atlas; every lane that bridges two regions lives in the Inter-Regional atlas.

## Atlas Index

| Atlas | Routes | Waters |
|---|---|---|
| [North Atlantic](./north_atlantic.md) | 3 | Ironhaven, Stormwall, Thornport |
| [Mediterranean](./mediterranean.md) | 5 | Porto Novo, Al-Manar, Silva Bay, Corsair's Rest |
| [West Africa](./west_africa.md) | 5 | Sun Harbor, Palm Cove, Iron Point, Pearl Shallows |
| [East Indies](./east_indies.md) | 11 | Crosswind Isle, Jade Port, Monsoon Reach, Silk Haven, Dragon's Gate, Spice Narrows |
| [South Seas](./south_seas.md) | 3 | Ember Isle, Typhoon Anchorage, Coral Throne |
| [Inter-Regional](./inter_regional.md) | 16 | The long crossings between the five seas |
| **Total** | **43** | |

---

## Ocean Currents — The Four Named Highways

Grounded in `_build_ocean_currents()`. Each current is a spline corridor: full push near the spline core, fading smoothly to nothing at the stated width (the falloff reaches full strength within roughly the inner 15% of the corridor). Current knots = strength in px/s ÷ 18. The stream vector is real drift — it pushes the hull whether your sails draw or not (see Sailing Physics below).

### North Atlantic Drift
- **Width:** 1450 px · **Strength:** 56 px/s ≈ **3.1 knots**
- **Spline path (u, v):** (0.05, 0.34) → (0.14, 0.33) → (0.24, 0.33) → (0.35, 0.30) → (0.46, 0.27) → (0.56, 0.26)
- A broad west-to-east river entering the chart off the northwestern edge south of Stormwall, running under Thornport, then climbing gently northeast past Silva Bay's offing and along the Mediterranean's southern approaches to die out in the eastern strait near u 0.56.
- **Lanes that ride it:** Stormwall–Thornport and Corsair's Rest–Stormwall sit in the corridor for most of their length; Silva Bay–Corsair's Rest and Porto Novo–Corsair's Rest run largely inside it; Ironhaven–Thornport, Porto Novo–Silva Bay, and Al-Manar–Silva Bay brush it. Southbound crossings (Porto Novo–Sun Harbor, Al-Manar–Sun Harbor, Al-Manar–Monsoon Reach, Ironhaven–Jade Port) cut across its flow for roughly a third to half of their run.

### Canary & Gold Coast Current
- **Width:** 1350 px · **Strength:** 52 px/s ≈ **2.9 knots**
- **Spline path (u, v):** (0.24, 0.42) → (0.16, 0.52) → (0.10, 0.65) → (0.11, 0.78) → (0.19, 0.90) → (0.34, 0.94)
- The southbound conveyor of the West African coast: it peels away southwest below the Mediterranean approaches, hugs the coast past Sun Harbor's and Palm Cove's offings, rounds the southern cape, and curls east along the chart's bottom.
- **Lanes that ride it:** Silva Bay–Palm Cove spends over a third of its run inside the corridor; Sun Harbor–Pearl Shallows and Palm Cove–Pearl Shallows touch its eastern margin near Pearl Shallows, as does Pearl Shallows–Crosswind Isle and Pearl Shallows–Coral Throne at their western ends.

### Equatorial Trade Current
- **Width:** 1500 px · **Strength:** 62 px/s ≈ **3.4 knots** — the strongest stream on the chart
- **Spline path (u, v):** (0.45, 0.58) → (0.52, 0.52) → (0.58, 0.48) → (0.67, 0.52) → (0.70, 0.62)
- The eastbound highway across the Central Sea: it rises northeast out of mid-ocean, crests near u 0.58, and bends southeast toward the East Indies approaches. Crosswind Isle itself sits on the corridor's northeastern edge.
- **Lanes that ride it:** Iron Point–Crosswind Isle runs almost entirely inside it; Sun Harbor–Crosswind Isle (The Long Crossing), Pearl Shallows–Crosswind Isle, and Corsair's Rest–Spice Narrows ride it for over half their length; the lanes fanning out of Crosswind Isle (to Jade Port, Monsoon Reach, Silk Haven, Dragon's Gate) and the southern Spice Narrows lanes catch its edge.

### Monsoon & Coral Gyre
- **Width:** 1400 px · **Strength:** 58 px/s ≈ **3.2 knots**
- **Spline path (u, v):** (0.92, 0.52) → (0.84, 0.62) → (0.75, 0.67) → (0.64, 0.68) → (0.55, 0.74) → (0.58, 0.88)
- The great southwest sweep: it gathers east of Dragon's Gate, pours down through the gap between the Spice Archipelago and the South Seas, runs west past Ember Isle's northern offing, then plunges south to exit the chart's bottom.
- **Lanes that ride it:** Spice Narrows–Ember Isle (The Volcanic Passage) spends three-quarters of its run in the gyre; Ember Isle–Coral Throne and Crosswind Isle–Ember Isle about half; Monsoon Reach–Typhoon Anchorage (Typhoon Alley) and Pearl Shallows–Coral Throne cross it for a third to a half of their length.

---

## Wind Belts — The Five Airs

Grounded in `get_wind_at()`. Every belt carries a slow drifting pressure wave and short gusts; wind over the open sea always stays between 4.5 and 28 knots.

| Belt | Zone (u, v) | Base Wind | Behavior |
|---|---|---|---|
| **Prevailing Westerlies** | u < 0.27 and v < 0.43 | ~16.5 kn | Brisk and steady, blowing west to east across the North Atlantic. |
| **NE Trade Winds** | u < 0.52 and v ≥ 0.45 | ~15.0 kn | The classic northeast-to-southwest highway down the West African coast. |
| **SW / NE Monsoon** | u ≥ 0.52 and v < 0.62 | ~14.5 kn, surging up to ~+4.5 kn at season peak | Swings between the SW Monsoon (driving toward the northeast) and the NE Monsoon (driving toward the southwest) on a ~60-day sine cycle — the airs reverse roughly every 30 days. Timing is everything in the Indies. |
| **Roaring Trades** | u ≥ 0.52 and v ≥ 0.62 | ~18.0 kn | The fiercest belt on the chart, roaring east to west across the South Seas. |
| **Mediterranean Breezes** | the fallback basin between the belts above (roughly u 0.27–0.52 with v < 0.45) | ~11.5 kn | Light, shifty, variable airs — gentle sea breezes that swing widely with the pressure wave. |

---

## Ship Classes

Exact values from the `ships` table in `data/world_content.json`. Prices and daily wages are in silver.

| Ship | speed | hull_max | cargo_cap | crew | max_supplies_days | price | daily_wage | storm_resist | cannons | maneuver |
|---|---|---|---|---|---|---|---|---|---|---|
| Coastal Sloop (`coastal_sloop`) | 8 | 60 | 30 | 3–12 | 16.0 | 280 | 1 | 0.0 | 2 | 0.9 |
| Swift Cutter (`swift_cutter`) | 9 | 70 | 50 | 5–16 | 20.0 | 450 | 1 | 0.15 | 2 | 0.8 |
| Trade Brigantine (`trade_brigantine`) | 6 | 100 | 80 | 8–24 | 28.0 | 800 | 2 | 0.3 | 6 | 0.5 |
| Merchant Galleon (`merchant_galleon`) | 4 | 160 | 150 | 15–40 | 42.0 | 2200 | 3 | 0.6 | 12 | 0.3 |

Every route lists a `min_ship_class` (sloop / cutter / brigantine / galleon). The fore-and-aft sloop and cutter point high and turn quick but carry no storm margin; the square-rigged brigantine and galleon are slower and wider in the dead zone, yet fly on a broad reach, shrug off weather, and swallow cargo.

---

## Sailing Physics Primer

Grounded in `ship_controller.gd`:

- **Polar diagrams & In Irons.** Each rig has a dead zone centered dead upwind — Coastal Sloop 26°, Swift Cutter 28°, Trade Brigantine 36°, Merchant Galleon 45°. Inside it the sails luff at a crawl (18% drive, "IN IRONS — TACK!") and the only cure is genuine tacking, working up at roughly 45° off the eye of the wind. The points of sail: **Close-Hauled** (out to 68° off the eye, modest drive), **Beam Reach** (to 112°, near full drive), **Broad Reach** (to 156° — the fastest point for every rig, from 1.22× drive on the sloop to 1.38× on the galleon), and **Running** dead downwind (1.04×–1.22×).
- **Storms & reefing.** When a cyclone's intensity passes the battering threshold, an unreefed hull is pounded hard. Reefing sails (Space) protects 80% of hull damage; the ship's own `storm_resist` plus a navigator's bonus (capped at 0.78 combined) cuts what remains by up to 65% of that resist. Storms also grind down crew morale — less so under reefed canvas — and a hull at zero founders. One mercy: rain squalls caught in the canvas top up about 1.5 days of drinking water.
- **Currents — leeway & slingshot.** The ocean current vector is added straight onto the hull: ride a stream your way and your speed over ground leaps; fight it and you crawl or are set sideways off your course line. Even at anchor the stream still drags the hull at about one-fifth strength.
- **Knots.** All speeds convert at 18 world px/s per knot — true for sails, streams, and speed over ground alike.

---

## Cross-Links

- [Regional architecture & atmosphere canon](../regions.md)
- [Master Design & Visual Canon Bible](../BIBLE.md)
- [Port dossiers](../ports/README.md)
- [Uncharted Discoveries canon](../discoveries/README.md)

---
title: Architecture, Verification & Security
description: Technical architecture, data schemas, atomic save design, headless CI verification, and offline security scope.
sidebar:
  order: 8
---

## Technical Architecture

Portlight Horizons is a pure **GDScript / Godot 4.7** project with zero native binary blobs or external runtime package dependencies:

| Module | File | Responsibility |
|--------|------|----------------|
| **World Generator & Nav Grid** | `scripts/world_map_data.gd` | Procedural `24,576 × 18,432` landmass/bathymetry raster, flood-fill port & discovery reachability proof, wind belts, and 4 ocean currents. |
| **Main Orchestrator** | `scripts/main_sea.gd` | Scene lifecycle across `CaptainSelect`, open-sea voyage, `PortTown`, `HarbourDesk`, `NavalDuel`, audio cues, fog-of-war updates, and `--verify-only` self-test. |
| **Sail Physics** | `scripts/ship_controller.gd` | Polar sail curves, current drift, hull/crew/morale/ration consumption, and shipyard refit stats. |
| **Fair Economy & Quests** | `scripts/economy_manager.gd` | Monotonic unit-by-unit `quote_buy` / `quote_sell`, FIFO cargo lots, Guild contracts, 15 discoveries, 6 captains, 6 mates, and 3 Fame tracks. |
| **Painted 2.5D Quays** | `scripts/port_town.gd` | Per-port perspective walk calibration across 20 Salt Road harbour panoramas, water shimmer, seabirds, and doorway plaques. |
| **Illustrated Port Desks** | `scripts/harbour_desk.gd` | Market Exchange, Harbour Tavern, Merchant Guild, Master Shipyard, and Voyage Log UI with painted interior headers and NPC portraits. |
| **Tactical Broadside Arena** | `scripts/naval_duel.gd` | Real-time 2.5D wind-aware naval combat, port/starboard cannon arcs, AI corsair maneuvering, and boarding resolution. |
| **Atomic Save System** | `scripts/save_manager.gd` | 3 manual slots + dock autosave with `.tmp` → `.bak` rotation and base64 DEFLATE fog-of-war serialization. |

## Headless Verification Gate (`scripts/verify.sh`)

Every push and pull request runs `scripts/verify.sh` on Ubuntu 24.04 under official headless Godot 4.7 (`.github/workflows/ci.yml`), asserting:

1. **Content Schema Integrity:** `data/world_content.json` contains all `18` goods, `20` ports, `4` ship classes, `6` captains, `6` mates, and `15` discoveries.
2. **100% Flood-Fill Reachability:** All `20/20` ports and `15/15` coastal/island discoveries are navigable by sea from open water.
3. **Arbitrage Proof:** Buying `10` units and immediately selling `10` units at the same port never increases player silver (`arb_safe=true`).
4. **Guild Charter & Save Roundtrip:** Contract acceptance and atomic `SaveManager` write → read → cleanup succeed deterministically (`status=PASS`).

```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Offline Security & Save Recovery

- **Zero Network Egress & Zero Telemetry:** Portlight Horizons makes no outbound HTTP, WebSocket, or analytics calls.
- **Sandboxed File Scope:** Runtime writes occur solely inside Godot's standard user data directory (`user://saves/`):
  - **Windows:** `%APPDATA%\Godot\app_userdata\Portlight Horizons\saves\`
  - **Linux:** `~/.local/share/godot/app_userdata/Portlight Horizons/saves/`
  - **macOS:** `~/Library/Application Support/Godot/app_userdata/Portlight Horizons/saves/`
- **Corrupt-Save Recovery:** Each save writes to `<slot>.json.tmp`, rotates the previous valid save to `<slot>.json.bak`, and renames atomically. If `<slot>.json` is ever damaged by power loss, `SaveManager` automatically falls back to `<slot>.json.bak`.

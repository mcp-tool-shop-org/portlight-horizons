<p align="center">
  <a href="README.md">English</a> | <a href="README.ja.md">日本語</a> | <a href="README.zh.md">中文</a> | <a href="README.es.md">Español</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.pt-BR.md">Português (BR)</a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/mcp-tool-shop-org/brand/main/logos/portlight-horizons/readme.png" width="400" alt="Portlight Horizons">
</p>

<p align="center">
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml"><img src="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://scorecard.dev/viewer/?uri=github.com/mcp-tool-shop-org/portlight-horizons"><img src="https://api.scorecard.dev/projects/github.com/mcp-tool-shop-org/portlight-horizons/badge" alt="OpenSSF Scorecard"></a>
  <a href="https://www.bestpractices.dev/projects/17840"><img src="https://www.bestpractices.dev/projects/17840/badge" alt="OpenSSF Best Practices"></a>
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/"><img src="https://img.shields.io/badge/landing-page-blue" alt="Landing Page"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/handbook/"><img src="https://img.shields.io/badge/docs-handbook-blue" alt="Handbook"></a>
</p>

**Portlight Horizons** is an Age-of-Sail 2.5D maritime trading, exploration, and naval combat RPG built in **Godot 4.7**, inspired by *Uncharted Waters: New Horizons* and painted in the early-modern **Salt Road** gouache aesthetic.

Choose one of six seafaring captains, trim your canvas to realistic trade winds and ocean currents across a 24,576 by 18,432 open sea, trade eighteen reacting commodities across twenty hand-painted coastal harbours, chart fifteen hidden discoveries, recruit specialist officers in lantern-lit taverns, and fight wind-aware broadside duels against rival corsairs.

## Quick Launch

### Requirements
- **Godot Engine 4.7+** (Standard GDScript build — Windows, Linux, or macOS)

### Run on Windows
Double-click `play.cmd` from a cloned checkout (uses the standard WinGet Godot 4.7 installation), or launch directly with any Godot 4.7 binary:

```powershell
godot --path .
```

### Run Headless Verification
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## Core Features

- **Six Playable Captains:** Launch as **Lorenzo Conti** (*Porto Novo*, Trade Brigantine), **Mateo Vale** (*Silva Bay*, Swift Cutter), **Henrik Lind** (*Stormwall*, Trade Brigantine), **Tariq Al-Mansur** (*Al-Manar*, Merchant Galleon), **Vasco Duarte** (*Palm Cove*, Coastal Sloop), or **Ernst Vermeer** (*Jade Port*, Swift Cutter) — each with distinct home waters, starting ship, treasury, and career modifiers.

- **Living 24,576 by 18,432 Open Sea:** Five ocean regions (Mediterranean, North Atlantic, West Africa, East Indies, South Seas), twenty coastal harbours verified reachable by flood-fill, polar point-of-sail speed curves, Hadley and monsoon wind belts, four ocean current highways, five moving cyclonic storm cells, merchant shipping lanes, hunting corsairs, and parchment Fog of War with a full-screen Atlas.

- **Reacting 18-Good Economy & Guild Contracts:** Monotonic unit-by-unit `quote_buy` and `quote_sell` port pricing (zero buy/sell arbitrage), FIFO cargo lots, timed Merchant Guild delivery charters, four hull classes (Coastal Sloop, Swift Cutter, Trade Brigantine, Merchant Galleon) with Cargo / Cabins / Guns shipyard refits, and Trade, Discovery, and Naval Fame tracks.

- **Uncharted World Discoveries:** Sweep uncharted coastlines, volcanic ridges, reefs, and ruins with your Spyglass to log fifteen world discoveries and sell your findings to Guild cartographers for silver and patronage.

- **20 Painted 2.5D Harbours & Specialist Officers:** Step ashore onto twenty bespoke Salt Road waterfront panoramas with calibrated perspective stone quays, animated water shimmer, and dusk/moonlight lighting to visit the **Market Exchange**, **Harbour Tavern**, **Merchant Guildhall**, and **Master Shipyard**.

- **Tactical 2.5D Naval Duels:** Maneuver for the weather gage against rival corsairs (**Scarlet Ana**, **Sergeant Kruze**, **Typhoon Mei**, **Old Coral**), fire port and starboard broadsides, grapple and board, and claim prize silver and cargo.

- **Atomic 3-Slot Saves:** Three manual slots plus automatic harbour-docking saves (`user://saves/`) backed by `.tmp` to `.bak` rotation and DEFLATE-compressed fog state.

## Controls

| Mode | Controls |
|------|----------|
| **World Sea** | `WASD` / Arrows / Click Sea to steer · Mouse Wheel to zoom · `Space` Reef / Anchor · `Q` Spyglass · `R` Half Rations · `Tab` `1x` / `2x` / `3x` speed · `E` Drop Anchor at Harbour · `M` Full Atlas · `F5` Quick Save · `Esc` Voyage Log & Saves |
| **Harbour Quay** | `A` / `D` or Click Quay / Doorway to walk · `E` Enter Building / Board Ship · `1` Market · `2` Tavern · `3` Guild · `4` Shipyard · `5` Saves · `Esc` Set Sail |
| **Naval Battle** | `A` / `D` Helm · `W` / `S` Full / Half Sails · `Space` / Click Fire Broadside · `B` Grapple & Board (`< 145 yds`) · `F` / `Esc` Break Contact |

## Project Layout

```text
portlight-horizons/
├── assets/
│   ├── art/            # 58 bespoke Salt Road paintings (ports, portraits, interiors, modules, quays)
│   └── audio/sfx/      # Maritime voyage, harbour, trade, and contract sound effects
├── data/
│   └── world_content.json  # 18 goods, 20 port markets, 4 ships, 43 routes, 24 contracts, 6 captains, 6 mates, 15 discoveries
├── docs/canon/         # Visual & world bible, regional architecture, character roster, art briefs
├── scenes/             # Main Godot 4.7 scene entrypoints
├── scripts/            # GDScript simulation, sea physics, fair economy, 2.5D harbour quays, naval duels, atomic saves
└── shaders/            # Custom water, parchment fog-of-war, and tactical battle sea shaders
```

## Security & Data Scope

**Portlight Horizons** runs **100% offline** as a single-player local desktop application:

- **Data accessed:** Reads bundled project assets (`res://`) and writes local JSON save slots (`slot_1.json`–`slot_3.json`, `autosave.json`, and `.bak` backups) exclusively inside Godot's per-user application directory (`user://saves/`).
- **No telemetry or network egress:** Makes zero network requests, collects zero analytics, and handles no credentials, wallets, or external secrets.
- Full reporting and scope policy: [SECURITY.md](SECURITY.md).

## License

Code is licensed under the [MIT License](LICENSE) (`Copyright (c) 2026 mcp-tool-shop`). Original Salt Road artwork under `assets/art/` is licensed under **CC BY 4.0** (attribution: `mcp-tool-shop`; see [assets/art/LICENSE](assets/art/LICENSE)).

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>

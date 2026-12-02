---
title: Getting Started
description: How to install, launch, control, and sail your first profitable voyage in Portlight Horizons.
sidebar:
  order: 1
---

## Requirements

- **Godot Engine 4.7+** (standard GDScript edition — no custom C++ modules or external runtime packages required)
- **Operating Systems:** Windows 10/11, Linux (`x86_64` with Vulkan or OpenGL3), macOS
- **Display:** `1280 × 720` minimum (scales cleanly to `1080p`, `1440p`, and `4K`)

## Launching the Game

Clone the repository and open or run the project root directly in Godot 4.7+:

```bash
git clone https://github.com/mcp-tool-shop-org/portlight-horizons.git
cd portlight-horizons
godot --path .
```

On Windows, if Godot 4.7 is installed via WinGet (`GodotEngine.GodotEngine`), double-click **`play.cmd`** in Explorer.

## Complete Controls Reference

### 1. Open Sea Navigation
| Input | Action |
|-------|--------|
| `W` / `S` or `Up` / `Down` | Hoist / trim sail throttle |
| `A` / `D` or `Left` / `Right` | Turn helm port / starboard |
| Left-Click on Sea | Set autopilot heading toward cursor |
| Mouse Wheel | Zoom camera (`0.45x` strategic view to `1.35x` close hull view) |
| `Space` | Reef sails / drop sea anchor |
| `Q` | Sweep nearby coastlines with **Spyglass** to reveal Discoveries |
| `R` | Toggle **Half Rations** (stretches food & water at a slow morale cost) |
| `Tab` | Cycle voyage time compression (`1x` · `2x` · `3x`) |
| `E` | Drop anchor & enter Harbour Quay when inside port approach ring |
| `M` | Toggle full-screen **World Atlas** (ports, wind belts, fog of war) |
| `F5` | Quick Save to Slot 1 |
| `Esc` | Open Voyage Log & 3-Slot Save/Load desk |

### 2. Walkable 2.5D Harbour Quay
| Input | Action |
|-------|--------|
| `A` / `D` or Click Stone Quay | Walk your Captain along the waterfront |
| Click Doorway Plaque / `E` | Enter nearest building or board your flagship |
| `1` · `2` · `3` · `4` · `5` | Jump directly to Market, Tavern, Guild, Shipyard, or Saves |
| `Esc` | Weigh anchor and return to the open sea |

### 3. Tactical 2.5D Naval Duels
| Input | Action |
|-------|--------|
| `A` / `D` | Turn helm relative to battle wind |
| `W` / `S` | Full / Half battle canvas |
| `Space` or Left-Click | Fire port or starboard cannon broadside (when enemy is in arc) |
| `B` | Grapple & Board (`< 145` yards) |
| `F` or `Esc` | Attempt to disengage and break contact |

## Your First Voyage (5-Minute Walkthrough)

1. **Choose a Captain:** On the opening screen, click any of the six Captains to preview their home harbour backdrop, vessel, silver treasury, and career modifiers. **Lorenzo Conti** (*Porto Novo*, Trade Brigantine, `750` silver) offers the most forgiving start for pure trade.
2. **Step Into Porto Novo:** Press `E` right outside Porto Novo to step onto its sunlit stone quay.
3. **Check Tavern Rumors & Guild Contracts:** Press `2` (Harbour Tavern) to read a live high-margin trade route tip and discovery rumor, then press `3` (Merchant Guild) to accept a delivery charter if one matches your route.
4. **Load Local Exports:** Press `1` (Market Exchange) and buy goods produced cheaply in Porto Novo (such as **Grain**, **Wine**, or **Olive Oil**), leaving ~`80`–`120` silver reserve for provisions and port fees.
5. **Sail With the Wind:** Weigh anchor (`Esc`), check the brass wind compass, and steer a broad reach toward **Al-Manar** or **Silva Bay** to sell at a strong profit and record your first harbour autosave.

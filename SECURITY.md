# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| 0.1.x   | Yes       |

## Reporting a Vulnerability

Email: **64996768+mcp-tool-shop@users.noreply.github.com**

Include:
- Description of the vulnerability
- Steps to reproduce
- Version or commit SHA affected
- Potential impact

### Response Timeline

| Action | Target |
|--------|--------|
| Acknowledge report | 48 hours |
| Assess severity | 7 days |
| Release fix | 30 days |

## Security & Data Scope (Threat Model)

**Portlight Horizons** is an **offline single-player Godot 4.7 desktop game** with zero network egress, zero telemetry, and zero account or credential handling.

- **Data touched:** Reads bundled read-only game data (`res://data/world_content.json`), scripts, shaders, audio, and artwork inside the project directory; reads and writes local save-slot JSON files (`slot_1.json`, `slot_2.json`, `slot_3.json`, `autosave.json`, plus `.bak` atomic backups) exclusively inside Godot's standard per-user application data folder (`user://saves/`).
- **Data NOT touched:** Does not read environment secrets, SSH keys, browser profiles, system registries, or files outside the project directory and `user://saves/` (except optional `--preview-capture=<dir>` when explicitly passed on the command line by a developer).
- **Network egress:** **None.** The game opens no HTTP, WebSocket, UDP, or telemetry connections at runtime.
- **Save integrity:** Save writes use atomic `.tmp` write + `.bak` rotation + rename (`scripts/save_manager.gd`) and validate JSON structure and DEFLATE fog buffers before restoring state, degrading gracefully if a save file is truncated or corrupted.

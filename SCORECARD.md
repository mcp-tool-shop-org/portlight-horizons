# Scorecard

> Score a repo before remediation. Fill this out first, then use SHIP_GATE.md to fix.

**Repo:** `mcp-tool-shop-org/portlight-horizons`
**Date:** `2026-12-02`
**Type tags:** `[all]` `[desktop]`

## Pre-Remediation Assessment

| Category | Score | Notes |
|----------|-------|-------|
| A. Security | 6/10 | Offline Godot 4.7 game with atomic `user://saves/` writes and zero network egress, but missing `SECURITY.md` and explicit README threat model section. |
| B. Error Handling | 8/10 | Save corruption `.bak` fallback and structured GDScript result dictionaries (`{ok, message}`), headless `--verify-only` exits `0`/`1`. |
| C. Operator Docs | 5/10 | Initial concise `README.md` and `docs/canon/` present, but missing `LICENSE`, `CHANGELOG.md`, and searchable Starlight handbook. |
| D. Shipping Hygiene | 6/10 | Built-in `--verify-only` self-check passing (`20/20` ports, `15/15` discoveries, zero arbitrage, save roundtrip), but missing `scripts/verify.sh`, `config/version`, and GitHub Actions CI. |
| E. Identity (soft) | 2/10 | Missing brand crest in `mcp-tool-shop-org/brand`, 8-language README translations, Astro landing page, and GitHub metadata. |
| **Overall** | **27/50** | Playable core & 58 bespoke Salt Road paintings complete; full-treatment release engineering needed. |

## Key Gaps

1. Add `LICENSE` (MIT + CC BY 4.0 art notice), `SECURITY.md`, and `CHANGELOG.md` (`0.1.0.0.0`).
2. Add `scripts/verify.sh` and `.github/workflows/ci.yml` running Godot 4.7 headless import + `--verify-only` + site dependency audit.
3. Publish crest to `mcp-tool-shop-org/brand` and rewrite `README.md` with brand crest, badges, controls, architecture, and security scope (zero local paths).
4. Scaffold Astro landing page + 6-page Starlight handbook (`--accent amber`) and generate 7 local translations via `polyglot-mcp`.
5. Register `portlight-horizons` in `repo-knowledge` with thesis, architecture, and relationships.

## Remediation Priority

| Priority | Item | Estimated effort |
|----------|------|-----------------|
| 1 | Phase 0 hard gates (`LICENSE`, `SECURITY.md`, `CHANGELOG.md`, `verify.sh`, `ci.yml`, identity/homepath scans) | 15m |
| 2 | Brand crest PR + finalized `README.md` + 7 local translations | 15m |
| 3 | Astro landing page + 6-page Starlight handbook + `repo-knowledge` DB + Pages/CI deploy | 20m |

## Post-Remediation

| Category | Before | After |
|----------|--------|-------|
| A. Security | 6/10 | 10/10 |
| B. Error Handling | 8/10 | 10/10 |
| C. Operator Docs | 5/10 | 10/10 |
| D. Shipping Hygiene | 6/10 | 10/10 |
| E. Identity (soft) | 2/10 | 10/10 |
| **Overall** | **27/50** | **50/50** |

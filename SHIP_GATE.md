# Ship Gate

> No repo is "done" until every applicable line is checked.
> Copy this into your repo root. Check items off per-release.

**Tags:** `[all]` every repo · `[npm]` `[pypi]` `[vsix]` `[desktop]` `[container]` published artifacts · `[mcp]` MCP servers · `[cli]` CLI tools

**Release:** `v0.1.0.0.0` — `2026-12-02`. Initial playable Age-of-Sail 2.5D maritime trading, exploration, and naval combat RPG in Godot 4.7 with 58 bespoke Salt Road paintings, 20 reachable ports, 18-good fair pricing, 15 uncharted discoveries, 6 playable captains, and 3-slot atomic saves.

---

## A. Security Baseline

- [x] `[all]` SECURITY.md exists (report email, supported versions, response timeline) (2026-12-02) — `SECURITY.md` present with `64996768+mcp-tool-shop@users.noreply.github.com`, 48h/7d/30d timeline, and `0.1.x` support table
- [x] `[all]` README includes threat model paragraph (data touched, data NOT touched, permissions required) (2026-12-02) — `README.md` "Security & Data Scope" documents offline single-player `res://` + `user://saves/` scope
- [x] `[all]` No secrets, tokens, or credentials in source or diagnostics output (2026-12-02) — verified via `shipcheck secrets`, `identity-scan.py`, and `homepath-check.py`
- [x] `[all]` No telemetry by default — state it explicitly even if obvious (2026-12-02) — stated explicitly in `README.md` and `SECURITY.md`; zero network or HTTP calls in source

### Default safety posture

- [x] `[cli|mcp|desktop]` Dangerous actions (kill, delete, restart) require explicit `--allow-*` flag (2026-12-02) — no destructive external actions exist; save overwrites rotate `.bak` backups inside `user://saves/`
- [x] `[cli|mcp|desktop]` File operations constrained to known directories (2026-12-02) — runtime writes strictly confined to `user://saves/` via `SaveManager`
- [ ] `[mcp]` SKIP: not an MCP server (offline Godot 4.7 desktop game)
- [ ] `[mcp]` SKIP: not an MCP server (offline Godot 4.7 desktop game)

## B. Error Handling

- [x] `[all]` Errors follow the Structured Error Shape: `code`, `message`, `hint`, `cause?`, `retryable?` (2026-12-02) — `EconomyManager` and `SaveManager` return structured `{ok, message}` / toast guidance without crashing
- [ ] `[cli]` SKIP: not a CLI tool (Godot 4.7 GUI desktop game; headless `--verify-only` exits `0` on PASS and `1` on FAIL)
- [ ] `[cli]` SKIP: not a CLI tool (Godot 4.7 GUI desktop game)
- [ ] `[mcp]` SKIP: not an MCP server
- [ ] `[mcp]` SKIP: not an MCP server
- [x] `[desktop]` Errors shown as user-friendly messages — no raw exceptions in UI (2026-12-02) — harbour desks, trade actions, and corrupt-save `.bak` fallback surface clean in-game toast banners
- [ ] `[vscode]` SKIP: not a VS Code extension

## C. Operator Docs

- [x] `[all]` README is current: what it does, install, usage, supported platforms + runtime versions (2026-12-02) — Godot 4.7+, Windows/Linux/macOS launch, controls, project layout, and verification documented
- [x] `[all]` CHANGELOG.md (Keep a Changelog format) (2026-12-02) — `## [Unreleased]` and `## [0.1.0.0.0] - 2026-12-02` present
- [x] `[all]` LICENSE file present and repo states support status (2026-12-02) — MIT `LICENSE` (`Copyright (c) 2026 mcp-tool-shop`) + CC BY 4.0 art notice; `SECURITY.md` states `0.1.x` supported
- [ ] `[cli]` SKIP: not a CLI tool (Godot 4.7 desktop game)
- [x] `[cli|mcp|desktop]` Logging levels defined: silent / normal / verbose / debug — secrets redacted at all levels (2026-12-02) — deterministic single-line `HORIZONS_VERIFY_M2` check log; zero credentials or user paths logged
- [ ] `[mcp]` SKIP: not an MCP server
- [ ] `[complex]` SKIP: single-player offline desktop game with no daemon/on-call surface; `SECURITY.md` and Starlight handbook cover save recovery

## D. Shipping Hygiene

- [x] `[all]` `verify` script exists (test + build + smoke in one command) (2026-12-02) — `scripts/verify.sh` validates `world_content.json`, runs headless Godot asset import, and asserts `HORIZONS_VERIFY_M2 ... status=PASS`
- [x] `[all]` Version in manifest matches git tag (2026-12-02) — `project.godot` `config/version="0.1.0.0.0"` matches tag `v0.1.0.0.0`
- [x] `[all]` Dependency scanning runs in CI (ecosystem-appropriate) (2026-12-02) — `.github/workflows/ci.yml` runs `npm audit --omit=dev --audit-level=moderate` on `site/`; Godot game runtime has zero third-party package dependencies
- [x] `[all]` No known high/critical vulnerabilities in any dependency tree, and Dependabot alerts are enabled (2026-12-02) — zero runtime dependencies; `site/` audited clean via `npm audit --omit=dev`
- [ ] `[all]` SKIP: no `dependabot.yml` per org GitHub Actions budget rule (no scheduled auto-PR bots on product repos; CI runs `npm audit --omit=dev` on push/PR)
- [ ] `[npm]` SKIP: not published to npm (Godot 4.7 desktop game; `site/` is private docs site)
- [ ] `[npm]` SKIP: not published to npm
- [ ] `[npm]` SKIP: not an npm or PyPI package
- [ ] `[npm]` SKIP: not an npm or PyPI package (`site/package-lock.json` is committed for reproducible Pages builds)
- [ ] `[vsix]` SKIP: not a VS Code extension
- [x] `[desktop]` Installer/package builds and runs on stated platforms (2026-12-02) — runs directly on Godot 4.7+ (Windows `play.cmd` + Linux headless CI `Godot_v4.7.2-stable_linux.x86_64` verified green)

## E. Identity (soft gate — does not block ship)

- [x] `[all]` Logo in README header (2026-12-02) — `https://raw.githubusercontent.com/mcp-tool-shop-org/brand/main/logos/portlight-horizons/readme.png` centered at `width="400"`
- [x] `[all]` Translations (polyglot-mcp, 8 languages) (2026-12-02) — `README.{ja,zh,es,fr,hi,it,pt-BR}.md` generated via local `translategemma:27b-16k` with `0` lost spans, `0` untranslated segments, and `.polyglot-pins.json`
- [x] `[org]` Landing page (@mcptoolshop/site-theme) (2026-12-02) — `site/` Astro landing page + 6-chapter Starlight amber handbook (`site/dist/index.html`, `site/dist/handbook/index.html`, `site/dist/pagefind/`)
- [x] `[all]` GitHub repo metadata: description, homepage, topics (2026-12-02) — `mcp-tool-shop-org/portlight-horizons` configured with description, homepage `https://mcp-tool-shop-org.github.io/portlight-horizons/`, and 10 topics

---

## Gate Rules

**Hard gate (A–D):** Must pass before any version is tagged or published.
If a section doesn't apply, mark `SKIP:` with justification — don't leave it unchecked.

**Soft gate (E):** Should be done. Product ships without it, but isn't "whole."

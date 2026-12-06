#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Validating data/world_content.json"
python3 -c "
import json, pathlib
d = json.loads(pathlib.Path('data/world_content.json').read_text(encoding='utf-8'))
assert len(d['goods']) == 18, len(d['goods'])
assert len(d['ports']) == 20, len(d['ports'])
assert len(d['ships']) == 4, len(d['ships'])
assert len(d['captains']) == 6, len(d['captains'])
assert len(d['mates']) == 6, len(d['mates'])
assert len(d['discoveries']) == 15, len(d['discoveries'])
assert len(d['routes']) > 0 and len(d['contracts']) > 0
good_ids = [g['id'] for g in d['goods']]
assert len(set(good_ids)) == 18, 'duplicate good ids'
port_ids = [p['id'] for p in d['ports']]
assert len(set(port_ids)) == 20, 'duplicate port ids'
regions = {'North Atlantic', 'Mediterranean', 'West Africa', 'East Indies', 'South Seas'}
assert {p['region'] for p in d['ports']} == regions, 'unexpected region set'
for p in d['ports']:
    for slot in p['market']:
        assert slot['good_id'] in good_ids, (p['id'], slot['good_id'])
ship_ids = {s['id'] for s in d['ships']}
for c in d['captains']:
    assert c['home_port'] in port_ids, c['id']
    assert c['start_ship_id'] in ship_ids, c['id']
    assert c['start_silver'] > 0, c['id']
print('JSON_CONTENT_OK')
"

echo "==> Validating data/canon_flavor.json"
python3 -c "
import json, pathlib
w = json.loads(pathlib.Path('data/world_content.json').read_text(encoding='utf-8'))
raw = pathlib.Path('data/canon_flavor.json').read_text(encoding='utf-8')
raw.encode('ascii')  # flavor text must stay pure ASCII
f = json.loads(raw)
assert f.get('currency') == 'silver', 'canon currency must be silver'
port_ids = sorted(p['id'] for p in w['ports'])
assert sorted(f['port_arrivals']) == port_ids, 'port_arrivals must cover exactly the 20 ports'
for pid, lines in f['port_arrivals'].items():
    assert 2 <= len(lines) <= 3, (pid, len(lines))
    assert all(isinstance(s, str) and s.strip() for s in lines), pid
regions = sorted({p['region'] for p in w['ports']})
assert sorted(f['regional_rumors']) == regions, 'regional_rumors must cover exactly the 5 regions'
for r, lines in f['regional_rumors'].items():
    assert len(lines) >= 8, (r, len(lines))
    assert all(isinstance(s, str) and s.strip() for s in lines), r
corsairs = sorted(['pirate_scarlet_ana', 'pirate_sergeant_kruze', 'pirate_typhoon_mei', 'pirate_old_coral'])
assert sorted(f['corsair_lines']) == corsairs, 'corsair_lines must cover exactly the 4 named corsairs'
for cid, c in f['corsair_lines'].items():
    for kind in ('parley', 'taunt', 'defeat'):
        assert len(c[kind]) >= 3, (cid, kind)
        assert all(isinstance(s, str) and s.strip() for s in c[kind]), (cid, kind)
print('CANON_FLAVOR_OK')
"

GODOT_CMD="${GODOT_BIN:-godot}"
if ! command -v "$GODOT_CMD" >/dev/null 2>&1; then
  echo "ERROR: Godot 4.7+ binary not found on PATH (set GODOT_BIN=/path/to/godot)" >&2
  exit 1
fi

echo "==> Importing Godot project assets headlessly"
"$GODOT_CMD" --headless --import --path . --quit-after 45

echo "==> Running Portlight Horizons headless verification gate"
OUT="$("$GODOT_CMD" --headless --path . --quit-after 45 -- --verify-only 2>&1)"
echo "$OUT"
if echo "$OUT" | grep -qE "SCRIPT ERROR|Parse Error"; then
  echo "ERROR: Godot reported script/parse errors during verification" >&2
  exit 1
fi
echo "$OUT" | grep -q "HORIZONS_VERIFY_SUITE"
if echo "$OUT" | grep -q "VERIFY .* FAIL"; then
  echo "ERROR: expanded verification suite reported failing checks" >&2
  exit 1
fi
echo "$OUT" | grep -q "status=PASS"
echo "VERIFY_OK"

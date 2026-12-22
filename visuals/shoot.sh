#!/usr/bin/env bash
# Export PNG screenshots with headless Microsoft Edge.
# Usage: shoot.sh <page.html relative to repo root> <out dir relative to repo root> <scale> "name|query|width|height" ...
# Edge's launcher can return before the PNG is written, so each shot waits for its file to appear.
set -u
EDGE="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPO="$(cd "$ROOT" && pwd -W)"                         # same folder as a Windows path, for Edge
PAGE="$1"; OUT="$2"; SCALE="$3"; shift 3
PROFILE="$(cygpath -m "${TEMP:-/tmp}")/mindpatch-edge-$$"
mkdir -p "$ROOT/$OUT"
URL="file:///$(echo "$REPO/$PAGE" | sed 's/ /%20/g')"
for spec in "$@"; do
  IFS='|' read -r name query w h <<< "$spec"
  file="$ROOT/$OUT/$name.png"; rm -f "$file"
  "$EDGE" --headless=new --disable-gpu --hide-scrollbars --no-first-run \
    --user-data-dir="$PROFILE-$name" --force-device-scale-factor="$SCALE" --virtual-time-budget=6000 \
    --window-size="$w,$h" --screenshot="$REPO/$OUT/$name.png" "$URL?$query" >/dev/null 2>&1 &
  for _ in $(seq 1 90); do [ -s "$file" ] && break; sleep 1; done
  sleep 1
  [ -s "$file" ] && echo "ok: $name" || echo "FAILED: $name"
done
sleep 3; rm -rf "$(cygpath -u "$PROFILE")"-* 2>/dev/null
exit 0

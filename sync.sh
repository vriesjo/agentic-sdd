#!/usr/bin/env bash
# Overlay generic agentic-sdd files into a product repository.
# Replace paths in overlay.allowlist. Copy overlay.install-if-missing only when absent.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
ALLOW="$ROOT/overlay.allowlist"
MISSING="$ROOT/overlay.install-if-missing"
POINTER="agentic/workflow/instructions.md"

usage() {
  echo "usage: $0 [--check] <product-root>" >&2
  exit 2
}

CHECK=0
if [[ "${1:-}" == "--check" ]]; then
  CHECK=1
  shift
fi
[[ $# -eq 1 ]] || usage

DEST="$(cd "$1" && pwd)"
fail=0

copy_file() {
  local rel="$1"
  local src="$ROOT/$rel"
  local dst="$DEST/$rel"
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
}

while IFS= read -r rel || [[ -n "$rel" ]]; do
  [[ -z "$rel" || "$rel" == \#* ]] && continue
  src="$ROOT/$rel"
  dst="$DEST/$rel"
  if [[ ! -f "$src" ]]; then
    echo "missing overlay source: $rel" >&2
    fail=1
    continue
  fi
  if [[ "$CHECK" -eq 1 ]]; then
    if [[ ! -f "$dst" ]]; then
      echo "missing in product: $rel" >&2
      fail=1
    elif ! diff -q "$src" "$dst" >/dev/null; then
      echo "drift: $rel" >&2
      fail=1
    fi
  else
    copy_file "$rel"
    echo "replaced $rel"
  fi
done < "$ALLOW"

while IFS= read -r rel || [[ -n "$rel" ]]; do
  [[ -z "$rel" || "$rel" == \#* ]] && continue
  src="$ROOT/$rel"
  dst="$DEST/$rel"
  if [[ ! -e "$src" ]]; then
    echo "missing install source: $rel" >&2
    fail=1
    continue
  fi
  if [[ -e "$dst" ]]; then
    continue
  fi
  if [[ "$CHECK" -eq 1 ]]; then
    echo "missing in product (install-if-missing): $rel" >&2
    fail=1
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "installed $rel"
  fi
done < "$MISSING"

agents="$DEST/AGENTS.md"
if [[ -f "$agents" ]]; then
  if ! grep -q "$POINTER" "$agents"; then
    echo "AGENTS.md must point at $POINTER" >&2
    fail=1
  fi
elif [[ "$CHECK" -eq 1 ]]; then
  echo "missing AGENTS.md" >&2
  fail=1
fi

for dir in agentic/context/plans agentic/run/issues; do
  if [[ ! -d "$DEST/$dir" ]]; then
    if [[ "$CHECK" -eq 1 ]]; then
      echo "missing directory: $dir" >&2
      fail=1
    else
      mkdir -p "$DEST/$dir"
      echo "created $dir"
    fi
  fi
done

if [[ "$fail" -ne 0 ]]; then
  exit 1
fi
echo "ok"

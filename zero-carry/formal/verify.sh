#!/bin/sh
# Call from a matching Mathlib checkout, using lake env sh /path/to/verify.sh
set -eu
base=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:${LEAN_PATH:-}"
for f in H2Suffix Upper PowerThree PrimePower Factor LowLift BlockGCD Combined; do
  lean --root="$base" -o "$tmp/$f.olean" "$base/$f.lean" > "$tmp/$f.log" || { cat "$tmp/$f.log"; exit 1; }
  if grep -Eq 'sorryAx|warning:|error:' "$tmp/$f.log"; then cat "$tmp/$f.log"; exit 1; fi
  if [ -f "$base/$f.log" ]; then cmp "$tmp/$f.log" "$base/$f.log"; fi
  echo "$f passed"
done
cat "$tmp/Combined.log"

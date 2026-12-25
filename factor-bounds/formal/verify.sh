#!/bin/sh
set -eu
base=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:${LEAN_PATH:-}"
for f in Descent Transfer Branch Blocks Window H2Suffix Bridge Composite H2Composite; do
 lean --root="$base" -o "$tmp/$f.olean" "$base/$f.lean" > "$tmp/$f.log" || { cat "$tmp/$f.log"; exit 1; }
 cmp "$base/$f.log" "$tmp/$f.log"
 echo "$f passed"
done
lean --root="$base/../tower" -o "$tmp/Norms.olean" "$base/../tower/Norms.lean" > "$tmp/Norms.log" || { cat "$tmp/Norms.log"; exit 1; }
cmp "$base/../tower/Norms.log" "$tmp/Norms.log"
echo "Norms passed"

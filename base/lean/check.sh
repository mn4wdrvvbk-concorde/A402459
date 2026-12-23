#!/bin/sh
# Run from a Lake project using Lean and Mathlib v4.33.1.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
prev="$src"
build=$(mktemp -d "$src/.check.XXXXXXXX")
trap 'rm -rf "$build"' EXIT
export LEAN_NUM_THREADS=1
export LEAN_PATH="$build:${LEAN_PATH:-}"
lake env lean --root="$prev" -o "$build/A402459OddSix.olean" "$prev/A402459OddSix.lean"
for n in A402459Four A402459Tables A402459Shape; do
  lake env lean --root="$src" -o "$build/$n.olean" "$src/$n.lean"
done

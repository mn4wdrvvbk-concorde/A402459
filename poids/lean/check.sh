#!/bin/sh
# Run from the pinned Lean/Mathlib Lake project.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
build=$(mktemp -d "$src/.check.XXXXXXXX")
trap 'rm -rf "$build"' EXIT
for n in A402459OddSix A402459Directions A402459Bridge A402459Mixed A402459Finite A402459Rectangles A402459Returns A402459Session4; do
  LEAN_PATH="$build:${LEAN_PATH:-}" lake env lean --root="$src" -o "$build/$n.olean" "$src/$n.lean"
done

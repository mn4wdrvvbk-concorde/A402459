#!/bin/sh
# Run from a Lake project using Lean and Mathlib v4.33.1.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
build=$(mktemp -d "$src/.check.XXXXXXXX")
trap 'rm -rf "$build"' EXIT
export LEAN_NUM_THREADS=1
leanbin=$(lake env which lean)
deps=$(lake env printenv LEAN_PATH)
export LEAN_PATH="$build:${SIX_MATHLIB:+$SIX_MATHLIB:}$deps"
"$leanbin" --version
for module in OddSix Cubic OneHole Four Jacobi Affine Orders Cycle Filter \
  FilterA FilterB FilterC FilterD Split Valuations Join Quartic Order12 \
  Tree Twelve Last Extra Tables Shape Six Session; do
  n="A402459$module"
  printf '%s\n' "$n.lean"
  "$leanbin" --root="$src" -o "$build/$n.olean" "$src/$n.lean"
done

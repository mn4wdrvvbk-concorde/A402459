#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gmp=${GMP_PREFIX:-/opt/homebrew}
for f in long parallel; do
 c++ -std=c++17 -O3 -pthread -isystem "$gmp/include" -L"$gmp/lib" "$f.cpp" -lgmpxx -lgmp -o "$tmp/$f"
done
for n in 192 193; do
 "$tmp/long" "$n" 23 28 > "$tmp/reference"
 "$tmp/parallel" "$n" 23 28 > "$tmp/test"
 cmp "$tmp/test" "$tmp/reference"
done
if [ "${1:-}" = "--full" ]; then
 for n in 517 518; do
  "$tmp/parallel" "$n" 62 76 > "$tmp/test"
  grep "^$n " search.log > "$tmp/reference"
  cmp "$tmp/test" "$tmp/reference"
 done
 "$tmp/long" 518 62 76 > "$tmp/serial"
 cmp "$tmp/serial" "$tmp/test"
fi

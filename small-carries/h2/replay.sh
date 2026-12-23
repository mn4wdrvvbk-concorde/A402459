#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gmp=${GMP_PREFIX:-/opt/homebrew}
c++ -std=c++17 -O3 search.cpp -o "$tmp/search"
c++ -std=c++17 -O3 -isystem "$gmp/include" -L"$gmp/lib" phase.cpp -lgmpxx -lgmp -o "$tmp/phase"
"$tmp/search" 54 > "$tmp/base54.log"
cmp "$tmp/base54.log" base54.log
for row in "29 26 45" "40 35 50" "56 35 46" "66 37 58"; do
  set -- $row
  "$tmp/phase" "$@" > "$tmp/phase$1.log"
  cmp "$tmp/phase$1.log" "phase$1.log"
done
python3 audit.py "$tmp"

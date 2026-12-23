#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
gmp=${GMP_PREFIX:-/opt/homebrew/opt/gmp}
python3 coverage50.py
"${CXX:-c++}" -std=c++17 -O3 periods.cpp -o "$dir/periods"
python3 setup50.py modules | "$dir/periods" > periods.log
python3 setup50.py
"${CXX:-c++}" -std=c++17 -O3 ../ten_long28/quick28.cpp -o "$dir/quick50"
"${CXX:-c++}" -std=c++17 -O3 ../ten_long28/direct28.cpp -I"$gmp/include" -L"$gmp/lib" -lgmp -o "$dir/direct50"
tail -n +2 s50.in | "$dir/direct50" > s50.log
"$dir/quick50" < q50.in > q50.log 2> q50.err
python3 finish50.py

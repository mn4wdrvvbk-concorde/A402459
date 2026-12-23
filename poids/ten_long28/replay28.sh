#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
gmp=${GMP_PREFIX:-/opt/homebrew/opt/gmp}
python3 coverage28.py
python3 setup28.py
"${CXX:-c++}" -std=c++17 -O3 quick28.cpp -o "$dir/quick28"
"${CXX:-c++}" -std=c++17 -O3 direct28.cpp -I"$gmp/include" -L"$gmp/lib" -lgmp -o "$dir/direct28"
tail -n +2 s28.in | "$dir/direct28" > s28.log
"$dir/quick28" < q28.in > q28.log 2> q28.err
python3 finish28.py

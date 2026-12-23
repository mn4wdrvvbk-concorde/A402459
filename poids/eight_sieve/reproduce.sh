#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cp families.txt lifts.in "$dir"
"${CXX:-c++}" -std=c++17 -O3 bootstrap.cpp -o "$dir/bootstrap"
"${CXX:-c++}" -std=c++17 -O3 lifts.cpp -o "$dir/lifts"
(cd "$dir"; ./bootstrap > b; cmp families.txt families120.txt; ./lifts < lifts.in > l)
cmp bootstrap.log "$dir/b"
cmp lifts.log "$dir/l"
cat "$dir/b" "$dir/l"

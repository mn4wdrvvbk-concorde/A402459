#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
"${CXX:-c++}" -std=c++17 -O3 -DN=8 -DFAMILIES=18 extra.cpp -o "$dir/extra"
"$dir/extra" < extra.in > "$dir/log"
cmp extra.log "$dir/log"
cat "$dir/log"

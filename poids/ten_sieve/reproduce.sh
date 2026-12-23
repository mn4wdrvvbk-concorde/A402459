#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
sh ./initial.sh > "$dir/log"
cmp initial.log "$dir/log"
cat "$dir/log"
"${CXX:-c++}" -std=c++17 -O3 -DN=10 -DFAMILIES=70 extra.cpp -o "$dir/extra"
"${CXX:-c++}" -std=c++17 -O3 lift57.cpp -o "$dir/lift57"
"$dir/extra" < extra.in > "$dir/a"
cmp extra.log "$dir/a"
cat "$dir/a"
"$dir/lift57" < lift57.in > "$dir/b"
cmp lift57.log "$dir/b"
cat "$dir/b"

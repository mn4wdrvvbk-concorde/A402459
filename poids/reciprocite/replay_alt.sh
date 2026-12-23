#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 audit_eight.py "$@"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
"${CXX:-c++}" -std=c++17 -O3 quick.cpp -o "$dir/quick"
"$dir/quick" < quick.in > "$dir/quick.log" 2> "$dir/exceptions.log"
python3 finish_eight.py "${1:-../eight}" "$dir"
if [ -f quick.log ]; then cmp quick.log "$dir/quick.log"; fi
if [ -f exceptions.log ]; then cmp exceptions.log "$dir/exceptions.log"; fi

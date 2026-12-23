#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
for tool in pre mid post audit; do 
  "${CXX:-c++}" -std=c++17 -O3 "$tool.cpp" -o "$dir/$tool"
done
(cd "$dir"; ./pre; ./mid; ./post) > "$dir/log"
cmp families.txt "$dir/families120.txt"
(cd "$dir"; ./audit > audit.log)
cmp audit.log "$dir/audit.log"
cat "$dir/log"

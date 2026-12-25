#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# Set CPPFLAGS and LDFLAGS if GMP is outside the compiler search path.
"${CXX:-c++}" -std=c++17 -O3 ${CPPFLAGS:-} all.cpp ${LDFLAGS:-} -lgmpxx -lgmp -o "$tmp/all"
if [ "$#" -eq 0 ]; then
    set -- base early extra 720 810 later
fi
for batch do
    file="$batch.txt"
    if [ "$batch" = base ]; then file=results.txt; fi
    python3 -B windows.py "$batch" >"$tmp/data"
    "$tmp/all" <"$tmp/data" >"$tmp/result"
    cmp "$tmp/result" "$file"
    echo "$batch passed"
done

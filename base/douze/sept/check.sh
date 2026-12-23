#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=12
. ../../calcul/env.sh
cmp ../suite/families.txt ../families720.txt
build first fastlift.cpp -lgmpxx -lgmp
build second level3.cpp -lgmpxx -lgmp
"$tmp/first" 43545600 7 ../families720.txt >"$tmp/e2"
test ! -s "$tmp/e2"
"$tmp/second" 304819200 7 ../families720.txt >"$tmp/e3"
test ! -s "$tmp/e3"

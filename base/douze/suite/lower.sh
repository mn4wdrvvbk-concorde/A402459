#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=9
. ../../calcul/env.sh
cp ../families720.txt families.txt
test "$(wc -l <families.txt)" -eq 262
build wide fastlift.cpp -lgmpxx -lgmp
build lift lift.cpp
"$tmp/wide" 120 5 families.txt >rem600.txt
"$tmp/wide" 600 5 rem600.txt >rem3000.txt
test ! -s rem3000.txt
"$tmp/wide" 600 7 families.txt >rem4200.txt
test ! -s rem4200.txt
for d in 4200 12600 37800 113400; do "$tmp/lift" "$d" 3 2; done
for d in 12600 25200 50400 100800 201600 403200 806400; do "$tmp/lift" "$d" 2 4; done
echo 'The 262 representatives are necessary modulo 43545600.'

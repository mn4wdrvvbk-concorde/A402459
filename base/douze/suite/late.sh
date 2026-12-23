#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=12
. ../../calcul/env.sh
cmp families.txt ../families720.txt
build lift12 lift.cpp
for d in 43545600 217728000 1088640000; do "$tmp/lift12" "$d" 5 2;done
echo '5-adic certificate valid.'
build tower12 tower.cpp -lgmpxx -lgmp
"$tmp/tower12" 2 10 32 5 verify
"$tmp/tower12" 3 5 25 32 verify
python3 longueur12.py --d "$(python3 -c 'print(2**32*3**25*5**5*7)')" families.txt

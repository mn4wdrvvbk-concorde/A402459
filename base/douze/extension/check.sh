#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=12
. ../../calcul/env.sh
build verify balanced.cpp -lgmpxx -lgmp
cp ../families720.txt "$tmp/families.txt"
a=32
for b in $(cat levels.txt); do
  cp "q$b.txt" "$tmp/q2.txt"
  (cd "$tmp" && ./verify 2 "$a" "$b" 25 verify)
  a=$b
done
cd ..
python3 audit12.py "$a"
python3 suite/longueur12.py --d "$(python3 -c "print(2**$a*3**25*5**5*7**3)")" families720.txt

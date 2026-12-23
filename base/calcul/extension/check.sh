#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
holes=9
. ./env.sh
build tower tower.cpp -lgmpxx -lgmp
a=310
for b in $(cat extension/levels.txt);do
  "$tmp/tower" 2 "$a" "$b" 210 "extension/q$b.txt"
  a=$b
done
python3 extension/final.py "$a"

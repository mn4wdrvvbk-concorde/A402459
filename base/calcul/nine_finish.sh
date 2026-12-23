#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=9
. ./env.sh
test "$(wc -l <r9_240.txt)" -eq 3473
build post post9.cpp -lgmpxx -lgmp
build lift lift.cpp
build fast fastlift.cpp
build wider wider.cpp
build binary binary.cpp
"$tmp/post" r9_240.txt 2880
python3 project.py 9 2880
test "$(wc -l <h9.txt)" -eq 114
"$tmp/lift" 120 5 1
"$tmp/fast" 600 7
for d in 4200 12600 37800 113400 340200; do "$tmp/lift" "$d" 3 1; done
for d in 12600 25200 50400 100800 201600 403200 806400 43545600; do "$tmp/lift" "$d" 2 4; done
while read -r d p rest; do
  if [ "$d" -gt 4200 ]; then
    if [ "$p" = 5 ]; then "$tmp/lift" "$d" 5 1; else "$tmp/fast" "$d" 7; fi
  fi
done <lift57.in
for d in 11202105600000 22404211200000 44808422400000 89616844800000 179233689600000 358467379200000; do
  "$tmp/wider" "$d" 2 4
done
for d in 11202105600000 33606316800000 100818950400000 302456851200000 907370553600000; do
  "$tmp/wider" "$d" 3 1
done
for d in 11202105600000 56010528000000 280052640000000; do "$tmp/wider" "$d" 5 1; done
python3 binary.py 9 2 >p9_2.in
"$tmp/binary" 5469778125 15000000 <p9_2.in >f9_2
python3 audit.py 9
python3 bound.py
echo 'Nine-zero bound checked.'

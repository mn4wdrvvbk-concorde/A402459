#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=7
. ./env.sh
build sieve holes.cpp
build lift lift.cpp
build binary binary.cpp
build cubic -DK=358400UL cubic.cpp -lgmpxx -lgmp
build extended "-DK=$((2048*3125*2401))UL" cubic.cpp -lgmpxx -lgmp
build mix mix.cpp -lgmpxx -lgmp
"$tmp/sieve" 4 12 24 48 240 720 1440 2880 5760
python3 project.py 7 5760
test "$(wc -l <h7.txt)" -eq 40
"$tmp/lift"
while read -r d p rest; do
  if [ "$d" -gt 4200 ]; then "$tmp/lift" "$d" "$p" 1; fi
done <lift57.in
for n in 2 4; do
  python3 binary.py 7 "$n" > "p7_$n.in"
  "$tmp/binary" 127575 100000 <"p7_$n.in" >"f7_$n"
done
python3 redo.py 7 4 >more7_4.in
"$tmp/binary" 127575 10000000 <more7_4.in >rest7_4
python3 dirs.py 7 3
"$tmp/cubic" 200000 <p7_3.in >f7_3
python3 mix.py 7 >mix7.in
"$tmp/mix" 300000 <mix7.in >rem7
python3 rematch.py 7
"$tmp/extended" 30000000 <proof7.in >proof7.left
python3 finish.py 7
"$tmp/mix" 5000000 <lastmix.in >lastmix.left
test ! -s lastmix.left
python3 audit.py 7
echo "Seven interior zeros excluded."

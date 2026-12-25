#!/bin/sh
set -eu
cd "$(dirname "$0")"
gmp=${GMP_PREFIX:-/opt/homebrew}
python3 reference.py
c++ -std=c++17 -O3 -isystem "$gmp/include" reference.cpp -L"$gmp/lib" -lgmpxx -lgmp -o reference
for n in 369 375; do
 m=66
 if [ "$n" = 369 ]; then m=64; fi
 length=$((2*n+1))
 reference_row=$(./reference "$n" 40 "$m" 15)
 test "$reference_row" = "$(tail -1 "$length.log")"
 echo "L $length c 15 sorted lookup, sampled integer keys and output OK"
 original=$(./small_odd "$n" 40 66 15)
 echo "$original"
 test "$(echo "$original" | awk 'NF==15 && $14==0 && $15==0 {print "ok"}')" = ok
done

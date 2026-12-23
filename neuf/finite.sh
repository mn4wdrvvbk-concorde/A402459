#!/bin/sh
# Mandatory steps of the nine-zero certificate through length 10^15334,
# after the original sieve and the simple-prime certificate.
set -eu
cd "$(dirname "$0")"
holes=9
. ../base/calcul/env.sh
build finite -UH finite.cpp -lgmpxx -lgmp
build four ../base/calcul/binary.cpp
build mix ../base/calcul/mix.cpp -lgmpxx -lgmp
build cross -UH cross.cpp -lgmpxx -lgmp
"$tmp/cross" ../base/calcul/roots.txt >"$tmp/cross.log"
cmp "$tmp/cross.log" cross.log
here=$PWD
cp ../base/calcul/dirs.py ../base/calcul/binary.py ../base/calcul/mix.py ../base/calcul/h9.txt ../base/calcul/f9_2 "$tmp/"
cp case0 case1 "$tmp/"
cd "$tmp"
cp h9.txt families.txt
echo 30 >case30; echo 31 >case31
for i in 30 31 0 1;do
 ./finite 32200 17 11 8 4 0 <"case$i" >"out$i" 2>"r$i.log"
 cmp "r$i.log" "$here/r$i.log"
done
LC_ALL=C sort -n out30 out31 out0 out1 >reports
LC_ALL=C sort -n "$here/residue" >expected
cmp reports expected
cp "$here/residue" f9_3
python3 -c "import binary; binary.tables(9,4,{int(s.split()[0]) for s in open('f9_3')})" >four.in
./four 166144510546875 100000 <four.in >f9_4 2>four.log
cmp f9_4 "$here/f9_4"
awk '$15==-2||$19==-2' f9_4 >rest9_4
test "$(wc -l <rest9_4)" -eq 16
python3 mix.py 9 >mix9.in
./mix 300000 <mix9.in >mix9.left 2>mix9.log
test ! -s mix9.left
cmp mix9.log "$here/mix9.log"
cd "$here"
python3 verify.py

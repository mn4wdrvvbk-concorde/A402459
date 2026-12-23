#!/bin/sh
# Full replay of the refinement on the 42 positive roots. Use on a working copy.
set -eu
cd "$(dirname "$0")"
holes=9
. ../base/calcul/env.sh
build cross -UH cross.cpp -lgmpxx -lgmp
"$tmp/cross" ../base/calcul/roots.txt >"$tmp/cross.log"
cmp "$tmp/cross.log" cross.log
build three -UH cubic9.cpp -lgmpxx -lgmp
build extend -UH extend9.cpp -lgmpxx -lgmp
build finite -UH finite.cpp -lgmpxx -lgmp
build four ../base/calcul/binary.cpp
build fast4 fast4.cpp
build mix ../base/calcul/mix.cpp -lgmpxx -lgmp
here=$PWD
cp ../base/calcul/dirs.py ../base/calcul/binary.py ../base/calcul/mix.py ../base/calcul/h9.txt ../base/calcul/f9_2 "$tmp/"
cp pos chosen further last redo.py "$tmp/"
cd "$tmp"
cp h9.txt families.txt
./three 512 17 11 8 4 0 <pos >preview 2>preview.log
cmp preview.log "$here/preview.log"
awk 'NR==FNR{c[$1]=1;next}c[$1]' chosen preview >selected
./extend 1000000000 0 <selected >residue 2>second.log
cmp residue "$here/residue"
python3 -c "import binary; binary.tables(9,4,{int(s.split()[0]) for s in open('residue')})" >four.in
./four 166144510546875 100000 <four.in >f9_4 2>four.log
cmp f9_4 "$here/f9_4"
cp residue f9_3
awk '$15==-2||$19==-2' f9_4 >rest9_4
test "$(wc -l <rest9_4)" -eq 16
python3 mix.py 9 >mix9.in
./mix 300000 <mix9.in >mix9.left 2>mix9.log
test ! -s mix9.left
cmp mix9.log "$here/mix9.log"
python3 -c "import binary; binary.tables(9,4,set(map(int,open('last').read().split())))" >four.in
./four 166144510546875 1500000 <four.in >f9_4 2>last4.log
cmp f9_4 "$here/last4.left"
for i in 79 31 30;do
 python3 redo.py "$i" >repeat.in
 ./fast4 166144510546875 500000000 <repeat.in >"result$i" 2>"run$i.log"
 test ! -s "result$i"
done
if test -f "$here/further.log";then
 awk 'NR==FNR{c[$1]=1;next}c[$1]' further preview >extra
 ./extend 1000000000 0 <extra >further.left 2>further.log
 cmp further.left "$here/further.left"
fi
for i in 30 31;do
 if test -f "$here/r$i.log";then
  echo "$i" | ./finite 32200 17 11 8 4 0 >r"$i" 2>r"$i".log
  cmp r"$i" "$here/r$i"
  cmp r"$i".log "$here/r$i.log"
 fi
done
cd "$here"
python3 verify.py

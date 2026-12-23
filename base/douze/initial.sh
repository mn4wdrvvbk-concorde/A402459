#!/bin/sh
set -eu
cd "$(dirname "$0")"
sh compile.sh pre
sh compile.sh sieve
sh compile.sh post
python3 -B moduli.py 720 2160 4320 8640 17280 34560 > post.in
./pre > pre.log
./sieve 0 894008 4000 > a240 2>loga &
a=$!
./sieve 2000 894008 4000 > b240 2>logb &
b=$!
wait "$a"
wait "$b"
./post 240 a240 b240 < post.in >post.log
cmp periods.in post.in
cmp expected.log post.log
python3 -B isolate.py 34560 720
./post 720 reject720.txt <reject.in > check.log
cmp reject.log check.log
test ! -s t3600.txt

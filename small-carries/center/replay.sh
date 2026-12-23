#!/bin/sh
set -eu
cd "$(dirname "$0")"
base=$PWD
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gmp=${GMP_PREFIX:-/opt/homebrew}
for tool in dual_even dual_odd small_even small_odd; do
 c++ -std=c++17 -O3 -isystem "$gmp/include" "$tool.cpp" -L"$gmp/lib" -lgmpxx -lgmp -o "$tmp/$tool"
done
cp dual.py extra.py "$tmp"
cd "$tmp"
run() {
 name=$1
 shift
 python3 "$@" > "$name.log"
 cmp "$name.log" "$base/$name.log"
 echo "$name OK"
}
run d0 dual.py even 81 450 0
run dpos dual.py even 81 440 1 2 3 4
run d34 dual.py odd 80 360 3 4
run extra_odd extra.py odd 81 360
run extra_even extra.py even 81 440

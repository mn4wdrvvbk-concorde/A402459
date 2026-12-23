#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
base=$PWD
gmp=${GMP_PREFIX:-/opt/homebrew}
for f in direct long; do
 c++ -std=c++17 -O3 -isystem "$gmp/include" -L"$gmp/lib" "$f.cpp" -lgmpxx -lgmp -o "$tmp/$f"
done
cp run.py more.py "$tmp"
last=$(tail -1 search.log |cut -d' ' -f1)
cd "$tmp"
python3 run.py 451 482 > result
python3 - "$last" <<'PY' >> result
from more import param
import sys,subprocess
for n in range(483,int(sys.argv[1])+1):
 print(subprocess.check_output(['./long',str(n),*map(str,param(n))],text=True).strip(),flush=True)
PY
cmp result "$base/search.log"

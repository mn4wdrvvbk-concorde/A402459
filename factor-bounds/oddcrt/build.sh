#!/bin/sh
set -eu
cd "$(dirname "$0")"
gmp=${GMP_PREFIX:-/opt/homebrew}
for b in 6 9 11; do
 c++ -DGRID="$b" -O3 -std=c++17 -isystem "$gmp/include" oddcrt.cpp -L"$gmp/lib" -lgmpxx -lgmp -o "oddcrt$b"
done

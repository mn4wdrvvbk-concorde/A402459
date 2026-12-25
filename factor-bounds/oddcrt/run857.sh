#!/bin/sh
set -eu
cd "$(dirname "$0")"
gmp=${GMP_PREFIX:-/opt/homebrew}
c++ -DGRID=11 -O3 -std=c++17 -isystem "$gmp/include" prime857.cpp -L"$gmp/lib" -lgmpxx -lgmp -o prime857
for c in 3 4; do ./prime857 428 41 68 "$c"; done

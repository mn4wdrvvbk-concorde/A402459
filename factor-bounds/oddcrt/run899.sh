#!/bin/sh
set -eu
cd "$(dirname "$0")"
gmp=${GMP_PREFIX:-/opt/homebrew}
c++ -DGRID=10 -O3 -std=c++17 -isystem "$gmp/include" case899.cpp -L"$gmp/lib" -lgmpxx -lgmp -o case899
python3 -B run899.py

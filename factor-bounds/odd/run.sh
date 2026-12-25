#!/bin/sh
set -eu
cd "$(dirname "$0")"
gmp=${GMP_PREFIX:-/opt/homebrew}
build() {
 c++ -std=c++17 -O3 -isystem "$gmp/include" "$1.cpp" -L"$gmp/lib" -lgmpxx -lgmp -o "$1"
}
execute() {
 for c in $4; do
  "./$1" "$2" 40 "$3" "$c"
 done
}
case "${1:-}" in
  build) build small_odd; build dual_odd; build fast ;;
  731) execute small_odd 365 66 '7 9 12 13 15' ;;
  733) execute dual_odd 366 66 '3 4' ;;
  739) execute fast 369 64 '7 9 12 13 15' ;;
  751) execute fast 375 66 '7 9 12 13 15' ;;
  *) echo 'Use build, 731, 733, 739 or 751' >&2; exit 1 ;;
esac

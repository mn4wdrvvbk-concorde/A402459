#!/bin/sh
set -eu
cd "$(dirname "$0")"
# Usage: sh check.sh [rank9 [rank12 [last9 [last12]]]]
e9=${1:-700}
e12=${2:-320}
j9=${3:-12}
j12=${4:-10}
if [ "$#" -gt 4 ]; then exit 2; fi
if [ -f ../base/calcul/roots.txt ];then
  cmp roots.txt ../base/calcul/roots.txt
  cmp families720.txt ../base/douze/families720.txt
fi
if [ -z "${GMP_PREFIX:-}" ]; then
  if [ -f /opt/homebrew/opt/gmp/include/gmpxx.h ]; then
    GMP_PREFIX=/opt/homebrew/opt/gmp
  elif [ -f /usr/local/opt/gmp/include/gmpxx.h ]; then
    GMP_PREFIX=/usr/local/opt/gmp
  fi
fi
tmp=$(mktemp -d ./paliers.XXXXXX)
trap 'rm -rf "$tmp"' EXIT
build(){
  "${CXX:-c++}" -std=c++17 -O3 "$@" paliers.cpp -lgmpxx -lgmp -o "$tmp/replay"
}
if [ -n "${GMP_PREFIX:-}" ]; then
  build -isystem "$GMP_PREFIX/include" -L"$GMP_PREFIX/lib"
else
  build
fi
replay(){
  "$tmp/replay" "$1" "$2" "$3" >"$tmp/$4"
  python3 -B audit.py "$1" "$2" "$3" "$tmp/$4"
}
replay 9 "$e9" "$j9" nine.log
replay 12 "$e12" "$j12" twelve.log
if [ "$e9" = 700 ] && [ "$j9" = 12 ]; then cmp nine.log "$tmp/nine.log"; fi
if [ "$e12" = 320 ] && [ "$j12" = 10 ]; then cmp twelve.log "$tmp/twelve.log"; fi


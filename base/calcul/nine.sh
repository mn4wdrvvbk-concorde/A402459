#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=9
. ./env.sh
build sieve holes.cpp
build short -UH short9.cpp -lgmpxx -lgmp
"$tmp/sieve" 4 12 24 48
"$tmp/short" > "$tmp/mid"
LC_ALL=C sort -u "$tmp/mid" >r9_240.txt
sh nine_finish.sh

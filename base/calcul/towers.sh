#!/bin/sh
set -eu
cd "$(dirname "$0")"
holes=9
. ./env.sh
python3 bound.py
build tower tower.cpp -lgmpxx -lgmp
"$tmp/tower" 2 17 100 11 q2.txt
"$tmp/tower" 3 11 210 100 q3.txt
"$tmp/tower" 2 100 310 210 q2ext.txt
echo 'Nine interior zeros require more than 10^202 digits.'

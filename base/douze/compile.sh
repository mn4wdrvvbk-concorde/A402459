#!/bin/sh
set -eu
holes=12
. ../calcul/env.sh
build "$1" "$1.cpp" -lgmpxx -lgmp
cp "$tmp/$1" "$1"

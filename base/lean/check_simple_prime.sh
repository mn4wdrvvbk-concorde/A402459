#!/bin/sh
set -eu
src=$(cd "$(dirname "$0")" && pwd)
export LEAN_NUM_THREADS=1
lake env lean "$src/A402459SimplePrime.lean"

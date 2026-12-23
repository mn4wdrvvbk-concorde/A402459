#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ -z "${GMP_PREFIX:-}" ] && command -v brew >/dev/null 2>&1; then
  GMP_PREFIX=$(brew --prefix gmp)
fi
if [ -n "${GMP_PREFIX:-}" ]; then
  export GMP_PREFIX
  export CPLUS_INCLUDE_PATH="$GMP_PREFIX/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
  export LIBRARY_PATH="$GMP_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi
sh ../ten_sieve/reproduce.sh
python3 replay.py

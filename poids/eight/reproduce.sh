#!/bin/sh
set -eu
cd "$(dirname "$0")"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
sh ../eight_sieve/reproduce.sh
sh ../eight_sieve/extra.sh
if [ -z "${GMP_PREFIX:-}" ] && command -v brew >/dev/null 2>&1; then
  GMP_PREFIX=$(brew --prefix gmp)
fi
if [ -n "${GMP_PREFIX:-}" ]; then
  export CPLUS_INCLUDE_PATH="$GMP_PREFIX/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
  export LIBRARY_PATH="$GMP_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi
"${CXX:-c++}" -std=c++17 -O3 check.cpp -lgmpxx -lgmp -o "$dir/check"
"${CXX:-c++}" -std=c++17 -O3 big.cpp -lgmp -o "$dir/big"
for n in 3 9; do
  python3 directions.py "$n"
  "$dir/check" 2000000 < "phase$n.in" > "$dir/fail$n" 2> "$dir/phase$n.log"
  cmp "fail$n" "$dir/fail$n"
  cmp "phase$n.log" "$dir/phase$n.log"
  tail -n 1 "$dir/phase$n.log"
done
for i in 0 1 2; do
  "$dir/big" < "big$i.in" > "$dir/long$i.log" &
  echo $! >> "$dir/jobs"
done
while read -r pid; do wait "$pid"; done < "$dir/jobs"
python3 - "$dir" <<'PY'
from recheck8 import verify
import sys
verify([sys.argv[1]+'/long'+str(i)+'.log' for i in range(3)])
PY

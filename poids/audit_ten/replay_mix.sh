#!/bin/sh
set -eu
cd "$(dirname "$0")/../ten"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
if [ -z "${GMP_PREFIX:-}" ] && command -v brew >/dev/null 2>&1; then
  GMP_PREFIX=$(brew --prefix gmp)
fi
if [ -n "${GMP_PREFIX:-}" ]; then
  export CPLUS_INCLUDE_PATH="$GMP_PREFIX/include${CPLUS_INCLUDE_PATH:+:$CPLUS_INCLUDE_PATH}"
  export LIBRARY_PATH="$GMP_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi
"${CXX:-c++}" -std=c++17 -O3 ../audit_ten/mixed_again.cpp -lgmpxx -lgmp -o "$dir/audit"
for i in -1 0 1; do
  "$dir/audit" "$i" 2 > "$dir/log$i" &
  echo $! >> "$dir/jobs"
done
result=0
while read -r pid; do wait "$pid" || result=1; done < "$dir/jobs"
cat "$dir/log-1" "$dir/log0" "$dir/log1"
exit "$result"

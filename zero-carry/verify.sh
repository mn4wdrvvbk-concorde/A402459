#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
shasum -a 256 -c MANIFEST.sha256 > "$tmp/m"
python3 -B local/examples.py > "$tmp/e"
cmp "$tmp/e" local/examples.log
python3 -B real/verify.py > "$tmp/v"
cmp "$tmp/v" real/verify.log
python3 -B real/check_runs.py > "$tmp/c"
cmp "$tmp/c" real/check_runs.log
(cd center; python3 -B audit.py > "$tmp/a"; cmp "$tmp/a" audit.log)
python3 -B direct2/check.py > "$tmp/d"
cmp "$tmp/d" direct2/check.log
python3 -B direct2/assignment.py > "$tmp/f"
cmp "$tmp/f" direct2/assignment.log
echo 'Checksums, examples, prime orders, small digit checks and search parameters verified.'

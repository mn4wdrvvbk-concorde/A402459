#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
for tool in python3 c++ node; do
    command -v "$tool" >/dev/null || { echo "Missing required executable $tool" >&2; exit 1; }
done
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
(cd gaps; python3 audit.py; python3 check.py 14 --compare; python3 check.py 26 --fast > "$tmp/gaps"; cmp "$tmp/gaps" check26.log)
(cd runs; node check.js > "$tmp/runs"; cmp "$tmp/runs" check.log)
echo 'The two calculations match the recorded outputs.'

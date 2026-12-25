#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 -c 'assert __debug__; import sys; assert sys.version_info>=(3,9)'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
(cd intervals; python3 -B validate.py; python3 -B check.py >"$tmp/check"; cmp check.log "$tmp/check")
(cd tower; python3 -B audit.py; python3 -B crosscheck.py)
(cd odd; python3 -B audit_odd.py)
(cd oddcrt; python3 -B audit.py)
(cd evencrt; python3 -B audit.py)
(cd hybrid; python3 -B audit.py)
(cd formal; python3 -B layers.py >"$tmp/layers"; cmp layers.log "$tmp/layers")
python3 -B report.py

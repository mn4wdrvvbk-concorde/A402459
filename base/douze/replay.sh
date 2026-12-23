#!/bin/sh
set -eu
cd "$(dirname "$0")"
sh initial.sh
sh suite/lower.sh
sh suite/late.sh
sh sept/check.sh
sh extension/check.sh

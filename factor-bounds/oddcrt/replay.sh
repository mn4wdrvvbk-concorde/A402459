#!/bin/sh
set -eu
cd "$(dirname "$0")"
base=$PWD
stage=$(mktemp -d "$base"/replay.XXXXXXXX)
trap 'rm -rf "$stage"' EXIT
mkdir "$stage/search"
ln -s "$base/../intervals" "$stage/intervals"
cp build.sh run857.sh run899.sh run899.py launch.py *.cpp "$stage/search"
cd "$stage/search"
sh build.sh
python3 -B launch.py 769,4 779,5 797,2 803,6 809,4 811,5 817,5 827,2 829,3 835,2 839,2 841,2 853,3 859,3 869,6 877,3 883,5 889,3 893,2 895,5
sh run857.sh >857.log
sh run899.sh
for f in [0-9][0-9][0-9].log; do
 cmp "$f" "$base/$f"
 echo "$f OK"
done

#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
shasum -a 256 -c MANIFEST.sha256 > "$tmp/manifest"
compare() {
 python3 -B "$1.py" > "$tmp/test"
 cmp "$tmp/test" "$2.log"
 echo "$PWD/$1 OK"
}
(cd h1; compare sparse tests; compare triple triple; compare sharper sharper; python3 -B exception.py)
(cd h3; compare sparse check; compare triple triple; compare sharper sharper)
(cd patterns; compare orbits orbits; compare check check)
if [ "$#" -gt 0 ]; then
 python3 -B patterns/periods.py "$1" > "$tmp/table"
 cmp "$tmp/table" patterns/periods.log
 echo 'Lucas certificates OK'
fi
(cd center; python3 -B audit.py > "$tmp/check"; python3 -B residue.py >> "$tmp/check"; cmp "$tmp/check" audit.log; echo 'Coverage OK')
c++ -std=c++17 -O3 counts/density.cpp -o "$tmp/density"
"$tmp/density" > "$tmp/counts"
cmp "$tmp/counts" counts/density.log
echo 'Digit counts OK'
c++ -std=c++17 -O3 sieve/sieve.cpp -o "$tmp/sieve"
"$tmp/sieve" > "$tmp/list"
cmp "$tmp/list" sieve/sieve.log
echo 'Uniform sieve OK'

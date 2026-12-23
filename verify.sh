#!/bin/sh
# Check the archived certificates and the independent projections.
# This is not a replay of every Jacobi symbol.
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 -c 'import sys; assert sys.version_info>=(3,9);sys.exit(0 if __debug__ else "Enable Python assertions")'
if test -f MANIFEST.sha256; then
  python3 - <<'PY'
from pathlib import Path
import hashlib
rows=Path("MANIFEST.sha256").read_text().splitlines()
for line in rows:
    digest,fn=line.split('  ',1)
    assert hashlib.sha256(Path(fn).read_bytes()).hexdigest()==digest, fn
print(len(rows),"files verified")
PY
fi
sh poids/verify.sh
(cd base/calcul; python3 audit.py 7; python3 audit.py 9; python3 bound.py; python3 extension/final.py "$(tail -1 extension/levels.txt)")
(cd base/douze; e=$(tail -1 extension/levels.txt); python3 audit12.py "$e"; python3 suite/longueur12.py --d "$(python3 -c "print(2**$e*3**25*5**5*7**3)")" families720.txt)
test "$(tail -1 base/douze/extension/levels.txt)" = 320
test "$(tail -1 base/calcul/extension/levels.txt)" = 700
python3 check_towers.py
python3 -B supplement/check.py
python3 -B lean/regenerate.py
(cd paliers; cmp families720.txt ../base/douze/families720.txt; cmp roots.txt ../base/calcul/roots.txt; python3 -B audit.py 9 700 12 nine.log; python3 -B audit.py 12 320 10 twelve.log)
(cd neuf; python3 verify.py)
echo 'Quick checks passed.'

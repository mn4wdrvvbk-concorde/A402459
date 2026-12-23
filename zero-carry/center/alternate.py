"""Recheck both largest exponents with one fewer top digit."""
from pathlib import Path
import subprocess,sys
assert __debug__
lines=Path('alternate.log').read_text().splitlines()
assert len(lines)==2
for n,row in zip([500,499],lines):
    assert list(map(int,row.split()[:4]))==[n,62,71,118]
    assert list(map(int,row.split()[-2:]))==[0,0]
    if '--replay' in sys.argv:
        assert subprocess.check_output(['./long',str(n),'62','71'],text=True).strip()==row
    print(n,*row.split()[-5:])

"""Cross-check the hypotheses and arithmetic used in the supplementary note."""
from pathlib import Path
from collections import Counter
import hashlib
from fractions import Fraction
from math import prod
from itertools import product

if not __debug__:
    raise RuntimeError("Enable Python assertions")
base = Path(__file__).resolve().parents[1] / 'base'
def table(name):
    return [tuple(map(int, row.split())) for row in (base / name).read_text().splitlines()]

ids = {r[0] for r in table('calcul/f9_2')}
rows = table('calcul/h9.txt')
zero = []
for i in ids:
    a, b, *js = rows[i]
    v = Fraction(3)**a - Fraction(3)**b - 2*sum(Fraction(3)**j for j in js)
    if not v:
        assert a in (1, 5) and a > b and min(rows[i]) >= -8 and a - min(rows[i]) <= 9
        zero.append((a, a-b))
assert Counter(zero) == {(a, d): n for a in (1, 5) for d, n in zip((1,3,5,7,9),(4,7,11,7,1))}
D = 2**17 * 3**11 * 5**8 * 7**4
assert 10**15334 + 15 < 3**32264
assert 2*12**24 < 3**64 - 2
assert D**4832 > 3**9 * 10**(90452+2800)
assert 11 * 2**320 * 3**25 * 5**5 * 7**3 - 17 > 10**115
assert hashlib.sha256((base/'douze/families720.txt').read_bytes()).hexdigest() == 'd685947add884453d3fb4fbca92d84a3b44f5e3b07d8923881817e359ee148be'
assert sum(2 * prod(n+1 for n in Counter(t[1:]).values()) - 1 for t in table('douze/families720.txt')) == 193866
assert int('10111011101',3)==262**2 and 262**2+(3**11-1)//2 == 157217
assert 396**2 < 157217 < 397**2
print("Supplement: 60 zero rows, length inequalities, 262-row digest, direction count and gap example checked.")

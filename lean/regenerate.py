"""Regenerate the six new table modules in memory and compare exact contents.

Use Python 3.9 or newer. This independent reproducibility aid is optional.
Lean checks each table directly. No generated proof object is imported.
"""
from dataclasses import dataclass
from functools import lru_cache
from itertools import product
from math import gcd, lcm
from io import StringIO
from pathlib import Path
import sys
if hasattr(sys, 'set_int_max_str_digits'):
    sys.set_int_max_str_digits(0)
D = 698544000
KK = [k for k in range(1, 67376) if 67375 % k == 0]

def compare(filename, actual):
    expected = Path(__file__).with_name(filename).read_bytes()
    if expected != actual.encode('utf-8'):
        raise ValueError(filename + ' differs from the regenerated proof table')
    print(filename, 'OK')
roots = [(0, -2, -1, -1), (2, 2, 2, 2), (-4, -2, -1, -1), (-2, -2, -2, -2)]

def jac(a, b):
    s = 1
    a %= b
    while a:
        while a % 2 == 0:
            a //= 2
            if b % 8 in (3, 5):
                s *= -1
        if a & b & 2:
            s *= -1
        (a, b) = (b % a, a)
    return s if b == 1 else 0

def POL(t, v, n=6):
    h = max(0, -min(t))
    a = [0] * n
    for (j, k) in zip(t, v):
        a[k % n] += 4 * 3 ** (j + h)
    b = a.copy()
    b[v[0] % n] += 2 * 3 ** (t[0] + h + 1)
    b[0] -= 2 * 3 ** h
    return (a, b)

def reduce6(f):
    (a, b, c, d, e, g) = f
    return (a - c - d + g, b + c - e - g)

@lru_cache(None)
def mods(n):
    return ({2: 0, 3: 1, 4: 1, 6: 1}[n], {2: 1, 3: 1, 4: 0, 6: -1}[n], 2 if n in [2, 4] else 1)

def cap(n):
    return {2: D // 128, 3: D // 81, 4: D // 128, 6: D // 128 // 81}[n]

def seed(n):
    return {2: 128, 3: 81, 4: 128, 6: 128 * 81}[n]

def forward(n):
    return {2: [2], 3: [3], 4: [2], 6: [2, 3]}[n]

def pair(j, n):
    if n == 2:
        return ([1, -1][j], 0)
    if n == 3:
        return [(1, 0), (0, 1), (-1, -1)][j]
    if n == 4:
        return [(1, 0), (0, 1), (-1, 0), (0, -1)][j]
    if n == 6:
        return [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)][j]

@dataclass
class Choice:
    n: int
    a: int
    b: int
    c: int
    w: int
    r: int
    ki: int

    def __post_init__(self):
        (A, B, E) = mods(self.n)
        self.N = E * (A * self.a ** 2 - B * self.a * self.b + self.b ** 2) if self.b != 0 else 1
        self.g = self.c * self.w
        self.W = lcm(4 * E * abs(self.g), 4 * self.w * abs(self.N))

    def bad(self, z):
        (A, B, E) = mods(self.n)
        t = A * z * z + B * z + 1
        q = self.a + self.b * z
        assert t % E == 0 and q % self.w == 0, (self, z, t, q)
        m = t // E % (4 * abs(self.g))
        p = q // self.w % (4 * abs(self.N))
        assert m % 2 and p % 2, (self, z, m, p)
        return jac(self.g, m) * (-1 if m % 4 == p % 4 == 3 else 1) * jac(self.N, p) < 0

    @property
    def lean(self):
        return f'⟨{self.a},{self.b},{self.c},{self.w},{self.r}⟩'

def choose(f, n, ki):
    """Choose a square rotation and a short period for the affine numerator."""
    (A, B, E) = mods(n)
    hits = []
    for r in range(n):
        (a, b) = (sum((x * pair((ki * i + 2 * r) % n, n)[k] for (i, x) in enumerate(f))) for k in range(2))
        if not a and (not b):
            continue
        c = gcd(a, b)
        if b < 0 or (b == 0 and a < 0):
            c = -c
        a //= c
        b //= c
        if a + 1000 * b < 0:
            continue
        s = (a + b * pow(3, seed(n) * ki, 256)) % 256
        if not s:
            continue
        w = s & -s
        if n in [3, 6] and w > 1:
            continue
        hits.append(Choice(n, a, b, c, w, r, ki))
    if not hits:
        return None
    return min(hits, key=lambda c: (c.W, c.r, abs(c.a) + abs(c.b)))

@lru_cache(None)
def orbit(n, W):
    """Close a residue set under the squaring and cubing steps for this order."""
    z = pow(3, seed(n), W)
    T = [z]
    seen = {z}
    for z in T:
        for i in forward(n):
            u = pow(z, i, W)
            if u not in seen:
                seen.add(u)
                T.append(u)
            if len(T) > 5000:
                return ()
    return tuple(T)

@lru_cache(None)
def solution(f, n):
    """Return witnesses for every state, or defer the direction to the next filter."""
    C = {i: choose(f, n, i) for i in range(1, n) if gcd(n, i) == 1}
    if not all(C.values()):
        return None
    W = lcm(*(c.W for c in C.values()))
    T = orbit(n, W)
    if not T:
        return None
    sol = []
    for z in T:
        k = next((k for k in range(1, 2500) if cap(n) % k == 0 and C[k % n].bad(pow(z, k, W))), 0)
        if not k:
            return None
        sol.append((z, k))
    return (W, C, sol)

def best(t, v, n):
    sols = []
    for (i, f) in enumerate(POL(t, v, n)):
        s = solution(tuple(f), n)
        if s:
            sols.append((i, s))
    if not sols:
        return None
    return min(sols, key=lambda t: (len(t[1][2]), t[1][0]))

def poly(t, i):
    h = max(0, -min(t))
    (a, b, c, d) = [4 * 3 ** (q + h) for q in t]
    if i:
        return (5 * a // 2, b, c, -2 * 3 ** h)
    return (a, b, c, 0)

def tup(v):
    return '⟨' + ','.join(map(str, v)) + '⟩'

def cert(S):
    (W, C, T) = S
    return f'⟨{W},{C[1].lean},{C[max(C)].lean},[' + ','.join((f'({a},{k})' for (a, k) in T)) + ']⟩'

def table(t, j, n, vs, inp):
    entries = []
    out = []
    for v in vs:
        b = best(t, v, n)
        if b is None:
            out.append(v)
            continue
        (i, S) = b
        entries.append(tup([tup(v), 'true' if i else 'false', cert(S)]))
    title = j + str(n)
    src = 'def out' + title + ' : List Row := [' + ', '.join(map(tup, out)) + ']\n'
    src += 'def table' + title + ' : List Entry := [\n  ' + ',\n  '.join(entries) + ']\n'
    src += 'theorem valid' + title + ' : complete family' + j + ' ' + str(n) + ' ' + inp + ' out' + title + ' table' + title + ' := by decide +kernel\n\n'
    return (src, out)

def write(j, t):
    m = 'A402459Filter' + j
    with StringIO() as f:
        f.write('import A402459Filter\n\n/-! Kernel-checked Jacobi certificates. -/\nnamespace Ternary.Orders\nopen Ternary.Four\nset_option maxHeartbeats 40000000\nset_option maxRecDepth 8192\n')
        f.write('def family' + j + ' : Family := ' + tup([tup(poly(t, 0)), tup(poly(t, 1))]) + '\n')
        (s, o3) = table(t, j, 3, [v for v in product(range(3), repeat=4) if any(v)], 'nz')
        f.write(s)
        if j in ['A', 'B']:
            (s, o2) = table(t, j, 2, [v for v in product(range(2), repeat=4) if any(v)], 'nz')
            f.write(s)
            v6 = [v for v in product(range(6), repeat=4) if tuple((q % 2 for q in v)) in o2 and tuple((q % 3 for q in v)) in o3]
            (s, o6) = table(t, j, 6, v6, '(prior out' + j + '2 out' + j + '3)')
            f.write(s)
        if j == 'A':
            (s, o4) = table(t, j, 4, [v for v in product([1, 3], repeat=4)], 'odd4')
            f.write(s)
        f.write('#print axioms valid' + j + '3\nend Ternary.Orders\n')
        compare(m + '.lean', f.getvalue())
for (j, t) in zip('ABCD', roots):
    write(j, t)
N = 1029613
P = [(12, -49), (-12, -37), (12, 37), (-12, 49)]

def coeff(a, b):
    p = abs(a + b)
    s = 1 if a + b < 0 else -1
    q = 9 * s
    r = b * s
    (c, d) = (38189, 10521) if p == 37 else (49445, 5877)
    c = -c * s
    w = c + d & -(c + d)
    g = -2 * s
    h = -2 * s * p * w
    return (p, q, r, c, d, w, g, h)

def bad(a, b, z):
    """Use the two pseudo-remainders from the order-12 certificate."""
    (p, q, r, c, d, w, g, h) = coeff(a, b)
    M = z ** 4 - z ** 2 + 1
    A = p * z * z + q * z + r
    C = (c + d * z) // w
    assert M % 2 and A % 2 and C % 2 and ((c + d * z) % w == 0)
    assert (p ** 4 * M - h * C) % A == 0, (a, b, z, coeff(a, b))
    assert (d * d * A - p ** 3 * N) % C == 0

    def F(x, y):
        return -1 if x % 4 == y % 4 == 3 else 1
    v = jac(g, M) * F(A, M) * jac(h, A) * F(C, A) * jac(p * N, C)
    return v < 0

def slope12(v, k):
    f = [0] * 12
    for (i, j) in enumerate(v):
        f[j * k % 12] += [45, 2, 6, 6][i]
    (a, b) = reduce6(f[1::2])
    return (a, b)

def table12(W, v):
    """Pick one multiplier per state for this direction modulo 12."""
    m = 0
    badzs = []
    sol = []
    T = orbit(6, W)
    for z in T:
        k = next((k for k in KK if bad(*slope12(v, k), pow(z, k, W))), 0)
        if not k:
            badzs.append(z)
        m = max(m, k)
        sol.append((z, k))
    return (m, badzs, sol)
W = 238936111232
KK.extend([k * 13 for k in KK.copy()])
KK.sort()
V = [(9, 3, 1, 11), (9, 3, 5, 7), (3, 9, 1, 11), (3, 9, 5, 7)]
S = []
for v in V:
    (m, badlist, s) = table12(W, v)
    assert not badlist
    S.append(dict(s))
T = sorted(((z, tuple((c[z] for c in S))) for z in S[0]))

def tree(T, level=0):
    if not T:
        return '.leaf'
    i = len(T) // 2
    (z, k) = T[i]
    if len(T) == 1:
        return f'(.node {z} {tup(k)} .leaf .leaf)'
    return f'(.node {z} {tup(k)}\n' + ' ' * (2 * level + 2) + tree(T[:i], level + 1) + '\n' + ' ' * (2 * level + 2) + tree(T[i + 1:], level + 1) + ')'
with StringIO() as f:
    f.write('import A402459Tree\n\n/-! A common 600-state orbit with four witness multipliers per state. -/\nnamespace Ternary.Quartic\nopen Ternary.Four\nset_option maxHeartbeats 40000000\nset_option maxRecDepth 8192\n\ndef states : Tree :=\n  ')
    f.write(tree(T, 1))
    f.write('\n\ntheorem orbit_closed : closed states := by decide +kernel\n')
    for (v, i) in zip(V, 'eabc'):
        f.write(f'theorem covers_{i} : success states {tup(v)} Row.{i} := by decide +kernel\n')
    f.write('#print axioms covers_e\nend Ternary.Quartic\n')
    compare('A402459Twelve.lean', f.getvalue())
qs = [53, 79, 131, 157, 313, 521, 859, 911, 937, 1171, 1249]

def masks():
    m = []
    for q in qs:
        S = set((i * i % q for i in range(q)))
        t = next((i for i in range(1, q) if pow(3, i, q) == 1))
        m.append(tup([t, q, sum((1 << j for j in S)), sum((1 << (2 * j + 1) % q for j in S))]))
    return '[\n  ' + ',\n  '.join(m) + ']'
compare('A402459Extra.lean', 'import A402459Four\n\n/-! A final period extension for one of the four patterns. -/\nnamespace Ternary.Four\nset_option maxHeartbeats 50000000\nset_option maxRecDepth 8192\n\ndef extraMasks : List Mask := ' + masks() + '\n\ndef extraIn : List Row := [⟨0,698543998,698543999,698543999⟩]\ndef extraOut : List Row := [⟨0,9081071998,9081071999,9081071999⟩]\n\ntheorem extraOK : extraMasks.all (Mask.cert (698544000*13)) := by decide +kernel\ntheorem extraStep : extraIn.all (check 698544000 13 extraMasks extraOut) := by decide +kernel\n\ntheorem extended {r : Row} {x y : ℕ} (h : Candidate r x y)\n    (H : r.reduce 698544000 ∈ extraIn) : r.reduce 9081072000 ∈ extraOut :=\n  step h extraMasks (by decide) (by decide) (by decide) extraOK extraStep H\n\n#print axioms extended\nend Ternary.Four\n')

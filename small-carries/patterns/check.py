"""Exact periodic tails for small periods. No external dependencies."""
from math import isqrt, gcd

def square_part(N):
    # Return maximal d such that d^2 divides N.
    d = 1
    i = 2
    while i**3 <= N:
        t = 0
        while N % i == 0:
            t += 1
            N //= i
        d *= i**(t//2)
        i += 1
    # All prime divisors left are at least i, so at most two with multiplicity.
    r = isqrt(N)
    return d * (r if r*r == N else 1)

def legal(a,b,forbidden):
    start = z = a % b
    while True:
        t,z = divmod(3*z,b)
        if t == forbidden:
            return False
        if z == start:
            return True

for p in range(1,59):
    Q = 3**p-1
    D = square_part(Q*(4 if p%2 else 2))
    hits = [(sign,k,j) for k in range(D) for sign in (-1,1)
            if legal(sign*2*k,D,2) for j in range(D//gcd(2*k,D))
            if legal(sign*(k+j*D)**2,D*D,0)]
    print(p,D,len(hits))
    if hits:
        raise ArithmeticError(hits)

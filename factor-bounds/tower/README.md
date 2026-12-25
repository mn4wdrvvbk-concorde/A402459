# Exact search using complete factorizations

**Every positive length through 730 is excluded**, together with individual longer lengths. The search tests the digit condition at both ends and makes no restriction on the carry. The separate [tower argument](Tower.md) and [polynomial generalization](Polynomials.md) address H2.

## Scope of the recorded runs

The input lists in [earlier.txt](../intervals/earlier.txt) and [data.txt](../intervals/data.txt) come from the [Cunningham Project](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt). Each list used here is checked to have product $(3^L-1)/2$. The [prime verification](../intervals/primes.py) checks every distinct input prime with PARI/GP. The first 629 lengths in the table start at 2. At length 1 the only possible first square is 1, whose increment is 2.

| Run | File | Scope |
|---|---|---|
| early | [early.txt](early.txt) | $2\le L\le630$ |
| base | [results.txt](results.txt) | 539 individual lengths, including 1058, 1250 and 1458 |
| extra | [extra.txt](extra.txt) | 672, 756, 780, 792, 816, 864, 880 |
| 720 | [720.txt](720.txt) | 720 |
| 810 | [810.txt](810.txt) | 810 |
| later | [later.txt](later.txt) | 40 other individual lengths from 924 through 1794 |

Each output row gives $L$, the number of ordered divisor assignments, the number of prefix intervals, visits across those intervals, visits passing the low 20 digits, and final hits. Visits can overlap. A zero in the last column excludes that length once the inputs and computation have been verified. In particular the row at $L=1458$ gives $2^{43}$ assignments, 32 intervals, 247330881 visits, 721827 visits passing the first suffix test and no hits.

For $L=2$ through $730$ the combined totals are 2697908185891970 divisor assignments, 1408 prefix intervals, 102876707462 visits, 262776802 suffix survivors and no hits. Length 731 has an incomplete factorization in the supplied lists. This all-carry argument makes no claim there.

## Divisor assignments

Write $P=3^L$, $H=(P-1)/2$ and let $x^2>0$ have base-three length $L$ with digits 0 or 1. Incrementing all digits gives $y^2=x^2+H$. Set $a=2$ if $L$ is even and $a=1$ otherwise. For even $L$, $H$ is even and $x,y$ have the same parity. In both cases
$$
g=(y-x)/a,\qquad h=(y+x)/a,\qquad gh=N=H/a^2
$$
are positive integers. In the odd case both $g,h$ are odd. Every solution occurs in an assignment of each prime power $p^e\parallel N$ to $g,h$ with exponents $i,e-i$ for $0\le i\le e$. Thus the number of assignments is exactly $\prod(e+1)$.

## Certified prefix intervals

Let $p$ be the value of the first $k$ digits, enumerated over $1\{0,1\}^{k-1}$. All possible $X=x^2$ satisfy
$$
A=pP/3^k\le X\le B=\lfloor(2p+1)P/(2\cdot3^k)\rfloor.
$$
The function $f(X)=(\sqrt{X+H}-\sqrt X)/a$ is decreasing, so $f(B)\le g\le f(A)$. The code [windows.py](windows.py) rounds each square root down by integer square root, subtracts 1 for the lower bound and adds $a$ for the upper bound before integer division by $a$. The lower bound is clamped to at least 1. These choices give enclosing integers $l,r$.

For $w(z)=\lfloor 2^{21}\log_2 z\rfloor$ and $c=\sum e$ the weight $W=\sum i\,w(p)$ must satisfy
$$
\max(0,w(l)-c)\le W\le w(r).
$$
Indeed, the sum of the individual rounding losses is at most $c$. The program determines $w$ by repeated squaring of the significand in $[1,2)$, starting with the exact bit length. Each squaring yields the next binary digit, equal to 1 precisely if the squared significand is at least 2, in which case we halve it. Lower and upper integer bounds in units of $2^{-128}$ are rounded outwards at every operation. An assertion requires each comparison with 2 to be decided by the bounds. All assertions must remain enabled.

## Two sorted lists

[all.cpp](all.cpp) builds two lists of partial assignments, each entry holding the total weight, a mixed-radix rank for the selected exponents and the partial products for $g,h$ modulo $3^{20}$. The rank uses successive radices $e+1$. The lists are sorted by weight. An optional outer loop fixes the exponents of additional primes independently, reducing memory. At length 720 the outer choice allocates the prime 7. For each prefix interval and outer assignment, the left list is visited in increasing weight. The allowable right weights then have nonincreasing endpoints. Two indices moving downwards from the end of the right list delimit exactly the matching entries, with equality included on both boundaries.

For each matched pair, compute $x=a(h-g)/2$ modulo $3^{20}$. In the odd case the residue of $h-g$ is made even by adding $3^{20}$ when needed, then halved. In the even case $x=h-g$. Squaring and testing the two blocks of ten digits rejects any digit 2. For large even searches a second exact sieve computes the next 20 digits from the ranks. Each list's factors are split into two sublists and their modular products are tabulated in rank order modulo $3^{40}$. The lower and upper parts of the rank index these two tables. Recombining all products gives $(h-g)^2\bmod 3^{40}$ and integer division by $3^{20}$ gives the next 20 digits. All remaining assignments are reconstructed by GMP and checked for $h>g$, the exact length and every digit of $x^2$.

The implementation requires an LP64 platform and compiler support for unsigned 128-bit integers. Since $3^{20}<2^{32}$, the products modulo $3^{20}$ fit unsigned 64-bit arithmetic. Products modulo $3^{40}$ fit unsigned 128-bit arithmetic. Partial weights are checked to fit 32 bits and the sum of two weights is evaluated in 64 bits. Each rank fits 32 bits. The largest calls use two lists with at most 72000000 entries combined, each 16 bytes.

## Replay

Run the [primality checks](../intervals/README.md) first. Use Python 3.9 or later and a C++17 compiler with GMP and GMPXX. From this directory use `sh replay.sh base` for the first 539 lengths. Use `sh replay.sh early base extra 720` to reproduce the runs needed for the contiguous range. The 720 run requires about 1.2 GB for its two main lists and is significantly longer than the first three runs. On Apple silicon with Homebrew GMP the build may need `CPPFLAGS=-I/opt/homebrew/include` and `LDFLAGS=-L/opt/homebrew/lib` in the environment.

Use `sh replay.sh` without arguments for all recorded runs and `python3 -B audit.py` for a ledger check. Run `python3 -B crosscheck.py` for a short audit of the base log and an independent direct loop over every divisor at 126 of its lengths. This audit alone does not establish the remaining exclusions. For the special tower use `python3 -B tower.py` and `python3 -B certify.py`. The latter checks all 43 archived primality certificates with PARI/GP and independently calls `isprime` on those factors. Set the environment variable `GP` to the executable if needed. The Lean checks in [Norms.lean](Norms.lean) can be replayed from the mathlib environment with `lean Norms.lean`.

# An effective restriction on periodic strings in the two halves

Let $T=3^n$, $h=\lceil n/2\rceil$, $c=\lfloor u^2/T\rfloor$ and $A=2u-c-1\ge0$. Assume $A$ has only ternary digits 0 and 1, and all $n$ low digits of $u^2$ are 1 or 2. This applies to H2 and H3 and does not use the other square. Put $b_0=\lceil\log_3(c+1)\rceil$.

Read either the digits of $A$ from the units upward or the fractional digits of $A/3^h$ from left to right, padding with zeros. Suppose the first $L$ digits agree with a sequence of preperiod $r$ and period $1\le p\le160$. For the first reading require $L\le n$, for the second $L\le h-b_0$. Then
$$
L < 2r+2b_0+9p+8. \tag{1}
$$
In particular this test is uniform in the length for H2, where $b_0=0$. The coefficient of $p$ comes from a rational-orbit argument, not a search in $n$. The cutoff 160 comes only from the small arithmetic check at the end. The result concerns periodic strings and leaves arbitrary strings open.

## A short orbit test

Set $Q=3^p-1$, $m=2p+2$, $K=4p+(p+1)+m$. Let $d$ be prime to 3 with $d\mid 2Q$. If the fractional part of $a/d^2$, in lowest terms, has its first $K$ ternary digits in 1 and 2, then
$$
d^2\mid 3^{2p}-1.
$$
Here and below use the expansion ending in zeros for terminating numbers.

Indeed $d^2<3^m$. Take fractional parts at shifts $0,2p,4p$. Their second difference is integral since $d\mid3^{2p}-1$. At each of the next $p+1$ steps, including step $p+1$, the three fractions still have at least $m$ allowed digits. Each belongs to $[1/2,1)$, because the digit bound gives at least $1/2-3^{-m}/2$, and a rational below $1/2$ with denominator $d^2$ misses it by at least $1/(2d^2)$. Their second difference lies strictly between $-1$ and 1 and is therefore zero. Comparing two successive steps shows that the three current digits are themselves in arithmetic progression, hence identical. The initial fractions agree for $p+1$ digits, so their difference is smaller than $1/d$. This difference is a multiple of $1/d$ because $d$ divides $3^{2p}-1$. They coincide. This proves divisibility. In particular all later digits are allowed by periodicity.

## Reading from the units

Assume (1) fails. Then $L\ge r+p$ and the periodic continuation uses only legal digits. Extend the indicated digits periodically in the 3-adic direction, writing their value as $V$. Put $z=(V+c+1)/2=a/d$ in lowest terms. Then $d\mid2Q$, $u\equiv z\pmod{3^L}$ and $|V|_\infty\le3^r$ since the preperiod contributes at most $(3^r-1)/2$ and the remaining part has ordinary magnitude at most $3^r/2$. Thus $|a|\le d3^{r+b_0}$.

We explain the direction reversal in the 3-adic calculation. For $z^2=a^2/d^2$ define $R_j$ to be its residue between zero and $3^j-1$. Once $3^j>a^2$, the integer
$$
b_j=(d^2R_j-a^2)/3^j
$$
lies in $[0,d^2)$. We have $3b_{j+1}=b_j+d^2 t_j$, where $t_j$ is digit $j$ of $z^2$. The ordinary fractional expansion of $b_L/d^2$ therefore starts with the digits $t_{L-1},t_{L-2},\ldots,t_j$ in that order. Take $j=2r+2b_0+m$. We have $L-j\ge K$, so the orbit test applies since $b_L$ is coprime to $d$, and $b_L\equiv-a^2 3^{-L}\pmod{d^2}$. Multiplication by 3 permutes these residues. Hence the ordinary fractional orbit of $-a^2/d^2$ uses digits 1 and 2 only.

The same reversal for $V=2a/d-c-1$ shows that the fractional orbit of $-2a/d$ uses digits 0 and 1. More explicitly, its residue $S_j$ gives $(d S_j-dV)/3^j$ in $[0,d)$ for all sufficiently large $j$. For $d>1$ and nonintegral $V$ this follows by integrality and nonzero residue modulo $d$. For integral $V$ the only compatible eventual digits are zeros, since a negative integer has eventual digits 2. Taking arbitrarily large $j$ gives the full orbit by periodicity.

## Reading the fractional digits

Let $V$ now be the real number with the same integer part as $A/3^h$ and the stated infinite continuation. Write $3^r V/2=a/d$ in lowest terms. Again $d\mid 2Q$. The fractional orbit of $2a/d$ has legal digits 0 and 1. Put $z=V/2$, $e=n\bmod2$. Then
$$
|u/3^h-z|\le3^{-L},\qquad
|u^2/T-3^e z^2|\le 9\cdot3^{b_0-L}
$$
by $L\le h-b_0$, the bound on $c$ and $u/3^h\le\sqrt{c+1}$. After shifting the second estimate by $2r$ digits, the error is less than $3^{-K}/d^2$ by the assumed failure of (1). When $d>1$, the rational $3^e a^2/d^2$ is at least this far from any endpoint of a ternary interval of depth $K$. Its first $K$ fractional digits thus agree with digits $2r+1$ through $2r+K$ of $u^2/T$, which are 1 or 2 since $2r+K\le n$. When $d=1$, the continued digits after position $r$ of $V$ are zeros, so $u/3^h\ge z$ and the first digit after shifting the square would be zero, impossible. The orbit test now gives all digits of the fractional orbit of $a^2/d^2$ in 1 and 2.

## The finite check

In either direction $d^2$ divides both $4Q^2$ and $Q(3^p+1)$. Their gcd is $4Q$ for odd $p$ and $2Q$ for even $p$. Let $D$ be the largest integer whose square divides that gcd. For every $0\le k<D$ and sign $s=\pm1$, test the two fractional orbits of
$$
s\,2k/D,\qquad s\,(k+jD)^2/D^2.
$$
Here $j$ runs from zero through $D/\gcd(2k,D)-1$. Indeed the fractional part of $a/d$ fixes $k/D$, while translating by an integer $j$ shifts the square by $2jk/D$ modulo one. All lifts must be tested. The first must avoid digit 2 and the second must avoid digit 0. [orbits.py](orbits.py) finds no such pair for these 160 periods, using integer arithmetic only. Run `python3 orbits.py` and compare the period, $D$ and number of tested lifts with [orbits.log](orbits.log).

For the [table of square parts](periods.log) run `python3 periods.py /path/to/open-math-agents/proofs`. The script reads only numerical Lucas certificates in the published checks for [lengths 1–128](https://github.com/lefttosolve2/open-math-agents/blob/bad3c4ad7206fc27e5d87cb3617930cd3b8adc26/proofs/oeis-a402459.R1.H1.lean) and [lengths 129–160](https://github.com/lefttosolve2/open-math-agents/blob/bad3c4ad7206fc27e5d87cb3617930cd3b8adc26/proofs/oeis-a402459.R1.H2.R1.H1.lean). It checks every certificate from the base case 2 by verifying the exact multiplicative order of the witness, then verifies complete division of every gcd in question. For an independent check through period 58, [check.py](check.py) uses only trial division and square tests.

## Odd lengths

The same bound holds for $A=2u+c$ with the low $n$ digits of $u^2$ in 0 and 1, provided **the repeating part contains at least one 1**. The orbit argument now uses $[0,1/2]$ instead of $[1/2,1)$. Indeed at least $m$ legal digits imply a value smaller than $1/2+3^{-m}/2$, so the denominator bound gives at most $1/2$. Equality is impossible for a reduced square denominator, since $1/2$ has denominator 2. Thus the second difference is again strictly between $-1$ and 1.

For the low direction set $z=(V-c)/2$. For the high direction the same $z=V/2$ as before still gives the stated error bound. In either direction $d=1$ would force the fractional digit continuation after the preperiod to be all zero in the high direction, or $V$ to be an integer in the low direction. A 3-adic integer that is a rational integer has eventual digits 0 or 2. Both alternatives contradict the prescribed nonzero periodic part. With $d>1$ the revised orbit test now requires the second orbit to avoid 2. The same [program](orbits.py) excludes this as well for every nonintegral lift.

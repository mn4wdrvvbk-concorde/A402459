# A402459, H2 — independent check through 492 ternary digits

This is a computer-assisted partial result on the zero-carry case of [the proposed reduction](https://github.com/lefttosolve2/open-math-agents/pull/344065). It is independent of the test based on convergents of $\sqrt2$. It does not settle H2 for unbounded lengths.

Put $T=3^n$, $n\ge2$. Assume $u,x$ are positive integers satisfying

$$
10u<T,\quad u^2<T\le 2u^2+1,\qquad
2x^2=T^2-4uT+2u^2+1.
$$

Assume that $A=2u-1$ and $T-1-u^2$ have only ternary digits 0 and 1. Equivalently, the latter condition requires all $n$ ternary digits of $u^2$ to belong to $\{1,2\}$, by digitwise subtraction from $T-1$. We exclude these hypotheses for every $n\le246$.

## Low digits and direct search

With $d=3^j$ and $v=u\bmod d$, keep $q=\lfloor v^2/d\rfloor$ and $r=\lfloor(2v-1)/d\rfloor$. The last digit of the square forces $v$ to be a unit modulo 3. Starting at $j=1$ the pairs $(v,q,r)$ are $(1,0,0)$ and $(2,1,1)$. For $a\in\{0,1,2\}$ lift $v$ to $v+ad$. The next digits of $A$ and $u^2$ are $r+2a$ and $q+2av$ modulo 3. Reject 2 in the first or 0 in the second. Update

$$
q'=\lfloor(q+2av+a^2d)/3\rfloor,\qquad r'=\lfloor(r+2a)/3\rfloor.
$$

For $n\le106$, $u<3^{53}$ and $A<3^{54}$. At $j$ equal to the digit length of $A$ we have $v=u$, $r=0$ and all digits of $q$ are nonzero, including the vacuous case $q=0$. Also $j\le n$ by $10u<T$. The [direct enumeration](search.cpp) through $j=54$ reports precisely

$$
1,2,5,7,20,43,140,412,3785,3787
$$

as distinct integers passing these tests. The length of $u^2$ fixes $n$ uniquely. The first three fail $10u<T$ and each remaining right side divided by two lies strictly between consecutive squares, checked in [audit.py](audit.py).

**A restriction independent of the upper bound.** For $n\ge6$ the digit tests modulo 729 leave $20,43,140,142,412,529$. Since $2x^2\equiv 2u^2+1\pmod{729}$, testing $x$ modulo 243 leaves precisely $u\equiv20,142,412\pmod{729}$. Each forces $v_3(x)=1$. We start the longer search from these three residues.

## High digits

Write $e=n\bmod 2$ and $h=(n+e)/2$. In the longer search $A$ has exactly $h+1$ digits. Indeed $A<2\cdot3^h$ and $A\ge\sqrt{2(T-1)}-1>(3^h-1)/2$. The largest number with at most $h$ ternary digits drawn from $\{0,1\}$ is $(3^h-1)/2$.

Fix $i,m$ with $i+m=h+1$, $i,n-m\ge12$. At each prefix depth $j\le m$ let $P,Q$ be the first $j$ digits of $A,u^2$ respectively. Define $d=3^j$, $H=9\cdot3^e$ and $E=4dQ-HP^2$. For $D_j=3^{h+1-j}$ we have

$$
P<\frac{2u}{D_j}\le P+\frac{1+D_j^{-1}}2,\qquad
Q+\frac{1-3^{j-n}}2\le\frac{u^2}{3^{n-j}}<Q+1.
$$

The second middle expression equals $H(2u/D_j)^2/(4d)$. Therefore

$$
-4d<E\le H(P+1)-2d+\lfloor d/1000\rfloor.
$$

For the upper bound, the discarded correction is at most $HP/D_j+2d\cdot3^{j-n}\le29d/3^{12}<d/1000$, and $E$ is integral. Append digits $a\in\{0,1\}$ and $b\in\{1,2\}$ by replacing $P$ with $3P+a$ and $E$ with $9E+12db-Ha(6P+a)$. The tree starts at $P=1,Q\in\{1,2\}$.

## Matching fractional parts

At $j=m$ put $D=3^i$, $t=\lfloor P/2\rfloor$ and $w=tD$. Then $u=w+v$, where $v=u\bmod D$ and $P\bmod2=r$. To avoid testing every pair of high and low blocks, set $W=T-2u$ and

$$
\delta=W-\sqrt2 x=\frac{2u^2-1}{W+\sqrt2 x}.
$$

Since $W>T/2$, $0<\delta<4$. Subtracting $u^2/T$ and using $W+\sqrt2 x=2T-4u-\delta$ gives

$$
\left|\delta-\frac{u^2}T\right|
\le\frac{1+(4u+\delta)u^2/T}{W+\sqrt2 x}
\le\frac{18}{\sqrt T}.
$$

Also $|u^2-w^2|/T\le2D/\sqrt T$. Thus the following two real numbers must differ from each other by an integer to within $108/3^m$, since $D/\sqrt T=3^{1+e/2-m}$ and $20\cdot3^{3/2}<108$.

$$
\frac{T-2w-w^2/T}{\sqrt2},\qquad \sqrt2 v.
$$

The [checker](phase.cpp) uses integers only. Write $M=2^{512}$ and $B=\lfloor M/\sqrt2\rfloor$, computed by integer square root. In units of $1/M$ the two approximations modulo $M$ are

$$
BT-2BDt-\lfloor BD^2/T\rfloor t^2,\qquad 2Bv.
$$

Each has absolute error below $2^{400}$ in these units before reduction because $T<2^{390}$, $w<3^{124}$, $w^2/T<27$ and $t<3^{58}$. The checker stores the upper 64 bits of each residue. Truncation then contributes less than one unit per residue and the combined error is below five units. Consequently a hit is necessary within circular distance $5+\lfloor108\cdot2^{64}/3^m\rfloor$. The two sorted lists for $r=0,1$ are indexed by their top 20 bits. Searching from the lower endpoint and wrapping to the first element if needed suffices, since all distances use unsigned arithmetic modulo $2^{64}$.

All low recursion numerators are below $9\cdot3^{66}$ and the direct search through 54 is smaller. Each prefix step uses signed values of magnitude below $1000\cdot3^{58}$. Both fit their 128-bit types. Larger products and coefficients use GMP.

| Low depth $i$ | High depths $m$ | Exponents $n=2(i+m-1)-e$ | Hits |
|---|---|---|---|
| 29 | 26–45 | 107–146 | 0 |
| 40 | 35–50 | 147–178 | 0 |
| 56 | 35–46 | 179–202 | 0 |
| 66 | 37–58 | 203–246 | 0 |

## Reproduction

Run `sh replay.sh` here with Python 3.9 or later, assertions enabled, a C++17 compiler supporting 128-bit integers, 64-bit unsigned long and GMP with its C++ headers. Set `GMP_PREFIX` to the GMP installation root if needed. The replay compares all five logs and independently checks the direct candidates, lower counts through depth 40 and upper counts through depth 37. The largest low tree stores 25,726,313 phase keys. The largest odd prefix tree has 25,184,252 leaves. None of the search loops uses floating point.

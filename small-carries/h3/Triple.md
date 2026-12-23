# Sparse positive carries with up to three nonzero ternary digits

Continue with the [even positive carry notation](README.md). Every sequence of H3 counterexamples of increasing lengths with **at most three nonzero ternary digits in the carry** satisfies $\log_3 c=o(n)$. This strengthens the two-digit growth bound, without giving an effective cutoff. The interval calculation below applies at every $j\ge35$.

Write $q=c/P$, $\theta=z-c\in(0,1)$, $A=a/(PB)$. Thus
$$
A=2\sqrt{q+\theta/P}-(q+1/P)/B
$$
has ternary form $1.[01][01]\ldots$, padding with zeros.

## A finite leading-digit test

For $j\ge35$ the only possibilities are
$$
q=25/81,\qquad q=4/9,\qquad q=4/9+v/3^d\quad(v=1,2,\ 8\le d\le j).
$$
Run `python3 triple.py` with [sparse.py](sparse.py) alongside it. The program rules out 214404 boxes with the same exact square-root and prefix test as the [earlier certificate](README.md). Here are all its ranges.

Put $s=j-\lfloor\log_3 c\rfloor\in\{1,2\}$ and let $w$ be the leading digit. Start with $w/3^s$. If all further digits are at distance at least 16 from that digit, their total contribution is at most $3/3^{s+16}$. Otherwise append the next digit $v'$ at every distance from 1 to 15. For each partial sum $t$, include all third digits at distances from the leading digit strictly greater than the second distance and below 35. A missing or more distant third digit contributes between zero and $2/3^{s+35}$. Skip only the displayed possibilities. For each resulting interval $[l,h]$ for $q$ we use
$$
2\sqrt l-(h+3^{-35})/B\le A\le2\sqrt{h+3^{-35}}-l/B.
$$
Check $2\le k<35$ individually and group larger values using $0\le1/B\le3^{-35}$. The square roots are evaluated outwards at precision $3^{-30}$.

## Why the third digit must be deep

If $q=4/9$ we already know $k\ge j-1$. If $q=25/81$, then $A>1+1/18$, so the legal ternary expansion forces $A\ge10/9$. This gives
$$
(q+1/P)/B\le 2\sqrt{q+1/P}-2\sqrt q\le9/(5P),
$$
hence $B>P/9$ and again $k\ge j-1$.

For $q=4/9+v/D$, $D=3^d$, we claim
$$
k\ge d-2,\qquad j<2d+8.
$$
Indeed $A>7/6$, so $A\ge4/3$. By concavity,
$$
4/(9B)\le 3v/(2D)+3/(2P).
$$
Since $P\ge D$, this gives $B>D/27$ and $k\ge d-2$. Whenever $j\ge d+1$, the right side is at most $7/(2D)$, giving $B>D/9$ and $k\ge d-1$.

Now suppose $j\ge2d+8$. Taylor expansion about $4/9$ gives
$$
D^2\left(\frac{3v}{2D}-(A-4/3)\right)
=\frac{27v^2}{32}+\frac49\,3^{2d-k}+v3^{d-k}+E,\qquad |E|<1/500.
$$
Indeed for $2\sqrt x$ the absolute third derivative divided by six is at most 1 on $x\ge4/9$. Perturbing by $\theta/P$ and the remaining $1/(PB)$ costs at most $3/P$ in $A$. Thus $|E|\le8/D+3D^2/P\le11/6561$.

For $v=2$, $A-4/3$ lies strictly between $3/(2D)$ and $3/D$, since $B\ge D/3$. This is a forbidden gap in the legal digits. For $v=1$, the number $g=3/(2D)-(A-4/3)$ has only legal fractional digits. Indeed $3/(2D)$ consists of ones starting at place $d$, and $0\le A-4/3<3/(2D)$ has no earlier nonzero digits. But the fractional part of $D^2g$ cannot be legal.

- If $d-1\le k\le2d-2$, the middle term $4\cdot3^{2d-k}/9$ is integral. For $k=d-1,d$ the fractional part is within $1/500$ of $27/32$. For $k=d+1$ it is within $1/500$ of $17/96$. For $k\ge d+2$ it lies between $27/32-1/500$ and $27/32+1/9+1/500$.
- If $k=2d-1$ or $2d$ the fractional part is within $1/300$ of $17/96$ or $83/288$, respectively.
- If $k\ge2d+1$ the fractional part lies between $27/32-1/500$ and $27/32+4/27+3^{-9}+1/500$.

Every interval lies in $(1/6,1/3)$ or $(1/2,1)$, proving the claim about $j$.

## Growth

Assume $j\ge\epsilon n$ on a subsequence and fix one of the three patterns. We have $k\ge j/2-O(1)$ and
$$
\frac uT=W+O((PB)^{-1}),\qquad
W\in\left\{\frac5{9B},\frac2{3B},\frac2{3B}+\frac{3v}{4BD}\right\}.
$$
Indeed $D^{-2}=O(P^{-1})$ in the third case. Take $d_0=y-x$, $f_0=y+x$. Taylor expansion of $1-t-\sqrt{(1-t)^2-1/2}$ at $t=0$ through degree two, evaluated at $W$, approximates $d_0/T$ to $O((PB)^{-1})$ since $B^{-3}=O((PB)^{-1})$ and the $1/(2T^2)$ correction under the square root is negligible. This Laurent polynomial in powers of three has limiting value $1-1/\sqrt2$ and convergence is exponentially fast. As $j+k\ge(1+\epsilon)n/2$, the [complementary divisor bound](Independence.md) gives a contradiction.

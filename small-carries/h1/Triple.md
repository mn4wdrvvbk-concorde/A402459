# Three nonzero ternary digits in a normalized odd carry

Continue with the [normalized notation](sparse.md) and the [sublinear size argument](SparseLimit.md). All conclusions of that argument still hold if the normalized carry $C$ has at most **three** nonzero ternary digits. In particular $s,e,\log_3 c=o(n)$ and $g=n/2+o(n)$. This is an analytical draft with one finite prefix certificate. The approach adapts the [even carry analysis](../h3/Triple.md), with different digit constraints.

We write $k=g$, $B=3^k$, $P=3^j$, $t=PB^2$, $A=2v+C$, $b=v^2-Ct$, $q=C/P$, $\theta=b/t\in[0,1/2)$. Thus
$$
a=\frac{A}{PB}=2\sqrt{q+\theta/P}+\frac qB
$$
has ternary form $1.[01][01]\ldots$, padding with zeros.

## Exact leading-digit certificate

For $j\ge35$ the only possibilities are
$$
q=25/81,\qquad q=4/9,\qquad q=4/9+w/3^d\qquad(w=1,2,\quad 8\le d\le j).
$$
Run `python3 -B triple.py` with `sparse.py` alongside. The last line counts 220710 boxes excluded, after the earlier two-digit checks. To reproduce the intervals let $m=j-\lfloor\log_3 C\rfloor\in\{1,2\}$ and take the leading term $p/3^m$, $p=1,2$. When all additional digits are distant by at least 16 positions, enclose their sum by $[0,3/3^{m+16}]$. Otherwise take a second digit at distance 1 through 15 and append a third digit at each larger distance below 35. A missing or more distant third digit contributes between zero and $2/3^{m+35}$. Omit only the displayed possibilities. For each interval $[l,h]$ and $1\le k<35$ use
$$
2\sqrt l+l/3^k\le a\le 2\sqrt{h+3^{-35}}+h/3^k.
$$
Group larger $k$ with $0\le1/B\le3^{-35}$. The square roots are rounded outward to multiples of $3^{-50}$, and the test checks intersection with the closed prefix intervals through 50 places.

## Arithmetic restrictions

For $q=4/9$ we already know $k\ge j-1$. For $q=25/81$ write $v=5PB/9+\delta$, so $0\le2\delta<9B/10$ by $b<t/2$. If $k\le j-4$, then in $A=10PB/9+25P/81+2\delta$ the middle term has ternary digits $221$ beginning at position $j-2$, unaffected by either other term. Hence $k>j-4$.

For $q=4/9+w/D$ with $D=3^d$, we claim
$$
j<2d+8,\qquad k>d/2-4.
$$

First suppose $j\ge2d+8$. Taylor expansion gives
$$
D^2(a-4/3)=\frac{3wD}2-\frac{27w^2}{32}
+\frac49\,3^{2d-k}+w3^{d-k}+E_0,\qquad |E_0|<1/500.
$$
The third derivative of $2\sqrt x$ divided by six is at most 1 for $x\ge4/9$, so the error is bounded by $8/D+3D^2/(4P)$. The fractional part on the left has only 0 and 1 ternary digits, since $4D^2/3$ is integral. Put $r_1=21/32$, $r_2=5/8$, the fractional parts of the first two terms together. The remaining possibilities contradict legality as follows.

- For $k\le d$ the fractional part before the error equals $r_w$.
- For $k=d+1$ it equals $95/96$ or $7/24$.
- For $d+2\le k\le2d-2$ it lies between $r_w$ and $r_w+w/9$.
- For $k=2d-1$ it lies between $r_w+1/3$ and $r_w+1/3+2/3^7$.
- For $k=2d$ it lies between $r_w+4/9-1$ and $r_w+4/9-1+2/3^8$.
- For $k\ge2d+1$ it lies between $r_w$ and $r_w+4/27+2/3^9$.

Even after enlarging each interval by $1/500$ on both sides all lie in $(1/2,1)$, $(1/6,1/3)$ or $(1/18,1/9)$. This proves the first inequality.

For the second, suppose $k\le d/2-4$. Put $h=j-d$, $H=3^h$, $v=2PB/3+\delta$. Then
$$
A=4PB/3+4P/9+wH+2\delta,\qquad
b=(PB/3)(4\delta-3wHB)+\delta^2.
$$
The integer $\delta$ is prime to three. From the square root formula,
$$
0<\delta\le\tfrac34(wH+1/2)B<2HB,\quad
|2\delta-3wHB/2|\le 3B/4+4HB/D.
$$
Here the second-order Taylor error for $2\sqrt x$ divided by the squared increment is at most $27/32$ at and above $4/9$, and the perturbation from $\theta$ is at most $3B/4$.

If $h\ge k+2$, the last error bound is less than $H/4$. For $w=1$ the integer part of $(H+2\delta)/H$ is $(3B+1)/2$, ending in ternary digit 2. Neither leading term of $A$ changes that digit. For $w=2$ put $r=2\delta-3HB$, an odd integer with $|r|<H/4$. Since $A\equiv r\pmod H$ is legal, $r$ must be positive. Moreover $b\equiv r^2/4\pmod H$ and $3\nmid r$. Both $r$ and the least residue of $r^2/4$ must therefore be legal through $h$ places. This forces $r=4$. Indeed $r\equiv1$ or $4\pmod9$ and the first would give $r^2/4\equiv7\pmod9$. The first additional one at position $i\ge2$ would give $r^2/4\equiv4+2\cdot3^i\pmod{3^{i+1}}$. This contradicts oddness.

If $h\le k+1$, then $\delta^2<PB/3$ since $12HB/D\le12\cdot3^{-7}<1$. Thus
$$
R=4\delta-3wHB=\lfloor b/(PB/3)\rfloor
$$
is legal and $0\le R<3B/2$. When $h\ge1$, the units of $R$ and $A$ are $\delta$ and $2\delta$ modulo three, impossible. When $h=0$ the lowest $k+1$ digits of $2A$ are those of $R+2w$ modulo $3B$ and must belong to $\{0,2\}$. Since $R$ is a unit with digits 0 and 1, its units digit is 1. Adding either 2 or 4 forces the next digit of $R$ to be 1 and every higher digit through position $k$ to be zero. Thus $R=4$, inconsistent with $4\delta=3wB+4$ modulo 4. This finishes the second inequality.

## Asymptotics

If $j/n\to J>0$, pass to a subsequence with $k/n\to G$ and $s/n\to\lambda$. All three patterns imply $G>0$ and $j\le4k+O(1)$. Write
$$
v/t=U+O((PB)^{-1}),\qquad
U\in\left\{\frac5{9B},\frac2{3B},\frac2{3B}+\frac{3w}{4BD}\right\}.
$$
Indeed $D^{-2}=O(P^{-1})$ in the third case. Taylor expansion of $\sqrt{(1+z)^2+3/2}-(1+z)$ through degree four at zero, evaluated at $U$, gives a Laurent polynomial approximation to $(y-x)/3^n$ with error $O((PB)^{-1})$, since $B^{-5}=O((PB)^{-1})$. As in [the two-digit growth proof](SparseLimit.md), use the separated powers $3^n,B$ and also $D$ in the third case. All nonconstant shifts in the approximation use negative powers of $B$ and nonpositive powers of $D$, so triangularity is unchanged. The same 3-adic gain $s$ gives $G+J+\lambda\le1/2$, contrary to $2G+J+\lambda=1$ and $J>0$. Hence $j=o(n)$, with the remaining conclusions exactly as before.

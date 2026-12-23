# Blocks in the square root

Assume the setup of [Blocks.md](Blocks.md), with the positive root $x=(f-d)/2$. Its ternary expansion has width $n$ for large $n$, since $x/T\to 1/\sqrt2$. For any fixed integer $r\ge1$ and $\epsilon>0$, any $r$ blocks of this expansion of the same length at least $\epsilon n$ and with distinct starts are eventually linearly independent over $\mathbb Q$ together with the all-ones vector. In particular any repeated substring of the root has length $o(n)$. This applies to the whole root and gives no numerical cutoff.

## Approximation obstruction

Use the separated field $K$ and $D=d/T=\alpha+X$ of [Quotient.md](Quotient.md), where $\alpha=1-1/\sqrt2$. For $S\in K$ with $0<\lambda=-w_\infty(S)\le1$ put
$$
P=Sx=ST\left(\frac{1}{4D}-\frac D2\right)-\frac{S}{4TD}.
$$
We exclude $|z-P|\le T^{-\delta}$ for $z\in\mathbb Z$ and fixed $\delta>0$ along an infinite subsequence. The real log Gauss norm of $P$ is $M=1-\lambda\in[0,1)$, since $1/(4\alpha)-\alpha/2=1/\sqrt2$. All Taylor coefficients of $P$ in $X$ have weight at most $M$ before weighting powers of $X$.

The quotient calculation applies with $p=1$. Its only support requirement on $P$ is that its Laurent exponents in $d$ lie in $[-p,p]$. As in [Blocks.md](Blocks.md), $d$ is transcendental over $K$ on every infinite subsequence. The independent case for $d,z$ gives the same contradiction as before. In the dependent case use the minimal relation of degree $m$ in $z$ and the leading coefficient argument through (4) of [Height.md](Height.md). Thus $G=L_{m-1}/L_m$ satisfies
$$
N(G+mP)\le-\delta.
$$
It follows that $G\ne0$ and $N(G)=M$. Write $G=\sum_i g_i d^i$ and $W=\max_i(w_\infty(g_i)+i)$ over its support. Since $L_m$ is a monomial of exponent $i_0$ and norm $\nu-H_3$, inequalities (2) and (3) there give
$$
|i|\le w_\infty(g_i)+i\le W,\qquad M\le W\le2M<2.
$$

Suppose $W>M$. The only possible exponents are $-1,0,1$. Clear the common denominator of the coefficients $g_i$ by a Laurent polynomial in the separated powers, dividing it by a monomial of maximal weight so its weight is zero. In the resulting expansion in $D$, take any actual monomial in the separated powers of weight $W$ with nonzero coefficient polynomial $C(D)$. This is a rational Laurent polynomial supported in $[-1,1]$. It vanishes at $\alpha$ since otherwise the constant Taylor coefficient of the cleared expression would have weight $W>M$. Distinct monomials cannot cancel after separation. As $D C(D)$ has degree at most two, the irrational quadratic root is simple, and $W\ge1$ since a nonconstant exponent occurs. Hence the coefficient of $X$ in $G$ has weight $W$. The corresponding coefficient of $mP$ has weight at most $M<W$, so $N(G+mP)\ge W-1/2>0$, a contradiction.

Thus $W=M<1$ and only $i=0$ occurs, so $G\in K$. The constant Taylor coefficient of $G+mP$ equals
$$
G+mST/\sqrt2-mS/(4T\alpha).
$$
The last term has weight $M-2$. In the first two terms, clearing a common denominator of weight zero leaves rational coefficients and rational multiples of $1/\sqrt2$, respectively. No monomial of highest weight in the second term can cancel. Therefore the constant coefficient has weight $M\ge0$, again impossible.

## From digits to approximation

Use the clustering and trimming argument of [Blocks.md](Blocks.md) with one word $x$ and alphabet $\{0,1,2\}$. There are finitely many row types, and the bounded-integer recurrence eliminating a factor $3t-1$ still applies. After trimming there is a relation over $L\gg n$ positions, with offsets $b_i\gg n$, $b_i+L\le n$, and $R=\sum_i c_i3^{-b_i}\ne0$. Digit summation and doubling as there give $S=2\cdot3^{-L}R$ and an integer $z$ with $|z-Sx|=O(3^{-L})$. The first nonvanishing cluster gives $0<-w_\infty(S)\le1$ after extraction. This contradicts the approximation obstruction.

## Higher powers of the root

Fix any positive integer $p$. Read $x^p$ in width $pn$, allowing leading zeros. If $p$ is odd, the same block theorem holds for this whole word. If $p$ is even, it holds after deleting the first $\lceil n/2\rceil$ digits at the high end. The assertion treats one power at a time. The distinction reflects the rational leading value $2^{-p/2}$ of $x^p/T^p$ for even $p$.

Take $P=Sx^p$ with $S\in K$, $\lambda=-w_\infty(S)>0$ and $M=p-\lambda$. Require $M\ge0$ for odd $p$ and $M\ge1/2$ for even $p$. These are exactly the bounds needed from the digit argument, since the end of each retained block measured from the units is at most $pn$ or $pn-\lceil n/2\rceil$, respectively. Set
$$
J=\frac1{4D}-\frac D2,\qquad V=1-\frac D2-\frac1{4D}.
$$
Then $x=TJ-1/(4TD)$, so $P$ has Laurent support in $[-p,p]$, and $P-ST^pJ^p$ has Taylor coefficients of weight at most $M-2$. In particular $N(P)=M$ and every Taylor coefficient of $P$ has weight at most $M$.

Assuming the same integer approximation, the quotient and leading coefficient arguments yield $N(G+mP)\le-\delta$ and $|i|\le w_\infty(g_i)+i\le W$ as before. Clear one common denominator for $G$ and $S$ of weight zero. If $W>M$, choose an actual monomial of weight $W$ with nonzero rational Laurent coefficient in $D$ in the cleared $G$. Its support lies in $[-\lfloor W\rfloor,\lfloor W\rfloor]$, so its order $k$ at $\alpha$ is at most $\lfloor W\rfloor$ by quadratic conjugation. The coefficient of $X^k$ thus has weight $W$, too high to cancel with $mP$, and $W-k/2>0$. This proves $W=M$.

Put $r_0=\lfloor M\rfloor\le p-1$. Choose a monomial of weight $M$ from the cleared $mST^p$. In the cleared $G+mP$ its coefficient is
$$
C(D)+cJ^p
$$
where $c$ is nonzero rational and $C$ is rational Laurent with support in $[-r_0,r_0]$, possibly zero. Since $N(G+mP)\le-\delta$, the Taylor coefficients through order $\lfloor2M\rfloor$ inclusive must vanish for this monomial. Otherwise its contribution gives a coefficient of weight $M$ at that order, by separation. The same vanishing holds at the conjugate of $\alpha$ by rationality.

The involution $D\mapsto1/(2D)$ exchanges the two roots, preserves $V$, and negates $J$. We have
$$
C(D)=C_1(V)+JC_2(V),\qquad
\deg C_1\le r_0,\quad \deg C_2\le r_0-1,\qquad
J^2=1/2-2V+V^2 .
$$
Indeed the displayed powers of $V$ and their multiples by $J$ are independent by the involution and their number equals $2r_0+1$. For $r_0=0$ take $C_2=0$. Since $V$ has a simple zero and $J$ is nonzero at $\alpha$, the invariant and anti-invariant parts must separately vanish through degree $\lfloor2M\rfloor$ in $V$, after removing the factor $J$ from the latter.

For odd $p$, this would force the coefficient of degree $r_0$ in
$$
C_2(V)+c(1/2-2V+V^2)^{(p-1)/2}
$$
to vanish, since $r_0\le\lfloor2M\rfloor$. For even $p$, it would force the coefficient of degree $r_0+1$ in
$$
C_1(V)+c(1/2-2V+V^2)^{p/2}
$$
to vanish, since $M\ge1/2$ implies $r_0+1\le\lfloor2M\rfloor$. Both are impossible. The polynomial added to $C_i$ has a nonzero coefficient at every degree up to its degree, as seen by replacing $V$ with $-V$. The indicated degree exceeds the bound for $C_i$ and lies within this range. This proves the approximation obstruction and hence the block theorem by the same digit argument.

# Large multiplicative orders in the zero-carry regime

Assume the same even-length setup $T=3^n$, $d=y-x$, $f=y+x$, $df=(T^2-1)/2$, $D=d/T=\alpha+O(T^{-1/2})$, $\alpha=1-1/\sqrt2$. Write $u=T-y$. This result does not require the digit tests. It uses the [two-place determinant lemma](Transfer.md).

Let $F\in\mathbb Z[X,Y]$ be nonzero and have no common factor over $\mathbb C$ with $XY-c$ for **any** constant $c\in\mathbb C$, including $c=0$. For fixed $C>0$, uniformly through positive $m\le Cn$,
$$
\log_3\gcd(F(d,f),3^m-1)=o(n). \tag{1}
$$
In particular this holds with $F(d,f)$ replaced by any one of $x,y,u$. Use $Y-X,Y+X$ for the roots and $4(2XY+1)-(X+Y)^2$ for the displacement, since the last expression equals $4u(T+y)$ at $d,f$. None vanishes identically on any nonzero product fiber or on either axis. Thus any divisor of one of these three numbers that is coprime to 3 and at least $3^{\rho n}$ for fixed $\rho>0$ has multiplicative order of 3 growing faster than every constant multiple of $n$. In H2 this applies in particular to $x/3,y,u$ by the six-digit lemma. This concerns the *individual* roots and the displacement. For the complementary factors $d,f$ themselves the order divides $2n$.

## Simultaneous congruences

Suppose $G\mid3^m-1$ and $G$ also divides $P(d),R(f)$ for two nonzero polynomials whose coefficients are fixed integer polynomials in a finite list of varying nonnegative powers of 3 of exponent $O(n)$. Their degrees $a,b$ remain fixed, and the leading coefficients have absolute values at most $T^{\epsilon+o(1)}$ for some $\epsilon\ge0$. We show
$$
\limsup\log_T G\le\epsilon.
$$
Assume $G>0$ and pass to a subsequence realizing the limsup. Include $T$, $3^m$ and the coefficient powers in a separated Laurent field $K$ as in the determinant lemma. By the [independence argument](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h3/Independence.md), the $2k+1$ entries of
$$
v=(f^k,\ldots,f,1,d,\ldots,d^k)
$$
are independent over $K$ on every infinite subsequence, by clearing powers of $d$.

Fix a positive integer $l$, then take $k>l(a+b+1)$. Transform $v$ by a matrix $J$ as follows.

- Replace $d^i$, $i\ge\max(1,la)$, by $d^{i-la} P(d)^l$.
- Replace $f^i$, $i\ge\max(1,lb)$, by $f^{i-lb} R(f)^l$.
- Multiply the remaining entries by $(3^m-1)^l$.

The transformation is triangular in order of increasing absolute degree. Its determinant satisfies
$$
\log_T |\det J|_\infty \le 2kl\epsilon + O_{l,a,b,C}(1)+o(1).
$$
All entries of $w=Jv/G^l$ are integral and remain independent over $K$ since the denominator is common. At 3 take the identity. At infinity use the matrix $HJ^{-1}$ where $H$ sends $v$ to the rows
$$
D^{-k}(D-\alpha)^t,\qquad 0\le t\le2k.
$$
As in the [ambient calculation](Quotient.md), $\log_T|\det H|_\infty=-k(k+1)+o(1)$ and these rows have log magnitudes at most $-t/2+o(1)$. The change-of-basis lemma yields
$$
(2k+1)l\limsup\log_T G\le k/2+2kl\epsilon+O_{l,a,b,C}(1).
$$
First take $k$ to infinity for fixed $l$ and fixed polynomials, then $l$ to infinity.

## Elimination with a varying period

Take $G=\gcd(F(d,f),3^m-1)$ and fix $\sigma>0$. By the pigeonhole principle there are integers $1\le h\le1+\lceil C/\sigma\rceil$ and $j$ such that $q=2nh-mj$ satisfies $|q|\le\sigma n$. Indeed two of the multiples of $2n$ including zero have residues that close modulo $m$. Modulo $G$, since 3 is invertible, both $F$ and
$$
H(X,Y)=3^{\max(0,-q)}(2XY+1)^h-3^{\max(0,q)}
$$
vanish at $(d,f)$. This polynomial is a product over $\mathbb C$ of factors $XY-c$ up to a nonzero constant. The two resultants $P(X)=\mathrm{Res}_Y(F,H)$ and $R(Y)=\mathrm{Res}_X(F,H)$ are therefore nonzero. Their evaluations are divisible by $G$ by the integral resultant identity. A nonzero constant $F$ is immediate and can be omitted from this argument.

Pass to a further subsequence fixing $h$, the sign of $q$ and the actual degrees of both resultants. Their coefficients are integer polynomials in $3^{|q|}$ of degree at most $\deg F$, since the Sylvester determinant uses at most $\deg F$ rows of coefficients of $H$. Thus the preceding bound applies with $\epsilon=\sigma\deg F$. In this use it matters that the dependence of the remaining constants on $h$ disappears as $k$ grows. Taking $\sigma$ arbitrarily small proves (1).

The same proof works with $3^m-c_0$ for any fixed nonzero integer $c_0$ provided $3^m\ne c_0$. For the proof along a subsequence where $m/n$ stays bounded below, $j$ can be taken bounded and nonnegative. Replace the second term of $H$ by $c_0^j3^{\max(0,q)}$, and the remaining central multipliers by $(3^m-c_0)^l$. Discard the bounded power of 3 in $G$ first. If $m=o(n)$ the bound follows directly from size.

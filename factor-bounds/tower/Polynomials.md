# An elementary obstruction for two large polynomial factors

The previous [effective size test](Tower.md) admits a polynomial extension. This result uses no digit hypotheses. It gives a quantitative exponent for some simultaneous divisibility patterns. The general asymptotic distribution theorem of the earlier work is stronger for the limiting distribution.

Fix $k=2r+1\ge3$ odd, $n=km$, $Z=3^m$, $T=Z^k$, and take $g,h,u,x,y$ under the hypotheses of [Tower.md](Tower.md). Let $A,B\in\mathbb Z[X]$ have degrees $a,b\le k-1$ with $a+b\ge 3r+1$. Then for all sufficiently large $Z$ the integer
$$
D=\operatorname{lcm}\left(\frac{|A(Z)|}{\gcd(A(Z),g)},\frac{|B(Z)|}{\gcd(B(Z),h)}\right)
$$
satisfies
$$
D\gg_{A,B,k} Z^{1/4}.
$$
The implied constant and threshold are effectively computable. In particular $A(Z)\mid g$ and $B(Z)\mid h$ cannot persist to arbitrarily large $m$. No assumption that $A$ and $B$ divide $X^{2k}-1$ is needed.

## Proof

First $a,b\ge r+1$ by the degree assumptions. Choose polynomials $M,N$ of respective degrees at most $a-r-1,b-r-1$ so that
$$
R(X)=X^k M(X)/A(X),\qquad S(X)=X^k N(X)/B(X)
$$
have identical positive-degree coefficients in their polynomial parts at infinity. These are at most $r$ linear constraints over the rationals on $a+b-2r\ge r+1$ unknowns. Choose a nonzero solution. Every nonzero numerator polynomial gives a polynomial part of degree at least 1 since $a,b<k$. Thus both are nonzero. Clear all denominators so that $M,N$ and the polynomial parts are integral. Write
$$
R=P+c+R_1,\qquad S=P+d+S_1
$$
with $P$ of zero constant term, $1\le s=\deg P\le r$, and $R_1,S_1=O(X^{-1})$.

Set $\alpha=(1-1/\sqrt2)/2$, $\beta=1-\alpha$. Subtracting squares gives $g/T=\alpha+O(Z^{-k/2})$, $h/T=\beta+O(Z^{-k/2})$, as in the earlier bound. Then
$$
J=M(Z)g/A(Z)+N(Z)h/B(Z)-P(Z)\in D^{-1}\mathbb Z,
\qquad J=\gamma+O(Z^{-1/2}),\quad \gamma=\alpha c+\beta d.
$$
If $c\ne d$, $\gamma$ is a quadratic irrational. Its integer polynomial $2(2X-c-d)^2-(d-c)^2$ is nonzero at $J$ and has absolute value there at least $1/D^2$. The derivative is bounded on $|X-\gamma|\le1$, so $D\gg Z^{1/4}$.

If $c=d$, the exact identity $g+h=T-u$ gives
$$
J-c=\alpha R_1(Z)+\beta S_1(Z)-(P(Z)+c)u/T+O(Z^{-1-k/2}).
$$
The middle term has absolute size comparable to $Z^{s-k/2}$ by $u^2<T\le2u^2+1$. Its exponent is a half-integer. The first two terms together form a rational function over $\mathbb Q(\sqrt2)$, identically zero or of integer order at infinity. Thus no leading terms can cancel for large $Z$. In this case $0<|J-c|\ll Z^{-1/2}$ implies the stronger $D\gg Z^{1/2}$.

For effectivity, the estimates on a nonzero fixed polynomial $Q$ of degree $d$ with leading coefficient $q_d$ may use
$$
\tfrac12 |q_d|Z^d\le |Q(Z)|\le \tfrac32 |q_d|Z^d
\quad\text{for}\quad Z\ge \max(1,2\sum_{j<d}|q_j|/|q_d|).
$$
Apply this to each fixed numerator and denominator after combining terms. Use $\sqrt T/2\le u<\sqrt T$ and $|g/T-\alpha|,|h/T-\beta|\le 2/\sqrt T$. In the second case each lower-order power differs by at least $1/2$, so increasing $\sqrt Z$ beyond twice the sum of their upper constants divided by the leading lower constant ensures nonvanishing. All constants are obtained by arithmetic and comparisons of real algebraic numbers.

## Refinement by degree surplus

For an integer $j\ge0$, suppose $a+b\ge 3r+1+3j$. Reduce both degree bounds on $M,N$ by $j$ and require the coefficients of $X^{-1},\ldots,X^{-j}$ in **both** expansions to vanish. There are $a+b-2r-2j$ unknowns and at most $r-j+2j=r+j$ constraints. Now $s\le r-j$ and both tails are $O(Z^{-j-1})$. Repeating the proof gives
$$
D\gg Z^{j/2+1/4}.
$$
If $a+b\ge3r+2+3j$, impose $c=d$ as one more linear constraint. The second case then gives
$$
D\gg Z^{j+1/2}.
$$

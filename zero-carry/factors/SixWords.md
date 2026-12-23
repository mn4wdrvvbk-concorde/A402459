# Joint block independence for six words

We extend the [two-word argument](../global/Blocks.md) to four further ordinary ternary words. This also supplies a second proof of factor independence, now over arbitrary fixed collections of powers of three. All statements are asymptotic and for review.

Use $T=3^n$, $U=(T-1)/2$, $V=(T+1)/2$, $Z=3^{\lfloor n/2\rfloor}$ and the [factor notation](README.md)
$$
d=y-x=ab,\quad a=\gcd(d,U),\quad b=\gcd(d,V),\quad
q=U/a,\quad p=V/b,\quad f=y+x=2pq.
$$
Assume an unbounded sequence of hypothetical R3.H2 solutions. As before $a,b,p,q=T^{1/2+o(1)}$, $d/T=\alpha+O(T^{-1/2})$, $\alpha=1-1/\sqrt2$. Let $A$ denote the affine word $2u-1$, $B$ the word $T-1-u^2$ of width $n$, $u=T-y$.

**Conclusion.** For every fixed $r,\epsilon>0$ with $r$ integral, any $r$ equal-length blocks of at least $\epsilon n$ digits chosen anywhere among $A,B,a,b,p,q$ are eventually linearly independent over $\mathbb Q$ together with the all-ones vector. Within a word the starts must be distinct. The same holds for any mix of the four factors and the active portion of $x^2$ after deleting its leading run of ones. For instance, a stretch of the base-three expansion of $a$ matching one of $b$ or $A$ has length $o(n)$. This gives no explicit cutoff.

Write $\mathcal A$ for the Laurent ring of [separated powers](../global/Transfer.md), $K$ its field of fractions. Include $T,Z$ as monomials up to rational factors, after one parity and subsequence have been fixed. Widths and sizes are as in [the quotient argument](../global/Quotient.md), with logarithms to base $T$. Our intermediate conclusions are

1. $a,b$ satisfy no nonzero polynomial relation over $K$ on any infinite subsequence.
2. Let
$$
P=S_1u+S_2u^2+S_a a+S_b b+S_p p+S_q q
$$
with $S$ in $K$, not all zero. Suppose every nonzero $S$ has $-\lambda=w_\infty(S)<0$ with $\lambda\le1/2$ except $\lambda\le1$ for $S_2$. For fixed $\delta>0$ no integer $z$ satisfies $|z-P|\le T^{-\delta}$ indefinitely.

In both arguments pass to a subsequence on which the relation spaces are stable on all further infinite subsequences by diagonal extraction. This is possible since $K$ is countable. The [earlier independence argument](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h3/Independence.md) already excludes a polynomial relation in $d$ alone over $K$.

## Coordinates and contents

Use the following Laurent basis for $a,b$:
$$
E_{lj}=a^l d^j U^{(-l-j)_+}V^{(-j)_+},
\qquad \omega(l,j)=(|l+j|+|j|)/2.
$$
These are monomials in $a,b,p,q$ with no negative exponents and absolute values at most $T^{\omega(l,j)+o(1)}$. In the second argument include powers of $z$. If a relation exists in the first argument, its ideal over $K$ in the Laurent ring of $a,d$ is principal because $d$ is transcendental. In the second argument use the first conclusion, so a relation involving $z$ again generates a principal ideal by taking a primitive minimal polynomial over $K(a,d)$. Denote the generator in either case by $F$. Clear denominators and remove common content so its coefficients in the $E_{lj}z^h$ basis are primitive over $\mathcal A$. The first argument always has $h=0$.

For each irreducible $\pi$ in $\mathcal A$ record the four Gauss valuations using one variable from each pair $(a,q)$ and $(b,p)$, treating $z$ as an independent variable if present. Let $a_\pi,b_\pi$ denote those using $(a,b)$ and $(q,p)$ respectively. Valuations of the row content are the **minimum of all four**, because writing $E_{lj}$ in any of these systems contributes nonnegative valuation and at least one choice contributes zero. Different indices give distinct monomials in each system. Each Gauss valuation is multiplicative. Thus the saturation argument in [Saturation.md](../global/Saturation.md) applies unchanged to the independent translates $F E_{lj} z^h$ after dividing out row contents. Explicitly, taking the minimum over the four presentations commutes with the minimum over the multiplier monomials, giving the same minimum-of-row-valuations identity. Only primes of $UV$ contribute. With $l$ in a fixed bounded range, the content valuation of $F E_{lj} z^h$ is $a_\pi$ for sufficiently positive $j$ and $b_\pi$ for sufficiently negative $j$, by reading the product wholly in the respective variables. Put
$$
\nu=\tfrac12\sum_{\pi\mid UV}w(\pi)(a_\pi+b_\pi).
$$

Define $D=d/T=\alpha+X$, $Y=a/Z$. For the second argument use $\eta=z-P$. Define $N_\infty(F)$ by formal substitution, assigning $X,\eta,Y$ the log weights $-1/2,-\delta,0$, respectively, with coefficient weights $w_\infty$. Clear negative powers of $D$ by a power of $D$ of log norm zero. This Laurent-polynomial Gauss norm is multiplicative. At 3 use $N_3(F)$, the maximum coefficient weight $w_3$ in the $a,d,z$ Laurent basis. Here $U,V$ have weight zero at 3. Neither definition assumes algebraic independence after evaluation.

## Quotient inequality in the enlarged basis

If a relation exists we prove
$$
N_\infty(F)+N_3(F)+m\delta\le\nu,\tag{1}
$$
where $m=\deg_z F$ is zero for the first argument. In the second argument the alternative that $a,d,z$ are independent is impossible.

Fix $s=2$, so $P$ has Laurent supports in $|l|,|j|\le s$. For $H\ge m$ use all columns $E_{lj} z^h$ with
$$
0\le h\le H,\qquad |l|\le L_h=L-sh,\qquad |j|\le k_h=k-sh.
$$
First take $H=0$ without $z$. Otherwise keep $H$ fixed and eventually large. In either case choose $L$ large and then $k$ much larger. At 3 retain the coordinate rows. At infinity take
$$
Y^l D^{-k_h} X^t\eta^h,\qquad 0\le t\le 2k_h.
$$
Substitution fits the array by the tapering. For each $(l,h)$ the diagonal transformation has log determinant $-\sum_j\omega(l,j)$ because $a^l d^j=Z^l T^j Y^l D^j$ and the remaining unit factors after normalization have log weight zero. The rows have log costs at most $-t/2-h\delta+o(1)$. Since $\sum_j\omega(l,j)=k_h(k_h+1)+O_L(1)$, the ambient two-place cost for this slice is at most
$$
k(1/2-2h\delta)+O_{L,H}(1)+o(1).
$$
If the second argument has no relation, summing with multiplicities $2L_h+1$ contradicts [Transfer.md](../global/Transfer.md) by choosing $H$ large, then $L$ large, then $k$ large.

If there is a relation, the full relation space consists of translates of $F$ by $E_{lj}z^h$, $0\le h\le H-m$, with
$$
-L_h+B_-\le l\le L_h-B_+,\qquad
a_h=-k_h+C_-\le j\le k_h-C_+=b_h .
$$
Here $B_\pm,C_\pm$ are the maxima of $sv\pm l',sv\pm j'$ respectively over the support $(l',j',v)$ of $F$. This follows by additivity of these extreme weights in products. Each $(l,h)$ slice of the multiplier contributes at most $2k\nu+O_{L,H,F}(1)$ to the total content width as above.

Apply the same complementary-minor identity and maximal-term determinant proof as in [Quotient.md](../global/Quotient.md). For explicit verification, at 3 the translates are ordinary Laurent monomial translates in $a,d,z$ up to unit factors, giving at least $2k N_3(F)+O_{L,H,F}(1)$ in the weighted minor per multiplier slice. At infinity change multipliers to
$$
Y^l D^{a_h} X^t\eta^h,\qquad 0\le t\le b_h-a_h.
$$
These fit since substitution costs at most $s$ units in each direction per power, precisely absorbed at smaller $h$. This change has log determinant $-\sum_{j=a_h}^{b_h}\omega(l,j)$ per slice. In the ambient real-row basis, the products are monomial translates by $Y^l X^t\eta^h$ of a single polynomial obtained by multiplying each coefficient of $\eta^v$ of the substituted $F$ by $D^{C_- -s v}$. Indeed $a_h+k_{h+v}=C_--sv$ and the $D$ powers in that coefficient before multiplication lie between $sv-C_-$ and $C_+-sv$. This operation leaves the log Gauss norm $N_\infty(F)$ unchanged. The maximal-term minor thus gives at least
$$
(b_h-a_h+1)(N_\infty(F)-h\delta)
-\frac{(b_h-a_h)(b_h-a_h+1)}4
+\sum_{j=a_h}^{b_h}\omega(l,j)
$$
per slice up to $o(1)$, including the inverse determinant correction. The last two terms sum to $k/2+O_{L,H,F}(1)$.

Consequently, by completion and transfer, the sum of ambient costs minus these two minor bounds plus the content widths must be nonnegative in the limit. Divide by $k$ and let $k$ grow first, then divide by $2L$ and let $L$ grow. The result is
$$
0\le m/2-\delta m(m-1)-2(H-m+1)(N_\infty(F)+N_3(F)+m\delta-\nu).
$$
For $m=H=0$ this is (1) directly. For $m\ge1$ let $H$ grow to obtain (1).

## Height obstruction

For each coefficient $g$ of $a^l d^j z^h$ in Laurent coordinates put $H_3=N_3(F)$ and
$$
W_g=w_\infty(g)+H_3+j+l/2-\nu.
$$
Write $A_0=\sum_{\pi\mid UV}w(\pi)a_\pi$, $B_0=\sum_{\pi\mid UV}w(\pi)b_\pi$. The valuations of $g$ at $\pi$ are at least $a_\pi$, and the valuations after adding $(j+l)v_\pi(U)+jv_\pi(V)$ are at least $b_\pi$. These coefficients belong to $\mathcal A$. Since $w(U)=w(V)=1$,
$$
W_g\ge w(g)+j+l/2-\nu\ge\max(A_0+j+l/2,B_0-j-l/2)-\nu
=\big|j+l/2-(B_0-A_0)/2\big|.\tag{2}
$$

For a fixed nonzero $z^h$ coefficient $L_h^*$ of $F$, let $W=\max W_g$ on it. Let $N(L_h^*)$ denote its real log Gauss norm without the power of $z$. Then
$$
N(L_h^*)+H_3-\nu\ \ge\ W-\lfloor W\rfloor/2.\tag{3}
$$
Indeed, after substitution $a=ZY$, $d=TD$, select one fixed $l$ and one actual monomial in the separated powers at maximal weight. Its coefficient in the variable $D$, up to a monomial, has rational coefficients and degree at most $2W$ by (2). Its order at $\alpha$ is at most $\lfloor W\rfloor$ by quadratic conjugation. Distinct monomials in the powers are separated, and distinct $Y$ powers are kept separate in the Gauss norm. This yields (3).

For $h=m$, inequality (1) applied to the $\eta^m$ coefficient forces $W=0$. Now **the leading coefficient is a single monomial** $g_0 a^{l_0}d^{j_0}$. Indeed equality holds throughout (2) for every nonzero coefficient at that level. In particular at every prime of positive width dividing $UV$,
$$
v_\pi(g)=a_\pi,\qquad v_\pi(g)+(l+j)v_\pi(U)+jv_\pi(V)=b_\pi .
$$
Each of $U,V$ has some prime of positive width and they are coprime. Thus $j$ and $l+j$ are separately fixed. For $m=0$ this contradicts the existence of the relation, proving the first conclusion.

For $m>0$ the next coefficient of the substituted relation gives
$$
N(G+mP)\le-\delta,\qquad G=L_{m-1}^*/L_m^* .
$$
The norm of $P$ is
$$
M=\max\{1/2-\lambda_1,\ 1-\lambda_2,\ 1/2-\lambda_a,\ 1/2-\lambda_b,\ 1/2-\lambda_p,\ 1/2-\lambda_q\}\ge0,
$$
omitting absent terms. For $u$ the leading term in the real expansion is a nonzero constant times $TX$, as in [Height.md](../global/Height.md), and $u^2$ has a different leading $X$ power. The terms $a,p$ occur with $Y$ power 1, and $b,q$ with power $-1$. In each pair, the two leading terms at $D=\alpha$ differ by a factor involving $\alpha$ or its reciprocal up to rational scalars, since $T/Z^2$ is fixed rational and the two terms use consecutive $D$ powers. No cancellation is possible at the largest weight: after clearing common denominators in $K$, each individual monomial has rational coefficient before the factor involving $\alpha$ is applied.

Thus $G\ne0$, $N(G)=M$, and applying (3) at level $m-1$ gives $M\ge W-\lfloor W\rfloor/2\ge W/2$. Every coefficient in the Taylor expansion of $G$ at $\alpha$ has weight at most $W$ before counting powers of $X$, by division by the leading monomial.

If either $u^i$ term attains $M$, its coefficient of $X^i Y^0$ at the leading weight has unweighted cost $M+i/2>2M$ because $\lambda_i>0$. It cannot cancel. Otherwise a factor term attains $M<1/2$, so $W<1$ and (3) gives $M\ge W$. By (2) every coefficient of $G$ whose $Y$ exponent is $1$ or $-1$ has $W_g\ge1/2$, since the leading term had $W_{g_0}=0$ and the difference in the two values of $j+l/2$ is half-integral and nonintegral. Such a term cannot exist. Again the leading contribution cannot cancel, proving the second conclusion.

## Blocks

Apply the trimming, clustering and digit summation in [Blocks.md](../global/Blocks.md) to the six words at once. There are finitely many row types even with the digit 2 allowed. Within each word distinct surviving starts give the same cluster polynomials, with the same removal of factors $3t-1$. A relation spanning the active portion of $x^2$ is first split at its finitely many joins on the common row interval. Each factor word has width $n/2+o(n)$ and contributes just a multiple of that factor divided by a power of three after summation. The four coefficients are kept separately. The terms from $A$ and $B$ give multiples of $u$ and $u^2$ as before. At least one coefficient is nonzero and each has a strictly negative limiting weight of the required size. Thus the supposed relation produces the excluded integer approximation. This proves the claimed joint block independence.

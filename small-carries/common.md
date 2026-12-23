# A rigidity condition at the square-root scale

Research draft for A402459. These asymptotic statements use the Subspace Theorem and have no explicit cutoff. They do not prove any of the three hypotheses in full.

## A test applying to all three cases

Set $T=3^n$, $d=y-x$, $f=y+x$ and $df=(aT^2-1)/2$ where $a=3$ in H1 and $a=1$ in H2 and H3. Write $u=x-T$ in H1 and $u=T-y$ in the even cases. Use the original carry $c=\lfloor u^2/T\rfloor$. Consider a sequence of putative counterexamples with $n\to\infty$ and
$$
\log_3(1+c)=o(n).
$$

This includes H2 automatically. For either parity, **neither end of the displacement can have a long simple pattern**. More precisely, let $P_n$ be any sequence of nonzero integer polynomials of bounded degree with maximum coefficient in absolute value at most $3^{o(n)}$. Then
$$
|P_n(u/\sqrt T)|_\infty\ge 3^{-o(n)},\qquad
|P_n(u)|_3\ge 3^{-o(n)}. \tag{1}
$$
This means that for every fixed $\delta>0$ the two values eventually exceed $3^{-\delta n}$. The first conclusion already precludes exponentially accurate approximation by rationals of subexponential height. The second excludes such approximations at 3. Polynomials can vary with the index.

In particular, put $h=\lceil n/2\rceil$. For the fractional digits of $u/3^h$ and for the digits of $u$ read from the units, a segment of length $\delta n$ starting at the first digit cannot have preperiod and period both $o(n)$. To see this, complete the pattern by repeating forever. The resulting rational has denominator dividing $3^r(3^p-1)$ at infinity or $3^p-1$ at 3 for preperiod $r$ and period $p$. Its numerator is also of size $3^{o(n)}$, since $u/3^h=3^{o(n)}$ in the upper-bound sense. Apply (1) with a linear polynomial after clearing denominators. When $n$ is odd, eliminate the fixed factor $\sqrt3$ by multiplying by the conjugate, whose absolute value is at most $3^{o(n)}$.

## Slow coefficients

Here is the extension of the [independence argument](h3/Independence.md) that we need. Pass to a fixed parity of $n$, put $Z=3^{\lfloor n/2\rfloor}$ and $D=d/T$. The square identities and the carry assumption imply
$$
D=\alpha+O(3^{-n/2+o(n)}),\qquad
\alpha=\sqrt{5/2}-1\quad\text{or}\quad 1-1/\sqrt2
$$
for H1 or the even cases respectively. Both $d$ and $f$ are units at 3.

Allow a fixed finite list of integer parameters of size $3^{o(n)}$. On any infinite subsequence under consideration, extract a further sequence along which each rational polynomial in the parameters is eventually always zero or eventually never zero. This uses a diagonal subsequence over the countable set of polynomials. Let $R$ be the resulting rational algebra of parameter polynomials modulo eventual zero. It is a domain. A basis over $\mathbb Q$ of the subspace $R_b$ spanned by monomials of degree at most $b$ can be taken from those monomials. It remains independent over any fixed number field, by expanding algebraic coefficients in a rational basis and evaluating at integers. Nonzero elements with algebraic coefficients have real magnitude $3^{o(n)}$ including a lower bound, by taking a norm after clearing fixed denominators. This extends to fractions. For any fixed $l$ we can make $\dim R_{b-l}/\dim R_b$ arbitrarily close to one by choosing $b$ large along a subsequence, since dimensions are nondecreasing and polynomially bounded.

**Claim.** There is no nonzero polynomial relation in $Z,D$ over $R$ on an infinite subsequence. Indeed choose such a relation of least degree $m$ in $D$, put $z=1/Z$, and clear powers to obtain $F(z,D)=0$ with $F(0,X)\ne0$. Dominance excludes $m=0$. By the real estimate and the lower bound for nonzero coefficients, $F(0,\alpha)=0$ identically. Its multiplicity $h_0$ is at most $m/2$ by conjugation. Over the fraction field extended by $\alpha$, lift the coprime factors $(X-\alpha)^{h_0}$ and the remaining factor of $F(0,X)$ through any fixed order $z^M$, as in the independence argument. The complementary factor evaluated at $D$ has magnitude $3^{o(n)}$ with the lower bound. After clearing slow denominators the monic lift gives a polynomial $A(z,X)$ of degree $h_0$ in $X$, leading coefficient a nonzero slow polynomial independent of $z$, with
$$
|A(z,D)|\le 3^{-Mn/2+o(n)}.
$$

Use coordinates $Z^j B D^t$ for $0\le j\le J$, a monomial basis $B$ of $R_b$, and $0\le t\le h_0$. At infinity replace the rows of degree $h_0$ for interior $j$ by $Z^j B A(z,D)$ for $B$ in a basis of $R_{b-l}$, where $l$ bounds the degrees of the slow coefficients. Complete the rows at the leading degree using a subset of the original coordinate rows. Multiplication by the leading coefficient is injective, so these rows are independent. At 3 keep the coordinates unchanged. The mean log product to base 3 is at most
$$
h_0 n/2- (1-\epsilon)Mn/(2(h_0+1))+o(n)
$$
by choosing $J,b$ sufficiently large after $M$ so the fraction of top rows replaced exceeds $1-\epsilon$. The powers of $Z$ cancel across the two places. Clearing powers of three leaves the product unchanged and gives integer coordinates of at most exponential size. For large $M$ the [two-place Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) gives a nontrivial rational linear relation on an infinite subsequence, contradicting minimality. This proves the claim.

## A gain at either place

Write $G=Z(D-\alpha)$, of real magnitude at most $3^{o(n)}$. We first establish the lower bounds for polynomials evaluated at $G$ at infinity and at $d$ at 3. We may include fixed algebraic coefficients at infinity and incorporate all varying integer coefficients among the slow parameters. If a bound fails, pass to a subsequence with a fixed polynomial $P$ over this algebra, of degree $l\ge1$, of absolute value at most $3^{-\delta n}$ at the indicated place. Degree zero is excluded by the norm bound or integer divisibility. For the 3-adic case use rational coefficients.

Take $Z^j B$ times the $2k+1$ coordinates
$$
f^k,\ldots,f,1,d,\ldots,d^k.
$$
As in the [odd case](h1/README.md), group at infinity by normalized labels, dividing the coordinate of index $i$ by $T^{|i|}$ and absorbing this into its $Z$ power and a fixed constant. At 3 use the original groups. The initial mean log product is at most $nk(k+1)/(2k+1)+o(n)$. For interior groups use at infinity the forms
$$
Z^j B(f/T)^k(D-\alpha)^t,\qquad 0\le t\le 2k.
$$
Each saves $tn/2+o(n)$ relative to its normalized group. When the failure is at infinity, replace the last power in these forms by
$$
(D-\alpha)^{t\bmod l}
\left[Z^{-l}P(Z(D-\alpha))\right]^{\lfloor t/l\rfloor}.
$$
When the failure is at 3, keep the ordinary real forms and use instead at 3
$$
Z^j B f^k d^{t\bmod l} P(d)^{\lfloor t/l\rfloor}.
$$
In either case there is an extra saving of $\delta n\lfloor t/l\rfloor$. Indeed expansion uses $df/T^2=(a-T^{-2})/2$ at infinity and $df=(aT^2-1)/2$ at 3. Only lower powers of $Z$ enter at infinity, and only higher ones at 3, apart from the group itself. The same-group rows are triangular in $t$, with diagonal a nonzero scalar times a power of the leading coefficient of $P$. For the modified forms take $B$ in $R_{b-L}$ with $L$ large enough for every required multiplication. Complete each diagonal block by original coordinate rows as above. The lost fraction can be made arbitrarily small for fixed $k$ by enlarging $J,b$. All linear forms have fixed algebraic coefficients.

The remaining mean cost after the ordinary real saving is $nk/(4k+2)+o(n)$ in the limit of large boxes. The mean of $\lfloor t/l\rfloor$ grows without bound with $k$. Choose $k$ first to make the net cost strictly negative and then choose finite boxes retaining that margin. The Subspace Theorem now gives a forbidden relation after multiplication by $d^k$, since the coordinates have distinct Laurent degrees in $d$ before multiplying and $df$ is a fixed polynomial in $Z$. This proves both lower bounds.

Finally $x=(f-d)/2$, $y=(f+d)/2$. At infinity, Taylor expansion in $D$ gives $u/\sqrt T=\gamma G+O(3^{-n/2+o(n)})$ with a fixed nonzero algebraic $\gamma$ on each parity, since the functions $(a/(2D)-D)/2$ and $(a/(2D)+D)/2$ have nonzero derivatives at the relevant $\alpha$. At 3 we have $f\equiv-1/(2d)\pmod{3^n}$, so $u$ is congruent to a nonconstant rational function of $d$ with unit denominator, using $u=x-T$ or $u=T-y$. Substitution and clearing the denominator preserve a nonzero polynomial. These transfers prove (1).

## Consequences for the actual digit blocks

The estimates hold for the two blocks $a_0=2u+c$, $b_0=u^2-cT$ in H1 or $a_0=2u-c-1$, $b_0=(c+1)T-1-u^2$ in H2 and H3. Use $a_0/3^h,b_0/T$ at infinity and $a_0,b_0$ at 3. Indeed the affine or quadratic substitutions have coefficients of subexponential height, up to fixed algebraic factors and exponentially small real or 3-adic errors. At infinity retain $-c$ or $c+1$ in the quadratic substitution. At 3 drop the terms containing $T$. After substitution the polynomials remain nonzero. Any exponentially small value would still be exponentially small after reducing its exponent to any positive number smaller than both the original exponent and $1/2$.

Equivalently, for any $\delta>0$ and degree bound there are $\eta>0,n_0$ such that if $n\ge n_0$, $1+c\le3^{\eta n}$ and the polynomial has height at most $3^{\eta n}$, the values exceed $3^{-\delta n}$. Otherwise take $\eta=1/j$ and successively larger violating indices. Therefore a prefix of any fixed positive fractional length in either direction has least preperiod plus period at least a positive fraction of $n$ (with a possibly smaller constant). Two identical length-$\lfloor\delta n\rfloor$ factors at offsets $i<j$ both close enough to the start would give just such an approximation with preperiod $i$ and period $j-i$. Thus at fixed fractional scales there are at least linearly many distinct factors. These arguments provide no lower bound for the fraction of nonzero digits.

The carry assumption follows in particular from the three-digit analyses for [odd lengths](h1/Triple.md) and [even lengths](h3/Triple.md). In the odd case it is the normalized carry whose ternary digits are counted there.

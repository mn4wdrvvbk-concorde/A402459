# Independence from several varying powers of three

This analytic lemma concerns integer sequences. It uses the two-place [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) at infinity and 3. No effective cutoff is asserted.

Let $T=3^n$, $n\to\infty$, $d\in\mathbb Z$, $D=d/T$. Suppose there is a fixed real algebraic irrational $\alpha$ and $\delta>0$ with
$$
D=\alpha+O(3^{-\delta n}).
$$
Take any fixed finite list $U_i=3^{e_i}$, $e_i\in\mathbb Z$ with $e_i=O(n)$. Suppose every nonzero fixed integral combination of the exponents tends to $+\infty$ or $-\infty$. Then **no nonzero polynomial in $(U_1,\ldots,U_l,D)$ over $\mathbb Q$ vanishes on an infinite subsequence**.

The separation condition may always be arranged after selecting a subsequence and discarding redundant variables. Namely, diagonal extraction makes every integral combination either constant eventually or divergent with fixed sign. The combinations eventually constant form a saturated subgroup of $\mathbb Z^l$, hence a direct summand. Choose a basis adapted to this subgroup and use the complementary monomials. Each original variable then becomes a fixed rational constant times a Laurent monomial in the new variables. Only finitely many basis equalities have to hold simultaneously. The conclusion concerns the new variables.

## Proof

Pass to an infinite subsequence where a relation holds and choose one of smallest degree $m$ in $D$ among relations holding on any further infinite subsequence. Every nonzero Laurent polynomial in $U$ with fixed algebraic coefficients is asymptotic in absolute value to its largest term by exponent separation. Thus $m\ge1$. Pass to a subsequence where every $e_i/n$ converges. For a Laurent monomial $U^a$ write its weight as $\lim (a\cdot e)/n$.

Divide the relation by a monomial of greatest weight. The resulting equation is
$$
F_0(U,D)+\sum_{i=1}^v Y_i R_i(D)=0,
$$
where $F_0$ is nonzero with all its monomials in $U$ of weight zero, $R_i$ have rational coefficients and the $Y_i$ are Laurent monomials of strictly negative weight. Thus $|Y_i|\le3^{-\epsilon n}$ for some fixed $\epsilon>0$. If none occur take any $\epsilon>0$. Every nonzero rational function of the weight-zero monomials with fixed algebraic coefficients has magnitude $3^{o(n)}$, including a lower bound, by the same separation. It follows that $F_0(U,\alpha)$ vanishes identically since its evaluated magnitude is exponentially small.

In the rational function field in the weight-zero monomials with constants extended to $\mathbb Q(\alpha)$, write
$$
F_0(U,X)=(X-\alpha)^h C(U,X),\qquad C(U,\alpha)\ne0.
$$
Here $1\le h<m$, since each conjugate of $\alpha$ has the same multiplicity by rationality and $\deg_X F_0\le m$.

Treat $Y_1,\ldots,Y_v$ as independent formal variables for a moment. For each fixed $M$ we can factor
$$
F_0(U,X)+\sum_i Y_i R_i(X)=A(U,Y,X)B(U,Y,X)\pmod{(Y_1,\ldots,Y_v)^M}
$$
where $A$ is monic of degree $h$ in $X$, and the constant terms in $Y$ of $A,B$ are respectively $(X-\alpha)^h,C(U,X)$. To lift one degree, for each homogeneous error coefficient $R(X)$ solve
$$
R(X)=a(X)C(U,X)+(X-\alpha)^h b(X),\qquad \deg a<h.
$$
This is possible since $C$ is invertible modulo $(X-\alpha)^h$. No leading coefficient hypothesis on the complementary factor is needed.

Now substitute the actual monomials and $X=D$. The factor $B$ has magnitude $3^{o(n)}$ since it differs exponentially little from $C(U,\alpha)$. Clear the denominators of $A$ using a nonzero polynomial in the weight-zero monomials. This gives a Laurent polynomial $L(U,X)$ of degree $h$ with fixed algebraic coefficients and
$$
|L(U,D)|\le3^{-M\epsilon n+o(n)}.
$$
Its leading coefficient is the chosen common denominator, nonzero as a Laurent polynomial. Possible identities between the $Y_i$ do not affect this assertion.

Take the rational coordinates $U^aD^t$ for $a\in[0,N]^l\cap\mathbb Z^l$, $0\le t\le h$, with $N$ large and fixed after $M$. Use the coordinates themselves as forms at 3. At infinity keep the coordinates except for the following replacements. Let $a_0$ be the lexicographically greatest exponent of the leading coefficient of $L$. For each interior $a$, replace the coordinate $U^aD^h$ by $U^{a-a_0}L(U,D)$. Here interior means every required shift lies in the box. All but $O_M(1/N)$ of the exponents qualify. The new rows are independent by triangularity in $(t,a)$.

The base-three log of the product at the two places for an unchanged coordinate is at most $tn+O_h(1)$, since $U^a$ cancels and $|D|_3\le3^n$. For a changed coordinate the corresponding bound is $hn-M\epsilon n+o(n)$ since $a_0$ has weight zero. Choose $M$ so $M\epsilon/(h+1)>h/2+1$, then $N$ large. The mean log product is bounded above by a negative constant times $n$. Clearing denominators by a common power of three leaves this product unchanged and yields integer vectors of norm at most $3^{O_{M,N}(n)}$. The Subspace Theorem gives a nontrivial rational linear relation on an infinite subsequence, hence a nonzero Laurent polynomial relation of degree at most $h<m$. This is a contradiction.

## A consequence for complementary divisors

Suppose in addition $df=(T^2-1)/2$ for a positive integer $f$, and $d,f\asymp T$. Allow $T$ in the original list of powers of three. If $A(U)$ is a fixed Laurent polynomial with algebraic coefficients in these powers (after dropping redundant variables), then
$$
\limsup_{n\to\infty}-\frac1n\log_3|d/T-A(U)|\le\frac12.
$$
This formulation presupposes $d/T$ tends exponentially to the fixed algebraic irrational $\alpha$ as above. If not already separated, the powers must admit the indicated fixed Laurent representation along the subsequence being tested, as holds by the diagonal extraction above for any fixed expression in the original powers.

Indeed suppose the error is at most $3^{-Hn}$ along an infinite subsequence with $H>1/2$. Refine the powers as above. For fixed $r\ge1$ use coordinates $U^a D_i$ with $-r\le i\le r$, where $D_i=(d/T)^i$ for $i\ge0$ and $D_i=(f/T)^{-i}$ otherwise. The exponent box is as before. Each coordinate has combined log cost $|i|n+O_r(1)$. No nontrivial rational linear relation holds along an infinite subsequence. Indeed $f/T=(1-T^{-2})/(2D)$, so collecting Laurent degrees in $D$ gives a nonzero polynomial relation after clearing denominators.

For interior $a$, at infinity replace the group by
$$
U^a(f/T)^r(d/T-A)^t,\qquad t=0,\ldots,2r.
$$
These are fixed algebraic linear forms since $(f/T)(d/T)=(1-T^{-2})/2$. Order the rows by $t$. The largest index in row $t$ is $t-r$, with coefficient polynomial $U^a((1-T^{-2})/2)^{\min(t,r)}$. In the interior group submatrix at this index, order the monomials by their power-of-three exponents along the subsequence. Every nonconstant shift from the parenthesis goes strictly down in this order. The diagonal is nonzero. The omitted boundary groups retain their identity rows. Thus the system is independent. At 3 keep the original coordinates.

In the mean log product the gain is at least $(1-O_r(1/N))rHn-O_r(1)$ against initial cost $r(r+1)n/(2r+1)+O_r(1)$. Choose $r$ large enough that $(r+1)/(2r+1)<H$, then a sufficiently large box. Clearing common powers of three and applying the Subspace Theorem gives a forbidden linear relation.

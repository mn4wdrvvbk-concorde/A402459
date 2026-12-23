# Rigidity of the two complementary factors near the half-length boundary

Analytic research draft for A402459, R3.H2. This gives necessary asymptotic conditions, with no numerical cutoff. No formal verification is claimed.

## Statement

Let $T=3^n$, $n\to\infty$, $Z=3^{\lfloor n/2\rfloor}$ and $c=T/Z^2\in\{1,3\}$ (here $c$ is **not** the carry). Write
$$
U=(T-1)/2,\quad V=(T+1)/2,\quad d=y-x,\quad f=y+x .
$$
For H2 the forbidden equality gives $y=T-u$, $0<u<\sqrt T$, $x^2=T^2/2-2Tu+u^2+1/2$. Consequently $df=2UV$, $f$ is even (the two factors have the same parity), and
$$
D=d/Z^2=\alpha+G/Z,\qquad \alpha=c(1-1/\sqrt2),\quad G=O(1).
$$
Indeed $x=T/\sqrt2-\sqrt2 u+O(1)$ and $G=(\sqrt2-1)u/Z+O(1/Z)$. Since $d\mid UV$ and $U,V$ are consecutive, split uniquely
$$
d=ab,\quad a=\gcd(d,U),\quad b=\gcd(d,V),\quad A=a/Z.
$$

**Theorem.** No fixed nonzero rational polynomial in $Z,a,b$ vanishes for infinitely many such triples. Furthermore, for every fixed nonzero polynomial $P$ with algebraic coefficients and every $\epsilon>0$, eventually
$$
|P(A,G)|>Z^{-\epsilon},\qquad |P(a,d)|_3>Z^{-\epsilon}.
$$
At 3 one can take rational coefficients, or algebraic coefficients under a fixed embedding in an algebraic closure of $\mathbb Q_3$ by taking a field norm.

In particular the normalized factor $a/Z$ cannot approach any fixed algebraic number exponentially in $n$. This remains true for $b/Z$, $(U/a)/Z$, $(V/b)/Z$, and even for $a/b$. The same lower bounds hold jointly for $a/Z,u/Z$ at infinity and $a,u$ at 3. Thus there are also restrictions involving **both** an actual divisor and the displacement. Replacing $O(1)$ above by $Z^{o(1)}$ in the upper-bound sense is harmless. In particular the result extends to sequences in H3 whose carry has subexponential growth.

We use the two-place [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) at infinity and 3. The two inputs from earlier work are as follows.

1. $a,b=Z^{1+o(1)}$. This is precisely the balance forced by the [end and prime-power distribution bound](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/carries/asymptotic/README.md) with $L=2n$, $m=1$, $Q(X)=(X-1)(X+1)$ and a leading run of ones of length at least $n/2-o(n)$. Indeed $1/2-x^2/T^2=Z^{-1+o(1)}$ in the upper-bound sense, and all digits are 0 and 1. Thus the sum of the two distribution errors is $o(n)$. Cauchy–Schwarz gives a weighted mean split $1/2+o(1)$ for each factor. The excluded prime 2 contributes $O(\log n)$. The same reasoning applies to $U/a,V/b$.
2. There is no nonzero polynomial relation in $Z,D$ on an infinite subsequence by the [independence lemma](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h3/Independence.md), since $D$ approaches an algebraic irrational exponentially. Throughout we can pass to one parity.

## A two-place dimension estimate

For $(i,j)\in\mathbb Z^2$ put
$$
M_{ij}=a^{i_+}(U/a)^{i_-} b^{j_+}(V/b)^{j_-},\qquad w_{ij}=|i|+|j|
$$
where $i_+=\max(i,0)$ and $i_-=\max(-i,0)$. These integers are 3-adic units with size $Z^{w_{ij}+o(1)}$.

Pass to a subsequence on which every rational polynomial in $Z,a,b$ is either eventually zero or eventually nonzero, by diagonal extraction. Regard these polynomial sequences modulo eventual equality, using the fraction field of this domain. In a finite selection suppose the $M_{ij}$ are independent over $\mathbb Q(Z)$. Let $r$ be their number and $\bar w$ their mean weight. For $J$ large use the coordinates
$$
Z^{K-w_{ij}} M_{ij},\qquad 0\le K\le J.
$$
At 3, using the unchanged coordinates gives exponents $w_{ij}-K$ in base $Z$ for their absolute values. At infinity using the coordinates gives $K+o(1)$. Multiplying all coordinates by a common power of three to make them integral does not affect the two-place product.

Fix $z=1/Z$. After multiplication by a fixed power of $D$ to clear negative exponents (harmless since $D$ tends to a nonzero constant), each normalized term $Z^{-w_{ij}} M_{ij}$ is of the form
$$
D^{j+C} A^{i-j}\big((c-z^2)/2\big)^{i_-}\big((c+z^2)/2\big)^{j_-}.
$$
With $D=\alpha+zG$, the coefficient of $z^p$ has degree at most $p$ in $G$.

Suppose that, for every linear combination of the normalized terms times nonnegative powers of $z$, at most $b_p$ fixed algebraic linear conditions suffice successively at order $p$ to remove the coefficient at that order. We allow subtraction of polynomial multiples of identities satisfied at every point of the sequence, as long as the degree bounds at higher orders are preserved. For any positive integer $u_0$ we then have
$$
\bar w\ \ge\ u_0-\frac{1}{r}\sum_{p=0}^{u_0-1}b_p.\tag{1}
$$

Indeed for $0\le s\le J-u_0$, use the coordinates with $K\le s+u_0$ and factor out $Z^{s+u_0}$. Removing the first $u_0$ coefficients leaves forms of log size at most $s+o(1)$ in base $Z$, since $G,A,A^{-1}$ are bounded by $Z^{o(1)}$ in the upper-bound sense. The dimension in the space of coefficient rows is at least $(s+1)r+u_0 r-\sum b_p$. At every threshold $0\le s<J$ the unmodified rows already give dimension $(s+1)r$. Extend bases of these spaces in increasing order of $s$, using spans of all rows obtained up to each threshold. This improves the sum of the exponents by at least $(J-u_0+1)(u_0 r-\sum b_p)$ if the bracket is positive. All forms are fixed independently of the point in the subsequence. If (1) fails, large fixed $J$ therefore gives a product at most $Z^{-\epsilon}$ at the two places for some fixed $\epsilon>0$. The integral coordinates have height at most a fixed power of $Z$. The Subspace Theorem forces a rational linear relation on an infinite subsequence, contrary to independence. This proves (1).

## Exclusion of an algebraic relation

Suppose a nonzero polynomial relation in $Z,a,b$ holds on an infinite subsequence, and apply the extraction above to that subsequence. Since $D$ is transcendental over $\mathbb Q(Z)$ in the sequence field, the kernel of evaluation on the Laurent polynomial ring in $a,b$ over $\mathbb Q(Z)$ is a height-one prime, generated by a single Laurent polynomial $F$. Equivalently, in variables $D,A$ one can take the minimal polynomial of $A$ over $\mathbb Q(Z,D)$, clear denominators and remove content. Let
$$
m=\operatorname{width}_F(i-j),\qquad l=\operatorname{width}_F(i+j),
$$
where width denotes maximum minus minimum on the support in the original variables. We have $m>0$ by transcendence of $D$.

Take all $M_{ij}$ with $w_{ij}\le k$, and choose a basis over $\mathbb Q(Z)$ in order of increasing weight. The rank is
$$
r=(m+l)k+O_F(1),\qquad \bar w=k/2+O_F(1).
$$
Indeed the $M_{ij}$ differ by nonzero scalars in $\mathbb Q(Z)$ from the Laurent monomials $a^i b^j$. The region is $|i-j|,|i+j|\le k$. The extrema in either direction add under multiplication, since the product of leading pieces is nonzero. Thus the space of relations has dimension equal to the number of possible monomials in the multiplier of $F$, a rectangle in these two directions of side lengths $2k-m$ and $2k-l$ on the lattice of pairs with matching parity. Its count is $(2k+1-m)(2k+1-l)/2+O(1)$. Subtracting from $(2k+1)^2/2+O(1)$ gives the rank. Summing ranks for lower weights gives the asserted mean.

Rewrite $F$ as a polynomial in $z,D,A$ after clearing denominators and shifting by a monomial so that the $A$ powers range from 0 to $m$ and there is no common factor $z$. For each exponent $i-j$ of $A$ before shifting, the corresponding $D$ powers $j$ span an interval of width at most $l/2$. Consequently, after $D=\alpha+zG$ the least occurring $z$ exponent $t$ satisfies
$$
0\le t\le l/4.
$$
In fact, some coefficient polynomial at $z=0$ in the old variables $z,D,A$ is nonzero. After removing a power of $D$, that rational polynomial in $D$ has degree at most $l/2$. Its multiplicity at the quadratic irrational $\alpha$ is at most $l/4$. The corresponding highest $G$ power at that order cannot cancel with terms carrying extra powers of $z$.

After division by $z^t$ the resulting exact relation $F_*$ has a nonzero constant coefficient in $z$, and its order-$v$ coefficient has $G$ degree at most $v+t$. At order $p$ our normalized terms have $A$ exponents between $-k$ and $k$ and $G$ degree at most $p$. For $p\ge t$, subtract multiples of $z^p F_*$ by Laurent polynomials with $A$ exponents from $-k$ to $k-m$ and $G$ degree at most $p-t$. Their leading parts at this order are independent, and all later coefficients stay within the same bounds at their respective orders. Choosing a fixed linear complement at each order shows that the cost in (1) is at most
$$
b_p=(2k+1)(p+1)-(2k+1-m)\max(0,p-t+1)
\le m(p+1)+(2k+1)t.
$$
Put $u_0=\lfloor(r-(2k+1)t)/m\rfloor$. Equation (1) gives
$$
k/2+O_F(1)\ \ge\ \frac{(m+l-2t)^2}{2m(m+l)}k+O_F(1).
$$
If $l>0$ this is impossible because $(m+l-2t)^2\ge(m+l/2)^2>m(m+l)$. Hence $l=0$.

## The homogeneous case

All terms of $F$ now have the same total exponent. Thus $a/b$ is algebraic over $\mathbb Q(Z)$. By [Newton–Puiseux at infinity](https://www.mathnet.ru/PresentFiles/29335/khovanskii_bolibrukh_70.pdf#page=9) take one convergent branch on an infinite subsequence, with $Z=3^{r_0}W^q$, $W$ an integer power of three, fixing the residue $r_0$ modulo the ramification index $q$. The leading exponent of $W$ is zero by balance. For any fixed $M$,
$$
a/b=\sum_{j=0}^M c_j W^{-j}+O(W^{-M-1})
$$
with fixed algebraic coefficients. On $W^j a,W^j b$ for $0\le j\le J$, keep the 3-adic coordinates and replace the first real row for each $j\ge M$ by $W^j(a-b\sum c_iW^{-i})$. These independent rows save $M+1$ in log size to base $W$ against a starting mean cost of $q+o(1)$. Choose $M>2q$ and then large $J$. The Subspace Theorem forces $a/b=P(W)/Q(W)$ with coprime integer polynomials over $\mathbb Q$. Since $\gcd(a,b)=1$ and the gcd of $P(W),Q(W)$ divides a fixed nonzero integer by Bézout, pass to a subsequence on which both $a,b$ are fixed rational polynomials in $W$. Their product divided by $Z^2$ then has rational limit, contradicting $\alpha$. This finishes the independence proof.
## Extra approximation at either place

Now $Z,a,b$ are algebraically independent in the sequence field. In (1) use $0\le i-j<m$ and $-k\le j\le k$, with $k>m$. All $r=(2k+1)m$ terms are independent. In this case
$$
\bar w=\frac{2k(k+1)+m^{-1}\sum_{h=0}^{m-1}h^2}{2k+1}
=k+\frac{k}{2k+1}+O(m^2/k).
$$
Indeed $\sum_{j=-k}^k|j+h|=k(k+1)+h^2$. At infinity take $u_0=2k$ and $b_p=m(p+1)$. The right side of (1) is exactly $k$. We can spend the bounded remaining difference by taking $m$ large and then $k$ much larger than $m^2$.

**At infinity.** If $|P(A,G)|\le Z^{-\epsilon}$ along the subsequence, it suffices at order $p<2k$ to have the coefficient divisible by $P^{t_p}$ for $t_p=\lceil(2k-p)/\epsilon\rceil$. Indeed its contribution after evaluating that coefficient has the required extra smallness. Thus in the argument yielding (1) one can lower the cost $b_p$ by at least
$$
(m-t_p\deg_A P)_+\,(p+1-t_p\deg_G P)_+ .
$$
Here no subtraction at higher orders is needed. Given a fixed large integer $B$, take $m$ large enough that for the last $B$ orders the first factor is at least $m/2$. For large $k$ the second is at least $k$. The resulting improvement in the bound (1) is at least $B k/(4k+2)$, which is impossible for $B=12$ and sufficiently large $k$.

**At 3.** Suppose $|P(a,d)|_3\le Z^{-\epsilon}$ along the subsequence, with rational coefficients. Fix an integer $B=6$, $t=\lceil B/\epsilon\rceil$. We keep the preceding real gain of $k$ in the limit $J\to\infty$ and improve the 3-adic forms. Group $Z^{K-w_{ij}} M_{ij}$ by $s=K-w_{ij}$. For $0\le s\le J-\max w_{ij}-B$ the full group and the following $B$ groups are available. Here
$$
M_{ij}=a^{i-j}d^j U^{i_-} V^{j_-}.
$$
Using the degree-$B$ Taylor polynomial at zero in $Z$ of $1/(U^{i_-}V^{j_-})$, a linear combination of each row and its next shifts gives $Z^s a^{i-j}d^j$ with 3-adic error $O(Z^{-s-B})$. Each constant coefficient of this transformation is nonzero. After multiplying all leading Laurent terms by $d^k$ (a unit at 3), one obtains every monomial of bidegrees $0,\ldots,m-1$ and $0,\ldots,2k$ in $a,d$. Use an independent family of combinations that are multiples of $P^t$ and complete to a basis. For fixed $t$ and sufficiently large $m,k$, at least half the rows are these multiples. Those rows save $B$ each, up to bounded factors, and all other rows in the group have size $O(Z^{-s})$. Across groups the transformation is triangular with invertible diagonal blocks. Thus the mean extra saving tends to at least 3. Together with the real gain this again produces a forbidden relation. Taking a field norm extends the conclusion to algebraic coefficients, because all conjugate evaluations at 3 are bounded.

Finally $b/Z=D/A$, $(U/a)/Z=(c-z^2)/(2A)$, $(V/b)/Z=(c+z^2)A/(2D)$, and $a/b=A^2/D$. In the real bounds replace $D$ by $\alpha$ with error $Z^{-1+o(1)}$, and similarly replace $G$ by $(\sqrt2-1)u/Z$. At 3 one has $u=T-(d+f)/2\equiv -d/2+1/(4d)\pmod T$ since $2df=T^2-1$. These substitutions are nonconstant rational functions of the respective variables. Clearing the denominators preserves a nonzero polynomial and the claimed lower bounds.

## A uniform coprimality consequence

Let $q=U/a$ and $p=V/b$. Work in the three-dimensional affine ring
$$
R=\mathbb Q[Z,a,b,p,q]/(a q-U,\ b p-V).
$$
Here these letters denote indeterminates, and evaluation at our integers is understood when taking gcds. This ring embeds in $\mathbb Q(Z)[a^{\pm1},b^{\pm1}]$ by substitution, since the complementary monomials $M_{ij}$ span the ring over $\mathbb Q[Z]$ by reduction and are independent. If fixed polynomials $F_1,\ldots,F_s$ with integer coefficients cut out a locus of dimension at most one in this ring, then
$$
\boxed{\gcd(F_1,\ldots,F_s)=Z^{o(1)}}
$$
after evaluation. In particular this covers $u$ paired with any fixed nonzero integer polynomial in $Z$, and common factors of $a$ and $q$ or of $b$ and $p$. In the first example clear denominators in $u=cZ^2-(ab+2pq)/2$. At each fixed $Z$ the fiber is a product of two hyperbolas or a hyperbola and two lines. On each component $ab+2pq$ is nonconstant because $U,V$ never vanish together. In the other examples $a=q=0$ forces $U=0$, leaving only $bp=V$.

The proof below uses the [two-place change of basis](../global/Transfer.md).

**A polynomial module bound.** Take any finite set of $N$ complementary monomials $M_{ij}$ with $w_{ij}=O(k)$, with an absolute constant in that bound. Write $I=(F_1,\ldots,F_s)$. For fixed $t\ge1$ let $W$ be a basis matrix of the $\mathbb Q[Z]$-module of rows whose combinations of those monomials belong to $I^t$. It has $N-c_t$ rows, where $c_t=O_t(1)$ may depend on the selection. Its maximal minors have degree $O_t(k)$, uniformly in $N$.

To see this put $B=R/I^t$. It has dimension at most one, so $B\otimes_{\mathbb Q[Z]}\mathbb Q(Z)$ is a finite-dimensional algebra over $\mathbb Q(Z)$ (possibly zero). Indeed a chain of two distinct primes in the generic fiber would give a component of dimension at least two by adjoining a closed point to the chain. In a fixed basis the multiplication matrices for the generators have fixed rational-function entries. Thus the images of all monomials have coordinates with one common denominator and numerators of degree $O_t(k)$, by multiplying at most $O(k)$ such matrices. The kernel $W_0$ of this generic map on polynomial rows is saturated. Its rank is $N-c_t$ with $c_t$ at most the dimension of the generic algebra. A basis of this kernel has relatively prime maximal minors by Smith normal form. They are proportional to complementary minors of $c_t$ independent image rows after clearing the common denominator (with the image matrix written with $N$ columns). Hence the degree of each is $O_t(k)$.

It remains to bound the index from the passage to the generic fiber. The $\mathbb Q[Z]$-torsion of $B$ is an ideal, killed by one fixed nonzero polynomial $H(Z)$ by Noetherianity. Each element of $W_0$ maps to the image of the span of $Z^j M_{ij}$ with $0\le j<\deg H$ if taken modulo $H B$: reduce its coefficients modulo $H$. For this argument choose $H$ killing all torsion. The torsion injects into $B/HB$, since if $H b$ is torsion then so is $b$ and $H b=0$. The indicated span has dimension $O_t(k)$ by the degree filtration of the fixed affine algebra $B$ of dimension at most one. For clarity this linear growth follows by Noether normalization: $B$ is finite over a polynomial algebra in at most one variable. Fix module generators and write multiplication by every original variable on these generators using polynomial entries of bounded degree. Products of $O(k)$ variables then use coefficients of degree $O_t(k)$. This proves $\dim_\mathbb Q(W_0/W)=O_t(k)$, identifying the matrices with their row modules. The determinant of the basis change from $W_0$ to $W$ has exactly that degree by Smith normal form. This proves the module bound.

**Projection and transfer.** As before use $0\le i-j<m$, $-k\le j\le k$, giving $N=m(2k+1)$, $m<k$. Let $v$ be the column of the selected $M_{ij}$. Write $g$ for the gcd under study. The vector $Wv/g^t$ is integral after multiplication by a fixed integer, since the rows belong to $I^t$ with fixed rational coefficients. All references to fixed constants are after choosing $t,m,k$. Its coordinates are independent over $\mathbb Q(Z)$ on every infinite subsequence by the independence proof. The 3-part of $g$ is $Z^{o(1)}$: at least one generator is nonzero in $R$ and, after clearing unit denominators $a,b$ and removing a fixed power of $Z$, its constant term in $Z$ is a nonzero polynomial in $a,b$. If that polynomial would give a large 3-part, this is excluded by the joint 3-adic result since $b=d/a$. If a generator is divisible by $Z$, remove that power only from the expression. At least one generator is not divisible by $Z$ in the Laurent presentation because the fiber $Z=0$ has dimension two and $a,b$ are both units there. Use this generator, for which no power needs removal.

At infinity apply an invertible matrix $H_\infty$ over $\overline{\mathbb Q}(Z)$ taking the $N$ entries to
$$
A^{i-j}D^{-k} Z^h(D-\alpha)^h,\qquad 0\le i-j<m,\quad 0\le h\le2k.
$$
This first divides each coordinate by $Z^{w_{ij}}$ and the two normalized unit factors $((c-z^2)/2)^{i_-}((c+z^2)/2)^{j_-}$. Then it takes triangular combinations within each value of $i-j$, scaled by $Z^h$. Thus the resulting values are at most $Z^{o(1)}$, the matrix entries are at most $Z^{2k+o(1)}$, and
$$
\log_Z|\det H_\infty|=-N(\bar w-k)+o(1).
$$
At 3 take $H_3$ to be the identity.

At each place choose $c_t$ rows $J$ from $H_w$ maximizing the absolute determinant of the square stack of $W$ and $(H_w)_J$, passing to a subsequence so these choices are fixed. The determinant is nonzero, at most $Z^{O_t(k)+o(1)}$ at infinity by the module bound and at most a fixed constant at 3. Project the remaining $H_w$ rows to the row space of $W$ along the chosen rows. By Cramer's rule the subtracted multiples of the chosen rows have magnitudes at most one, so the projected rows still evaluate to magnitudes at most $Z^{o(1)}$ on $v$. Their matrix of coefficients in the basis $W$ has determinant equal up to sign to $\det H_w$ divided by the stack determinant. The change-of-basis inequality on $Wv/g^t$ now gives
$$
t(N-c_t)\limsup\log_Z g\ \le\ N(\bar w-k)+O_t(k),
$$
taking a subsequence realizing the limsup before the choices. First let $k$ grow with $m,t$ fixed. Then let $m$ grow. This gives $t\limsup\log_Z g\le1/2$. Letting $t$ grow proves the claim.

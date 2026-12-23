# An asymptotic separation of the two outer gaps for A402459

## Result and scope

Suppose $x^2>0$ has odd ternary length $L$, all its digits are 0 or 1, and
$2y^2+1=2x^2+3^L$ with $x,y$ positive integers. Remove the $2s$ trailing zeros,
where $s=v_3(x)$, leaving $F$ of length $2N+1$. Let $e$ be the distance
between the lowest two ones and $g$ the distance between the highest two ones.
A distance is the difference of the two digit positions, so adjacent ones have distance one.

**Theorem.** For every $\epsilon>0$, all sufficiently long such words satisfy

$$
N-e-g\ \ge\ (1/18-\epsilon)L.
$$

This necessary condition has no effective length threshold here. It leaves the general
conjecture open and has not been formalized in Lean. The proof uses the elementary
part of the [outer gap argument](../gaps/README.md) and no finite enumeration.
It uses simultaneous real and 3-adic approximations, as in related work of
[Liuning Peng on clustered digit changes](https://gist.github.com/Magicalliuning/c1fc5e546aea730c8cf5c0c964d5f6da).
The argument here estimates a specific linear combination of the two gaps
without assuming a bound on the number of digit changes.

## Normalization

Put $M=N+s=(L-1)/2$, $T=3^N$, $H=N-2e$ and $d=N-e-g$.
The elementary restrictions in the linked proof give

$$
F=(T+u)^2,\quad 0<u<T/4,\quad u^2\ge T,\quad
2e\le N,\quad 2g<N,\quad u=q3^e+\sigma,
$$

where $\sigma=\pm1$, $q>0$ is an integer and $3\nmid q$. For the overlap
$u^2\ge T$ see also Peng's [odd_lead_scaled](https://gist.github.com/Magicalliuning/0cfaeb13480c40a73a6a8f9fc1922da9).
In particular $H\ge0$. Since the second highest one is at $2N-g$,

$$
3^{2N-g}\le F-T^2=2Tu+u^2<\tfrac32\,3^{2N-g}.
$$

Consequently $u\asymp 3^{N-g}$, $q\asymp3^d$ and $e+H=N-e=g+d$.
Introduce rational numbers with denominators powers of 3,

$$
Y=y\,3^{-M},\quad t=q3^{-(e+H)},\quad P=\sigma3^{-N},\quad U=3^{-M}.
$$

Then $t\asymp3^{-g}$, $U\le |P|\ll t^2$ by $2g<N$, and

$$
Y^2=\tfrac52+2(t+P)+(t+P)^2-\tfrac12 U^2. \tag{1}
$$

There is a choice of $\beta\in\mathbb Q_3$ with $\beta^2=-1/2$ and
$|y-\beta|_3=3^{-2s}$. Indeed $s\ge1$ by the squares modulo 3,
$v_3(y^2+1/2)=2s$ since $2s<L$, and the root congruent to $y$ modulo 3
lifts by Hensel's lemma. The other factor $y+\beta$ is a 3-adic unit.

## Subspace argument

We use Schlickewei's $p$-adic Subspace Theorem in the form of
[J.-H. Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf#page=1),
with places $\infty,3$ and as many forms as variables at each place.
For fixed independent algebraic linear forms at each place, a product of absolute
values bounded by a negative power of the maximum norm puts the primitive
integer vectors in finitely many proper rational linear subspaces.

Suppose the theorem on the gaps fails. Take an infinite sequence with $M\to\infty$,
fix $\beta$ and $\sigma$ by passage to a subsequence and take limits

$$
d/M\to\delta<1/9,\qquad s/M\to\lambda,\qquad H/M\to\eta,\qquad
g/M\to\gamma=(1-\lambda+\eta)/2-\delta.
$$

First $\lambda\le1/2$. Otherwise use $(1,y)$ with coordinate forms at infinity
and $1,y-\beta$ at 3. Their product is $O(3^{M-2s})$, exponentially small in
$M$ while $y\asymp3^M$. This would put infinitely many distinct $(1,y)$ on one
rational line through the origin. Hence $\gamma\ge1/4-\delta>0$,
$t\to0$, and $Y\to\rho=\sqrt{5/2}$, an irrational number.

We will use two systems, each with a list of ordinary monomials $t^j P^a U^b$
and additional coordinates $Yt^i$ for consecutive $i$ starting at zero.
The following conventions apply to both.

- An ordinary monomial kept as its own form at both places contributes exactly
  $q^j$ to the product, since $3\nmid q$. At 3, replacing $Yt^i$ by
  $Yt^i-\beta Ut^i$ gives an absolute value $3^{M-2s+i(e+H)}$.
  If we leave $Yt^i$ unchanged there, its absolute value is $3^{M+i(e+H)}$.
- To handle possible relations among ordinary monomials, pass to an infinite
  subsequence on which the rational span of their value vectors has the smallest
  possible dimension. Keep a subset of the coordinates forming a basis of the
  coordinate functionals on that span. All discarded coordinates are fixed rational
  combinations of these. Substitute them in the forms at both places.
  Discarding their coordinate forms only decreases the estimated product, since
  $q^j\ge1$. No nonzero fixed rational relation among the retained ordinary
  coordinates can hold infinitely often, by minimality.
- The additional coordinates are independent of these in the same sense.
  In the first system only $1,t$ among the ordinary monomials are not $o(t)$.
  A rational relation involving $Y,Yt$ would first force its coefficients of
  $1,Y$ to vanish on taking limits, by irrationality of $\rho$. Division by $t$
  then does the same for $t,Yt$. In the second system we will have
  $|P|,U=o(t^2)$, so exactly the same reasoning extends to $t^2,Yt^2$.
  This reasoning uses the original monomials with zero coefficients for
  discarded ones.
- The systems of forms will be invertible on the additional coordinates
  modulo the ordinary ones. After the substitutions they remain independent.
  The coordinates have denominators powers of 3 and numerators at most
  $3^{O(M)}$. Multiplying all coordinates by a common power of 3 clears
  denominators without changing the product. Dividing by the integer gcd
  preserves or decreases the product, and the resulting norm is at most
  $3^{O(M)}$. Thus a product $O(3^{-\kappa M})$ for any fixed $\kappa>0$
  contradicts the preceding independence by the Subspace Theorem.

## First system

Keep the ordinary monomials

$$
1,t,t^2,t^3,P,tP,U,tU
$$

and add $Y,Yt$. At 3 make both replacements above. At infinity expand
the positive square root in (1), which is analytic at $(t,P,U)=(0,0,0)$
with algebraic Taylor coefficients and involves $U$ only through $U^2$.
From each of $Y,Yt$ subtract all terms on the ordinary list. Each remainder
is a constant times $t^4$ plus $O(t^5+t^2|P|)$, since $U^2\le P^2\ll t^2|P|$.
By a fixed invertible row operation on the two remainders we can cancel $t^4$
in one row. The other row is $O(t^4)$. Therefore the product at the two
places is bounded up to a constant by

$$
\begin{aligned}
q^8\,3^{2M-4s+e+H}\,t^4(t^5+t^2|P|)
&\ll 3^{17d-2M-4H}
 +3^{14d-3M/2-s/2-5H/2}.
\end{aligned}
$$

The first exponent divided by $M$ has strictly negative limit since
$17\delta<2$. The second cannot also have strictly negative limit. Hence

$$
28\delta\ge3+\lambda+5\eta,\qquad \lambda+5\eta<1/9. \tag{2}
$$

We obtain the following three strict comparisons.

$$
2\gamma<1-\lambda,\qquad 3\gamma>1-\lambda,\qquad 5\gamma<2.
$$

Indeed $\eta<1/45$ and $\delta\ge3/28$ give the first. The second follows
from $(1-\lambda+3\eta)/2>3\delta$. For the third, (2) gives
$5\gamma\le(55+45\eta-75\lambda)/28<2$.
Consequently on this subsequence,

$$
|P|=o(t^2),\qquad t^3=o(|P|),\qquad U^2=o(t^5). \tag{3}
$$

## Second system

Keep the ordinary monomials

$$
1,t,t^2,t^3,t^4,t^5,\quad P,tP,t^2P,t^3P,\quad P^2,U^2,U,tU
$$

and add $Y,Yt,Yt^2$. The ordinary cost is $q^{15+6+1}=q^{22}$.
At 3 make the replacements for $Y,Yt$ and leave $Yt^2$ unchanged.
Their combined cost is $3^{3M-4s+3(e+H)}$.

At infinity subtract each Taylor expansion on the ordinary list as before.
The three resulting remainders have the vector form

$$
\mathbf a t^6+\mathbf b tP^2+O(t^4|P|+tU^2)
$$

for fixed algebraic vectors $\mathbf a,\mathbf b$. To see this, the pure $t$
tail after $t^6$ is $O(t^7)=O(t^4|P|)$ by (3). The terms linear in $P$
start at $t^4P$ after subtraction. The quadratic tail after $tP^2$ is
$O(t^2P^2)$ and higher powers give $O(|P|^3)$, both $O(t^4|P|)$.
The constant multiple of $U^2$ has been subtracted, leaving
$O(U^2(t+|P|+U^2))=O(tU^2)$.

By (3), $t^4|P|=o(t^6)$ and $t^4|P|=o(tP^2)$. Also
$tU^2=o(t^6)$ and $tU^2\le tP^2$.
Fix the ordering of $t^6,tP^2$ on an infinite subsequence.
By invertible row operations over the algebraic numbers, annihilate
the coefficient of the larger one in two rows and both coefficients
in one of those rows. This works even if the coefficient vectors are dependent.
The product of the three real forms is therefore $O(t^6\cdot tP^2\cdot(t^4|P|+tU^2))$.

The full product is bounded up to a constant by

$$
\begin{aligned}
q^{22}\,3^{3M-4s+3(e+H)}t^7P^2(t^4|P|+tU^2)
&\ll 3^{33d-4M+3s-4H}
 +3^{30d-7M/2+s/2-5H/2}.
\end{aligned}
$$

The exponents divided by $M$ have strictly negative limits, since
$\delta<1/9$, $\lambda<1/9$ and $\eta\ge0$. This is the required
contradiction. Thus $\liminf d/M\ge1/9$ along any sequence of unbounded
odd lengths. Since $L=2M+1$, the claimed bound follows.

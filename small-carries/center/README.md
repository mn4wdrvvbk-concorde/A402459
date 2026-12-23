# Bounding the middle digits by two rational approximations

The main checkers are [dual_odd.cpp](dual_odd.cpp) and [dual_even.cpp](dual_even.cpp). This is an exact computer-assisted exclusion for selected carries. It gives no unconditional cutoff for arbitrary carries. The proofs below refer to the definitions in [the reduction](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e/carries/oeis-a402459.R3.lean).

## Input

Let $T=3^n$, $h=\lceil n/2\rceil$, and $c=\lfloor u^2/T\rfloor$. Call digits in $\{0,1\}$ legal. For odd lengths the unknown root $X$ in this calculation is $y$. For even lengths it is $x$. We use

| Length | Carries | Legal high block $A$ | Allowed digits of the $n$-digit remainder $u^2-cT$ | $2X^2$ |
|---|---|---|---|---|
| $2n+1$ | 3 through 19 | $2u+c$ | 0, 1 | $5T^2+4uT+2u^2-1$ |
| $2n$ | 0 through 19 | $2u-c-1$ | 1, 2 | $T^2-4uT+2u^2+1$ |

In H1, $3\mid u$ and $9\nmid u$ for $c<9$, or $27\nmid u$ for $9\le c<20$, by the scaled carry bound. The same bound precludes smaller odd-case carries. For the even inputs, the digit condition follows by subtracting the low complement from $T-1$. The search starts with $n=80$ in the odd case and $81$ in the even case. For shorter lengths one may use the existing checks through 160 digits referenced in the [even note](../h3/README.md). Equivalently, the stated computational ranges may be read independently of those earlier checks.

## The two trees

Choose $i,m$ as in [dual.py](dual.py) or [extra.py](extra.py), $r=h+1-m-i\ge0$, $S=3^i$, $V=3^r$, $D=SV$. Parameters always satisfy $D\ge3^9$ and $n-m\ge7$. Let $P=\lfloor A/D\rfloor$ and $U=\lfloor P/2\rfloor D$. Then
$$
u=U+Sw+v,\qquad 0\le v<S.
$$
Since $0\le A-PD<D/2$, we have $0\le w<V$ in the even case and $-1\le w<V$ in the odd case, accounting for the subtraction of $c$. In both cases $|u-U|<D$.

**Bottom.** At depth $j$, let $D_j=3^j$, $v=u\bmod D_j$, $s=\lfloor v^2/D_j\rfloor$. Track the carry of the affine block and $X_0=X\bmod (D_j/l)$ with $l=1$ for odd lengths and 3 for even lengths. Test all residues at depth six. In the even case direct enumeration gives $X_0\equiv3$ or $6\pmod9$ in all surviving seeds. Reducing $X$ modulo $D_j/3$ preserves the square congruence since $3\mid X$. In the odd case $X_0$ is a unit.

On replacing $v$ by $v+aD_j$ the new square digit is $(s+2va)\bmod3$. For odd lengths it is already fixed at entry by $3\mid v$. The quotient is updated by integer division. Maintain $F=(2X_0^2-2v^2\pm1)/D_j$ with plus for odd lengths. After setting $X_0'=X_0+bD_j/l$, the updated quotient is
$$
(F-4va-2a^2D_j+4(X_0/l)b+2b^2D_j/l^2)/3.
$$
There is exactly one digit $b$ making it integral because $X_0/l$ is a unit. This gives all low pairs at depth $i$.

**Top.** At precision $j$ let $B=3^j$, $P=\lfloor A/3^{h+1-j}\rfloor$, $Q=\lfloor Bu^2/T\rfloor$, $F=9\cdot3^{n\bmod2}$ and $E=4BQ-FP^2$. Initially $P\in\{0,1\}$ by legality and $2\sqrt{20T}+19<3^{h+2}$, and $Q=c$. Appending digits $a,b$ changes $E$ to
$$
9E+12Bb-F(6Pa+a^2).
$$
Indeed $4B^2u^2/T=F(P+t)^2$ with $t$ in $[-0.001,0.5)$ for odd lengths or $[0,0.501)$ for even ones. The fractional part of $Bu^2/T$ lies in $[0,0.5)$ or $(0.499,1)$, respectively. Bounding the square over these intervals gives the following necessary inequalities.

- Odd lengths require $500E\ge-1000B-FP$ and $4E<F(4P+1)$.
- Even lengths require $E>-4B$ and $500E<F(501P+126)-998B$.

Failure at any earlier depth excludes the whole prefix. When the depth-35 top tree is empty for one parity at $n=86$ or 87, it remains empty for that parity at every larger $n$. The recurrence depends only on the parity and the carry, and the error margins remain valid. This explains the omitted rows in the driver.

## The filter

Use the following approximations with the **actual** $u$ in the linear term.

$$
Y_o=(5T+2u+3U^2/(5T))/\sqrt{10},\qquad
Y_e=(T-2u-U^2/T)/\sqrt2.
$$

Before replacing $u^2$ by $U^2$, the differences of their squares from $X^2$ are respectively
$$
1/2+6u^3/(25T)+9u^4/(250T^2),\qquad
2u^3/T+u^4/(2T^2)-1/2.
$$
Both approximations before substitution are positive and greater than $T/2$. Since $u<\sqrt{20T}$, the corresponding errors in the roots are at most $500/\sqrt T$. Replacing the quadratic term costs at most $(2\sqrt{20T}+D)D/T$ times $3/(5\sqrt{10})$ or $1/\sqrt2$. Using $D/\sqrt T\le3^{3/2-m}$ and $h+1-m\ge9$ gives
$$
l|Y-X|\le K3^{-m},\qquad K_o=48,\quad K_e=192.
$$

For $c\le4$, replacing 20 by 5 in the bound on $u$ gives $K_o=24,K_e=96$ as used in the original programs. Indeed $500/\sqrt T\le 500\cdot3^{3/2-9}3^{-m}$, and $m\ge 7$ in every row. The wider range uses $D\ge3^{10}$, so $(c+1)/D<0.001$ in both batches.

Remove the term containing $Sw$ from $Y$ to obtain $Y_0$. With $X=X_0+(S/l)z$ we therefore know
$$
\left|\frac{l(Y_0-X_0)}{S}-z-\gamma w\right|\le K3^{-m-i},
\qquad \gamma_o=-\sqrt{2/5},\quad\gamma_e=3\sqrt2.
$$
Take two rational approximations $p/q$ to $|\gamma|/l$ with error less than $q^{-2}$, $q>V+1$ in the odd case and $q>V$ in the even case, and $\gcd(lp,q)=1$. For each, the number $q l(Y_0-X_0)/S$ is within
$$
Kq/3^{m+i}+lV/q
$$
of an integer $qz\pm lpw$, with minus for odd lengths. We test both approximations to reduce the number of false positives. A single modulus is enough to reconstruct $w$ uniquely from the nearest integer. The final calculation uses the exact digit and square tests. Any potential solution would be printed.

## Integer implementation and checks

Scale fractional parts by $2^{64}$. The key for the upper part of the expression is quadratic in $\lfloor P/2\rfloor$. The opposite lower part is linear in $v,X_0$. Sort the lower keys and search both sides of any wraparound. Reject a pair only if the circular distance exceeds the displayed bound scaled by $2^{64}$ with the two terms rounded down separately and 20 added. The same comparison is repeated for the second denominator.

Square roots in the coefficients are rounded down after $4n+256$ binary places. The total resulting error in scaled units is less than one since $q<3^{i+m}\le3^{h+1}$, the unscaled numerators after division by $T$ are $O(T)$ (a factor 100 suffices), and $n\ge80$. Each of the five polynomial coefficients is then rounded down with 256 extra fractional bits and stored modulo $2^{320}$. Multiplication by the argument, or its square, amplifies this error by less than $2^{220}$ since $m\le66$, $i\le60$, $P<2\cdot3^m$. Dropping the extra bits costs less than one scaled unit per term. Thus 20 covers all rounding, including the two downward roundings in the radius. The reconstruction recomputes both parts with GMP, with error below four scaled units. The selected radii are below $2^{63}$. Unsigned limb arithmetic is modulo powers of two. In the five-limb multiplication, one product, one existing limb and the previous carry total at most $2^{128}-1$. The signed 128-bit variables in the low tree are bounded by $100\cdot3^{60}$ and the top comparisons by $10^6\cdot3^{66}<2^{127}$.

Each output row contains $c,n,i,m,r$, both denominator-radius pairs, then the low count, high count, matched pairs, recovered middle blocks, successful digit checks and successful square checks. The [audit](audit.py) recomputes the small trees by a different enumeration, checks consistency of shared trees and verifies the approximation errors with integer arithmetic. It also checks coverage and the final counts. It does not replace a full replay.

## Coverage and replay

[residue.py](residue.py) intersects a six-digit low enumeration (including existence of the other square root modulo 729) with the tree at depth 16 on the high side. Both are necessary tests independent of the size of $n$ once $n\ge80$ and its parity is specified. Here $h+1-16\ge25$. The resulting lists within $0\le c<20$ are

| Length | Even $n$ | Odd $n$ |
|---|---|---|
| $2n+1$ | 3, 4 | 7, 9, 12, 13, 15 |
| $2n$ | 0, 2, 4 | 0, 1, 8, 12 |

These are lists of cases to check. They make no assertion of existence. The first three logs use the dual programs, and the final two use [small_odd.cpp](small_odd.cpp) and [small_even.cpp](small_even.cpp) with the larger error allowances.

| Log | Length | Carry inputs | Range of $n$ | Rows |
|---|---|---|---|---:|
| d0.log | even | 0 | 81–450 | 370 |
| dpos.log | even | 1–4 | 81–440 | 558 |
| d34.log | odd | 3, 4 | 80–360 | 290 |
| extra_odd.log | odd | 7, 9, 12, 13, 15 | odd 81–359 | 700 |
| extra_even.log | even | 8, 12 | odd 81–439 | 360 |

No recovered block passes all digit tests. Run `python3 -B audit.py` then `python3 -B residue.py` here to reproduce [audit.log](audit.log). For the complete computation run `sh replay.sh` with C++17, GNU MP including gmpxx, a 64-bit unsigned long, compiler support for 128-bit integers, and Python 3. Set GMP_PREFIX to the installation prefix if needed. The replay compares all five outputs byte for byte. It can take substantial time and memory.

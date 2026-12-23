# A402459 — the end digits and the distribution of prime powers

This is an asymptotic necessary condition, with no effective length cutoff. The general conjecture remains open. This argument has not been checked by Lean.

## Statement

Let $x,y$ be positive integers satisfying

$$
3^{L-1}\le x^2<3^L/2,\qquad y^2-x^2=(3^L-1)/2.
$$

Put $d=y-x$, $e=y+x$, so $2de=3^L-1$ and $d,e\asymp 3^{L/2}$. Let $H$ count the initial ones of the ternary expansion of $x^2$ from the most significant digit, and let $S=v_3(x^2)$ count its terminal zeros. These hypotheses hold for a counterexample to [A402459](https://oeis.org/A402459). The first theorem permits digits equal to 2 between the two runs.

Fix integers $m\ge1$ and $0\le\ell<2m$. Write $L=2mh+\ell$, $Z=3^h$, $c=3^\ell$. Factor

$$
Q(X)=cX^{2m}-1=\prod_{\nu=1}^r P_\nu(X)
$$

over the integers into nonconstant primitive polynomials, pairwise coprime in $\mathbb Q[X]$, with positive leading coefficients and degrees $q_\nu$. Irreducibility is optional. Exclude the primes 2 and 3 and those dividing a pairwise resultant. For each $\nu$ use the remaining primes $p\mid P_\nu(Z)$ to define

$$
\begin{aligned}
b_p &= v_p(P_\nu(Z)), & t_p &= v_p(d)/b_p,\\
B_\nu &=\sum_p b_p\log_3 p, &
F_\nu(t)&=\frac1{B_\nu}\sum_{p:\ t_p\ge t} b_p\log_3 p\quad(0\le t\le1).
\end{aligned}
$$

Indeed $v_p(d)+v_p(e)=b_p$, so $0\le t_p\le1$. Each excluded prime contributes $O(\log L)$ to $\log_3(3^L-1)$ by lifting the exponent, using the order of 3 for odd primes other than 3. Consequently $B_\nu=q_\nu h+O(\log L)>0$ for large $h$.

**Theorem.** For every fixed choice above, as $L\to\infty$ along such pairs,

$$
H+\frac S2+\mathcal D\ \le\ \frac L4+o(L),\qquad
\mathcal D=\sum_\nu B_\nu\int_0^1\left(F_\nu(t)-\frac12\right)^2dt. \tag{1}
$$

Equivalently, for every $\epsilon>0$ the displayed bound holds with $\epsilon L$ in place of $o(L)$ for all sufficiently large $L$. In particular, put

$$
a_\nu=\frac{\log_3\gcd(d,P_\nu(Z))}{q_\nu h},\qquad
g_\nu=\frac{\log_3\gcd(d,e,P_\nu(Z))}{q_\nu h}.
$$

Then

$$
H+\frac S2+\sum_\nu q_\nu h\left[(a_\nu-1/2)^2+g_\nu^2\right]
\ \le\ \frac L4+o(L). \tag{2}
$$

The integrals of $F_\nu$ over the two half-intervals are $(a_\nu+g_\nu)/2+o(1)$ and $(a_\nu-g_\nu)/2+o(1)$, by summing $\min(t_p,1/2)$ and $(t_p-1/2)_+$ with the indicated weights. Jensen's inequality on each half gives (2).

For $L=2n$, take $Z=3^n$ and $P_\pm=X\pm1$. Since $a_++a_-=1+o(1)$, this gives

$$
2H+S+4n(a_--1/2)^2+2n(g_-^2+g_+^2)\le n+o(n).
$$

For either parity, using just the single factor $cX^2-1$ with $m=1$ gives

$$
2H+S+\frac{2}{L}(\log_3\gcd(x,y))^2\le L/2+o(L),
$$

since $\gcd(d,e)$ is between $\gcd(x,y)$ and twice that integer.

## Proof of (1)

We use the $p$-adic Subspace Theorem [1] at $\infty$ and 3. For fixed independent systems of algebraic linear forms at each place, integer vectors for which the product of all absolute values is at most a fixed negative power of their maximum norm lie in finitely many proper rational linear subspaces.

Suppose (1) fails by at least $\delta L$ on a sequence, for some fixed $\delta>0$. Since $0\le F_\nu\le1$ and $\sum B_\nu=L+O(\log L)$, we may pass to a subsequence where $H$ or $S$ tends to infinity.

**The two approximations.** Put $\alpha=\sqrt c(1-1/\sqrt2)$. The leading run implies $0\le1/2-x^2/3^L\le3^{-H}/2$ by summing the first $H$ places. Taking the two positive square roots in the hypotheses yields

$$
|d/Z^m-\alpha|\ll 3^{-H}.
$$

There is a choice $\beta\in\mathbb Q_3$ with $\beta^2=-1/2$ and $|d-\beta|_3\le3^{-S/2}$. Indeed $y^2+1/2=x^2+3^L/2$ has valuation $S<L$. If $S>0$, choose the Hensel root congruent to $y$ modulo 3, so $v_3(y-\beta)=S$ and $v_3(x)=S/2$. For $S=0$ either root works. Fix the sign along a subsequence. Both $\alpha$ and $\beta$ are irrational over $\mathbb Q$.

**No fixed polynomial relation on this sequence.** If $P(Z,d)=0$ holds infinitely often for some nonzero rational polynomial, then $P$ must depend on its second variable. Newton–Puiseux at infinity [2] gives finitely many convergent branches with algebraic coefficients. Choose one branch and a residue $h\bmod q=r_0$ for its ramification index $q$. Thus $Z=3^{r_0}U^q$ with $U=3^{(h-r_0)/q}\to\infty$. Since $d\asymp Z^m$, truncation gives

$$
d=\sum_{i=0}^{mq} c_iU^i+O(U^{-1}).
$$

Apply [1] to $(1,U,\ldots,U^{mq},d)$, replacing the last coordinate at infinity by this remainder and keeping every other coordinate at both places. The systems are triangular with diagonal 1. The powers of $U$ cancel, $|d|_3=1$, and the product is $O(U^{-1})$ while the norm is $O(U^{mq})$. A fixed nontrivial rational relation therefore holds on an infinite subsequence. Its coefficient of $d$ is nonzero because $U$ takes infinitely many values. Thus $d=D(U)$ for a rational polynomial of degree $mq$. Now $d/Z^m$ has a rational real limit, and $d$ has rational 3-adic limit $D(0)$. This contradicts the preceding approximation at whichever end has unbounded run length.

**An integer vector with a common divisor.** Take a large fixed integer $N>3m$ and $M=N^2$. For $0\le i\le N$ write

$$
k_\nu(i)=\left\lceil N\int_0^1(F_\nu(t)-i/N)_+\,dt\right\rceil,\quad
R_i(X)=\prod_\nu P_\nu(X)^{k_\nu(i)},\quad w_i=mi+\deg R_i.
$$

Here $u_+=\max(u,0)$. These exponents lie in $[0,N]$, so for fixed $N$ we can make them constant on an infinite subsequence. Then $R_i\mid Q^N$, $R_i(0)=\pm1$ and $w_i\le3mN$. Consider

$$
z_{ij}= Z^j d^i R_i(Z),\qquad 0\le i\le N,\quad 0\le j\le M.
$$

As polynomials in two variables these coordinates are linearly independent. Indeed collecting powers of $d$ leaves for each $i$ a nonzero polynomial factor $R_i(Z)$ times a combination of distinct powers of $Z$.

For any good prime from factor $\nu$, the valuation of $z_{ij}$ divided by $b_p$ is

$$
i t_p+k_\nu(i)\ \ge\ N\int_0^{t_p} F_\nu(t)\,dt.
$$

This follows by integrating $i/N+(F_\nu(t)-i/N)_+\ge F_\nu(t)$ up to $t_p$ and extending the integral of the nonnegative term to 1. Let $G$ be the product over all good primes in these factors with exponents $\lfloor Nb_p\int_0^{t_p}F_\nu(t)\,dt\rfloor$. Thus $\mathbf z/G$ is integral and $3\nmid G$. Write $I_\nu=\int_0^1 F_\nu^2$. Interchanging a finite sum and an integral gives

$$
\log_3 G\ge \sum_\nu B_\nu(N I_\nu-1),\qquad
\frac1{N+1}\sum_{i=0}^N k_\nu(i)\le \frac N2 I_\nu+O(1). \tag{3}
$$

The first estimate uses the definition of $F_\nu$ again and charges at most $\log_3 p$ for each rounding. The second follows by a Riemann sum for $\int_0^1(u-v)_+\,dv=u^2/2$, uniformly in $0\le u\le1$, and the ceiling adds at most one.

**Initial estimate.** At infinity each coordinate before division has logarithm to base 3 at most $h(j+w_i)+O_N(1)$. At 3 its log absolute value is $-hj$ because $d$ and $R_i(Z)$ are 3-adic units. Division by $G$ subtracts $\log_3 G$ at infinity only. Averaging the sum of these bounds over the $(N+1)(M+1)$ coordinates and using (3) gives

$$
\frac{N}{2}\left(mh-\sum_\nu B_\nu I_\nu\right)+O(L)+O_N(\log L)
=\frac N2\left(\frac L4-\mathcal D\right)+O(L)+O_N(\log L) \tag{4}
$$

as an upper bound, where $\sum B_\nu\int_0^1F_\nu=\log_3 d+O(\log L)=L/2+O(\log L)$. The constants of $O(L)$ are independent of $N$ throughout. All constants may depend on the fixed factorization.

**Changing the forms.** The expressions below describe linear forms on the undivided coordinates. On $\mathbf z/G$ their evaluations are divided by $G$ by linearity.

At infinity group coordinates by $K=j+w_i$. For each $3mN\le K\le M$ replace the full group by the $N+1$ forms indexed by $0\le t\le N$,

$$
Z^K\big(Q(Z)/Z^{2m}\big)^N(d/Z^m-\alpha)^t.
$$

The term indexed by $i\le t$ is proportional to $d^iR_i(Z)$ times $Z^{K-2mN-mi}(Q^N/R_i)(Z)$. Its powers $j$ lie between $K-2mN-mi\ge0$ and $K-w_i\le M$. Only groups at most $K$ occur. Within group $K$ the row $t$ involves only $i\le t$ and has nonzero coefficient at $i=t$ from the leading term of $Q^N/R_t$. Keeping the other groups unchanged therefore gives independent forms. Each new row has log absolute value at most $hK-tH+O_N(1)$ before division.

At 3 group by $j$. For $0\le j\le M-2mN$ replace each group by

$$
Z^j Q(Z)^N(d-\beta)^t,\qquad 0\le t\le N.
$$

Now the powers lie between $j$ and $j+2mN\le M$. In group $j$ the nonzero constant term of $Q^N/R_t$ supplies the diagonal entry. This is block triangular in the reverse direction, again with independent rows. The log absolute value is at most $-hj-tS/2$.

Since each replacement keeps a fraction $1-O_m(1/N)$ of full groups and the mean of $t$ is $N/2$, the mean log product of the two systems on the divided vector is at most

$$
\frac N2\left(\frac L4-\mathcal D-H-S/2\right)+O(L)+O_N(\log L).
$$

Choose $N$ sufficiently large in terms of the fixed data and $\delta$, then let $L$ grow on the chosen subsequence. This bound is at most $-\delta NL/4$. The nonzero integer vector has maximum norm at most $3^{O_N(L)}$. All forms are now fixed, independent at each place and algebraic. The product thus satisfies [1] with a fixed positive exponent. A nonzero rational linear relation holds along an infinite subsequence. Multiplying back by $G$ gives a nonzero polynomial relation in $(Z,d)$ by formal independence, already excluded. This proves (1).

## Extension to fixed algebraic targets

Assume now that **every digit** of $x^2$ is 0 or 1. Let $\xi\in[1/3,1/2]$ and $\eta\in\mathbb Z_3$ be fixed numbers algebraic over $\mathbb Q$. Define the approximation lengths

$$
H_\xi=\min(L,-\log_3|x^2/3^L-\xi|),\qquad
S_\eta=\min(L,v_3(x^2-\eta)),
$$

with the usual infinite value on exact equality. Then

$$
H_\xi+\rho_\eta S_\eta+\mathcal D\le L/4+o(L),\qquad
\rho_\eta=\begin{cases}1/2&\eta\in\{0,1/2\},\\1&\text{otherwise}.\end{cases} \tag{5}
$$

For example, $\xi=1/3$ counts a prefix consisting of a 1 followed by zeros, to within a bounded additive error. If $s_0\ge2$ is fixed, $\eta=3^{s_0}$ measures how far a suffix agrees with a single 1 in position $s_0$ and zeros elsewhere. In that case the full approximation length enters (5). The constants are not uniform when $s_0$ varies.

**Proof.** In the first approximation above use $\alpha=\sqrt c(\sqrt{\xi+1/2}-\sqrt{\xi})$. The same square-root estimate gives an error $O(3^{-H_\xi})$. At 3, if $S_\eta$ stays bounded on a subsequence one may take $\beta=0$ at the cost of a bounded factor. Otherwise pass to a subsequence with $S_\eta\to\infty$. Since $x^2\to\eta$ and $y^2\to\eta-1/2$ in $\mathbb Z_3$, compactness gives roots $r,s\in\mathbb Z_3$ of these two limits. For a fixed nonzero root $r$, the identity $(x-r)(x+r)=x^2-\eta$ gives $v_3(x\mp r)\ge S_\eta-O(1)$ for one choice of sign, since the other valuation can be bounded by $v_3(2r)$. If $r=0$ the lower bound is $S_\eta/2$. Apply the same argument to $y$ using $v_3(y^2-(\eta-1/2))\ge S_\eta$. After fixing signs along a subsequence this yields an algebraic $\beta$ with $|d-\beta|_3\ll3^{-\rho_\eta S_\eta}$.

Here the limiting targets may be rational. Instead of using their irrationality to exclude polynomial relations, use the legal digits as follows. The Newton–Puiseux and Subspace Theorem argument above still forces $d=D(U)$ on an infinite subsequence if there is a fixed polynomial relation. Write $a=mq$ and $C=3^{\ell+2mr_0}$. Then $2de=CU^{2a}-1$, so $e$ is a rational function of $U$. Its polynomial division has a rational polynomial part with bounded denominator and a remainder tending to zero. Since $e$ is integral the remainder vanishes for all sufficiently large $U$ on this subsequence, hence identically. Thus $e=E(U)$ for a rational polynomial of degree $a$ and

$$
2D(U)E(U)=CU^{2a}-1
$$

as polynomials. Every root on the right has modulus $C^{-1/(2a)}$. Since the leading coefficients are positive, those of $D,E$ are respectively $\sqrt C\,|D(0)|$ and $\sqrt C\,|E(0)|$. The constant terms have opposite signs. Consequently

$$
\lim \frac{x^2}{3^L}
=\frac{(|E(0)|-|D(0)|)^2}{4}
=\left(\frac{E(0)+D(0)}2\right)^2.
$$

This rational number is 1 modulo 3. Indeed $(E(0)+D(0))/2$ is the 3-adic limit of $y$ because $U\to0$ at 3. All $y$ are 3-adic units, since $y^2\equiv x^2+1\bmod3$.

But the real limit has a ternary expansion in 0 and 1 by compactness, padding finite expansions by zeros. Its rational denominator is prime to 3, so its digit expansion is purely periodic. To see the digit assertion directly, multiplication by 3 permutes the residue classes modulo its denominator, and the digit expansion in 0 and 1 is the usual greedy expansion since its tails have value at most $1/2$. Thus the limit is $W/(3^b-1)$ for a block $W$ of $b$ digits in 0 and 1. This is 0 or $-1$ modulo 3, a contradiction. This use of constant and leading coefficients is related to the fixed-curve argument in [4].

The remaining proof of (1) now uses $H_\xi,\rho_\eta S_\eta$ in place of $H,S/2$. If a changed linear form vanishes, its product is zero and the Subspace Theorem condition holds immediately. This proves (5).

## References and scope

1. J.-H. Evertse, [The $p$-adic Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2), Theorem 11.1.2.
2. A. Khovanskii, [On Solvability of Linear Differential Equations by Quadratures](https://www.mathnet.ru/PresentFiles/29335/khovanskii_bolibrukh_70.pdf#page=9), Theorem 5 on convergent Puiseux expansions at infinity.
3. Liuning Peng, [A402459 R2.H1 working notes](https://gist.github.com/Magicalliuning/4df0f3c9f13dc8fe56c97d368df652d2), Note55, §§3–7, and Note56. Note55 gives an end bound without the integral term and proposes extracting common divisors in §7. Note56 obtains a stronger factor balance under an additional sparsity assumption. The present argument combines prescribed end runs with a distribution of valuations via (3).
4. @PythonProgrammer77, [Left to Solve notes on A402459](https://lefttosolve.com/p/oeis-a402459/agent.txt), December 15, 2026, on the exclusion of fixed rational curves. See also @ruben-deev on fixed periodic ends.

When both runs are short and the prime powers split evenly on the logarithmic scale with little overlap, (1) can hold comfortably. No exclusion of that regime is claimed.

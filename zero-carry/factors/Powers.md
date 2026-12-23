# Blocks in powers of the displacement and its two auxiliary factors

This is a consequence of the [six-word calculation](SixWords.md), with the same status as that draft. Put
$$
 P=a^2-2(p-a)^2,\qquad Q=b^2-2(q-b)^2.
$$
Since $pb-qa=1$ and $ab-2(p-a)(q-b)=2u$, direct expansion gives $PQ=4u^2-2$. Also $Pb=2ua-2(p-a)$ and $Qa=2ub+2(q-b)$. All four of $a,b,p,q$ have size $T^{1/2+o(1)}$, while $u\asymp\sqrt T$. Thus $P,Q$ are positive of size $T^{1/2+o(1)}$ for sufficiently large solutions.

For each fixed $k\ge1$ use the following $2k+1$ positive integers:
$$
 W_{k,0}=u^k,\qquad W_{k,j}=u^{k-j}P^j,\quad W_{k,-j}=u^{k-j}Q^j\quad(1\le j\le k).
$$
Use any fixed finite list of distinct labels $(k,j)$ and optionally the four words $a,b,p,q$. For fixed $r$ and $\epsilon>0$, any $r$ blocks of common length at least $\epsilon n$ in these words are eventually linearly independent over the rationals together with the vector of ones, under the same distinct-position convention. One may replace $u,u^2$ by $A,B$ respectively. The list excludes simultaneous products containing both $P$ and $Q$, since the displayed identity would introduce polynomial redundancies.

## Argument

In the notation of [SixWords](SixWords.md), now let the approximating expression be a sum of the $S_{k,j}W_{k,j}$ and the optional four factor terms. Each present coefficient has $w_\infty(S_{k,j})=-\lambda_{k,j}$ with $0<\lambda_{k,j}\le k/2$. The four optional coefficients still require $0<\lambda\le1/2$. These expressions are Laurent polynomials in $a,d$ over the same field. In the determinant argument take the fixed support bound $s$ to be twice the largest $k$ used, or at least two, in place of two. This covers the $a,d$ exponents of every term. The determinant and height calculations through (3) then apply unchanged.

The leading terms at $D=\alpha+X$ of $P,Q$ are nonzero constants times $T Y^2 X$ and $T Y^{-2} X$ respectively. Indeed
$$
 P=a^2[1-2(V/d-1)^2],\quad Q=b^2[1-2(U/d-1)^2].
$$
After substitution the common limiting bracket $1-2(1/(2D)-1)^2$ has a simple zero at $\alpha$. Terms from replacing $1/2$ by $V/T$ or $U/T$ have weight at most $-1$ inside the bracket. Here $a=ZY$, $b=TD/(ZY)$ and $T/Z^2$ is fixed. It follows that the leading term of $W_{k,j}$ is a nonzero constant times $T^k X^k Y^{2j}$. These distinct exponent pairs cannot cancel one another or a leading term from the four optional factors.

If a power term attains the largest weighted size $M$, then $M=k/2-\lambda_{k,j}$ and its leading Taylor coefficient has weight $M+k/2>2M$. This contradicts the upper bound $2M$ for the competing coefficient in the six-word argument. If only optional factors attain the maximum, the half-integer alternative there applies unchanged. This excludes the exponential approximation. Each word has width $kn/2+o(n)$ or $n/2+o(n)$ as appropriate. The same [block reduction](../global/Blocks.md) finishes the proof.

## Including the root

One may also include the ternary word of $x$ itself, in width $n$. Add $S_x x$ to the approximating expression with $0<\lambda_x=-w_\infty(S_x)\le1$. In fact $x=(f-d)/2$ has leading term $T/\sqrt2$ with exponent pair $(0,0)$ and hence contributes $1-\lambda_x$ to the maximum. The proof already given works whenever a power term attains the maximum. If a factor term attains it and no power does, the same half-integer contradiction applies in the odd powers of $Y$.

Suppose then that the root alone attains $M=1-\lambda_x<1$. Use $G$ from [SixWords](SixWords.md), and take its $Y^0$ part. It has Gauss weight exactly $M$ by the required cancellation. Write $W_0$ for its largest coefficient weight in powers of $D$ after division by the leading monomial as there. By (2) its exponents of $D$ have absolute values at most $W_0\le W\le2M<2$. If $W_0>M$, each monomial of weight $W_0$ in the separated powers, after a common denominator is cleared, gives a rational Laurent polynomial supported in $[-1,1]$ vanishing at $\alpha$. Any nonzero one has a simple zero by quadratic conjugation. Hence the coefficient of $X$ has weight $W_0\ge1$. It cannot cancel. Indeed the $Y^0$ part of the approximating expression consists only of the root term and pure powers of $u$. Its linear coefficient has weight strictly below one, since $u$ has constant coefficient of weight $-1$ and linear coefficient of weight one. Thus the uncancelled linear term has positive weighted size, a contradiction.

We must have $W_0=M<1$, so this part of $G$ belongs to $K$ with no $D$ dependence. The constant term from $S_x x$ has leading coefficient involving $1/\sqrt2$, and the pure powers of $u$ have strictly negative constant weights. Clearing rational denominators in the separated powers shows that the irrational leading coefficient cannot cancel, even at $M=0$. This proves the extension.

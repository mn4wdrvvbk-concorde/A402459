# The leading coefficient obstruction

Use [the quotient estimate](Quotient.md) with a nonzero polynomial $P(u)=\sum_{a=1}^p S_a u^a$, where $S_a\in K$ are rational functions of the separated powers. Suppose all nonzero coefficients have strictly negative weights and
$$
\lambda_a=-w_\infty(S_a)>0,\qquad
M=\max_{a:S_a\ne0}(a/2-\lambda_a)\ge0.
$$
We prove that (1) there is impossible. In particular this covers $u$ and $u^2$. The argument below concerns *formal Gauss norms* throughout. It never requires the actually evaluated $X$ to have any transcendence property.

## A width bound

Write $F=\sum_{j=0}^m L_j(d) z^j$ with $L_j$ Laurent in $d$. Set
$$
A_0=\sum_{\pi\mid Q} w(\pi)a_\pi,\qquad
B_0=\sum_{\pi\mid Q} w(\pi)b_\pi,\qquad
\nu=(A_0+B_0)/2,\qquad H_3=N_3(F).
$$
For each nonzero coefficient $a_i$ of $d^i$ in any $L_j$, its valuations in $A$ satisfy $v_\pi(a_i)\ge a_\pi$ and $v_\pi(a_i)+i v_\pi(Q)\ge b_\pi$ by the switch to $f$. Since $w(Q)=2$ and widths add under multiplication, we get
$$
w_\infty(a_i)+H_3+i\ge w(a_i)+i\ge\max(A_0+i,B_0-i)
=\nu+|i-i_0|,\qquad i_0=(B_0-A_0)/2. \tag{2}
$$

For a nonzero Laurent polynomial $L(d)=\sum a_i d^i$ of this kind put $W=\max_i(w_\infty(a_i)+H_3+i)-\nu$. Denote by $N(L)$ the real log Gauss norm of $L(T(\alpha+X))$ at weight $-1/2$ in $X$. We have
$$
N(L)+H_3\ge\nu+W/2. \tag{3}
$$
In fact, substitute $d=TD$ and clear negative powers of $D$ by a unit power of $D$. Group by the *actual* Laurent monomials in the powers $U_i$, even if two distinct monomials have identical limiting weights. Select a nonzero polynomial in $D$ at a monomial of maximal weight. Its extremal degrees differ by at most $2W$ by (2). After removing a monomial in $D$ the degree is at most $2W$. Its coefficients are rational, so its root multiplicity at the nonzero quadratic irrational $\alpha$ is at most $W$ by conjugation. Thus the substitution $D=\alpha+X$ gives some coefficient at order at most $W$ of the same maximal weight. Distinct monomials in the powers cannot cancel it. This proves (3). Equivalently one can work directly with the Laurent expansion at $D=\alpha$; the series converges for small $X$ and its Gauss norm is unchanged by clearing powers of $D$.

## Contradiction

The coefficient of $\eta^m$ in the shifted relation is $L_m(d)$. Consequently (1) gives $N(L_m)+H_3\le\nu$. By (3) and (2) we must have $W=0$, so $i_0$ is integral and $L_m(d)=a d^{i_0}$ with
$$
N(L_m)=w_\infty(a)+i_0=\nu-H_3.
$$
Write $G=L_{m-1}/L_m$, possibly zero. The coefficient of $\eta^{m-1}$ in the shifted relation now gives
$$
N(G+mP(u))\le-\delta. \tag{4}
$$
Here $u=T-(d+f)/2$, interpreted as a Laurent polynomial in $D$ with $d=TD$ and $f=Q/d$. More explicitly
$$
u=T\left(1-D/2-1/(4D)\right)+1/(4TD).
$$
The bracket has a simple zero at $\alpha=1-1/\sqrt2$. Thus the leading weighted term of $u$ in the Taylor expansion is a nonzero constant times $TX$, with weighted value $1/2$. Every other term has strictly smaller weighted value. For each nonzero $S_a$ the sole leading power of $X$ in $S_a u^a$ is therefore $X^a$, of coefficient weight $a-\lambda_a$ before counting the weight of $X^a$. Choosing any maximizing $a$, these leading terms cannot cancel across different powers. Thus $N(P(u))=M$, the coefficient of $X^a$ has weight $M+a/2$, and $G$ is nonzero with $N(G)=M$ by (4).

Apply (3) to $L_{m-1}$ and divide by $L_m$. It follows that
$$
\max_{g_i\ne0}(w_\infty(g_i)+i)\le 2M
\quad\text{for } G=\sum_i g_i d^i .
$$
Each coefficient in the Taylor expansion of $G$ at $D=\alpha$ therefore has weight at most $2M$. This is strictly less than $M+a/2$, since $M=a/2-\lambda_a$ with $\lambda_a>0$. Hence the coefficient of $X^a$ cannot cancel the one contributed by $mP(u)$. This contradicts (4).

A fixed rational additive shift can be removed by multiplying by the denominator and adjusting $z$.

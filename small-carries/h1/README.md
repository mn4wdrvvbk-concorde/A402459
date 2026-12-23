# Outer gaps for odd lengths, with a varying terminal power

Draft analytical proof for review. Not formalized. This is a partial result for H1.

For an odd-length candidate in A402459 put $L=2n+1$, $T=3^n$, $W=3^s$ with $s=v_3(x)$, $N=n-s$. Strip the $2s$ terminal zeros from $x^2$. Call the distances between the lowest two and highest two ones $e,g$, respectively. Then

$$
\liminf_{L\to\infty} (N-e-g)/L\ \ge\ 1/8.
$$

This improves the previous $1/18$ asymptotic estimate, without an effective cutoff. The approach extends the two-place argument in the [previous note](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e94de4776d5a5629b6d7885f98d56e8d36/carries/asymptotic/README.md), inspired by Peng's end estimates. It uses no numerical enumeration.

## Setup

Write $d=y-x$, $f=y+x$ and $Q=(3T^2-1)/2=df$. Both factors are positive integers of order $T$ and 3-adic units. Pass to subsequences so that

$$
(s,e,g)/n\to(\lambda,E,G).
$$

We use $2e\le N$, $2g<N$ from the [elementary argument](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e94de4776d5a5629b6d7885f98d56e8d36/carries/gaps/README.md), and $G+\lambda\le1/2$ from (5) in the previous note with $\xi=1/3,\eta=0$ and the nonnegative distribution term dropped. Thus $\lambda\le1/2$. Suppose for a contradiction that

$$
1-\lambda-E-G<1/4.
$$

Then $G>0$ since $E\le(1-\lambda)/2$. For $\alpha=\sqrt{5/2}-1$ the real estimate is
$|d/T-\alpha|\asymp 3^{-g}$ by the mean value theorem applied to $\sqrt{z+3/2-1/(2T^2)}-\sqrt z$ at $z=x^2/T^2$, using $z-1\asymp 3^{-g}$ and $2g<N$.

Choose $\sigma=\pm1$ with $v_3(x-\sigma W)=s+e$ by factoring $(x/W)^2-1$. There is a root $\beta(W)=\sqrt{W^2-1/2}-\sigma W$ in $\mathbb Q_3$ with

$$
v_3(d-\beta(W))=s+e.
$$

Indeed $v_3(y^2-(W^2-1/2))=2s+e$ and the matching square root is a unit. Here $s\ge1$. Fix the signs along the subsequence. In particular $P(d)=d^2+2\sigma Wd+1/2$ has valuation $s+e$ since its other root differs by a unit.

## A finite-dimensional estimate

Use the ordinary algebraic two-place Subspace Theorem at infinity and 3 as in the previous note. We give all coordinates because small losses in the exponents matter. Let $k\ge1$ be fixed and assume no polynomial relation of degree at most $2k$ in $d$ over the specified monomials holds on any infinite subsequence. The [independence lemma](../h3/Independence.md) supplies this for every fixed $k$, since $G>0$ and $\alpha$ is irrational. In detail, begin with $T,W$ and pass to separated monomial variables as in that lemma. Both $T$ and $W$ are rational constants times Laurent monomials in those variables. The lemma applies to $D=d/T$, hence equally to $d$, by substitution and clearing the monomial denominators. A nonzero polynomial relation in the new variables and $d$ would remain nonzero after replacing $d$ by $TD$.

For every monomial $B$ whose exponents lie in $[0,M]$ in the chosen variables, use the $2k+1$ coordinates

$$
B f^k,\ldots,B f,B,Bd,\ldots,Bd^k.
$$

They are formally independent by $f=Q/d$ and the distinct Laurent degrees. Every linear relation would give a polynomial relation of degree at most $2k$ after multiplication by $d^k$. Each unmodified coordinate of index $i=-k,\ldots,k$ contributes $|i|n+O_k(1)$ to the logarithm to base 3 of the product at both places, since $B$ is a power of three and $f,d$ are units at 3. The mean is $k(k+1)n/(2k+1)+O_k(1)$.

For clarity, the following are actual systems of fixed linear forms indexed by $t=0,\ldots,2k$. All expressions are expanded in the coordinates using $Q=df$. At infinity take, for each interior $B$,

$$
B(f/T)^k (d/T-\alpha)^t.
$$

In the term with power $j$ of $d/T$ use $\min(j,k)$ factors of $Q/T^2=(3-T^{-2})/2$, leaving the normalized coordinate of index $j-k$ (normalization divides by $T^{|j-k|}$). Group by the normalized monomial label, so that a group labelled $B$ uses original coordinates of index $i$ with monomial $B/T^{|i|}$. In the new rows only this group and groups earlier in the order of increasing monomial value occur. Within the group the diagonal $j=t$ is nonzero and the matrix triangular. The unmodified real log size in this group was $\log_3 B+O_k(1)$, and the gain is $tg+O_k(1)$.

At 3 use the original groups $B$. For $\lambda=0$ use

$$
B f^k d^{t\bmod2}P(d)^{\lfloor t/2\rfloor}.
$$

Terms $f^kd^j$ reduce to $Q^{\min(k,j)}$ times the coordinate of index $j-k$. The gain is $\lfloor t/2\rfloor(s+e)$. For any positive $\lambda$, instead use

$$
B f^k(d-A(W))^t
$$

where $A$ is a fixed Taylor polynomial at zero of the matching 3-adic branch $\beta$, long enough that its error has valuation greater than $s+e$ for all large indices. This is possible since $s/n\to\lambda>0$, $s+e\le n$, and the square-root series at a 3-adic unit has integral coefficients. The gain is then $t(s+e)$. In both systems the additional shifts are products of nonnegative powers of $T$ and $W$ up to fixed constants. If $W$ is bounded make it constant and substitute its value before expanding. Otherwise choose a subsequence with $W\to\infty$. Each nonconstant shift then increases the monomial value for all sufficiently large indices. Terms with zero shift are triangular with nonzero diagonal since $Q(0)=-1/2$ and the polynomials in $d$ are monic of degree $t$. This proves independence in reverse group order.

In each system replace only full groups at distance larger than the fixed maximum shift from every face of the box and keep the remaining coordinates unchanged. The fraction lost is $O_k(1/M)$ with constants also depending on fixed slopes and Taylor degree. Powers of three clear all denominators without changing the product. The resulting integer vector has norm at most $3^{O_{k,M}(n)}$. A strictly negative limiting normalized mean log product for sufficiently large fixed $M$ would force an excluded linear relation. Averaging over $t$ and sending $M$ to infinity gives

$$
G+\frac{k}{2k+1}(\lambda+E)\le\frac{k+1}{2k+1} \tag{1}
$$

in the first case, since $\sum_{t=0}^{2k}\lfloor t/2\rfloor=k^2$. For any positive slope we get

$$
G+\lambda+E\le\frac{k+1}{2k+1}. \tag{2}
$$

## Conclusion

For $\lambda>0$, (2) at $k=1$ gives $1-\lambda-E-G\ge 1/3$. In fact $k\to\infty$ gives $1-\lambda-E-G\ge1/2$. For $\lambda=0$ let $k\to\infty$ in (1). Then $G+E/2\le1/2$, and $E\le1/2$ implies $1-E-G\ge1/4$. Both cases contradict the assumption. Since $L=2n+1$, this proves the stated lower bound. If $G=0$, the initial elementary bound and $\lambda\le1/2$ already give $1-\lambda-E-G\ge1/4$ independently of the lemma.

## Scope

All applications of the Subspace Theorem are to fixed algebraic forms as in [Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2). No uniformity in forms, approximation exponents, or heights of exceptional subspaces is used. This argument leaves all three unrestricted hypotheses open.

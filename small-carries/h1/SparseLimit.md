# Sublinear size of sparse odd carries

This note combines the [normalized carry classification](sparse.md) with the [two-place estimate](README.md) and its [independence lemma](../h3/Independence.md). It is an asymptotic argument awaiting review.

For any unbounded sequence of odd-length candidates for which the **normalized** carry $C=\lfloor c/3^s\rfloor$ has at most two nonzero ternary digits, we have
$$
s=o(n),\qquad \log_3 C=o(n),\qquad g=n/2+o(n),\qquad e=o(n).
$$

In fact $\log_3 c=o(n)$ for the original H1 carry as well. This does not exclude candidates with bounded or slowly growing carries.

## Proof

Use the notation of the linked notes. In particular $N=n-s=j+2g$, $T=3^n$, $P=3^j$, $B=3^g$ and $t=3^N=PB^2$. By the classification, $j=\lfloor\log_3 C\rfloor+O(1)$. Take any subsequence on which $(s,g,j,e)/n$ converges to $(\lambda,G,J,E)$. The previous estimate $g+s\le n/2+o(n)$ gives $\lambda\le J$ by substituting $2g=n-s-j$. In particular bounded $C$ already forces $J=\lambda=0$.

Suppose $J>0$. Eventually $C=4\cdot3^r$, $j=r+2$, and $g>r$. Thus $G\ge J>0$. Write $x=3^s(t+v)$. Since $0\le v^2/t-C<1/2$ and $C=4P/9$,
$$
x/T=1+\frac{2}{3B}+O((PB)^{-1}).
$$
Indeed $v/t=B^{-1}\sqrt{4/9+O(1/P)}$. Put $d=y-x$, $f=y+x$ and $\alpha=\sqrt{5/2}-1$. For the analytic function
$$
F(z)=\sqrt{(1+2z/3)^2+3/2}-(1+2z/3)
$$
let $A(z)$ be its degree-two Taylor polynomial at zero. From $2y^2=2x^2+3T^2-1$ and $j\le g+1$ we get
$$
d/T=A(1/B)+O(3^{-g-j}).
$$
The Taylor error $O(B^{-3})$ and the correction $O(T^{-2})$ are both absorbed. In particular $d/T$ tends to the irrational $\alpha$ exponentially fast.

Apply the [finite-dimensional estimate](README.md) using the separated variables obtained from $T,B$. The independence lemma applies because $G>0$. Keep the same coordinates and replace the real forms by
$$
M(f/T)^k\big(d/T-A(1/B)\big)^i,\qquad 0\le i\le2k,
$$
where $M$ denotes the monomial label called $B$ in that estimate. These forms gain at least $i(g+j)-O_k(1)$ in the real logarithm. Every additional nonconstant monomial shift from $A$ is a negative power of $B$, hence points to a smaller label. The zero-shift diagonal is unchanged. At 3 take
$$
M f^k(d-\beta)^i,
$$
where $\beta^2=-1/2$ and $\beta\equiv y\pmod3$, fixed on a subsequence. Since $v_3(y-\beta)=2s$ and $v_3(x)=s\ge1$, these forms gain $is$. Their triangularity follows exactly as for the original 3-adic forms. The box boundary losses vanish as the box grows for each fixed $k$. The mean unmodified log product is $k(k+1)n/(2k+1)+O_k(1)$ and the mean of $i$ is $k$. The Subspace Theorem therefore gives
$$
G+J+\lambda\le\frac{k+1}{2k+1}.
$$
Sending $k$ to infinity gives $1-G\le1/2$, impossible since $2G+J+\lambda=1$ and $J>0$.

Consequently $J=\lambda=0$ and $G=1/2$. Equation (1) of the two-place estimate gives $G+E/2\le1/2$, hence $E=0$. All convergent subsequences have these same limits. Finally $c<3^s(C+1)$ proves the assertion about the original carry.

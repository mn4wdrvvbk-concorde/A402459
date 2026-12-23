# A fourth-root bound on digit changes

Under the assumptions of [Counts](Counts.md), the number $t$ of changes in $A=2u-1$ satisfies
$$
 n\le 5(t+3)^4.
$$
This strengthens the sixth-root bound. It uses both the location of the nonzero convolution coefficients and the lengths of the paired gaps. Only the two digit tests are needed.

## A bound before eliminating the number of ones

Keep $m,L,l_j,\alpha_i,c_i,k_i$ from [Counts](Counts.md). Let $r$ be the number of maximal runs in the **support** of the coefficients $\alpha_i$ of $2u$. This support is the union of the positions of ones of $A$ and position zero. Thus $1\le r\le(t+3)/2$. Its size $s$ is at most $w+1=2m$. Let $J$ be the least integer with $3^J\ge w+3$. Then
$$
 2L\le 1+(r+1)s+Jr(r+1)/2,\qquad
 n\le 2m^2+m+(r+1)L. \tag{1}
$$

Indeed $c_i\le w+3$ since $\sum \alpha_j=w+1$ and only the coefficient at zero can exceed one, by at most one. Hence $-3\le k_i\le (w+3)/2$ for $0\le i\le n$. If the last $J$ coefficients ending at $i<n$ vanish, the recurrence gives
$$
 k_{i+1}\le -2+((w+3)/2+2)3^{-J}\lt-1.
$$
The last inequality is strict since $w+3\ge4$ with equality only at $w=1$, when $3^J>4$. With $J+1$ consecutive zeros the last carry is even, since after $J$ zeros it belongs to $\{-3,-2\}$ and $-3$ has no legal outgoing zero step.

Thus every odd index $k_{i+1}$ lies over a position in the support of $c$ enlarged to the right by $J$ positions. There is no initial exception because $c_0>0$. That support is covered by the pairwise sums of the $r$ intervals, including self sums. For lengths $s_a,s_b$ an enlarged interval has length $s_a+s_b-1+J$. Summing over $a\le b$ proves the first inequality in (1), since there are at least $2L-1$ odd indices.

At most $r-1$ of the paired gaps $l_j$ exceed one. Each such pair crosses at least one different boundary between support runs. In the bound
$$
 n\le m^2+2L+2\sum_{i<j}\min(l_i,l_j)
$$
from [Counts](Counts.md), pairs with a short gap contribute at most $m(m-1)$ to the doubled sum. Those with both gaps long contribute at most $(r-1)L$ by $2\min(a,b)\le a+b$. This proves (1).

## Explicit constant

Write $v=t+3\ge3$. The signed estimate in [Counts](Counts.md) gives $w\le 5v^2/4+9/2$, so $m\le v^2$ and $J\le 2v$ (since $3^{2v}\ge 2v^2+2$). Also $r+1\le v$. Then $2L\le1+2v^3+v^3/2\le3v^3$. Substitution gives $n\le5v^4$.

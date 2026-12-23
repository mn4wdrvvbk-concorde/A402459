# Growth of sparse positive carries in the even case

Use the notation of the [positive carry sieve](README.md). For every sequence of H3 counterexamples of unbounded increasing lengths whose positive carry $c$ has at most two nonzero ternary digits,
$$
\log_3 c=o(n).
$$
This argument gives no effective cutoff. It does not exclude fixed positive carries.

By the sieve it suffices to treat $c=4\cdot3^r=4P/9$. We have $T=PB^2$, $n=j+2k$, $k\ge j-1$. Suppose $j\ge\epsilon n$ along an infinite subsequence. Then
$$
\frac uT=\frac{\sqrt{z/P}}{B}=\frac{2}{3B}+O((PB)^{-1}).
$$
With $d=y-x, f=y+x$ we have $df=(T^2-1)/2$ and
$$
\frac dT=1-\frac uT-\sqrt{(1-u/T)^2-1/2+1/(2T^2)}
=1-\frac1{\sqrt2}+(\sqrt2-1)\frac{2}{3B}+O((PB)^{-1}),
$$
since $B^{-2}\le3/(PB)$. The limiting number is algebraic irrational and convergence is exponentially fast. This contradicts the [complementary divisor bound](Independence.md) with variables $T,B$, because $\log_3(PB)=j+k\ge(1+\epsilon)n/2$.

## Additional digit constraints for the unbounded family

Continue along such a sequence with $j\to\infty$. Write $a=4PB/3+Bt$. The prefix condition implies $0\le t<3/2$, and the ternary digits of $t$ are 0 and 1. Put $w=t+(c+1)/B$. Direct expansion gives
$$
z-c=\frac23w+\frac{w^2}{4P}.
$$
Since $k/j\to\infty$, we have $t>1/2$ eventually and hence $t\ge1$. Put $g=3/2-t$ and $\beta=3b/T$, both with digits 0 or 1 (for $g$ use the infinite expansion of $1/2$ as $0.111\ldots$). Then
$$
2g-\beta=2(c+1)/B+3w^2/(4P)+3/T>0.
$$
If the leading nonzero place of $g$ has weight $s$, then $s\le g\le3s/2$ and $\beta<2g\le3s$. Hence $\beta\le3s/2$ and $g\le2(2g-\beta)$. Consequently $g=O(1/P)$, $w\to3/2$, and $P(2g-\beta)\to27/16$. For large $j$, the leading nonzero place of $g$ belongs to $\{1/P,3/P\}$. Indeed if $s\le1/(3P)$ then $P(2g-\beta)\le1$, while if $s\ge9/P$ then it is at least $9/2$. For $s=3/P$, the possibilities $P\beta\le3/2$ or $3\le P\beta\le9/2$ leave a possible overlap in the latter case. Thus this argument alone permits $s=3/P$ as well.

## An effective bound independent of the Subspace Theorem

In fact $k\ge 2r-11$ whenever $c=4\cdot3^r$. This explicit result complements the stronger asymptotic conclusion. Write $R=3^r$, $B=3^k$, $Z=3RB$, $T=3ZB$, $u=2Z+\delta$. We have $s=k-r\ge1$ by the two-digit analysis. Then $0<\delta<3B/4$ and $D=2\delta-4R-1\ge0$ since $a\ge4PB/3=4Z$. Both $D$ and $G=3B-4\delta-l-1$ are legal, where $l=\lfloor\delta^2/Z\rfloor<3B/(16R)$. Indeed $D=a-4Z<3B/2<Z$ and $G=\lfloor b/Z\rfloor$. Also $\delta^2\bmod Z$ has only digits 1 and 2, using the full width of this residue. Put $V=(3B-1)/2-D$, which is legal by digitwise subtraction. We have
$$
2V-G=8R+E,\qquad E=l+2.
$$

Suppose $k\le 2r-12$, so $r\ge s+12$ and $0<E<R/2$. Split $V=V_0 R+V_1$, $G=G_0 R+G_1$ into quotients and remainders. Since both remainders are below $R/2$, we get $2V_1-G_1=E$ and $2V_0-G_0=8$. Whenever legal integers $v,g$ have $2v-g>0$, one has $v\le2(2v-g)$. Indeed if $v$ starts at weight $w$ then $g<2v<3w$, so $g<3w/2\le3v/2$. Thus $V_0\le16$, and checking the legal integers up to 16 gives $V_0\in\{4,9,10\}$, $G_0\in\{0,10,12\}$. Likewise $1\le V_1\le2E$. With $w=2V_1-1$, we obtain
$$
4\delta=3B-G_0 R-w,\qquad w\text{ odd},\quad 0<w<4E<3\cdot3^s/4+8.
$$

The first four ternary digits of $a/16$ for odd $a=1,3,\ldots,15$ are respectively
$0012,0120,0221,1022,1200,2001,2102,2210$. Each contains a zero.

- If $s\ge9$, then
$$
\left|\delta^2/Z-\left(3B/(16R)-G_0/8\right)\right|
\le 3R/B+ E/(2R)<1/(16\cdot81).
$$
Indeed expand the square first with $w=0$, then use $w/(8R)$ to bound its change. The target has fractional part an odd multiple of $1/16$, at least $1/(16\cdot81)$ from every endpoint of depth four. This contradicts the first four fractional digits of $\delta^2/Z$.
- If $1\le s\le8$, then $16\delta^2\equiv w^2\pmod R$. We have $w^2<3^{r-4}$ since $w<3^s$ for $4\le s\le8$ and $w<4\cdot3^s$ for $1\le s\le3$. Write $16(\delta^2\bmod R)=w^2+aR$. Here $a$ is odd and $1\le a\le15$. Dividing by $16R$ shows again that the first four fractional digits are those of $a/16$, a contradiction.

This proves the stated inequality.

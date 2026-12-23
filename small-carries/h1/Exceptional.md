# An explicit gap bound for the exceptional odd family

Under the [normalized H1 hypotheses](sparse.md), suppose $C=4\cdot3^r$ for some integer $r\ge0$. Then the distance $k=g$ between the two highest ones satisfies
$$
k\ge 2r+5.
$$
This strengthens $k>r$ without an asymptotic argument. It does not exclude the whole family.

Use $B=3^k$, $Z=3^{r+1}B$, $t=3^{r+2}B^2=3ZB$. Write $v=2Z+\delta$ as in the two-digit analysis. Then $3\nmid\delta$, $0<\delta<3B/8$ and
$$
A=4Z+2\delta+C,\qquad b=4Z\delta+\delta^2.
$$
Both are legal, meaning all digits are 0 and 1. Since $k>r$, the number $D=2\delta+C$ is below $Z$ by $D<(3/4+4/3)B<3B\le Z$. Thus $D$, $4\delta+l$ and $\delta^2\bmod Z$ are legal for $l=\lfloor\delta^2/Z\rfloor$.

**The case $l=0$.** Here $4\delta,\delta^2,2\delta+C$ must all be legal. For $r\ge1$ this fails in the units place, since legality of $4\delta$ forces $\delta\equiv1\pmod3$. For $r=0$ the six lowest digits suffice. [exception.py](exception.py) checks all 729 residues for this case and the other possible values of $C$ modulo 729. Thus $l\ge1$.

**The gap.** Since $Z\le\delta^2<9B^2/64$, we have $k\ge r+3$ and hence $C/\delta\le4\cdot3^{(r-k-1)/2}\le4/9$. Let $R$ be the weight of the leading digit of $D$. Then
$$
R\le D<3R/2,\qquad
3R/2\le3D/2<4\delta.
$$
A legal integer exceeding $3R/2$ is at least $3R$. Consequently $4\delta+l\ge3R>2D=4\delta+2C$. Thus
$$
8\cdot3^r< l \le\frac{\delta^2}{Z}<\frac{3^{k-r+1}}{64}.
$$
This implies $3^{k-2r}>512/3>3^4$.

**A further restriction.** See [Peng’s earlier cubic estimate](../PRIOR.md) for closely related hypotheses, in particular the carry 4 case.  The same gap gives $0<3R-4\delta\le l$. Since $\delta<Z/8$, the difference
$$
0<\frac{(3R)^2}{16Z}-\frac{\delta^2}{Z}
\le\frac{(8\delta+l)l}{16Z}\le\frac{65\delta^3}{128Z^2}.
$$
Here $(3R)^2/Z$ is an integral power of three since $3R>4\delta\ge4\sqrt Z$. The fractional part of the first fraction is one of $1/16,3/16,9/16,11/16$. The second fraction has a legal fractional part. The distance from any of these four targets to a legal fraction immediately below it is at least $1/144$, as the open intervals $(1/18,1/9)$, $(1/6,1/3)$ and $(1/2,1)$ contain no legal fractions. Crossing an integer only increases the distance. Thus $\delta^3>Z^2/74$.

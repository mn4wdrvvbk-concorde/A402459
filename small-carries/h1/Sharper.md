# A stronger effective bound in the odd exceptional family

Continue the [elementary proof](Exceptional.md) for a putative H1 counterexample with normalized carry $C=4\cdot3^r$. The following computer-assisted improvement uses two successive blocks of low digits.
$$
k=g\ge 2r+33,\qquad k\ge4r+3.
$$
Only the final small-case check uses the other square.

## Notation

Put $R=3^r$, $q=k-2r$, and use $M$ for the weight denoted by $R$ in the elementary proof. Since $q\ge5$ and $D=2\delta+4R<3B/4+4R<B$, write $M=B/3^i$ with $i\ge1$. Put
$$
J=Z/M=3^{r+1+i},\quad H=M/J=R3^{q-1-2i}.
$$
Define $V=(3M-1)/2-D$, $w=8R+1+2V$, $G=l-w$. Then
$$
4\delta=3M-w,\qquad
\delta^2/Z=9H/16-3w/(8J)+w^2/(16Z).
$$
Both $V$ and $G$ are legal. Indeed the subtraction defining $V$ is digitwise, and $G=4\delta+l-3M$ removes the leading 1 from a legal integer in $[3M,9M/2)$, since $l<\delta/8$ and $4\delta<3M$. Thus $8R<w\le l<9H/16$, so $q-1-2i\ge3$.

## Two low blocks

The first congruence is related to [Peng’s da_rigid](../PRIOR.md). Here both input tests are truncated, and we also track a second block.

Suppose $r\ge6$. The [Lean lemma](../formal/TwoBlocks.lean) proves the following claim already for $r\ge3$.
$$
4\delta\bmod R^2=8+bR,\qquad b\in\{0,10,12\}.
$$
Indeed $2\delta$ and $\delta^2$ are legal modulo $R$, and $\delta$ is a unit. Modulo 9 this forces $\delta=2\bmod 9$ by inspection. If $\delta\equiv2\pmod{3^j}$ with $2\le j<r$ and the next digit of $\delta-2$ is $d$, the digits at place $j$ of $2\delta$ and $\delta^2$ are $2d$ and $4d$ modulo three. Thus $d=0$ and $\delta=2+Ra$ for an integer $a$. The next blocks $P=(2a+4)\bmod R$, $Q=4a\bmod R$ are legal by $D$ and $\delta^2\bmod Z$. Hence $2P-Q\equiv8\pmod R$ lies between $-R/2$ and $R$, so equals 8. If $P$ starts at weight $t$, then $Q<2P<3t$ implies $Q<3t/2\le3P/2$. Consequently $P<16$ and testing $P$ gives $(P,Q)=(4,0),(9,10),(10,12)$.

## The gap in two steps

For $d=1,2$ put $S=R^d$. Whenever $S\mid H$, the fractional part of $9H/(16S)$ is one of $1,3,9,11$ divided by 16. The nearest legal fractional expansions to the left and right are at distances at least $1/144$ and $7/144$, respectively, using the forbidden intervals $(1/18,1/9),(1/6,1/3),(1/2,1)$. But $G=4\delta+l-3M$ is legal, and modulo one
$$
G/S\equiv 9H/(16S)+(b_d-E-\theta)/S,\qquad
E=9H/16-\delta^2/Z,\quad \theta=\{\delta^2/Z\},
$$
where $b_1=8,b_2=8+bR$ and $0<E<3w/(8J)$. Both $b_d/S<7/144$. We show that $q-3i\le dr-1$ is impossible.

Indeed $H/(JS)=3^{q-2-3i-dr}\le1/27$. If this is at most $1/81$, then $w<9H/16$ gives $E/S<1/144$. At equality $1/27$ we have $H/R=3^{dr+i-2}\ge81$. Since $V$ is legal and $V<9H/32<H/3$, we get $V<H/6$, so $w/H<1/3+9/81=4/9$. Again $E/S<1/144$. Since $b_d>\theta$, the perturbation is too small in either direction.

First apply this with $d=1$, since $H/R$ is an integer. It gives $q-3i\ge r$, so $q-1-2i\ge r+i-1\ge r$, giving $R^2\mid H$. Now $d=2$ yields $q-3i\ge2r$. Thus $k\ge4r+3$ for $r\ge6$.

## Remaining finite check

For $5\le q\le32$, [sharper.py](sharper.py) enumerates $1\le i\le(q-4)/2$, $0\le r\le\max(5,\lfloor(q-3i)/2\rfloor)$ and legal $0\le V\le9H/32$. At each power of three up to the first one larger than the cap (still below $Z$), use $4\delta=3M-8R-1-2V$ to require a unit and a legal square modulo that power. Finally check positivity, integrality, oddness of $\delta$ (from oddness of $v$), and legality of $G$ and $\delta^2\bmod Z$.

The [log](sharper.log) lists one survivor $(r,k,i,V,\delta)=(3,16,1,3006,10760123)$. With $t=3^{r+2+2k}$ and $v=2Z+\delta$, the integer $2(t+v)^2+3t^2$ is divisible by 5. Thus $2y^2+1=3^{2s}(2(t+v)^2+3t^2)$ requires $y^2\equiv2\pmod5$, impossible. Hence $q\ge33$, which also implies $k\ge4r+3$ for $r<6$.

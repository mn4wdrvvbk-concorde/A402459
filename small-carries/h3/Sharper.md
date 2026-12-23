# An effective improvement for $c=4\cdot3^r$ in H3

This computer-assisted necessary condition uses only elementary arithmetic after the [previous explicit bound](Exceptional.md) and the [existing 160-digit exclusion](README.md). It does not use the asymptotic independence lemma. We obtain
$$
\boxed{\ k\ge 2r+16,\qquad 2k\ge 5r-8.\ }
$$
Here $k$ is the exponent defined by $B=3^k$ in the even positive carry sieve. All finite checks are reproduced by running `python3 sharper.py` with Python 3.9 or later and comparing with [sharper.log](sharper.log).

## The three digit strings

Use the notation of the last section of [Exceptional.md](Exceptional.md). In particular $h=k-2r\ge-11$, $s=r+h\ge1$, $R=3^r$, $M=3^s$, $W=M/R=3^h$, $B=RM$, $Z=3RB$. We have $n=5r+2h+2\ge81$. The previous digit argument gives $0<4\delta<3B$ and two legal integers $V,G$ (ternary digits 0 or 1) satisfying
$$
4\delta=3B+8R+1-2V,\qquad
2V-G=8R+l+2,\qquad l=\lfloor\delta^2/Z\rfloor<3M/16.
$$
Since $V\le2(2V-G)$, we have $V\le16R+3M/8+4$. The last $\log_3 Z$ digits of $\delta^2$ belong to $\{1,2\}$, so our third legal string is the finite fractional expansion
$$
U=1-\{\delta^2/Z\}-1/Z.
$$

Put $q=2V-8R-1$, $a=3M-16l$, a positive odd integer. Expanding $(3B-q)^2/(16Z)$ yields
$$
16(2V-G)=128R+3M+32-a,
\qquad
16U=4V/R-a-\frac{2+q^2/(3B)+16R/Z}{R}.
$$

## Prefix recurrence

Put $J=\max(0,-h-1)$, $m=r-J$, and set $K=|h|+5$ if $h<3$, $K=h+1$ otherwise. We use the recurrence only if $m\ge K+6$. In particular $R\ge3^{10}$. Set $e_1=32-a$, $e_2=-(2+q^2/(3B)+16R/Z)$. Then
$$
|e_i|<3^K.
$$
Indeed $0<a<4V/R$, $|q|/R\le24+3W/4+7/R$. For $h<3$ use $|q|/R\le25\max(1,W)$, so $|e_2|\le3+(625/3)3^{|h|}$. For $h\ge3$ use $|q|/R<1.64W$ and $|e_1|\le32+1.5W+16/R<3W$. For $h\ge16$ the same formulas give $e_1<0$ since $2V\ge8R+3M/16-a/16$ and $a=4V/R-16U+e_2/R$. More explicitly $a\ge (16+3W/8-a/(8R))-8-1$, hence $a>32$. In this case
$$
-0.501\cdot3^K<e_1<0,\qquad -0.064\cdot3^K<e_2<0
$$
by $|q|/R\le24+3W/4+7/R$ and $W\ge3^{16}$.

Write $X,Y,F$ for the fractional parts of $V/3^m,G/3^m,3^JU$, respectively. All three are in $[0,1/2]$ and have legal digits. Separating integer parts gives
$$
16(2X-Y)=p+e_1/3^m,\qquad 4(4F-X)=-b+e_2/3^m.
$$
Here $p\equiv3^{h+1+J}\pmod{16}$ and $b$ is odd. The ranges force
$$
p\in\{1,3,9,11,-7,-5\},\qquad b\in\{-7,-5,-3,-1,1\}.
$$

For $t=3^i$, let $x,y,z$ be the integer prefixes $\lfloor tX\rfloor,\lfloor tY\rfloor,\lfloor tF\rfloor$. For $i\le m-K$ the scaled errors have magnitude less than 1. Since residual tails are at most $1/2$ and both expressions are integral, we must have
$$
-16\le I=16(2x-y)-pt\le8,\qquad
-8\le L=4(4z-x)+bt\le2.
$$
Appending legal digits $d,e,f$ replaces $(I,L)$ by $(3I+16(2d-e),3L+4(4f-d))$. The code checks all 30 initial pairs. At depth six only the following triples $(p,b,c_*)$ survive, where $c_*$ is a selected reference numerator:
$$
(1,-7,1),\quad(3,-5,3),\quad(9,1,9),\quad(11,-1,7).
$$
Track $A=20x-c_*t$ as well, updated by $3A+20d$. The sets of states $(I,L,A)$ at depths six and ten coincide. The recurrence is independent of depth, so the four checked intervening bounds $-21\le A\le11$ hold at every depth from six onward. Taking $i=m-K$ and $V_0=\lfloor V/3^m\rfloor$ yields an odd integer
$$
N=20V-(20V_0+c_*)3^m-10,\qquad |N|\le21\cdot3^K+10.
$$
When $h\ge16$ we append two extra digits. For the two steps with $d'=3,9$, allow $-16-0.501d'\le I\le8$ and $-8-0.064d'\le L\le2$, as justified by the signed bounds on $e_i$. Checking both steps from every one of the four periodic states again gives $-21\le A\le11$ after the second step. Thus $|N|\le21\cdot3^{K-2}+10=7W+10$.

## The low digits

Since $3^m\mid R$, $40\delta\equiv-N\pmod{3^m}$. With $H=\delta^2\bmod 3^m$ we have
$$
1600H=N^2+u3^m.
$$
If $N^2<3^m$ then $u$ is odd and $1\le u<1600$. Each such $u/1600$ has a zero among its first twelve ternary places, checked by long division. In contrast $H/3^m$ has no zero through depth $m$.

If $m\ge2K+18$ then $N^2<3^{2K+6}\le3^{m-12}$. Hence the first twelve digits of $H/3^m$ equal those of $u/1600$ by clearing denominators, a contradiction. This proves an effective cutoff for each $h$.

For $h\ge16$, suppose $r\ge2h+10$. Now $m=r$, $m\ge K+6$ and $N^2/3^m\le(7+10/W)^2/3^{10}<1/729$. For each odd $u$ enumerate the smallest integer $D>3^{14}u/1600$ with fourteen ternary digits in $\{1,2\}$. The minimum of $1600D-3^{14}u$ is 6571, greater than $3^{14}/729$. By the first-twelve-digit exclusion the prefix of $H/3^m$ through depth fourteen is strictly above that of $u/1600$, hence at least $D$. This is impossible. Thus $r\le2h+9$.

We may even rule out $r=2h+9$. In this case $m=r$, $J=0$ and $N^2/3^m<(7+10/W)^2/3^9<1/300$. The four triples give $c_*\equiv3^{h+1}\pmod5$ by checking $h$ modulo four against $p\equiv3^{h+1}\pmod{16}$. Hence
$$
u\equiv -N^2/3^m\equiv -c_*^2 3^m\equiv -3^{4h+11}\equiv3\pmod5.
$$
Restricting the fourteen-digit minimum above to odd $u$ congruent to 3 modulo 5 gives a numerator larger than $3^{14}/300$, again impossible. Consequently $r\le2h+8$, giving $2k\ge5r-8$.

## The remaining finite checks

For each $-11\le h\le15$ test every $r$ with $r\ge0$, $r+h\ge1$, $5r+2h+2\ge81$ and $r<2K+18+J$. Enumerate legal $V$ from the units upward through the bound $16R+\lfloor3M/8\rfloor+4$. When the modulus increases from $L$ to $3L$, append zero or one and require the new digit of $(3B+8R+1-2V)^2/16$ to be nonzero using the inverse of 16 modulo $3L$. Here $3L\le Z$ by the parameter ranges. When $m\ge K+6$ and $3L\le3^m$, also require $20V-10$ to admit a representative of absolute value at most $21\cdot3^K+10$ modulo $3L$, by the bound on $N$. After the last digit, verify $\delta$ is integral and in range, $G$ is legal and $Z-1-(\delta^2\bmod Z)$ is legal. No candidate survives. The last three columns printed for this loop are $h$, the number of exponents $r$ tested and the number of leaves before these final tests.

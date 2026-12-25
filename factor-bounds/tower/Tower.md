# An effective splitting bound and a small residue test

Write $T=3^n$, $y=T-u$, $g=(y-x)/2$, $h=(y+x)/2$ and assume
$$
y^2-x^2=(T^2-1)/2,\quad x,y,u>0,\qquad u^2<T\le 2u^2+1.
$$
The parity of the difference of squares makes $g,h$ positive integers with $gh=(T^2-1)/8$. These hypotheses contain the entire even H2 case. The first result uses no digit conditions.

## Splitting the top two cyclotomic factors

Suppose $n=3m\ge9$, set $Z=3^m$, and put
$$
A=Z^2+Z+1,\qquad B=Z^2-Z+1,\qquad
D=\min(\gcd(A,g),\gcd(A,h)),\quad
F=\min(\gcd(B,g),\gcd(B,h)).
$$
Then
$$
\boxed{DF>\frac{Z}{2\sqrt u}>\frac{Z^{1/4}}{2}.}
$$
In particular at least one of $A,B$ is split between $g,h$. The bound is effective for every multiple of three in the stated range.

Indeed $AB=Z^4+Z^2+1$ and $gh=AB(Z^2-1)/8$. The three factors $A,B,(Z^2-1)/8$ are pairwise coprime. For instance $A$ and $B$ are odd and their difference is $2Z$, and evaluation at $Z=\pm1$ leaves only possible common factors of 3 with $Z^2-1$, which 3 does not divide. Thus the two gcds for $A$ multiply to $A$, and likewise for $B$. If the larger parts $A/D,B/F$ both divide the same member of $\{g,h\}$, then $DF>AB/T>Z$, as each member is smaller than $T$.

Otherwise let $s=1$ if $A/D\mid g,B/F\mid h$, and $s=-1$ in the reversed assignment. Set $M=DF$ and
$$
R=\frac{Zs x-(Z^2+1)u-Z}{AB},\qquad q=MR.
$$
For $s=1$, direct expansion gives $R=g/A+h/B-Z$. For $s=-1$ interchange $g,h$. Hence $q$ is integral. In fact $\gcd(q,M)=1$. For example, with $s=1$, reduce $q=F(g/(A/D))+D(h/(B/F))-ZM$ modulo any prime of $D$. The first term is a unit by the definition of the gcd, and the other terms vanish.

We have $0<T/\sqrt2-x<3u$ by subtracting squares and using $T^2/2-x^2=2Tu-u^2-1/2$. Consequently
$$
|R-s/\sqrt2|\le
\frac{3Zu+(Z^2+1)u+Z+(Z^2+1)/\sqrt2}{Z^4+Z^2+1}
<\frac{8u}{7Z^2}.
$$
For the last inequality divide the numerator by $Z^2u$ and use $Z\ge27$ and $u\ge99$. Since $u<Z^{3/2}$ this gives $|R|<1$. The nonzero integer $K=2q^2-M^2$ satisfies
$$
1\le |K|=2M^2|R-s/\sqrt2|\,|R+s/\sqrt2|<\frac{4M^2u}{Z^2}.
$$
This proves the bound. Moreover $R-s/\sqrt2<0$ for both signs since $(Z^2+1)u+Z>3Zu+(Z^2+1)/\sqrt2$. Thus $K<0$ when $s=1$ and $K>0$ when $s=-1$.

## Extra information at $n=3^t$

Assume $t\ge6$ and impose the H2 digits, including the previously established alternatives $u\equiv142,412\pmod{729}$. In the opposed assignment above, both $g,h$ are odd since $T^2\equiv9\pmod{16}$. Hence $q,M$ are odd and $K\equiv1\pmod8$. For any prime $p\mid AB$ the order of $9$ modulo $p$ divides $3^t$ and does not divide $3^{t-1}$, by coprimality with $Z^2-1$. Thus $p\equiv1\pmod{3^t}$ and $M\equiv1\pmod{3^t}$. As $3^t\mid Z$ the expression for $R$ gives
$$
q\equiv-u\pmod{3^t},\qquad K\equiv 2u^2-1\pmod{3^t}.
$$
The Chinese remainder theorem yields the following possible endpoints. Each row gives the least positive and largest negative integer in the simultaneous residue class modulo $8\cdot729$.

| $u\bmod729$ | least positive $K$ | largest negative $K$ |
|---|---:|---:|
| 142 | 961 | $-4871$ |
| 412 | 2689 | $-3143$ |

In particular the bound on $DF$ gains a factor of at least $31$ for the opposed assignment. For $K>0$ there is an additional growing lower bound. The lower block $E=u^2-(T-1)/2$ has only digits 0 and 1, so $e=E\bmod 3^t\le(3^t-1)/2$. Its residue modulo 729 is 117 or 252 respectively. Now $K\equiv 2e-2\pmod{3^t}$ and $2e-2$ is even in $[0,3^t)$. Since $K$ is odd, $K\ge 3^t+2e-2$, hence $K\ge3^t+232$ or $3^t+502$ respectively.

## A residue test using eleven decisions

For $n=3^t$, $t\ge4$, use the previous H2 restriction that exactly one of $7,13$ divides $g$, and denote the member of $\{g,h\}$ divisible by $7$ by $G$. Set $Z_j=3^{3^{j-1}}$. The factorizations of $Z_j^2\pm Z_j+1$ for $j\le4$ are given in [public.py](public.py) and independently checked by [certify.py](certify.py). All the primes occur once in $gh$. The order of $9$ at a level $j$ prime is $3^j$, so every later prime at level $j\ge5$ is 1 modulo 243. Thus $G\equiv7\pmod9$ and
$$
u\equiv-G+(8G)^{-1}\pmod{729}.
$$
Here $u$ denotes the displacement. This expression depends only on $G\bmod243$, since changing $G$ by $243a$ changes the expression by $-243a(1+(8G(G+243a))^{-1})$, a multiple of 729. The first 27 nonnegative powers of 10 modulo 243 are distinct. Writing $G\equiv7\cdot10^r\pmod{243}$ gives $r=3$ for the seed 142 and $r=14$ for 412 by direct enumeration.

Add the following weights modulo 27 for the primes dividing $G$. Each weight $w$ satisfies $p\equiv10^w\pmod{243}$.

| primes | weight |
|---|---:|
| 757 | 3 |
| 19 | 20 |
| 37 | 4 |
| 109 | 12 |
| 433, 8209 | 21 |
| 163, 208657, 224209, 5879415781 | 18 |
| 1297 | 9 |

The five unlisted primes at levels 2 through 4 have weight zero. Of the $2^{11}$ assignments, 117 yield the seed 142 and 53 yield 412. In the first case 19 and 37 are together. In the second, 19 must be with 7 and 37 with 13. This refines the earlier test that detected separation without fixing the orientation. [tower.py](tower.py) checks all entries. Neither branch is eliminated by this test.

## A short H2 exclusion at $n=729$

This independent argument uses only the three largest primes in [public.py](public.py), not the full search of [README.md](README.md). Put $z=\lfloor T/\sqrt2\rfloor$, $g_0=\lfloor(T-z)/2\rfloor$, $h_0=\lfloor(T+z)/2\rfloor$. For $0<u<T$ the same inequality $0<T/\sqrt2-x<3u$ gives $|g-g_0|,|h-h_0|\le2u+1$. Assign the three primes arbitrarily between two products $P,Q$, one dividing $g$ and the other $h$. For each of the eight choices take the maximum distance of $g_0,h_0$ to their respective nearest multiples of $P,Q$. The minimum over choices exceeds $2\cdot3^{369}+1$ by integer arithmetic in [tower.py](tower.py). This forces $u>3^{369}$, contradicting $u^2<T$. The ten largest primes similarly force $u>3^{550}$.

## The two norm factors are nontrivial

For $n=3^t$ with $t\ge4$ let $G$ denote the member of $\{g,h\}$ containing 7 as above. Put
$$
U=(T-1)/2,\quad V=(T+1)/2,\quad 2G=ab,\quad
a=\gcd(2G,U),\quad v=U/a,\quad p=V/b.
$$
Since $U$ is odd and $V$ is twice odd, $a,v,p$ are odd and $b$ is twice odd. Define
$$
R_0=a^2-2(p-a)^2,\qquad S_0=b^2/2-(v-b)^2.
$$
These are the two odd factors from the previous simultaneous factor test, possibly exchanged. Indeed $bp-av=1$ and $ab-2(p-a)(v-b)=2u$, so
$$
R_0 S_0=2u^2-1,\qquad
2S_0 a^2=2(u-1)ab+(T-1)>0.
$$
For the last identity expand the right side using $av=U$. Thus both factors are positive, and $R_0\equiv S_0\equiv1\pmod8$ by parity. Exchanging $G$ with the other member sends $(a,b,v,p)$ to $(v,2p,a,b/2)$ and exchanges $R_0,S_0$.

All primes at levels $j\ge4$ are 1 modulo 81. At level 3 both primes of $Z_3^2-Z_3+1$ are also 1 modulo 81. Thus $b/2$ modulo 81 is determined by the choices of 7, 19 and 37. Since $v\equiv-b/(4G)\pmod{81}$ the following table is immediate. The last column also follows by dividing $2u^2-1$ by $S_0$ modulo 81.

| seed | $G\bmod243$ | $b/2\bmod81$ (representative) | $S_0\bmod81$ | $R_0\bmod81$ |
|---|---:|---:|---:|---:|
| 142 | 196 | 7 | 16 | 55 |
| 142 | 196 | $7\cdot19\cdot37$ | 43 | 28 |
| 412 | 241 | $7\cdot19$ | 43 | 55 |

Combining each column with the residue 1 modulo 8 gives respective least positive values $97,217,529,433$ for residues $16,55,43,28$. Hence **$2u^2-1$ is composite on both branches**. Each factor is at least 97 on branch 142 and at least 217 on branch 412.

## A shared factor of the two norms

Return to the opposed assignment for $t\ge6$. Orient $G_1,G_2$ as $g,h$ or $h,g$ so $A/D\mid G_1$ and $B/F\mid G_2$. Factor
$$
G_1=(A/D) F c d,\qquad G_2=D(B/F)c'd',\qquad
cc'=(Z-1)/2,\qquad dd'=(Z+1)/4.
$$
This is possible since the four numbers $A,B,(Z-1)/2,(Z+1)/4$ are pairwise coprime. Apply the preceding norm decomposition with $G_1$ in place of $G$. Then $b=2Fd$, $v=Dc'$. Write $C=Fc$, $J=Dd'$. We obtain the exact identity
$$
\boxed{K=-(C^2-4CJ+2J^2)S_0.}
$$
In fact $q=F^2cd+D^2c'd'-ZDF$, so
$$
4cd'q=Z(C^2-4CJ+2J^2)+C^2-2J^2,\qquad cd'M=CJ.
$$
Writing $W=C^2-4CJ+2J^2$ gives
$$
8(cd')^2 K=W\big((Z+1)^2C^2-4(Z^2-1)CJ+2(Z-1)^2J^2\big).
$$
Substituting $(Z+1)C=2cd'b$, $(Z-1)J=2cd'v$ proves the formula. Thus one of the positive factors of $2u^2-1$ divides $K$.

Also every divisor of $|K|$ is 1 or 7 modulo 8. Indeed $K$ is odd and $q,M$ are coprime, so every prime dividing $K$ has 2 as a quadratic residue. These constraints strengthen the first table significantly. Enumerate the absolute values in each signed residue progression modulo 5832. Discard any number having a divisor outside $\{1,7\}$ modulo 8 or lacking a divisor equal to 1 modulo 8 and lying in the allowed $S_0$ or $R_0$ classes modulo 81. The [small integer check](tower.py) gives

| seed | if $K>0$ | if $K<0$ |
|---|---:|---:|
| 142 | $K\ge146761$ | $K\le-51527$ |
| 412 | $K\ge2364649$ | $K\le-411383$ |

These are necessary bounds. The endpoint numbers have not been shown to arise from actual pairs. In the opposed assignment the bound on $DF$ gains a factor of $\sqrt{|K|}$.

## Other odd divisors

Let $n=km\ge9$ with $k\ge3$ odd, $Z=3^m$, $A=(T-1)/(Z-1)$ and $B=(T+1)/(Z+1)$. Define $D,F$ as the smaller gcds as before. Then
$$
DF>\frac{1}{4}\sqrt{\frac{T}{Zu}}>\frac{T^{1/4}}{4\sqrt Z}.
$$
If $Z\ge27$ the denominator 4 can be replaced by 2. Although $A,B$ may meet the lower layer $(Z^2-1)/8$, they are odd and coprime to one another. Each divides $gh$. The product of its two gcds is at least that factor. Use the smaller quantities $D_*=A/\max(\gcd(A,g),\gcd(A,h))\le D$ and $F_*$ likewise. If both larger gcds lie on the same side, $D_*F_*>AB/T>T/Z^2$, which suffices since $T\ge Z^3$.

Otherwise $M=D_*F_*$ clears the denominator of $R=g/A+h/B-Z$ or its exchange. Expansion gives
$$
R=\frac{s(T-Z)x-(ZT-1)u-(T-Z)}{T^2-1},\qquad
|R-s/\sqrt2|\le
\frac{3(T-Z)u+(ZT-1)u+(T-Z)+(ZT-1)/\sqrt2}{T^2-1}.
$$
For $T\ge3^9$, $u\ge99$, $Z\ge3$, the bound is less than $3Zu/T$, and less than $(8/7)Zu/T$ for $Z\ge27$. In either case $|R|<1$. For $Z<27$ we have $Z\le9$, giving $3Zu/T<27/\sqrt{3^9}<0.2$. For $Z\ge27$ use $(8/7)Z^{-1/2}<0.23$. Apply the same nonzero integer norm as before to conclude.

## Formal scope

[Norms.lean](Norms.lean) checks three algebraic and modular steps over the integers. `TowerNorms.coupled` proves the shared norm identity after multiplying by 2. `TowerNorms.residues` derives the three output pairs assuming the stated residue data for $u,G,b$, the congruence for $v$ and the defining norm equations. `TowerNorms.nontrivial` checks the lower bounds from positivity and the mod 8 and mod 81 classes. The digit restrictions, input residue derivation, size bounds and finite searches are separate arguments. The Lean run is recorded in [Norms.log](Norms.log).

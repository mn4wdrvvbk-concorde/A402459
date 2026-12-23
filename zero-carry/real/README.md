# Long repetitions in the displacement block force a new base-three Wieferich prime

This is a necessary condition, not a proof of R3.H2. It strengthens the [earlier periodic-prefix bound](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/patterns/README.md) in both the length threshold and the permitted periods. It uses no information on the other square. The prime-descent idea is related to [Peng's obstruction for rational limits of complementary factors](https://gist.github.com/Magicalliuning/45d932209b068b6b5fa8e2011bd24093/358de8b064baedfde9770f9566feb5f71fe47402), Left to Solve note 2524981. Here the object is the **affine displacement block**, and the bounds are effective for each finite string.

## Statement

Suppose $T=3^n$, $h=\lceil n/2\rceil$, $0<u^2<T$, $A=2u-1$ uses only digits 0 and 1 in base three, and all $n$ ternary digits of $u^2$ are 1 or 2. These are necessary in R3.H2. Use either reading:

- the digits of $A$ starting at the units, with $L\le n$,
- the fractional digits of $A/3^h$ starting at the radix point, with $L\le h$.

Pad with zeros. Suppose the first $L$ digits agree with an infinite sequence of preperiod $r\ge0$ and period $p\ge1$. Let $B$ be the integer represented by the repeating block, with digit order reversed for the units-first reading. Put $Q=3^p-1$, $D=Q/\gcd(B,Q)$.

1. If $B$ is odd, **$L<2r+6p+4$**, without a cutoff on $p$. Equivalently, the repeating block has an odd number of ones.
2. If $B$ is even and $L\ge2r+3p+4$, then $D^2\mid Q$ and $D$ has a prime divisor $q\notin\{11,1006003\}$ satisfying $q^2\mid 3^{q-1}-1$. This would be another [base-three Wieferich prime](https://oeis.org/A014127). In particular $Q\mid B^2$ and $q^2\mid Q$.

The test is unconditional. No assumption is made that the two known primes are the only ones. For $p\le160$ the earlier [table](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/patterns/periods.log) already rules out such a $q$ because the largest square root of a square divisor of $Q$ is at most 880 and the only odd base-three Wieferich prime below 880 is 11.

## A robust orbit lemma

Let $m\ge1$, let $x_i$ for $0\le i\le3m$ belong to $[-\epsilon,1/2+\epsilon]$, where $\epsilon<1/20$, and suppose
$$
x_{i+1}=3x_i-t_i,\qquad t_i\in\{0,1\}.
$$
If $(3^m-1)^2 x_0$ is an integer, then $x_m=x_0$ and $x_0$ has a purely periodic expansion over 0 and 1.

Indeed $D_j=x_j-2x_{m+j}+x_{2m+j}$ is integral for $0\le j\le m$, so it is 0 or $\pm1$. A nonzero value persists with its sign because $D_{j+1}=3D_j-(t_j-2t_{m+j}+t_{2m+j})$. A triple with value 1 has endpoints at least $1/2-3\epsilon$ and middle at most $\epsilon$, with the reverse inequalities for value $-1$ by reflection in $1/4$. Thus $D_0\ne0$ would force contradictory positions for $x_m$ from $D_0$ and $D_m$. If $D_0=0$ then $|x_m-x_{2m}|\le1/4+\epsilon$, whereas $D_m\ne0$ requires this difference at least $1/2-4\epsilon$. Consequently all $D_j$ vanish. Every digit triple is constant by the recurrence. Hence $x_m-x_{2m}=3^m(x_0-x_m)=x_0-x_m$, proving the lemma.

## From the actual digits to rational orbits

Take $m=p$ if $B$ is even, $m=2p$ otherwise. We assume $L\ge2r+3m+4$. We produce a reduced $a/d$ with $D\mid d$, $d\mid3^m-1$ and a sign $s$ for which the fractional orbits of $s2a/d$ and $sa^2/d^2$ under multiplication by 3 have digits 0,1 and 1,2 respectively. In particular $d^2\mid3^m-1$.

**Fractional reading.** Extend the prefix of $A/3^h$ by the prescribed periodic digits without changing the integer part. Call this $V$. Put $z=V/2$, $3^r z=a/d$. Then $a/d=(KQ+B)/(2Q)$ for an integer $K$. Thus $D\mid d\mid 2D$ and $d\mid3^m-1$. The first orbit with $s=+1$ has legal digits by construction.

Write $e=n\bmod2$, $U=u/3^h$. Since $0<U<3^{-e/2}$ and $-3^{-L}/4\le U-z\le3\cdot3^{-L}/4$, we have
$$
|u^2/T-3^ez^2|<3\cdot3^{-L}.
$$
For $0\le i\le3m$ put $j=2r+i$ and
$$
x_i=3^{e+i}a^2/d^2-\lfloor 3^j u^2/T\rfloor-1/2.
$$
Thus $t_i$ equals the next digit of $u^2/T$ minus one. The error from the rational substitution is at most $3\cdot3^{j-L}$ and the omitted finite tail lowers the minimum possible fraction by at most $3^{j-n}/2$. Hence the lemma applies with $\epsilon=3.5/81$, since $3^m-1$ is even. It gives $d^2\mid3^m-1$. The value $x_0+1/2$ lies in $[1/2,1]$ with a periodic expansion in 1,2. If $d=1$, the continuation has zero fractional tail after $r$, so $U\ge z$ and $x_0+1/2\le0$, impossible. Otherwise the value is nonintegral and gives the second orbit because multiplication by 3 permutes residues prime to the denominator.

**Units-first reading.** Let $V$ be the 3-adic continuation and write $z=(V+1)/2=a/d$ in lowest terms. Then $a/d=(KQ-3^rB)/(2Q)$ for an integer $K$, so again $D\mid d\mid2D$, $d\mid3^m-1$. Also $|z|_\infty\le3^r$ by the geometric series and $z\equiv u\pmod{3^L}$. For $0\le i\le3m$, $j=L-i$, write $R_j=u^2\bmod3^j$. Put
$$
x_i=(R_j-z^2)/3^j-1/2.
$$
Then $t_i$ equals digit $j-1$ of $u^2$ minus one, numbering the units 0. The range is valid with $\epsilon=1.5/81$ since $j\ge2r+4$. Furthermore $d^2(x_i+1/2)$ is integral by congruence, so the lemma again gives $d^2\mid3^m-1$. Now $x_0+1/2<1$, hence $d>1$. This gives the second orbit with $s=-1$ by $x_0+1/2\equiv-3^{-L}a^2/d^2$ modulo one, using the inverse of 3 modulo $d^2$.

For the first orbit let $S_j$ be the residue of $V$ in $[0,3^j)$. The number $(S_j-V)/3^j$ is an integer multiple of $1/d$, is congruent to $-3^{-j}2a/d$ modulo one, and is within $|V|_\infty/3^j$ of a legal fraction. Each orbit point occurs along unbounded $j$, so compactness gives the first digit condition.

If $B$ is odd then $v_2(d)=1+v_2(Q)$. This contradicts $d^2\mid3^{2p}-1$ since $v_2(3^p+1)\le2$. Thus only even $B$ remains.

## Prime descent

Let $b=\operatorname{ord}_d(3)$. Applying the orbit lemma to the second orbit minus $1/2$ with $m=b$ and zero error yields
$$
\operatorname{ord}_{d^2}(3)=b.
$$
This is impossible for a pure power of 2 greater than 1 by the elementary orders of 3 modulo powers of 2. For each odd prime $q\mid d$, write $a_q=v_q(d)$, $h_q=\operatorname{ord}_q(3)$ and $e_q=v_q(3^{h_q}-1)$. By lifting the exponent,
$$
v_q(\operatorname{ord}_{q^t}3)=\max(0,t-e_q).
$$
If $e_q=1$ the increase from exponent $a_q$ to $2a_q$ must already be supplied by another prime power in $d$. Thus $q\mid h_\ell$ for some larger prime $\ell\mid d$. In particular the largest odd prime is base-three Wieferich.

Assume that all such Wieferich primes dividing $d$ are in $\{11,1006003\}$. Starting with them, adjoining the odd prime divisors other than 3 of each order, and iterating, gives the following table, reproducible by [verify.py](verify.py).

| Prime | Order |
|---:|---:|
| 1006003 | 1006002 |
| 55889 | 55888 |
| 499 | 166 |
| 83 | 41 |
| 41 | 8 |
| 11 | 5 |
| 7 | 6 |
| 5 | 4 |

For the largest odd prime $q$, one has $e_q=2$ by direct computation, so $a_q=1$. Put $M=\operatorname{ord}_{d/q}(3)$, interpreting the order at 1 as 1. Sampling the first orbit every $M$ steps keeps the numerator fixed modulo $d/q$ and traces $h_q/\gcd(h_q,M)$ distinct points on a translate of the mesh $1/q$. Their denominators after reducing by 2 still contain $q$.

- For $q=1006003$, $h_q=2\cdot3^2\cdot55889$. Although powers of 55889 could a priori affect $M$, in fact $a_{55889}\le1$ if present, since $e_{55889}=1$ and the largest order in the table has only one factor 55889. Other prime powers cannot add a factor 55889. Thus $\gcd(h_q,M)\le6$. There are at least 167667 points. Each of the $2^{13}$ legal ternary intervals of depth 13 has length less than $1/q$, a contradiction.
- For $q=11$, only powers of 2 and 5 can occur in $d/q$. If 5 occurs, $a_5=1$ by the same valuation argument since $h_{11}=5$. Thus $5\nmid M$. The five points, up to translation and division by 11, form one of the two cosets of $\{1,3,4,5,9\}$ in the nonzero residues modulo 11. Both have maximum circular gap $4/11$, so neither lies in a semicircle, again impossible.

Consequently $d$ has another base-three Wieferich prime divisor. As $d\mid2D$, so does $D$.

## Other carries

The argument extends to $A=2u-c-1$ with $c=\lfloor u^2/T\rfloor$, under the same affine digit condition and nonzero low square digits. Set $b_0=\lceil\log_3(c+1)\rceil$. Replace $2r$ in both thresholds by $2\max(r,b_0)$ for the units-first reading or $2r+b_0$ for the fractional reading, with $L\le h-b_0$ there. Indeed the low continuation uses $z=(V+c+1)/2$ of ordinary magnitude at most $3^{\max(r,b_0)}$, and $|u^2/T-3^ez^2|<3\cdot3^{b_0-L}$ in the fractional reading. All denominator, sign and parity arguments remain unchanged.

# A uniform filter for the original carry

Use the original $c=\lfloor u^2/3^n\rfloor$ of the three hypotheses. For every $n\ge80$, [sieve.log](sieve.log) gives a superset of possible carries $0\le c<3^{14}=4782969$. Columns are parity of the length, parity of $n$, and $c$. The first two columns are zero for even and one for odd. A row is a necessary test only. In particular many of the small carries here are excluded for bounded lengths by the [fuller check](../center/README.md).

| Upper bound, excluded | Even lengths, including zero | Odd lengths |
|---:|---:|---:|
| 100 | 21 | 23 |
| 1000 | 87 | 105 |
| 10000 | 375 | 443 |
| 100000 | 1771 | 2018 |
| 1000000 | 7086 | 7976 |
| 4782969 | 19899 | 21967 |

## Reproduction and proof

Compile [sieve.cpp](sieve.cpp) with C++17 and 128-bit integer support. Its output, without arguments, must match the log. It uses the two high inequalities in the [bounded search](../center/README.md) at depths 0 through 17. Here $D\ge3^{40+1-17}=3^{24}$, so $(c+1)/D<0.001$. The leading integer $p=\lfloor A/3^{h+1}\rfloor$ may now have several digits. It is legal and at most 1500 since $2\sqrt{3^{14}T}/3^{h+1}\le1458$ and $c/3^{h+1}<1$. For $F=9\cdot3^{n\bmod2}$, the exact identity $4u^2/T=F(p+t)^2$ has $-0.001\le t<0.501$. Thus it suffices to search from $\lfloor Fp^2/4\rfloor-Fp-1$ to $\lfloor F(p+1)^2/4\rfloor$. Each step uses the same recurrence with the same conservative margins as before. In the even case the six-digit low check requires legal affine digits, nonzero square digits of $u^2$ and the other square congruence modulo 729. For odd lengths the low test uses only $c\ge3$ and $c\not\equiv2\pmod3$, since $3\mid u$.

## All carries, without a numerical cap

The [positive even result](../h3/README.md) and the prefix argument for [normalized odd carries](../h1/sparse.md) imply that **in either case every positive original carry determines the parity of $n$**. Also, for each length parity the number of different original carries up to $X$, over all lengths, is $O(X^{\log_3 2}\log(2X))$. In the odd argument simply take $v=u,t=T,C=c,N=n$ before stripping zeros. Indeed $v<t/4$, $C\ge3$, $A=2v+C$ and $b=v^2-Ct$ are legal and less than $t/2$. The derivation through the prefix counting bound does not use $3\nmid v$. The later elimination of $C=3$ in the normalized argument does use that hypothesis and is inapplicable here.

## Two nonzero digits at most

For the **original** odd carry, the possible values outside $4\cdot3^r$ are contained in
$$
\{3,7,9,15,21,27,45,63,82,189,246,567,738,1701,2214,5103,15309\}.
$$
Indeed use the two-digit [interval certificate](../h1/sparse.py) with the unstripped variables. The large-exponent boxes are unchanged. For leading exponent below 26 one has $j\le27$, hence $k=(n-j)/2\ge27$ by the existing exclusion through 160 digits. The test at depth 14 never reaches the exact-root branch that requires a unit. Intersect the entries of [tests.log](../h1/tests.log) with $c\ge3$ and $c\bmod3\ne2$.

In the even positive case the corresponding set outside $4\cdot3^r$ is contained in
$$
\{1,2,8,21,27,45,81,82,135,245,738,1701,2214,5103,6642,45927\}.
$$
This drops 20 from the [two-digit list](../h3/README.md) by the six-digit and high tests above. These lists do not establish that any carry occurs. The [stronger gap estimate](../h1/Sharper.md) for odd lengths applies to the **normalized** exceptional family.

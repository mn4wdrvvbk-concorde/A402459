# A simultaneous factor test on the two digit blocks

This is a necessary restriction and an exact parametrization for R3.H2. The parametrization is elementary and effective. The size and gcd conclusions at the end use earlier asymptotic arguments and give no numerical cutoff.

Write $T=3^n$, $U=(T-1)/2$, $V=(T+1)/2$ and assume
$$
10u<T,\qquad u^2<T\le 2u^2+1,\qquad
y=T-u,\qquad x^2=y^2-(T^2-1)/2
$$
for positive integers $u,x$. Set $A=2u-1$, $B=T-1-u^2$ and put
$$
C=U-A,\qquad E=u^2-U=U-B.
$$
Then $x^2=CT+E$. Under the H2 digit conditions these are precisely the two width-$n$ blocks of $x^2$, each with digits in $\{0,1\}$. The results below require no assumptions about digits between the ends.

## Three simultaneous splittings

Set $d=y-x$, $f=y+x$ and use the [complementary factor notation](../factors/README.md)
$$
a=\gcd(d,U),\quad b=d/a,\quad p=V/b,\quad q=U/a,\qquad
\lambda=p-a,\quad \nu=q-b .
$$
Indeed $df=2UV$ and $d,f$ have the same parity, hence are even. Thus $d\mid UV$, and $b\mid V$ by coprimality of $U,V$. In particular $f=2pq$. We have
$$
T/4<d<(T-1)/2.
$$
For the lower bound use $(T-2u)^2-2x^2=2u^2-1>0$, so $d>(1-1/\sqrt2)T$. For the upper bound $x^2>T^2/2-2uT>T^2/4$. Thus $\lambda,\nu>0$. By expansion,
$$
\lambda b-\nu a=1,\qquad ab-2\lambda\nu=2u.
\tag{1}
$$
The first identity is $V-U=1$. The second follows from $2u=2T-d-f$.

Define $P=a^2-2\lambda^2$ and $Q=b^2-2\nu^2$. Both blocks now yield factorizations
$$
\boxed{C=\lambda(b+2\nu),\qquad C-1=\nu(a+2\lambda),\qquad
PQ=2(T-2+2E)=2(2u^2-1).}
\tag{2}
$$
For the first two use $C=V-2u$ and (1). For the third expand $(ab-2\lambda\nu)^2-2(\lambda b-\nu a)^2$. Also
$$
P b=2u a-2\lambda,\qquad P\nu=2u\lambda-a,
\qquad
Q a=2u b+2\nu,
\tag{3}
$$
whence
$$
P b^2=2(u+1)d-(T+1),\qquad Q a^2=2(u-1)d+(T-1).
\tag{4}
$$
Thus $P,Q>0$ since $u\ge5$ and $d>T/4$. Exactly one is even and its 2-adic valuation is one.

## An effective residue obstruction

Now assume $3\mid x$, as required by H2. Let $(R,S)=(P,Q/2)$ for odd $n$ and $(R,S)=(P/2,Q)$ for even $n$. These are positive integers with $RS=2u^2-1$. They satisfy
$$
R\equiv S\equiv(-1)^{n+1}u\pmod 3.
$$
Indeed $d\equiv-u\pmod 3$ is a unit. Thus $u^2\equiv1\pmod 3$, and (4) gives $P\equiv u$ and $Q\equiv-u$ since $a^2,b^2\equiv1\pmod 3$.

There are also restrictions modulo 8.

- For odd $n$, $U$ is odd and $V\equiv2\pmod4$. Thus $a,q$ are odd, $b\equiv2\pmod4$ since $ab$ is even, and $p$ is odd. Hence $\lambda$ is even and $\nu$ odd, so $u$ is odd and $R,S\equiv1\pmod8$.
- For even $n$, $4\mid U$ and $V$ is odd. Thus $b,p$ are odd, $a$ is even and $\lambda$ is odd. If $a\equiv2\pmod4$, then $q$ is even, $\nu$ odd and $u=ab/2-\lambda\nu$ is even. Here $(R,S)\equiv(1,7)\pmod8$. If $4\mid a$, then $R\equiv7\pmod8$ and $u\equiv\nu\pmod2$, giving $S\equiv7$ for odd $u$ and $S\equiv1$ for even $u$.

Consequently $2u^2-1$ must be composite if $u\not\equiv(-1)^{n+1}\pmod3$ or if $n$ is even and $u$ odd. In the first case each factor contains a prime congruent to 2 modulo 3. Every odd prime dividing $2u^2-1$ has 2 as a quadratic residue, so at least two prime factors counted with multiplicity lie in the classes 17 or 23 modulo 24. In the second case each factor contains a prime congruent to 7 modulo 8. These conditions are effective for all lengths.

## Both blocks when the half-length is an odd prime power

Suppose $n=\ell^t$ with $\ell$ an odd prime and $t\ge1$. Then
$$
4\ell^2\mid C,\qquad \operatorname{lcm}(9,4\ell^2)\mid E.
$$
Indeed every odd prime dividing $UV$ has order of 3 dividing $2\ell^t$ but not dividing 2, since $3^2-1=8$. It is therefore 1 modulo $2\ell$. By the parity argument above, $a,q,p,b/2$ are all odd and thus all 1 modulo $2\ell$. In (2) both $\lambda=p-a$ and $b+2\nu=2q-b$ are multiples of $2\ell$. Also $x=pq-ab/2$ is a multiple of $2\ell$, so $E=x^2-CT$ is divisible by $4\ell^2$. Finally $3\mid x$ and $9\mid T$ give $9\mid E$.

## One convergent per divisor of the lower-block expression

Fix only $u\ge5$. All possible solutions with this displacement are obtained as follows.

1. For every positive divisor $P$ of $4u^2-2$, form $\beta=(2u-\sqrt2)/P$. Take the **last simple continued fraction convergent** $\nu/\lambda$ of $\beta$ with denominator at most $\sqrt{Pu}/2$.
2. Set $a=2u\lambda-P\nu$, $b=(2ua-2\lambda)/P$. Require positive integers $a,b,\nu,\lambda$ and $a^2-2\lambda^2=P$.
3. Put $p=a+\lambda$, $q=b+\nu$ and $T=2bp-1$. Require $T=3^n$, $10u<T$ and $u^2<T\le2u^2+1$. For H2 also check the digits of $A,B$.

To prove completeness note from (3) that
$$
\beta=\frac{b+\sqrt2\nu}{a+\sqrt2\lambda}
=\frac{(1+\sqrt2)q+\nu}{(1+\sqrt2)p+\lambda}.
$$
Since $q\lambda-p\nu=1$ and $0<\lambda<p$, one of the two finite simple continued fraction expansions of $q/p$ has penultimate convergent $\nu/\lambda$. Indeed their predecessor determinants have opposite signs and the denominator for each sign is unique between 1 and $p-1$. Appending the complete quotient $1+\sqrt2=[2;2,2,\ldots]$ gives $\beta$. Thus $\nu/\lambda,q/p$ are consecutive convergents. In particular the entire subsequent tail consists of twos.

To locate the cutoff, (4) gives
$$
\frac{2ud}{4u^2-2}<\frac{a^2}{P}<\frac{uT}{4u^2-2}
$$
using $2d<T-1$. Hence
$$
\frac{\lambda^2}{P}=\frac{a^2/P-1}{2}
<\frac{u(2u^2+1)}{2(4u^2-2)}-\frac12<\frac u4,
\qquad
\frac{p^2}{P}=\frac{(T+1)^2}{4d^2}\frac{a^2}{P}
>\frac{T^2}{8ud}>\frac u4.
$$
This proves that step 1 selects exactly the required convergent. The reconstruction in step 2 follows from (3).

Conversely the formulas of step 2 and the norm test imply both equations (1) directly. Hence $aq=bp-1$, $ab$ is even, and $d=ab$, $f=2pq$ satisfy $df=(T^2-1)/2$ and $d+f=2(T-u)$. Since $f>d$, taking $x=(f-d)/2$ recovers a positive integer solution. This criterion does not claim a speed advantage over testing a square when $n,u$ are already fixed.

For a check before imposing the power-of-three test, take $u=12$ and $P=82$. The last convergent before the cutoff $\sqrt{246}$ is $3/11$, followed by $8/29$. This gives $a=18,b=5$, $T=289$, $x=187$. The equality holds, but $289$ fails the power-of-three test.

## Asymptotic consequences

The [earlier balance argument](../factors/README.md) gives $a,b,p,q=T^{1/2+o(1)}$ on any unbounded H2 sequence. Since $d/T\to 1-1/\sqrt2$, both $\lambda/a$ and $\nu/b$ tend to $1/\sqrt2$. Equations (2) and (4) show that **each of $C,C-1$ and $T-2+2E$ has a factorization into two positive integers of size $T^{1/2+o(1)}$**. For the last integer absorb the single factor 2 into the even member of $P,Q$. In particular, for any fixed $\epsilon>0$, a prime factor exceeding $T^{1/2+\epsilon}$ in even one of the three integers excludes a sufficiently large counterexample.

There is a family of additional restrictions. For fixed integers $c>0,j,k$ with $k>0$ and $2(j-c)^2-c^2=k^2$, both $cT-2ju\pm k$ must split in the same balanced way. In fact put $r=2c-j$. For $r\ne0$ expand
$$
(ra+(c+k)\lambda)(rb+(c-k)\nu)
=r(cT-2ju+k).
$$
Here $c^2-k^2=2jr$ and (1) supplies the last term. Negating $k$ gives the other sign. Neither limiting ratio $r+(c\pm k)/\sqrt2$ vanishes. Take absolute values and distribute the fixed divisor $|r|$ between the factors. When $r=0$ the two numbers are $2cC,2c(C-1)$ by (2). For example $c=1,j=6,k=7$ gives $T-12u\pm7$.

Finally the [uniform gcd argument](../factors/README.md) gives a stronger property within each splitting. Fixed nonzero homogeneous binary forms evaluated on $(a,\lambda)$ and $(b,\nu)$ respectively have gcd $T^{o(1)}$. Indeed their zero loci over the algebraic closure consist of finite unions of lines through the origin, or are empty for nonzero constants. Within each pair of lines the equation $\lambda b-\nu a=1$ leaves dimension at most one, since the determinant either vanishes identically or fixes a nonzero product of the two parameters. The remaining variable $Z=3^{\lfloor n/2\rfloor}$ is determined up to finitely many choices by $3^{n\bmod 2}Z^2=2b(a+\lambda)-1$. Thus the dimension hypothesis of the gcd argument holds. This applies in particular to $P,Q$ and to the displayed pairs of linear factors.

For H2 the lower digit of $u^2$ is necessarily 1. Hence $2x^2\equiv 2u^2+1\equiv0\pmod3$, giving the divisibility required of $x$. The included [check](check.py) tests the forward reconstruction on general odd $T$ in the size window without imposing the digit conditions or restricting $T$ to powers of three. It recovers the parameters of all 698 positive-square examples for $5\le u\le400$. These are tests of the identities, not examples of H2.

## Exactly how the upper block splits at three

The [six-digit theorem](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/formal/H2Suffix.lean) implies $n\ge6$ and $u\equiv20,142,412\pmod{729}$. Write $H=2q-b=b+2\nu$. The following valuations are exact.

| $u\bmod729$ | $v_3(C)$ | unordered $v_3(\lambda),v_3(H)$ |
|---:|---:|---:|
| 20 | 0 | 0, 0 |
| 142 | 4 | 1, 3 |
| 412 | 3 | 1, 2 |

Indeed $2C=T+1-4u$ gives the middle column, since the three residual values of $1-4u$ are $-79,-567,-1647$ modulo 729. Also $C=\lambda H$ and $b\lambda-aH=V-2U=(3-T)/2$ has valuation one. Neither $a$ nor $b$ is divisible by 3. This gives the last column. In particular **when $n$ is a power of three the branch 20 is impossible** by the divisibility of $C$ proved above.

For $n=3^t$ there is a further restriction on the assignment of the small primes. Exactly one of $13\mid a$ and $7\mid b$ holds. Indeed $13,7$ occur once in $U,V$ respectively by lifting the exponent from $3^3-1$ and $3^3+1$. Every other odd prime dividing $UV$ has order divisible by 9, so it equals 1 modulo 9. Consequently $a\equiv1$ or $4$ and $b/2\equiv1$ or $7$ modulo 9 according to the two choices. Since $pq-ab/2=x$ is divisible by 3 but not 9, the two choices cannot agree. More explicitly when neither is selected the products $pq$ and $ab/2$ are both 1 modulo 9 because $4\cdot7\equiv1$. The same holds when both are selected.

One can read the remaining two branches directly from the placement of **19 and 37**. For $n=3^t\ge9$, the branch is 142 exactly when 19 and 37 both divide $b$ or both divide $p$. It is 412 exactly when they are split. To see this use
$$
 (3^9-1)/2=13\cdot757,\qquad (3^9+1)/4=7\cdot19\cdot37 .
$$
Each prime shown occurs just once in the respective factor at every such $n$, since the exponent ratio is a power of three. Other odd primes have order divisible by 27 and $757\equiv1\pmod{27}$. Hence, modulo 27, for binary flags $i,j,k,l$ indicating $13\mid a,7\mid b,19\mid b,37\mid b$, respectively,
$$
 a\equiv13^i,\quad q\equiv13^{1-i},\quad b/2\equiv7^j19^k37^l,\quad p\equiv7^{1-j}19^{1-k}37^{1-l}.
$$
With $i+j=1$, one of $p-a,q-b/2$ vanishes modulo 27 exactly when $k=l$. See the [eight cases](assignment.log) and [verification](assignment.py). The valuation table proves the assertion. This links each possible suffix to a global divisor choice without excluding both of them.

## Formal scope

[PowerThree.exclude](../formal/PowerThree.lean) proves $u\equiv1\pmod3$ directly when $n=3^t$. It uses no digit tests. In brief $T^2\equiv9\pmod{16}$ forces $d$ and $f$ to be twice odd integers by $2df=T^2-1$ and their common parity. Each odd prime dividing $d/2$ gives $9^{3^t}\equiv1$ modulo that prime. If its predecessor were coprime to three, Fermat's theorem would force $9\equiv1$, impossible. Thus $d/2\equiv1\pmod3$ and $u=T-x-d\equiv1\pmod3$.

[Upper.parts](../formal/Upper.lean) verifies the middle column of the valuation table assuming the suffix list. [AuxiliaryFactor.factor](../formal/Factor.lean) gives the algebraic identities for integral factors. The exact continued fraction cutoff, the assignment of primes and the asymptotic arguments are separate written proofs.

## Short proof for odd prime powers and a displacement congruence

The separate [Lean proof](../formal/PrimePower.lean) of both divisibilities works without the suffix assumption. Put $g=(y-x)/2$, $h=(y+x)/2$. For $n=\ell^t$ odd we have $T^2\equiv9\pmod{16}$ and $2(y-x)(y+x)=T^2-1$. Thus both $g,h$ are odd integers and $gh=(T^2-1)/8$. Every prime divisor of either number is 1 modulo $2\ell$, by the order argument above. Write
$$
 g=1+2\ell i,\quad h=1+2\ell j,\quad T=3+4\ell k.
$$
The last expression follows from Fermat's theorem and oddness of $n$. Then $x=2\ell(j-i)$ and
$$
 C=(T-3)^2/4-2(g-1)(h-1)=4\ell^2(k^2-2ij).
$$
Hence $4\ell^2$ divides $E=x^2-CT$ as well. See the [theorem statement](../formal/PrimePower.log).

A written corollary for $t\ge1$ is that the displacement belongs to a **fixed class for the entire tower**:
$$
 u\equiv (3^\ell+1)/4 \pmod{2\ell^2}.
$$
Indeed $4u=T+1-2C$. Also $3^{\ell^{t-1}}\equiv3\pmod\ell$ and raising congruent integers to the $\ell$-th power improves congruence to modulus $\ell^2$ by the binomial theorem. Both odd powers of three equal 3 modulo 8, giving $T\equiv 3^\ell\pmod{8\ell^2}$ as required.

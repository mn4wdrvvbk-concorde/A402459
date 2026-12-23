# Two gcd restrictions for every length

Write $T=3^n$, $C=\lfloor x^2/T\rfloor$ and $E=x^2\bmod T$. Under the size conditions and equality of R3.H2, both
$$
 G_0=\gcd(C,E),\qquad G_1=\gcd(C-1,E+T)
$$
are squares or twice squares. At least one is a square because $C,C-1$ are coprime. The [Lean proof](../formal/BlockGCD.lean) and [theorem statement](../formal/BlockGCD.log) use neither digit constraints nor $3\mid x$.

## Proof

The equality and size constraints give $C=(T+1)/2-2u$ and $E=u^2-(T-1)/2$. Substitution gives
$$
 (4x)^2=(T-3)^2+4C(3T-1+C)
       =(T+3)^2+4(C-1)(3T+C).
$$
For each choice let $L$ be $C$ or $C-1$ respectively, $z=T-3$ or $T+3$ and $W=3z+8+L$ or $3z-8+L$. The corresponding gcd is $\gcd(L,x^2)$. Suppose an odd prime has odd valuation $k$ in this gcd. Then its $k$-th power divides $L,x^2$ and $z^2$. Both squares are divisible by the $(k+1)$-st power as well. Since $W$ reduces to $8$ or $-8$ modulo the prime, the identity forces the same divisibility for $L$, a contradiction. All odd prime exponents are even.

## Examples and scope

In the small [digit list](../real/Digits.md), the first test rules out $n=7,u=43$ since $C=1008$, $E=756$, $G_0=252$. The second rules out $n=9,u=140$ and $n=15,u=3785$ since $G_1=3$ in both cases. These are illustrations, not an extension of the numerical range.

## A sharper identity away from two

Using [the auxiliary factors](Factors.md), write $C=\lambda H$ where $H=2q-b$, and $2x=pH+b\lambda$. Let $z=\gcd(\lambda,H)$, $L=\lambda/z$, $J=H/z$. We have
$$
 \gcd(C,4x^2)=z^2\gcd(LJ,(pJ+bL)^2).
$$
Here $\gcd(p,\lambda)=\gcd(p,a)=1$ and $\gcd(b,H)=\gcd(b,2q)\mid2$. Since $L,J$ are coprime, the last gcd has no odd prime divisor. Hence the odd part of $G_0$ is **exactly the square of the odd part of $z$**. With $C-1=\nu(2p-a)$ and $2x=q(2p-a)+a\nu$, the same argument works for $G_1$. This last refinement is a written observation.

## An elementary explanation via a quadratic form

The following written generalization also applies without digit restrictions. Set $y=T-u$, $U=(T-1)/2$, $V=(T+1)/2$. For arbitrary integers $m,n'$ put
$$
 L=m^2 U-2mn'y+2(n')^2 V,\qquad
 D=\gcd(x,mU-n'y,2n'V-my).
$$
The odd part of $\gcd(L,x^2)$ is exactly the square of the odd part of $D$. If $U$ is odd, even the full equality $\gcd(L,x^2)=D^2$ holds.

Indeed $y^2=x^2+2UV$, so completing the square gives
$$
 UL=(mU-n'y)^2-(n'x)^2,\qquad
 2VL=(2n'V-my)^2-(mx)^2.
$$
Hence $\gcd(L,x^2)$ divides the gcd of the three squares, which is $D^2$. Conversely $D^2$ divides $UL,2VL,x^2$, hence $\gcd(U,2V)\gcd(L,x^2)$. Since $V=U+1$, the extra factor is either one or two. The choices $(m,n')=(1,1),(2,1)$ give $1-C,-2C$. This explains the two adjacent restrictions without an appeal to prime factor asymptotics. It does not assert that every other choice is a stronger test.

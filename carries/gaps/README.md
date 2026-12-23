# Two gaps in an odd-length candidate for A402459

Assume a positive square $x^2$ has $L$ ternary digits, all 0 or 1, with $L$ odd. Assume that raising each digit by one gives another square $y^2$. Strip off all trailing zeros of $x^2$, leaving a square $F$ of length $2N+1$. Number the positions from zero on the right. Let $e$ be the gap between the two lowest positions occupied by ones. Let $g$ be the gap between the two highest. Both gaps count the distance between positions, including one endpoint.

**Result.** Every such pair satisfies

$$
2e\le N,\qquad 2g<N,\qquad e+g\le N-27.
$$

This computer-assisted necessary condition holds at every odd length. The certificate uses exact integer arithmetic, independently of any previous bound on the number of digits of either type. Its argument has yet to be verified in Lean. The unrestricted conjecture remains open.

The earlier gap estimate in Left to Solve note [3030973](https://lefttosolve.com/api/desk/board?problem=oeis-a402459&since=3030972) was $e+g\le N-1$. The last step here adapts the method of signed representatives and first deviations from [@arihantbansal's note 2874958](https://lefttosolve.com/api/desk/board?problem=oeis-a402459&since=2874957).

## Replay

Run the commands below in this directory with Python 3.9 or later. The fast mode compiles the included C++17 source with a compiler supporting unsigned 128-bit integers, such as Clang or GCC. The temporary executable is removed automatically.

~~~sh
python3 check.py 14 --compare
python3 check.py 21
python3 check.py 26 --fast
~~~

The first command compares the complete sorted lists from both implementations. The second uses only standard Python. The third uses C++ for the enumeration and Python for every other check. The same calculation can be performed more slowly with `python3 check.py 26`. No stored search result is an input.

For additional cross-checks, run `python3 audit.py`. It enumerates the 33 shapes at $D=5$ by direct expansion without digit pruning, compares both implementations, and evaluates the original square condition on actual cyclotomic moduli for every residual direction at valuations 2 and 3. This checks samples of the reciprocity argument independently of its reduction to small moduli.

| $D$ | Shapes | Families | Residues after sieving | Bound on $N-e-g$ |
|---:|---:|---:|---:|---:|
| 14 | 603 | 17 | 14 | 15 |
| 18 | 1,398 | 23 | 14 | 19 |
| 21 | 2,624 | 26 | 14 | 22 |
| 26 | 8,377 | 31 | 14 | 27 |

## Elementary restrictions

The argument for $u^2\ge T$ below also appears in [Liuning Peng’s earlier Lean results](https://gist.github.com/Magicalliuning/0cfaeb13480c40a73a6a8f9fc1922da9) as `odd_lead_scaled`. The finite shape calculation uses this overlap and further restrictions on both ends.

The increment adds $(3^L-1)/2$, which is 1 modulo 4. Thus $x$ is even. Reduction modulo 3 gives $3\mid x$, since otherwise $y^2\equiv2\pmod3$. Write $s=v_3(x)\ge1$. Removing $2s$ digits gives $F=(x/3^s)^2$ of odd length $2N+1$, ending in 1. Its leading digit is also 1. It cannot be a power of 3 because $x$ is even. There are therefore at least two ones. Set $T=3^N$. Then

$$
x=3^s(T+u),\qquad 0<u<(\sqrt{3/2}-1)T<T/4,\qquad 3\nmid u,
$$

since $T^2<F<3T^2/2$. Here $u$ is odd, $N\ge2$ and $4u+1<T$. The last inequality follows from the strict upper bound on $u$ for $T\ge27$, and from oddness for $T=9$.

We have $F\equiv1\pmod{3^e}$. Since the factors of $(T+u)^2-1$ differ by 2, the root must be $1$ or $-1$ modulo $3^e$. Its size between 1 and $3T-1$ implies $e\le N$, so $u\equiv\pm1\pmod{3^e}$. Suppose $2e>N$. The positive sign gives $F\equiv2u-1+2T\pmod{3T}$, forcing digit 2 at $N$. The negative sign gives $F\bmod T=T-2u-1>(T-1)/2$, too large for $N$ digits in $\{0,1\}$. This proves $2e\le N$.

If $u^2<T$, the blocks $2u$ and $u^2$ in $F=T^2+2Tu+u^2$ are disjoint, hence both use only digits 0 and 1. We must have $2u\equiv1\pmod3$. Its residue modulo 9 cannot be 1, as this would give $u^2\equiv7\pmod9$. Thus $2u\equiv4\pmod9$. If $2u\ne4$, let $j\ge2$ be the next position occupied by a one. Squaring and dividing by 4 modulo $3^{j+1}$ gives $u^2\equiv4+2\cdot3^j\pmod{3^{j+1}}$, again forbidden. The case $u=2$ violates oddness. Consequently $u^2\ge T$. Now

$$
2T^{3/2}\le F-T^2<3^{2N-g+1}/2,
$$

which implies $2g<N$.

## Reducing arbitrarily large gaps to finitely many shapes

Write $A=3^e$, $H=N-2e$ and $u=qA+\sigma$, with $\sigma=\pm1$. Since $e<N$ is the exact valuation of $F-1$, we have $3\nmid q$. Moreover $q$ is even, and positive since $u^2\ge T$. For an integer $D\ge5$, suppose $d=N-e-g\le D$. The bound

$$
2Tu<F-T^2<3^{N+e+d+1}/2
$$

gives $4u<A3^{D+1}$. Thus $4q<3^{D+1}+4/3$, so $q\le\lfloor(3^{D+1}+1)/4\rfloor<3^D$. Also $3^H\le u^2/A^2<3^{2D}$.

Set $E=2D+1$. For $e\ge E$, the negative sign is impossible. The block from $e$ through $2e-1$ would equal $A-2q>(A-1)/2$. For the positive sign, the expansion of $F$ consists of the following blocks.

| Starting position | $0$ | $e$ | $2e$ | $N+e$ | $2N$ |
|---|---:|---:|---:|---:|---:|
| Coefficient | $1$ | $2q$ | $q^2+2\cdot3^H$ | $2q$ | $1$ |

Each coefficient is less than $3^E$ and consecutive starts differ by at least $E$. Hence legality and $d=\lfloor\log_3(2q)\rfloor$ are independent of $e$ throughout this range. Replacing $e$ by $E$ preserves $3^H\le(q+3^{-e})^2$ and gives $4u<T$ by $q<3^D$. Therefore testing $1\le e\le E$ suffices. Shapes at $e=E$ represent entire families with fixed $(H,q,\sigma)$.

## Exhaustiveness of the enumeration

The search builds $q$ from its low ternary digits. At depth $r$ the first $r$ digits of $W=(u^2-1)/A$ are legal and $v=\lfloor W/3^r\rfloor$. Adding $b3^r$ to $q$ replaces $u$ by $u+b3^{e+r}$, so the new quotient before shifting is

$$
w=v+2bu+b^2 3^{e+r}.
$$

The next digit is $w\bmod3$ and the new state is $\lfloor w/3\rfloor$. Each digit tested is required because $J=N-e$ is at least the number of digits in $q$, by $4u<T$. The C++ version fixes the first digit using $2\sigma q\equiv1\pmod3$. It handles the one-digit even value $q=2$ separately.

At a nonzero leading digit the code tries all $J\ge e$ with $4u<3^{e+J}\le u^2$. The remaining lower digits come from $W\bmod3^J$. The upper block below the top one is $R=2u+\lfloor W/3^J\rfloor$, since $u^2=1+AW$. A digit 2 encountered as $J$ increases excludes every larger $J$. The checks are legality of the two blocks, $R<T$, and $R<3^{e+D+1}$, the last equivalent to $d\le D$ for a legal word. The driver also evaluates every emitted square directly with unbounded Python integers.

For the optional C++ implementation $D\le26$, $e\le53$, and the extension depth satisfies $r\le25$. The updated root offset is less than $3^{e+r+1}\le3^{79}$, hence $w<3^{e+r+2}\le3^{80}$. The values $4u$ and $R$ are below $4\cdot3^{79}<2^{128}$. All entries of the power table through $3^{80}$ fit as well. If $e+J>80$, the comparisons with $3^{e+J}$ are automatic since $4\cdot3^{79}<3^{81}$. The first $J$ is at most $\max(e,r+3)$, so the divisor index $J-r-1$ is in range. The 64-bit quantities for $q$ and its trial extensions are below $3^{27}$.

## Sieve for the second square

With $T=3^{2e+H}$, the remaining equation is

$$
2y^2=9^s\left(2(T+q3^e+\sigma)^2+3T^2\right)-1.
$$

At each period in $12,48,240,720,5040$, lift every surviving residue of $(e,s)$ to the next period. For each listed modulus $2p$ with $3^M\equiv1\pmod{2p}$ at period $M$, membership of the right side in the set of doubles of squares is necessary. For an isolated shape $e$ stays fixed. A family is tested even for small $e$, so matching isolated occurrences need no separate test. The code checks that the only survivors have $\sigma=1$ and fall under the following signed representatives $(a,b)$ of $(e,s)$.

| $H$ | $q$ | $(a,b)$ | Common divisor of $e-a,2(s-b)$ | Test |
|---:|---:|---|---:|---|
| 4 | 164 | $(-2,3),(-2,-3)$ | 5040 | binary |
| 1 | 2 | $(1,-2)$ | 5040 | binary |
| 1 | 2 | $(0,0),(0,-2)$ | 2520 | cubic |

## Excluding all lifts

Write $\ell=2$ or $3$ according to the test. Let $n$ be the greatest integer such that $\ell^n$ divides both $e-a$ and $2(s-b)$. It is finite since $s>0$ and $e>0$ exclude exact equality with every displayed pair. The table gives $n\ge2$. For $\ell=2$ use positive $c\mid315$, and for $\ell=3$ use $c\mid280$. The two differences are divisible by $c\ell^n$ because $c$ divides the common divisor in the table and is coprime to $\ell$. Put $Z=3^{c\ell^n}$. The first nonzero pair of base-$\ell$ residues is

$$
(i,j)=((e-a)/\ell^n,2(s-b)/\ell^n)\bmod\ell .
$$

**Binary test.** Modulo $M=(Z+1)/2$ we have $3^e=3^a X$ and $9^s=9^b W$ with $X=(-1)^i,W=(-1)^j$, since $c$ is odd. Powers with negative exponent are legitimate since $M$ is prime to 3. Substitute into the displayed equation and clear denominators by a square. For $a=-2$ this gives twice a square congruent to

$$
W9^{\max(0,b-2)}(243+2(18+164X)^2)-9^{\max(0,2-b)}.
$$

For $a=1$ the corresponding numerator is $W(3^7+2(28+6X)^2)-81$. Let $k$ be the positive odd part of half the numerator. Since $M\equiv1\pmod8$, the Jacobi symbol of the putative square equals $(M/k)$ by quadratic reciprocity. A value $-1$ is impossible, even if $M$ is composite. For each of the three directions the program iterates $3^{2^n}$ modulo $2k$ under squaring, checking that at least one $c$ gives $-1$ at every state up to exact repetition.

**Cubic test.** Set $M=Z^2+Z+1$. Then $Z^3\equiv1\pmod M$. Here $a=0$. Substitute $3^e=Z^{ci}$ and $9^s=9^bZ^{cj}$ modulo $M$, since $c^{-1}=c\pmod3$. Clearing denominators, twice a square is congruent to

$$
Z^{cj}P(Z^{ci})-9^{-b},\qquad P(t)=2+8t+20t^2+24t^3+45t^4.
$$

Reduce using $Z^2+Z+1=0$ and take out the coefficient gcd to get $g_0(A_0+B_0Z)$. For a primitive pair with even $A_0+B_0$, multiply by $Z$, a square modulo $M$ because $Z=(Z^2)^2\bmod M$. This replaces the pair by $(-B_0,A_0-B_0)$. Adjust the signs of $g_0$ and the pair if necessary so that $V=A_0+B_0Z>0$ for $Z\ge3^9$. Now $V$ and $K=A_0^2-A_0B_0+B_0^2$ are odd. As $\gcd(B_0,V)=1$ and $B_0^2M\equiv K\pmod V$, the Jacobi symbol of the putative square equals

$$
\left(\frac{2g_0}{M}\right)\left(\frac{V}{K}\right)(-1)^{\frac{V-1}2(\frac{M-1}2+\frac{K-1}2)}.
$$

This follows from reciprocity applied first to $(V/M)$ and then to $(K/V)$. The value depends only on $Z\bmod 8|g_0|K$, including when a symbol vanishes. For each of the eight directions the code iterates $3^{3^n}$ by cubing from $n=2$ until a state repeats, using a common multiple of the two moduli for $c\bmod3$. Every state admits at least one $c$ giving $-1$. Thus no survivor lifts to an actual solution.

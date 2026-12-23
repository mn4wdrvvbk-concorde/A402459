# No ternary square of the form $1^a0^b1^a0^s$ with $a,b>0$

Let $a,b\ge 1$ and $s\ge0$. The ternary word $1^a0^b1^a0^s$, read from left to right with the most significant digit first, cannot represent a square. Exponents on the digits denote repetitions. This applies to both odd and even lengths and does not use a hypothesis on the incremented number.

For example, the word $11011_3$ represents $112=4(3^3+1)$. The theorem also covers the same two runs separated by any larger positive gap, with any number of zeros appended. The positive gap matters. The word $11_3=4$ is a square.

The formal statement is [EqualRuns.no_equal_runs](TwoEqualRuns.lean). It uses the canonical Lean digit list, so the final zeros come first in the formal statement.

## Argument

The number is $3^s R_a(3^k+1)$ with $k=a+b>a$ and $R_a=(3^a-1)/2$. The factor after $3^s$ is 1 modulo 3, so it would itself have to be a square. Set $g=\gcd(a,k)$.

**Odd $a/g$.** Here $\gcd(a,2k)=g$. Any common divisor of $R_a$ and $3^k+1$ divides $3^g-1$ and therefore divides 2. Removing the common divisor leaves two coprime factors whose product is a square. This makes $3^k+1$ a square or twice a square. The second possibility is impossible modulo 3. In the first, $(r-1)(r+1)=3^k$ would require two powers of 3 differing by 2, forcing $k=1$.

**Even $a/g$.** Now $k/g$ is odd. Write

$$
3^k+1=(3^g+1)Q,\qquad R_a=(3^g+1)R.
$$

The first quotient is an alternating sum of an odd number of odd terms, so it is odd. The second is integral since $2g$ divides $a$ and $3^g-1$ is even. For $d=\gcd(Q,R)$, the product $(3^g+1)d$ divides both $3^{2a}-1$ and $3^{2k}-1$, and hence divides $3^{2g}-1$. This gives $d\mid3^g-1$, so $d\mid2$ as above. Oddness of $Q$ forces $d=1$.

It follows that $Q=z^2$. Put $B=3^g$ and $X=3^{(k-g)/2}$. Then

$$
(B+1)z^2-BX^2=1.
$$

The proof in Lean uses descent. All positive solutions are obtained from $(1,1)$ by iterating

$$
(z,X)\longmapsto ((2B+1)z+2BX,\ 2(B+1)z+(2B+1)X).
$$

For $z>1$ let $h=X-z$ and $w=z-2Bh$. Multiplying out gives $zw=Bh^2+1$. The inverse step $(w,h-w)$ has positive entries and smaller first entry. This proves exhaustiveness. At index $n$, starting at zero, the second coordinate is $2n+1$ modulo 3. Since $3\mid X$, the index is $3i+1$. The identity for tripling the corresponding odd exponent gives

$$
X=v(3+4Bv^2),
$$

where $v$ is the second coordinate at index $i$. The last factor exceeds 3 and is divisible by 3 exactly once. For $g=1$ its quotient by 3 is $1+4v^2$, nonzero modulo 3. For $g>1$ the quotient is 1 modulo 3. It cannot divide a power of 3.

## Verification and context

The [single Lean file](TwoEqualRuns.lean) imports Mathlib. In a Lean 4.33.1 project with the matching Mathlib cache, run `lake env lean /absolute/path/to/TwoEqualRuns.lean`. The [audit](audit.log) records the exact signature and the three axioms reported by Lean. The proof does not invoke an external Diophantine theorem. For a shorter paper argument, $Q$ is the repunit with negative base $-3^g$ and odd exponent $k/g>1$. The square case of Ljunggren's theorem also excludes it, as stated in [Lemma 4 of this paper in Integers](https://math.colgate.edu/~integers/m34/m34.pdf#page=4).

Related descent and triplication arguments for other digit patterns appear in [arihantbansal's Left to Solve note of 16 December](https://lefttosolve.com/p/oeis-a402459/agent.txt). No priority claim is made.

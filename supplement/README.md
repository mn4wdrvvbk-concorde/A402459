# Supplement to the [research note](../README.md)

## 1. A longer lower bound for sixty residue classes

Suppose there are nine interior zeros and the row belongs to the group with $X_0=0$ in [the class audit](../base/calcul/bound.py). Then **the length after stripping all trailing zeros exceeds $10^{137165}$**. The following proof needs the row restrictions and one standalone [integer computation](cyclotomie.cjs).

Let $D=2^{17}3^{11}5^8 7^4$ and $B=3^D$. The actual positions satisfy

$$
(L,S,J_1,\ldots,J_9)=(a,b,j_1,\ldots,j_9)+D(k_0,k_1,\ldots,k_{10}).
$$

On these rows, $a$ is 1 or 5, the smallest signed coordinate $r$ satisfies $r\ge-8$ and $a-r\le9$, and

$$
3^a=3^b+2\sum_{s=1}^9 3^{j_s}.
$$

In particular $a>b$. All $k_i$ are nonnegative, and $k_0\ge k_i\ge k_1$ since $S<J_s<L$ and the signed coordinates lie in an interval shorter than $D$. They cannot all be equal because $X>0$. Define

$$
U=3^{b-r}(k_0-k_1)+2\sum_{s=1}^9 3^{j_s-r}(k_0-k_{s+1}).
$$

Then $0<U\le3^9(k_0-k_1)$. Expanding $B^{k_i}$ to first order at 1 gives

$$
2\cdot3^8 x^2\equiv (B-1)3^{8+r}U\pmod{(B-1)^2}.
$$

If $q\ge5$ is a prime with $e=v_q(B-1)$ odd, the congruence first gives $q^e\mid x^2$. The valuation of a square is even, so $q^{e+1}\mid x^2$. As $e+1\le 2e$, the same congruence now forces $q\mid U$.

### A first product of primes

For each $v\mid D$, examine $q=v+1\ge5$. A unit of exact order $v$ proves that $q$ is prime by the bound on the number of units. Only the known prime divisors of $v$ are needed to check the order. The program tries bases below 60 and retains successful primes dividing $3^D-1$ exactly once. It finds 1,703 distinct primes. Write $P$ for their product and $F(d)$ for the product of those with $\operatorname{ord}_q(3)=d$, using 1 for an empty product. The [first bound](../base/calcul/bound.py) uses $P$ alone.

### Additional primes by order

Take $d\mid D$ and discard powers of two, $4\cdot5^j$ and $6\cdot7^j$ for $j\ge0$. Every prime $q$ dividing $\Phi_d(3)$ then has order exactly $d$ and is coprime to $D$. Indeed, if $d=nq^j$ with $q\nmid n$, the order is $n$ by separability of $T^n-1$ modulo $q$ and the identity

$$
\Phi_{nq^j}(T)\equiv\Phi_n(T)^{\varphi(q^j)}\pmod q.
$$

The orders of 3 modulo 2, 5 and 7 are 1, 4 and 6 respectively, and 3 cannot divide $3^D-1$. Our discarded indices cover all these exceptions. Thus $q$ occurs in only one cyclotomic factor of $3^D-1$ and its valuation there equals $v_q(B-1)$.

For an auxiliary prime $11\le\ell\le139$ with $3^d\not\equiv1\pmod\ell$, the following Legendre symbol tests whether $\Phi_d(3)/F(d)$ is a nonsquare modulo $\ell$.

$$
\left(\frac{F(d)\prod_{u\mid\operatorname{rad}(d)}(3^{d/u}-1)}{\ell}\right).
$$

This follows by Möbius inversion since the character of a nonzero element equals that of its inverse. A value of $-1$ proves the existence of a prime $q(d)$ of odd valuation outside $P$. The program finds such a test for 9,680 indices. The primes are distinct because their orders are distinct.

Write $q(d)=kd+1$. Try $1\le k\le1024$ in order. Discard a candidate if it divides $F(d)$, if it has a proper small prime divisor or if the order test fails. The first undiscarded candidate, or $1025d+1$ if none survives, is a lower bound $m(d)$ for $q(d)$. No primality assertion about $m(d)$ is needed. It follows that

$$
L-S>D(k_0-k_1)\ge\frac{DU}{3^9}\ge\frac{DP}{3^9}\prod_d m(d)>10^{137165}.
$$

Run `node supplement/cyclotomie.cjs` from the repository root. The program uses integer arithmetic and checks the final strict inequality directly. Its expected output is `1703 9680 31494028104083108316`, with the final field giving the first twenty decimal digits of the integer part of the bound.

### A weaker bound without enumeration

This applies [Peng's square-root truncation argument, Note 47, Theorem 3 and formula (7)](https://gist.github.com/Magicalliuning/4df0f3c9f13dc8fe56c97d368df652d2#file-note47-md). We include an elementary estimate for the small degrees here. Put $s=\operatorname{rad}(d)$ and $Z=3^{d/s}$. For an admissible $d$ with $d/s\ge64$, $s>2$ divides 210 and $\Phi_s$ has degree $2m\le48$. We show $\Phi_d(3)=\Phi_s(Z)$ is not a square.

The analytic branch $F(T)=\sqrt{\Phi_s(T)}$ with $F(0)=1$ exists in the open unit disk. The coefficient $c_j$ has valuation $-j-v_2(j!)$ for $j\ge1$. In the binomial expansion in powers of $\Phi_s(T)-1$, the term of index $j$ alone attains this valuation because the linear coefficient is $\pm1$. All denominators are powers of two. By reciprocity of the polynomial, the truncated expression $\sum_{j=0}^m c_j Z^{m-j}$ has distance at least $4^{-m}$ from any integer, since its last term has strictly largest denominator. On the circle of radius $1/2$ one has $|F|\le(3/2)^m$. Cauchy's estimate bounds the omitted tail in $Z^m F(1/Z)$ by $2\cdot3^m/(Z-2)<4^{-m}$.

Each such $d$ therefore supplies a prime of odd valuation greater than $d$. The product of all 9,720 divisors of $D$ is $D^{4860}$. At most $7\cdot5\cdot4\cdot4=560$ have $d/s<64$, and each is below $10^5$. After dropping them, the three exceptional forms cost at most 29 more factors, each at most $D$. Thus $U>D^{4831}/10^{2800}$ and $L-S>10^{90452}$.

## 2. Checking the last thirty binary ranks for twelve ones

The input at rank 290 is justified by the [weight-twelve argument](../base/douze/Preuve.md). The [standalone program](douze.cjs) reconstructs the 262 rows using differences of two squares after scaling by $3^{24}$, then splits ternary powers into triples. It checks the SHA-256 digest and, when passed the input table, compares its actual rows as well. This reconstruction serves to identify the input. The necessity of the rows comes from the preceding sieves.

Put $D(j)=2^j3^{25}5^5 7^3$. For each modulus $q$ in the compressed list at rank $j$ the code checks $q\equiv1\pmod8$ and $3^{D(j)}\equiv-1\pmod q$. A lift adds either zero or $D(j)$ to each position. This changes only the signs of the corresponding terms modulo $q$. Multiply all terms by $3^c$ for an even $c$ clearing negative exponents. If $A_i$ are the resulting signed terms and $A_0$ is the leading term, the two expressions to test are

$$
\sum_i A_i\equiv3^c x^2,\qquad
2\sum_i A_i+3A_0-3^c\equiv2\cdot3^c y^2\pmod q.
$$

The Jacobi symbol of 2 is 1 for these moduli. Neither expression can have symbol $-1$. Equal nondominant residues can be permuted. Only positions equal at the current stage are grouped for the next sign choice.

Each block introduces nonzero deviations for the first time in its specified interval. After that interval the program follows only their descendants until none remain. Every departure before rank 320 belongs to exactly one block.

| Rank of first departure | Last tested rank | Lifts examined | Unresolved |
|---|---:|---:|---:|
| 290–294 | 296 | 5,145,090 | 0 |
| 295–303 | 305 | 8,036,182 | 0 |
| 304–311 | 315 | 11,426,240 | 0 |
| 312–319 | 322 | 11,623,520 | 0 |
| **Total** | | **36,231,032** | **0** |

The separate C++ calculation groups the first departures into 290–299, 300–309 and 310–319. Its logs count unchanged rows as well. Both methods certify rank 320. They make no claim at rank 321 or 322.

## 3. A constraint on the two outer gaps

For an odd-length ternary square containing only 0 and 1 and at least six ones, let $g_1$ and $g_2$ be the differences between the two highest and two lowest one-positions respectively. If the span of the ones is $2N$, then $g_1+g_2\le N-1$.

After dividing by $3^S$, the square is $T^2$ with outer exponents 0 and $2N$. Write $e$ for the second lowest exponent and $b$ for the second highest. Then $3^N<T<2\cdot3^N$ and $T\equiv\pm1\pmod{3^e}$ because 3 cannot divide both $T-1$ and $T+1$. This forces $e\le N$. Put $T=3^N+u$. The value $u=1$ gives a digit 2 and $u=2$ gives exactly five ones since $N\ge3$. Thus $u\ge3^e-1$ for $e\ge2$ and $u\ge4$ for $e=1$. In either case

$$
3^{N+e+1}/2<2\cdot3^N u+u^2=T^2-3^{2N}<3^{b+1}/2.
$$

So $b\ge N+e+1$ and $g_1+g_2=2N-b+e\le N-1$. Equality occurs for $262^2=(10111011101)_3$. Incrementing the digits gives 157,217, strictly between $396^2$ and $397^2$, so this is only an example of sharpness for the first square.


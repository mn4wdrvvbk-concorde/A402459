# A402459 — two runs of ones at odd length

**Claim.** Suppose a positive integer square has a ternary expansion consisting of exactly two runs of ones separated by zeros, with no digit 2. If its length $L$ is odd and the integer obtained by increasing every digit by one is also a square, then $L>10^{100}$.

This is a computer-assisted partial result. The argument below proves a necessary condition at arbitrary length. It leaves even lengths, additional runs, and the surviving residue classes open. It has not been formalized in Lean.

## Arithmetic

Write the original square from the most significant digit as $X=(1^a0^b1^c0^s)_3$, with $a,b,c>0$ and $s\ge 0$. The exponents denote repetitions. Put $B=X+(3^L-1)/2$. If $s=0$, then $B\equiv 2\bmod 3$, impossible for a square. Thus $s=v_3(X)$ is positive and even. The integer $A=X/3^s$ is a square, $L=a+b+c+s$ and $a+b+c$ is odd.

Summing the two runs gives

$$
\begin{aligned}
2A &= 3^{a+b+c}-3^{b+c}+3^c-1,\\
2B &= 2\cdot 3^L-3^{L-a}+3^{L-a-b}-3^{L-a-b-c}-1.
\end{aligned}
$$

For any $q$ such that $3^N\equiv1\bmod q$, these two right-hand sides depend only on $a,b,c,L$ modulo $N$. A negative difference of representatives can be increased by a multiple of $N$. Both expressions must belong to $\{2t^2\bmod q:0\le t<q\}$. This test also works for even $q$ because it uses no modular division.

## Congruence certificate

The program [check.js](check.js) proves that $(a,b,c,L)$ reduces to one of the following six patterns modulo the same integer $D$. A star allows any odd residue.

| $a$ | $b$ | $c$ | $L$ |
| ---: | ---: | ---: | ---: |
| 0 | $\ast$ | 0 | 1 |
| 0 | $\ast$ | 0 | 5 |
| 0 | $-1$ | 2 | 3 |
| 0 | $-1$ | 2 | $-1$ |
| 0 | 3 | 2 | 3 |
| 2 | $-1$ | 2 | 1 |

The exact modulus, in decimal, is

```
39036078573019325140752850284429148148065149716277940782957096196082141740090055683351991076098682000
```

At every period $N$ we take the largest eligible power $q$ of each prime other than 3 up to a size limit. We can omit a test if $3^{N_0}\equiv1\bmod q$ for the preceding period $N_0$, since omitting tests can only enlarge the candidate set. The size limit is $500\,000$ for $N\le5040\cdot193$ and $2\,000\,000$ above that threshold.

**Initial enumeration.** Start with every quadruple modulo 4 satisfying the two oddness conditions. Lift each remaining quadruple by enumerating every compatible residue at the next period. The two square tests leave the following counts.

| Period | Surviving quadruples |
| ---: | ---: |
| 4 | 4 |
| 12 | 25 |
| 24 | 94 |
| 72 | 578 |
| 360 | 562 |
| 720 | 1,110 |
| 1,440 | 4,875 |
| 10,080 | 15,152 |

All final quadruples reduce to the six patterns modulo $M=5040$.

**Independent extensions.** For each multiplier $k$ listed at the end of the program, start from all six patterns modulo $M$ and test their lifts to $N=Mk$. These extensions are independent of one another.

- For the first two patterns, lift $a,c$ through multiples of $M$. If $a=c=0\bmod N$, the two expressions simplify to $0$ and $3^L-1$ modulo every test modulus. Testing $b=1$ suffices since the desired pattern also allows every odd $b$.
- Otherwise start with $b=1\bmod 2$. At each test of order $d=\operatorname{ord}_q(3)$, replace the current period $r$ for $b$ by $\operatorname{lcm}(r,d)$. Enumerate every lift of every surviving $b$ to that period and filter on $2A$. All these periods divide $N$. Finally lift to $N$ and test $2B$ for both possible base classes of $L$.
- For the last four patterns all coordinates are fixed modulo $M$, so ordinary nested loops cover all their lifts. When testing $2B$ one need only examine quadruples outside the six patterns modulo $N$.

Each extension has zero exceptions. The six patterns are distinct already modulo $M$, so the same pattern must hold for every $N$. Taking the least common multiple of the periods gives the asserted $D$ even when the multipliers share prime factors.

## From residues to a length bound

For the first two patterns, $a,c\ge D$, $b\ge1$ and $s\ge2$ give $L\ge 2D+3$. For rows three and four the same bound follows from $a\ge D$, $b\ge D-1$, $c\ge2$ and $s\ge2$. Row five gives $L\ge D+7$ and $L\equiv3\bmod D$, hence $L\ge2D+3$.

The last row must have $a\ne c$ by the [equal-run theorem](../equal/README.md). In particular one run has length at least $D+2$, the other at least 2, and $b\ge D-1$. An elementary argument also suffices to exclude the short case $a=c=2$. Then $A=4(3^{b+2}+1)$, so $(r-1)(r+1)=3^{b+2}$ for an integer $r$. The only two powers of 3 differing by 2 are 1 and 3, contradicting $b\ge1$.

Thus $L\ge2D+3>10^{100}$.

## Reproduction and scope

Run `node check.js` from this directory. The script uses no packages or network access. The first eight lines give the initial counts. Every subsequent lift line lists the multiplier, the number of modular tests and the number of exceptions. The program stops on a nonzero exception count. The last line prints $D$ and $2D+3$. [check.log](check.log) records the local run with Node.js 24.24.0.

Each modular product and square is below $2\cdot(2\,000\,000)^2<2^{53}$, all table indices are integers, and the large least common multiple and final bound use `BigInt`. The replay checks the finite enumeration. The arithmetic argument that it covers all positive run lengths is given above.

The source is [OEIS A402459](https://oeis.org/A402459). The modular lifting technique builds on [@arihantbansal's Left to Solve notes](https://lefttosolve.com/p/oeis-a402459/agent.txt), particularly note 2874958 on interior zeros. This case allows the gap and both run lengths to vary independently. The [general problem](https://lefttosolve.com/p/oeis-a402459) remains open.

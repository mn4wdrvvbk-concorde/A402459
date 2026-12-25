# Audit of the small carry intervals and a terminal ternary test

The checks below concern [check.py](../intervals/check.py) and the additional [digit_gap.py](digit_gap.py). They are independent of any separate extension of the interval search.

## Why the interval calculation is exhaustive when it returns True

For a candidate of length $L$, put $n=\lfloor L/2\rfloor$, $T=3^n$, $M=(3^L-1)/2$. The legal first square $x^2$ satisfies $3^{L-1}\le x^2\le M$, and the second square is $y^2=x^2+M$. Write $s=y-x$, $t=y+x$, so $st=M$ with $0<s<t$ and $t-s$ even. For odd length $u=x-T\ge0$. For even length $u=T-y>0$ since $y^2\le2M=T^2-1$. In both cases the ordinary carry $c=\lfloor u^2/T\rfloor$ is less than $k$ precisely when $u\le U=\lfloor\sqrt{kT-1}\rfloor$.

For odd length put $Z=\sqrt{5/2}\,T$. Then $y^2=Z^2+2Tu+u^2-1/2$. Consequently $Z-1<y\le Z+u$ and $|y-\lfloor Z\rfloor|\le u+1$. Thus $s,t$ are within $3U+2$ of $\lfloor Z\rfloor-T,\lfloor Z\rfloor+T$ respectively.

For even length put $Z=T/\sqrt2$. Then $x^2=Z^2-2Tu+u^2+1/2$. Since $0<u<T$ and $x\ge T/\sqrt3$, we get
$$
 |x-Z|\le (2Tu+1/2)/(x+Z)<2u+1.
$$
It follows that $s,t$ are within $3U+2$ of $T-\lfloor Z\rfloor,T+\lfloor Z\rfloor$. The centers in the script use the identity $\lfloor\sqrt v\rfloor=\lfloor\sqrt{\lfloor v\rfloor}\rfloor$ for $v\ge0$.

The input list $F$ must consist of primes, with repetitions allowed, and its product must divide $M$. A list containing only some of the prime factors suffices. Assign each occurrence to the $s$ or $t$ side while maintaining that the assigned products $a,b$ divide $s,t$ respectively. Such an assignment exists because the number of occurrences of each prime is at most the sum of its two valuations. Along this path the side chosen by the program lies in its computed inclusive interval of multiples and has multiplier at least one. Integer ceiling and floor remain correct even with a negative lower endpoint. Depending on the interval size, the script tests all those multiples or continues branching. Returning False on exhaustion of the input list or the visit budget makes no exclusion. If a valid candidate reaches a tested multiple, sorting the two factors, the parity check and the root formulas recover its original $x,y$. The final assertion would fail. A successful True therefore excludes the specified range.

For the exported inputs, $3^{2n}-1=(3^n-1)(3^n+1)$ gives the two lists for an even length. For odd length the single minus list at $L$ suffices. Removing one occurrence of 2 accounts for the denominator in $M$. The soundness check only needs divisibility of the product and primality of the listed factors, irrespective of how much of the source table is known. The latter is checked separately by [primes.py](../intervals/primes.py). The reviewed export has 720 lengths and 5439 distinct primes. The extraction script imports the project-specific tables module, which must be on the Python import path when reproducing the export.

## Enlarging a certified interval with a gap in the allowed digits

For even length the digits of $M-x^2$ belong to $\{0,1\}$ by digitwise complementation. Writing $u^2=cT+b$ with $0\le b<T$ gives
$$
 M-x^2=(2u-c-1)T+(T-1-b).
$$
Hence $A=2u-c-1$ is a legal ternary word. For odd length we have $x^2=T^2+(2u+c)T+b$, so $A=2u+c$ is legal provided $A<T$. The latter bound is checked in the calculation.

For every power of three $B$, no integer with digits in $\{0,1\}$ lies in either open interval
$$
 ((3B-1)/2,3B),\qquad ((7B-1)/2,4B).
$$
Indeed the greatest legal word below $3B$ consists entirely of ones. From $3B$ up to $4B$ only digits below $B$ can be added to $3B$, with sum at most $(B-1)/2$.

Assume $c<k$ has already been excluded. For any proposed larger threshold $K$, candidates with $k\le c<K$ have
$$
 u_{\min}=\lfloor\sqrt{kT-1}\rfloor+1\le u\le\lfloor\sqrt{KT-1}\rfloor=u_{\max}.
$$
The inclusive interval $[2u_{\min}-K,2u_{\max}+K]$ contains $A$ for either parity. If this entire interval lies strictly in one gap with upper endpoint at most $T$, the range $c<K$ is excluded.

Run `python3 -B digit_gap.py` after the primality check. Except at $L=823$, the script uses $B=3^{\lceil(n+r)/2\rceil}$, $k=3^r$ when $n+r$ is even and $k=2\cdot3^r$ otherwise, and $K=\lfloor9B^2/(4T)\rfloor$. Take $r=40$ except at $1424,1528,1588$ where $r=21,14,18$ respectively. At $823$ use the second gap with $B=3^{220}$, $k=\lfloor5\cdot3^{30}/4\rfloor$ and $K=4\cdot3^{29}-1$.

| Length or count | Threshold $K$ excluded strictly below |
|---|---:|
| 344 lengths | 27354747282878089802 |
| 332 lengths | 82064241848634269406 |
| 823 | 274521509459531 |
| 1424 | 70607384120 |
| 1528 | 10761680 |
| 1588 | 871696100 |

The other 40 lengths are inconclusive in this run. These figures concern the ordinary carry, before any normalization for odd lengths. They rely only on the indicated replay and make no claim of optimality.

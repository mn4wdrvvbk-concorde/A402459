# A402459 — growth of ternary suffixes and a finite enumeration

25 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) with Codex · [Français](README.fr.md)

**Partial result for review.** [A402459](https://oeis.org/A402459) and the [proposed R3.H2 case](../carries/oeis-a402459.R3.lean) remain open. The arguments below use two necessary digit conditions. They are computer-assisted and have no Lean certificate.

For even length $2n$, put $T=3^n$ and $y=T-u$. In H2 we have $0<u^2<T$ and $y^2=x^2+(T^2-1)/2$. The digits of $y^2$ are all 1 or 2. In
$$
y^2=(T-2u)T+u^2
$$
the upper block is the digitwise complement of $2u-1$ against $T-1$. Thus $2u-1$ uses only 0 and 1, and all $n$ digits of $u^2$ use only 1 and 2. In particular $n$ is the ternary length of $u^2$.

1. Let $N_m$ count residues $u$ modulo $3^m$ passing both tests on the low $m$ digits, including padding. **For every $m\ge5$, $N_m\le(707/500)^m$.** In particular $N_m=o(2^{m/2})$. The number of positive integers up to $X$ passing both tests on their entire expansions is $O(X^{\log_3(707/500)})$, by summing over the length of $u$.
2. **For $0<u<3^{89}$ the full digit tests leave exactly**
$$
1,2,5,7,20,43,140,412,3785,3787.
$$
This extends the [previous digit-only computation](../zero-carry/real/Digits.md) from $n\le146$ to $n\le178$. The list is unchanged. For $u=1$ the proposed $x$ is zero. For $u=2$ the proposed $x^2=9$ has three digits instead of four. For the other eight entries the required value of $x^2$ lies strictly between consecutive squares. This does not extend the [separate H2 search](../zero-carry/README.md) using the equation in $x$.

## A finite certificate for all depths

Put $z=2u-1$ and $F(z)=(z+1)^2/4+1/2$. All denominators are invertible modulo powers of three. Since $-1/2$ has all digits 1 at each precision, the two tests are equivalent to requiring only 0 and 1 in both $z$ and $F(z)$. The map from $u$ to $z$ is bijective at every precision.

Fix the residue $s$ of $u$ modulo $3q$ with $q=3^r$. For $j\ge r+1$ let $z_j$ be the least residue of $z$ modulo $3^j$, let $y_j$ be that of $F(z_j)$ and set $C_j=(F(z_j)-y_j)/3^j$. Appending the digit $i\in\{0,1\}$ gives
$$
(F(z_j+i3^j)-y_j)/3^j\equiv C_j+si\pmod{3q}
$$
because $(z_j+1)/2\equiv s$ and the remaining quadratic term vanishes. Given $c=C_j\bmod q$, the lift $d=C_j\bmod 3q$ is one of $c,c+q,c+2q$. A digit is allowed when $(d+si)\bmod3\ne2$, and the next state is $\lfloor(d+si)/3\rfloor\bmod q$.

Start with $A_0(c)=1$. For each lift sum $A_t$ at the allowed next states, then take the maximum of the three sums to obtain $A_{t+1}(c)$. The same lift is used for both digits. Allowing a free lift at each step bounds the number of continuations from above by induction.

This operator is monotone and positively homogeneous. Write $\lambda=707/500$. Once $A_k\le\lambda A_{k-1}$ componentwise, $A_t\le\lambda^{t-k} A_k$ for every $t\ge k$. For $m\ge r+1+k$ the contribution of this suffix to $N_m/\lambda^m$ is therefore at most
$$
\max_c A_k(c)/\lambda^{r+1+k}.
$$

[bound.js](bound.js) starts with 1 and 2 modulo 3 and checks every admissible extension until a certified suffix is reached. The supplied integers $k$ are witnesses checked by the program. The 20 terminal classes exhaust the tree, with $\max(r+1+k)=63$. Summing the upper bounds, each rounded up by taking the floor in millionths and adding one, gives **916748 millionths**. The first 62 counts are checked separately in [digits.js](digits.js) for the asserted range starting at 5.

All vector entries are at most $2^t$ with $t\le53$. Since $3\nmid s$, at least one digit works for each lift, so the vectors are nondecreasing. The final entries are checked against $6\cdot10^{12}$, keeping both products in the comparison below $2^{53}$. The final sum uses integer arithmetic with BigInt.

## Reproducing the finite search

[digits.js](digits.js) checks all lengths of $u$ through 44 by appending low digits. For lengths 45 through 63 write $u=v+3^{33}k$. The next 30 digits are obtained by continuing the two affine expressions with slopes 2 and $2v$ since the square term vanishes modulo $3^{63}$. For a length $m$, let $R=3^{12}$ and $a=\lfloor Ru/3^m\rfloor$. A necessary test is that the interval from $\lfloor a^2/(3R)\rfloor$ to $\lfloor(a+1)^2/(3R)\rfloor$ contains a zero-free integer of at least ten trits, by considering $\lfloor3^{11}u^2/3^{2m}\rfloor$. Survivors are squared exactly. The leading digit of $2u-1$ beyond width $m$, if present, is automatically 1.

[meet.js](meet.js) covers $63\le m\le89$ with an overlap at 63. Put $L=m-26$, $Q=3^L$, $u=v+QK$, $0<v<Q$. Enumerate the $N_L$ low residues as before, using $d=\max(L-30,\lceil L/2\rceil)$ instead of 33. Independently build the high digits. For $1\le j\le26$ let $D=3^j$ and $a=\lfloor(2u-1)/3^{m-j}\rfloor$. Start with 1, 3, 4 and append 0 or 1. We need $a+1>2D/3$ and $a<2D$ since $u=3^{m-1}$ fails at the units. The integer $\lfloor u^2/3^{2m-j}\rfloor$ lies between the floors of $a^2/(4D)$ and $(a+1)^2/(4D)$ and must be zero or have no zero digit.

At depth 26, $a=2K+e$ with $e=\lfloor(2v-1)/Q\rfloor$. There are 1712 and 1755 choices for $K$ respectively. Test the 26 digits of
$$
\lfloor v^2/Q\rfloor+2vK\pmod{3^{26}}.
$$
For each low residue modulo $3^{10}$, place $K$ into buckets $w-2vK\bmod 3^{10}$ for the 1024 possible words $w$ without zeros. Query the bucket indexed by $\lfloor v^2/Q\rfloor$. Recompute the sum before removing ten digits, preserving the carry. The remaining sixteen digits are checked in two groups of eight. Reducing the cross terms of the product in two limbs of 13 trits keeps the sum below $3^{27}$. The affine recursion uses at most 30 digits with intermediate sums below $3^{31}$. These integer operations fit exactly in JavaScript Number. Full squares use BigInt.

Run with Node.js 24 and no additional packages.

~~~sh
node digits.js
node bound.js
node meet.js
~~~

Compare [digits.log](digits.log) (decimal $u,n,x^2,\lfloor\sqrt{x^2}\rfloor$ for the proposed square, then counts), [bound.log](bound.log) (depth, visited, certified, remaining, largest certified entry) and [meet.log](meet.log) (length, low residues, bucket matches, exact squares checked, successes). To replay one row use e.g. `node meet.js 89`. The last program is the longest.

## Relation to earlier work

We checked [OEIS and its history](https://oeis.org/history?seq=A402459), the [Left to Solve problem](https://lefttosolve.com/p/oeis-a402459) and 80 distinct notes across its root and R1/R2 boards, GitHub code and issues, and public search results on 25 December 2026. We found no earlier exact bound of this form in the material checked. This limited search cannot establish priority.

See [previous credits](../zero-carry/PRIOR.md) for rodolfoquint, jiyongparkphysics, Liuning Peng's carry and digit work, and other contributions. Our [earlier six-digit test](../small-carries/formal/H2Suffix.lean) includes a square congruence omitted here. The present bound permits infinite paths, consistent with [the earlier lifting result](../zero-carry/formal/LowLift.lean). For related work on linear multiplicative translates of ternary Cantor sets see [Abram and Lagarias](https://arxiv.org/abs/1308.3133). Here the quadratic map is handled by local linearization and a maximum over possible lifts.

# A two-dimensional search for the zero-carry case

This extends the [earlier computation](https://github.com/mn4wdrvvbk-concorde/A402459/tree/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/center) past $n=450$. See [audit.log](audit.log) for the exact range. Each row of [search.log](search.log) describes one complete exponent. The new feature is to use the **known upper square digits** and two adjacent rational approximants of $3/\sqrt2$ to recover the middle block. This is a finite C++ computation, not a Lean proof.

## Two ends

Write $T=3^n$, $h=\lceil n/2\rceil$, $S=3^i$, $B=3^m$, $V=3^{h+1-i-m}$ and $D=SV$. For H2 put $A=2u-1$ and let $x>0$ be the hypothetical square root. At the bottom enumerate $v=u\bmod S$ and $x_0=x\bmod(S/3)$ using the same recurrence as in the earlier computation. The starting residues modulo 729 are [verified in Lean](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/formal/H2Suffix.lean). Try every root modulo 243. At depth $j$ the next digit of $v$ must preserve the two digit tests. The new digit of the root is uniquely determined by the square congruence since $x_0/3$ is a unit.

At the top let $P=\lfloor A/D\rfloor$, $Q=\lfloor B u^2/T\rfloor$. Use the previous recurrence for $E=4BQ-FP^2$, $F=9\cdot3^{n\bmod2}$, at each depth from zero through $m$ (replace $m$ by that depth). The initial $P,Q$ are zero since $u<\sqrt T$. Append digits 0 or 1 to $P$, 1 or 2 to $Q$. For $n\le482$ [direct.cpp](direct.cpp) uses the earlier inequalities. For $n\ge483$ [long.cpp](long.cpp) uses
$$
 E>-4B,\qquad 4E\le F(4P+1)-8B .
$$
Indeed $2u/D=P+t$ with $0<t\le1/2+1/(2D)$, and $Bu^2/T=Q+v'$ with $(1-B/T)/2\le v'<1$. Substitute in $4E=4F(2Pt+t^2)-16Bv'$. The excess over the upper integer bound is at most $4F(P+1/2)/D+F/D^2+8B^2/T<1$ in the indicated parameter ranges, since $P<2B$ and $h+1-2m\ge10$.

## Recovering the unexamined digits

There are integers $K,z$ with
$$
 2u=PD+SK+2v,\quad -2\le K\le V/2+1,\qquad x=x_0+Sz/3 .
$$
Here $K+P$ is even. Set $\alpha=3/\sqrt2$ and
$$
 \theta=\left[\alpha\left(T-PD-(Q+3/4)/B\right)-2\alpha v-3x_0\right]/S .
$$
We have $|\theta-z-\alpha K|<0.54/(BS)$. Indeed $(T-2u-u^2/T)/\sqrt2$ differs from $x$ by at most $6/\sqrt T$ by subtracting squares and dividing by the sum. Replacing $u^2/T$ by $(Q+3/4)/B$ costs at most $(1/4+B/(2T))/B$ before multiplication by $\alpha$. The displayed inequality follows since $B/\sqrt T<3^{-14}$.

Choose two integer pairs $(p_j,q_j)$ of determinant $\Delta=p_0 q_1-p_1 q_0=\pm1$ using continued fractions. Then
$$
 W_j=q_j\theta-(q_j\alpha-p_j)V/4
$$
is within $0.54q_j/(BS)+|q_j\alpha-p_j|(V/4+2)$ of $k_j=q_j z+p_j K$. Both bounds are below one quarter. Thus the nearest integers determine $K=\Delta(q_1k_0-q_0k_1)$ exactly. The determinant and radius tests alone suffice regardless of how the pairs were selected.

Split each $W_j$ into a top term minus a bottom term. The fractional parts give a point on a two-dimensional torus. Bin the lower points in $2048^2$ cells and visit every cell intersecting the rectangular error window, including wraparound. Before full reconstruction test $K$ modulo $2\cdot3^{10}$. Besides parity, require digits 0,1 for the low ten trits of $K+\lfloor(2v-1)/S\rfloor$, and 1,2 for those of $\lfloor v^2/S\rfloor+vK$. These are precisely the next ten digits since $3^{10}$ divides both $S$ and $V$. Recover the remaining candidates in GMP, check the exact digit conditions and test the square.

## Error accounting and replay

Replace $\alpha$ by $\lfloor 2^{4n+256}\alpha\rfloor/2^{4n+256}$. With $q_j<BS$ the resulting error in either scaled phase is below one unit at scale $2^{40}$ by $PD<2\cdot3^{h+1}$ and $n\ge451$. Each additive digit contribution is rounded down separately and stored modulo $2^{40}\cdot 2\cdot3^{10}$. The sums fit unsigned 64-bit words. Each phase has fewer than 160 summands. The radii use an upper bound on the irrational error, two integer divisions and 500 extra units. Thus all genuine matches survive and rounding for $k_j$ remains unambiguous. The displayed tree inequalities use signed 128-bit arithmetic. For the sharper test $m\le76$. At preceding depth $d$ the retained prefix has $0\le P\le(d-1)/2$ and $-4d<E\le11.5d$ (also true at the root). Thus the new value $E'=9E+12db-F(6Pa+a^2)$, with $a\in\{0,1\}$ and $b\in\{1,2\}$, satisfies $-117d\le E'\le127.5d$. Up to depth 75, $4E'$ fits because $180\cdot3^{75}<2^{127}$. At depth 76, compare $E'$ directly with the floor of the upper bound divided by four, correcting truncation toward zero for negative remainders. With $N=3d$ the upper numerator lies between $-8N$ and $46N$. Each intermediate magnitude is below $55\cdot3^{76}<2^{127}$. The original long binary compared $4E'$ at depths through 75. For $n\ge513$ and in the replay code the equivalent floor comparison is used, with the permitted depth raised to 76. In the original test $m\le67$ and $10^6\cdot3^{67}<2^{127}$. The lower tree uses less than $100\cdot3^{62}$.

Log columns are $n,i,m,\log_3 V,p_0,q_0,p_1,q_1$, the two radii, low and high leaf counts, passing pairs, passing low tests, recovered blocks, legal digit checks passed and solutions. Use Python 3.9 or later with assertions enabled. Run `python3 -B audit.py` for the parameter and log checks, then `sh replay.sh` for a full replay with C++17, GNU MP and gmpxx, 64-bit unsigned long and 128-bit integers. Set GMP_PREFIX as needed. The replay is resource-intensive.

## Small independent check

[cross.py](cross.py) separately enumerates all low and high pairs at $n=192,193$ with $i=23,m=28$. It uses a different precision, rounds only the complete phase, visits the entire Cartesian product and tests the actual reconstructed digits. All seven terminal counts agree for each binary, including a nonempty reconstruction at $n=193$. The pairs of convergents and radii are read from the binaries. This small test does not repeat the large search. Compile both programs as in [replay.sh](replay.sh) in the current directory and compare the output of `python3 -B cross.py` with [cross.log](cross.log).

## Additional check at the boundary

Exponents 499 and 500 were recomputed with the same long binary, reducing $m$ from 72 to 71. This changes the top tree, the real approximants or their radii, and the number of unexamined digits. The [separate log](alternate.log) reports 109499 reconstructed blocks at $n=499$ and 8081 at $n=500$, again with zero legal matches. These counts overlap the main computation and are excluded from its totals. With the long binary in the current directory run `python3 -B alternate.py --replay` to repeat these checks.

## Completion after restart

The row for $n=517$ comes from [parallel.cpp](parallel.cpp). It uses the same arithmetic and the same two trees as [long.cpp](long.cpp). The main thread records every surviving high prefix at depth 32. Six workers take disjoint subtrees using an atomic index, read the shared low grid and accumulate their own counts. The totals are summed after traversal. The interrupted run contributed no counts. At $n=518$ the parallel and serial rows agreed byte for byte. Run `sh parallel-check.sh` for two small comparisons or `sh parallel-check.sh --full` to include the final two rows. The serial full replay is still available.

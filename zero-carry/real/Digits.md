# The digit tests alone through n = 146

This reuses the [previous enumeration](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h2/README.md) at depth 74 instead of 54. It does not impose a second square, a low root congruence, or $10u<T$.

For $1\le n\le146$, $0<u^2<3^n$, if $2u-1$ uses only digits 0 and 1 while the $n$ ternary digits of $u^2$ are all 1 or 2, the complete list of possible $u$ is
$$
1,2,5,7,20,43,140,412,3785,3787.
$$
The corresponding $n$ is the ternary length of $u^2$ and is at most 15.

At depth $j$ keep $v=u\bmod d$, $d=3^j$, $q=\lfloor v^2/d\rfloor$, $r=\lfloor(2v-1)/d\rfloor$. Both low digit tests have passed. The units give the two starting nodes $v=1,2$. When adding $td$ to $v$ for $t=0,1,2$, the new digits of the affine word and the square are $r+2t$ and $q+2tv$ modulo 3. Check these and update the quotients by ordinary division. The affine carry is always zero or one. At any depth with $r=0$, a node passes exactly when all remaining digits of $q$ are nonzero. Duplicates are removed. A genuine pair is visited at the width of $2u-1$, which is at most 74 since $u<3^{73}$, and at most $n$ since $2u-1\le u^2$. No unexamined leading zero is required in the square. Intermediate unsigned quantities in the recurrence are below $9\cdot3^{73}<2^{128}$.

The [log](digits.log) includes the counts at all depths and all reported nodes. The independent [Python check](check_runs.py) enumerates lengths through 84, and verifies the bounds on runs and counts for each success. Reproduce the larger test with

```sh
c++ -std=c++17 -O3 search.cpp -o search
./search 74 > replay.log
cmp digits.log replay.log
```

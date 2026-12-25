# A finite interval test for both parities

For $L$ ternary places use $n=\lfloor L/2\rfloor$, $T=3^n$, $M=(3^L-1)/2$. For a solution, $s=y-x$, $t=y+x$ are positive with $st=M$. The carry is $c=\lfloor u^2/T\rfloor$, with $u=T-y$ at even lengths and $u=x-T$ at odd lengths.

## Inputs

[data.txt](data.txt) covers even lengths 632 through 1800 and odd lengths 631 through 899. [earlier.txt](earlier.txt) covers 2 through 630. Each line gives $L$ and a list of known prime factors of $M$ with multiplicities. A list need not be complete. These are arithmetic data derived from the [Cunningham Project, tables 3− and 3+](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt). No correctness assumption about that source is needed. The scripts check divisibility of the product or equality when required, and [primes.py](primes.py) uses PARI/GP isprime on all 5439 distinct entries. Its log shows cumulative verified counts. For a fresh check set GP to the path to the gp executable if needed. Run with Python assertions enabled.

## Basic test

See the [independent derivation](../rigidity/IntervalAudit.md) and [Lean inequalities](../formal/Window.lean). If $c<k$, take $U=\lfloor\sqrt{kT-1}\rfloor$. For even $L$, $s,t$ are within $3U+2$ of $T\mp\lfloor T/\sqrt2\rfloor$. For odd $L$, the centers are $\lfloor T\sqrt{5/2}\rfloor\mp T$. Assign factors one at a time to $s$ or $t$. If $a\mid s$, $b\mid t$ and $abp\mid M$ with $p$ prime, then $ap\mid s$ or $bp\mid t$. This also handles repeated factors.

[check.py](check.py) visits both branches until one interval contains few enough multiples of the assigned product. It then tests all these multiples for divisibility, parity, length and carry. Encountering a possible pair aborts the positive claim. A budget cutoff or insufficient factors yields no conclusion and the program may try a smaller range. In [check.log](check.log) the columns are length, verified exclusive carry threshold (0 for inconclusive), nodes and trial multiples in the last attempt. Earlier failed attempts are discarded.

## Wider intervals for 1424, 1528 and 1588

[more.py](more.py) takes $k=3^{40}$ at these three even lengths. Set $Y=T-U$, $X=\lfloor\sqrt{Y^2-M}\rfloor$ and $Z=\lfloor\sqrt{T^2-M}\rfloor$. Since $t=y+\sqrt{y^2-M}$ increases with $y$ and $s=M/t$ decreases, we have
$$
 T-Z-1\le s\le Y-X,\qquad Y+X\le t\le T+Z.
$$
Both factors are even. At each node use the shorter of the progressions of possible multiples. Split again unless that progression has at most two terms or the known factors are exhausted. The output columns are length, first term, step and count.

For any tested multiple $v$ dividing $M$, $3\nmid v$ and
$$
 x^2=((M/v-v)/2)^2\equiv ((2v^2+1)/(4v))^2\pmod{3^{20}}.
$$
Let $B=3^{10}$. For a unit $r$ the right side $f(r+jB)$ equals $f(r)+j(f(r+B)-f(r))$ modulo $B^2$. This follows by expanding the polynomial and using $(r+jB)^{-1}=r^{-1}-jBr^{-2}$ modulo $B^2$. The [C++ loop](more.cpp) tests the two ten-trit chunks using that identity, then checks divisibility and all digits with GMP. The index is below $2^{32}$ and the reduced start and step are below $3^{20}<2^{32}$, so the progression calculation fits in 64 unsigned bits. [more.log](more.log) lists length, rows, visited multiples, suffix survivors and hits. Visits can overlap. The generator and the output totals are checked separately.

## Replay

Run `python3 -B primes.py` and `python3 -B check.py`, comparing with the corresponding logs. Run `sh more.sh`, then `python3 -B more.py > more.in` and `./more < more.in`, comparing against more.log. The last run is much longer. Counts alone cannot validate the full numerical exclusion. See also the independent [gap calculation](../rigidity/digit_gap.py).

For the three extra even lengths $n$ is even. Set $B=3^{(n+40)/2}$ and $K=\lfloor 9B^2/(4T)\rfloor$. For $3^{40}\le c<K$, we have $B\le u\le\lfloor\sqrt{KT-1}\rfloor$, so $(3B-1)/2<2u-c-1<3B$. This is a forbidden gap for a ternary integer with no 2. [validate.py](validate.py) checks these inequalities and the count of visits. Together with [digit_gap.py](../rigidity/digit_gap.py) this gives the same uniform exclusive bound $\lfloor9\cdot3^{40}/4\rfloor$ on all successful even rows.

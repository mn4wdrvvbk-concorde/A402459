# Four selected odd lengths with carries at most 19

This is a finite extension of the [two-approximation calculation](../../small-carries/center/README.md) for odd lengths. It concerns selected lengths only. We retain its notation and its hypotheses, including the scaled carry bound. The depth-six bottom and depth-16 top tests from [residue.py](../../small-carries/center/residue.py) leave exactly the following inputs among $3\le c\le19$.

| Length | $n$ | Carries | $i$ | $m$ | $r$ | Program |
|---:|---:|:---|---:|---:|---:|:---|
| 731 | 365 | 7, 9, 12, 13, 15 | 40 | 66 | 78 | small_odd |
| 733 | 366 | 3, 4 | 40 | 66 | 78 | dual_odd |
| 739 | 369 | 7, 9, 12, 13, 15 | 40 | 64 | 82 | fast |
| 751 | 375 | 7, 9, 12, 13, 15 | 40 | 66 | 83 | fast |

The first two programs are byte-identical to their session 8 sources. The other program changes the approximation and the lookup table as described below. All rows use only one thread.

## Centering the quadratic term

Let $T=3^n$, $h=\lceil n/2\rceil$, $D=3^{h+1-m}$, $P=\lfloor (2u+c)/D\rfloor$, $H=\lfloor P/2\rfloor$, $U=HD$. Write $e=P-2H$ and $t=1+4e$. Put
$$
 U_* = U+tD/8 = PD/2+D/8.
$$
Since $0\le2u+c-PD<D/2$, we have $|u-U_*|\le D/8+c/2$. Only the quadratic term changes. The approximation is
$$
 Y_*=(5T+2u+3U_*^2/(5T))/\sqrt{10}.
$$
For $n\ge300$, $64\le m\le66$, $h+1-m\ge80$, and $c\le15$, this satisfies
$$
 |Y_*-y|<3^{-m}.
$$
Indeed $u<4\sqrt T$, $|u-U_*|<0.126D$, $D/\sqrt T\le3\sqrt3\,3^{-m}<5.2\cdot3^{-m}$. In the actual rows $m\ge 64$, so $u+U_*<8.001\sqrt T$. Using the earlier Taylor error bound $500/\sqrt T$ and $3/(5\sqrt{10})<0.19$, the total in units of $3^{-m}$ is bounded by
$$
 500\cdot3^{66-150}+0.19\cdot0.126\cdot 5.2\cdot8.001<1.
$$
Thus the old filter applies with $K=1$. The decomposition $u=U+3^i w+v$ and reconstruction of $w$ are unchanged.

The code writes $R=320T$ and uses the numerator $(5T+2U)R+3(8U+tD)^2$ over $R\sqrt{10}$ for the high part. Its coefficients in $H$ are $5TR+3t^2D^2$, $2RD+48tD^2$, $192D^2$. The low part uses the same rescaling. The preceding fixed-point error bounds apply with the same 20 units of slack since after division by $R$ all magnitudes are bounded as before and the bit sizes of $H$ and $H^2$ are unchanged.

## Looking up two keys together

Divide each circular 64-bit key space into $2^{11}$ equal cells. Sort the low pairs by the concatenated two cell indices. Each query interval has radius less than $2^{52}$, checked explicitly, so it intersects only the cells of its two endpoints, even across wraparound. Visit the Cartesian product of the endpoint cells without duplication. Both full circular distances are still checked before invoking the same exact reconstruction and digit tests.

## Reproduction and cross-checks

Run from this directory, with C++17, GNU MP and Python 3.9 or later. Set `GMP_PREFIX` to the GMP prefix if needed. The audit uses the adjacent session 8 publication tree.

```sh
sh run.sh build
for L in 731 733 739 751; do
  sh run.sh "$L" > "$L.replay"
  cmp "$L.log" "$L.replay"
done
python3 -B audit_odd.py
sh cross.sh
```

[make_fast.py](make_fast.py) regenerates [fast.cpp](fast.cpp) from the session 8 source. The [audit](audit_odd.py) checks residue coverage, exact arithmetic bounds for both approximants, all tree sizes against rows of the earlier computations with the same parity and parameters, and the final counts. The output columns are $c,n,i,m,r,q_1,R_1,q_2,R_2$ followed by the low and high leaf counts, matched pairs, recovered middle blocks, legal digit checks and exact solutions.

The [cross-check](cross.sh) uses $c=15$ for both accelerated lengths. It restores the original one-dimensional sorted queries while retaining the centered approximation. At every 127th low leaf and every 2003rd high leaf starting with the first, it also compares both keys to independently floored irrational expressions within seven units of the 64-bit scale. For a numerator $z$ and root residue $a$, set $J=2^{64}qz$. Compute $\lfloor J/\sqrt{10}\rfloor$ by integer square root of $\lfloor J^2/10\rfloor$, negating and subtracting one for negative $J$. Then subtract $2^{64}qaR$ and divide by $3^iR$ with flooring. The high numerator uses $8U+tD=(4P+1)D$ directly. Finally rerun both cases with the original uncentered program at $i=40,m=66$.

## Results

No recovered block passes all digit tests in any of the 17 rows. See [audit.log](audit.log) and [cross.log](cross.log). The two sorted replays reproduced their rows exactly, including all match counts. Both uncentered cross-checks likewise returned zero legal blocks.

| Length | Matches | Recovered | Legal |
|---:|---:|---:|---:|
| [731](731.log) | 225349 | 62755 | 0 |
| [733](733.log) | 43929 | 3888 | 0 |
| [739](739.log) | 1502744 | 290407 | 0 |
| [751](751.log) | 940199 | 151975 | 0 |

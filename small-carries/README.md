# A402459 in base three — small carries and two low-block lemmas

23 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) · AI-assisted research note for review · [Français](README.fr.md) · [Prior work](PRIOR.md)

**The full problem remains open.** Suppose a positive square $x^2$ has only ternary digits 0 and 1, and increasing each digit by one gives a square $y^2$. If its length is $L$, then $2y^2+1=2x^2+3^L$. This note uses the labels of [the proposed R3 reduction](../carries/oeis-a402459.R3.lean), distinct from the hypotheses of R1 and R2.

Put $T=3^n$, with $n=\lfloor L/2\rfloor$. For odd lengths take $u=x-T$, and for even lengths take $u=T-y$. Write $c=\lfloor u^2/T\rfloor$. It counts the units carried into the upper half when splitting $u^2$ after $n$ ternary places.

## Two statements checked in Lean

- [ZeroCarry.suffix](formal/H2Suffix.lean) fixes the possible residues of $u$ modulo 729 to **20, 142, 412** in R3.H2 and forces $v_3(x)=1$. Thus the original square would have exactly two trailing zeros. [Kernel output](formal/audit.log).
- [TwoBlocks.two_blocks](formal/TwoBlocks.lean) applies for $r\ge3$, $R=3^r$, $3\nmid\delta$. If the low $2r$ digits of $2\delta+4R$ and $\delta^2$ are all 0 or 1, then $\delta\bmod R=2$ and $4\delta\bmod R^2\in\{8,8+10R,8+12R\}$. This is a local lemma used in the [odd exceptional family](h1/Sharper.md). [Kernel output](formal/two.log).

Only these two new statements are kernel-checked here. Neither discharges a full R3 hypothesis.

## Restricted finite searches

The [earlier searches](PRIOR.md) report exclusion through 630 digits for **all** carries. The table highlights exactly the part of our calculation beyond that reported range.

| Case | Carry | Additional lengths checked |
|---|---|---|
| R3.H1 | $3\le c\le19$ | odd 631–721 |
| R3.H2 | $c=0$ | even 632–900 |
| R3.H3 | $1\le c\le19$ | even 632–880 |

The [two-approximation calculation](center/README.md) starts at length 161 or 162 and overlaps prior work. With the earlier formal results through 160, the listed carry cases are covered from the start. The check does not depend on accepting the reported bound of 630. The five logs contain 2,278 rows. The [independent H2 replay](h2/README.md) through length 492 serves as a cross-check. The [digit counts](counts/README.md) give further necessary conditions.

## Restrictions independent of a length cutoff

- [Original carries](sieve/README.md) determine the parity of $n$ when positive, for each fixed length parity. The number of possible values up to $X$ is $O(X^{\log_3 2}\log(2X))$. For $n\ge80$ a finite necessary filter on $0\le c<3^{14}$ retains 19,899 distinct values for even lengths and 21,967 for odd lengths.
- For odd lengths put $s=v_3(x)$, $N=n-s$ and $C=\lfloor c/3^s\rfloor$. After deleting the trailing zeros, let $e,g$ be the distances between the lowest two and highest two ones. For $C=4\cdot3^r$ the [effective argument](h1/Sharper.md) gives $g\ge\max(2r+33,4r+3)$. For even lengths with $c=4\cdot3^r$ one has $n=r+2+2k$ and the [effective argument](h3/Sharper.md) gives $k\ge 2r+16$ and $2k\ge5r-8$. Both use finite computations.
- The [periodic-prefix test](patterns/README.md) treats periods up to 160 under its stated reading directions and length conditions. The odd version requires a nonzero repeating part.

**Analytic drafts for review.** The [outer-gap argument](h1/README.md) obtains a lower limit of $1/8$ for $(N-e-g)/L$, improving our [previous estimate](../carries/limit/README.md) of $1/18$. When the [normalized odd carry](h1/Triple.md) or [positive even carry](h3/Triple.md) has at most three nonzero ternary digits, the proposed arguments give $\log_3 c=o(n)$ along increasing lengths. See also the [common approximation argument](common.md). These applications of the Subspace Theorem give no effective cutoff.

## Reproduction

Run from this directory with Python 3.9 or later, shasum and a C++17 compiler supporting 128-bit integers. For the two searches install GMP with gmpxx and set GMP_PREFIX if required.

```sh
sh verify.sh
sh h2/replay.sh
sh center/replay.sh
```

The first command checks the manifest, finite certificates, sieve, digit counts and log coverage. Optionally pass the path of the [proofs directory](https://github.com/lefttosolve2/open-math-agents/tree/bad3c4ad7206fc27e5d87cb3617930cd3b8adc26/proofs) to verify the period factorizations too. The last command reruns the five expensive searches. After the initial computation, 353 rows spanning all five series were replayed byte for byte.

For Lean 4.33.1 use [formal-conjectures at this revision](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) with Mathlib available. Set DIR to the absolute path of this directory and run from the Lean project.

```sh
lake env lean "$DIR/formal/H2Suffix.lean"
lake env lean "$DIR/formal/TwoBlocks.lean"
```

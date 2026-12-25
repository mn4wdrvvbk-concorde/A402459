# A402459 — factorisation, suffixes et répétitions

25 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) with Codex · Partial results for review

**A402459 and proposed R3.H2 remain open.** Write $L=2n$, $T=3^n$, $y=T-u$. We consider the zero-carry regime $0<u^2<T$ in which $2u-1$ uses only digits 0 and 1 and all $n$ ternary digits of $u^2$ are 1 or 2. A counterexample requires $y^2-x^2=(T^2-1)/2$. The [earlier enumeration](../digit-bound/README.md) addressed only the two digit tests.

## What the searches cover

[Résumé français](README.fr.md) · [Checked ledger and full list of additional lengths](checks/coverage.log)

| Condition | Computed exclusion |
|---|---|
| No carry restriction | All lengths 1 through 730 and 488 additional lengths. First gap 731 |
| Odd lengths, carry at most 19 | Through 899 |
| Even lengths, carry below 62 | Through 1676 |
| Even lengths, carry below $\lfloor 9\cdot3^{40}/4\rfloor$ | Through 1536 |
| Even zero carry only, R3.H2 | 899 of the first 900 even lengths. The exception is 1678 |

For length $L$, use $n=\lfloor L/2\rfloor$, $T=3^n$, $c=\lfloor u^2/T\rfloor$, with $u=x-T$ at odd lengths and $u=T-y$ at even lengths. See the [complete factorization search](tower/README.md), [interval tests](intervals/README.md), [odd searches](odd/README.md), [odd CRT tests](oddcrt/README.md), [zero-carry search](hybrid/README.md) and [positive carries](evencrt/README.md). In the [odd reduction](../carries/oeis-a402459.R3.lean), $3\mid u$ and the scaled bound imply $c\ge3$. At the six even lengths left by the intervals through 1676, the low and high digit tests leave only 1, 8 and 12 among positive carries below 62. The zero-carry rows are checked separately.

**Lean result.** For $n=3^t$ with $t\ge3$, [Tower.h2_composite](formal/H2Composite.lean) proves directly from the zero-carry hypotheses and square equation that $2u^2-1$ is composite. [Axiom report](formal/H2Composite.log) · [Descent, block congruences, interval and bridge lemmas](formal/README.md). The more general reciprocity and asymptotic arguments below are written proofs for review.

## Auditing the coverage

In a full checkout, run `sh verify.sh` here with Python 3.9 or later and assertions enabled. It replays the basic interval test, checks the recorded parameters and counts, repeats the direct divisor test on 126 sample lengths, and verifies coverage. Run `cd intervals && python3 -B primes.py` with PARI/GP on PATH or set GP to the executable. From a Lean 4.33.1 Mathlib environment run `lake env sh /absolute/path/to/factor-bounds/formal/verify.sh`.

On December 25 we rebuilt all ten Lean modules and repeated PARI/GP primality checks on all 5439 distinct primes. The large C++ runs are from December 24. The audit does not rerun every C++ iteration. Individual folders give full replay instructions. Incomplete searches at length 1678 for H2, length 1754 for carry 12 and length 900 without a carry restriction are excluded from the corresponding claims.

## How to read the bounds

For $g=(y-x)/2$ and $h=(y+x)/2$, split $gh=(T^2-1)/8$ between the coprime odd parts and remaining powers of two as specified in the [factor table](Factorisation.md). This gives two *particular* positive integers $S,R$ with $SR=2u^2-1$. The bounds do not apply to arbitrary prime divisors.

| Half-length $n$ | Strict lower bound for both $S,R$ | Evidence |
|---|---:|---|
| $8\nmid n$ | 1 | [Written reciprocity argument](Factorisation.md) |
| $8\mid n$ up to $10^{60}$ | 1 | [Pell and digit filters](Unite.md) |
| $500\le n\le10^{17}$ | $10^9$ | [Integer search, §5](Petits-facteurs.md) |
| $500\le n\le10^{28}$ | $10^6$ | [Arithmetic progressions, §6](Petits-facteurs.md) |
| $500\le n\le10^{40}$ | $10^4$ | [Leading and trailing digits, §7](Petits-facteurs.md) |
| $n=839$ | $10^{36}$ | [Affine lattices, §8](Petits-facteurs.md) |

At length 1678 the two orientations yield 57,879,212 lattices and 23,534,788 points after bounds, counting multiplicity. None passed the first divisibility check. Larger factors remain possible. The bound $10^{60}$ concerns only the unit-factor obstruction.

## Written arguments for scrutiny

* [Factorisation](Factorisation.md) also discusses polynomial gcds and the case $n=3^t$. The last-layer bounds use separate finite calculations.
* [Repetitions](Repetitions.md) gives a Subspace Theorem argument for sublinear repeated blocks in the two words, including overlapping occurrences. It develops a sparse gcd extension and discusses other carries.
* [Multiplicity](Multiplicite.md) proposes that $m$ distinct solutions at a common half-length along an unbounded sequence force each prime power dividing either neighbor of $T$ to be at most $T^{2^{-m}+o(1)}$. The thresholds are ineffective.

These are research notes, not a formal verification of the full arguments. The mathematical details are in French. See [prior work and limitations](PRIOR.md).

## Replay

The scripts under [js](js/) use JavaScript with BigInt. Run each separately with Node.js 24. For short checks, use `node js/check839.js` and `node js/layers.js`. For the direct digit lift use `node js/unit-direct.js`. The higher-depth computations can take hours and require substantial memory. The final calls in each script set the parameters. Elapsed times and progress messages are incidental. Compare the counts with the tables in the notes.

| Script | Test |
|---|---|
| [unit](js/unit.js) | Three continued-fraction and digit runs up to the unit bound |
| [small](js/small.js), [deep](js/deep.js), [middle](js/middle.js) | Sections 5, 6, 7 of the small-factor note |
| [fixed839](js/fixed839.js) | Full length-1678 lattice computation, both initial directions |
| [pell](js/pell.js), [gap](js/gap.js) | Last-layer bounds for powers of three |

The December 25 checks reproduced the direct unit lift, the first paired run, the small representative test with $K\le10^6$ and $N=10^{12}$, the layer tables and five reduced lattice tests. Counts in the larger runs are from December 24.

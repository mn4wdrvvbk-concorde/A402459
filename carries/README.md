# A402459 — runs of ones and carries in ternary squares

23 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) · AI-assisted research notes for review

The [base-three conjecture](https://oeis.org/A402459) remains open. Let $x^2>0$ have $L$ ternary digits, all 0 or 1. Incrementing every digit gives a second square precisely when $2y^2+1=2x^2+3^L$ for some integer $y$.

**A ternary square using only 0 and 1 cannot have exactly two runs of ones of equal length.** The [Lean proof](equal/TwoEqualRuns.lean) covers every word $1^a0^b1^a0^s$ with $a,b>0$ and $s\ge0$. The exponents denote repetitions. The proof works for both parities and uses only the first square.

| Scope | Result | Status |
| --- | --- | --- |
| Two equal runs | [No such first square](equal/README.md) | [Standalone Lean proof](equal/TwoEqualRuns.lean) |
| All lengths | [Reduction to three arithmetic statements](oeis-a402459.R3.lean) | Local Lean kernel check passed. All three hypotheses are open |
| Two runs, possibly unequal, odd length | [A candidate must have more than $10^{100}$ digits](runs/README.md) | Exact modular calculation and written proof |
| Odd length | [The sum of the two outer gaps is at most $N-27$](gaps/README.md) | Computer-assisted proof |
| Unbounded odd lengths | [Asymptotic lower bound of $1/18$ on the relative gap deficit](limit/README.md) | Written argument for review |
| Either parity | [End digits and the distribution of factors](asymptotic/README.md) | Written argument for review |

For the gap bounds, delete all trailing zeros. The resulting word has length $2N+1$. Let $e$ and $g$ be the distances between the lowest two and highest two 1 positions, respectively. The relative deficit is $(N-e-g)/L$. The asymptotic statements give no explicit cutoff. The two-run bound is specific to that shape.

## Reduction on Left to Solve

[Pull request 344065](https://github.com/lefttosolve2/open-math-agents/pull/344065) contains the reduction only. For $T=3^n$ split the word at the position of weight $T$.

- For $L=2n+1$ write $x=T+u$ and $u^2=cT+b$, $0\le b<T$. The high and low blocks after the leading one are $2u+c$ and $b$. The carry $c$ is at least every power of three dividing $u$. This leaves H1.
- For $L=2n$ write $y=T-u$. The digit complement of $x^2$ is $T^2-1-y^2$. If $u^2=cT+b$, its high and low blocks are $2u-1-c$ and $T-1-b$. H2 handles $c=0$ and H3 handles $c>0$.

The proof establishes that H1, H2 and H3 together imply the exact [Left to Solve target](https://lefttosolve.com/p/oeis-a402459). The statement is by rodolfoquint. The earlier repunit reduction is due to jiyongparkphysics. Liuning Peng previously proved the ternary rigidity and scaled odd overlap lemmas in [a separate Lean development](https://gist.github.com/Magicalliuning/0cfaeb13480c40a73a6a8f9fc1922da9). The individual notes document additional antecedents. No priority claim is made.

## Reproduction

The individual directories give the commands and proofs. From this directory use `sh replay.sh` to recheck the two computational results. This needs Node.js with BigInt, Python 3.9 or later and a C++17 compiler supporting unsigned 128-bit integers. It can take several minutes. For the Lean file on two equal runs use the matching Mathlib project. The reduction has an additional dependency on the Left to Solve statement. In a configured checkout place it under `reductions/` and run `tools/oma.sh check oeis-a402459.R3` against formal-conjectures commit `9097e2f90e66`.

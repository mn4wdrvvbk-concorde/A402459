# A402459 in base three — two block gcds and prime-power half-lengths

23 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) with Codex · [Français](README.fr.md) · [Prior work](PRIOR.md)

**Partial results. The conjecture and R3.H2 remain open.** We use the labels of [proposed reduction R3](https://github.com/lefttosolve2/open-math-agents/pull/344065). The range below applies only to even lengths with zero carry.

Write $L=2n$, $T=3^n$, $y=T-u$. A counterexample in [R3.H2](../carries/oeis-a402459.R3.lean) would satisfy $n\ge2$, $0<10u<T$, $u^2<T\le2u^2+1$, $3\mid x$ and
$$
2x^2+4uT=T^2+2u^2+1.
$$
Both $2u-1$ and $T-1-u^2$ must use only 0 and 1 in base three. Split $x^2=CT+E$ with $0\le E<T$. Then $C=(T+1)/2-2u$ and $E=u^2-(T-1)/2$.

## Lean results

* **Every half-length.** Each of $\gcd(C,E)$ and $\gcd(C-1,E+T)$ is a square or twice a square. [BlockGCD.cut](formal/BlockGCD.log) does not need the digit restrictions. To see the first assertion, use $(4x)^2=(T-3)^2+4C(3T-1+C)$. If an odd prime occurs to odd exponent $k$ in $\gcd(C,x^2)$, both squares are divisible by its $(k+1)$-st power. The coefficient of $C$ is a unit at that prime, forcing the same extra power in $C$. See [both proofs and examples](direct2/BlockGCD.md).
* **Odd prime-power half-lengths.** If $n=\ell^t$ with $\ell$ an odd prime and $t\ge1$, then $2\ell\mid x$, $4\ell^2\mid C,E$ and $4u\equiv3^\ell+1\pmod{8\ell^2}$. For $\ell=3$ this excludes the earlier suffix 20 modulo 729. Suffixes 142 and 412 require $v_3(C)=4$ and 3 respectively. [H2Prime.restrictions](formal/Combined.lean) combines the hypotheses directly. See the [axiom report](formal/Combined.log).
* **Limits of low-digit tests.** Each suffix 20, 142, 412 survives the two low-digit tests and the low square congruence at every finite depth. [LowLift.all_lift](formal/LowLift.log) leaves the magnitude constraint and upper digits out. This explains why the prime-power exclusion requires information beyond that test. [Explicit near misses](local/README.md) illustrate a further limitation.
* [Factor identities](formal/Factor.log) and [positive-carry congruences](formal/PrimePower.log) are also checked. For R3.H3 at $n=3^t$, the carry must lie in $\{0,1,3,4\}$ modulo 9 by [PowerThree.carry](formal/PowerThree.log).

## Computation and scope

The [previous calculation](../small-carries/center/README.md) reached 900 ternary digits in H2. The [new search](center/README.md) covers every $451\le n\le518$, extending the combined bound to **1,036 ternary digits in H2**. None of the 965,930 reconstructed blocks passed every digit test. The [log](center/search.log) and [audit](center/audit.log) document 68 consecutive exponents. This is a C++ calculation. The separate [digit-only enumeration](real/Digits.md) reaches $n=146$.

The [divisor reconstruction](direct2/Factors.md), [digit counts](real/Counts.md), [runs](real/Runs.md) and [periods](real/README.md) include written arguments. The asymptotic drafts on [block independence](global/Blocks.md), [cuts](global/Cuts.md) and [factors](factors/README.md) are included for scrutiny. They have no effective threshold and are not used in the formal or computational results.

## Reproduction

Run `sh verify.sh` here for checksums and small checks. Run `sh center/replay.sh` for the resource-intensive serial search, or `sh center/parallel-check.sh --full` for the boundary comparisons. Requirements include Python 3.9+, C++17 with 128-bit integers, GMP and gmpxx. Set GMP_PREFIX as appropriate. From a matching Mathlib checkout under Lean 4.33.1 run `lake env sh` followed by the absolute path of [formal/verify.sh](formal/verify.sh). This rebuilds eight files including the unchanged earlier H2Suffix.lean.

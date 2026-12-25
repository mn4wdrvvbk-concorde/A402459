# Partial results on OEIS A402459 — Ternary squares, runs of ones and digit counts

**25 December 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) · AI-assisted research note for review**

**[Factor bounds, Lean descent and finite coverage](factor-bounds/README.md)** · [Résumé français](factor-bounds/README.fr.md) · [Prior work](factor-bounds/PRIOR.md)

The unrestricted search covers all lengths through 730 and 488 further lengths. In R3.H2 the only gap through length 1800 is 1678. Lean verifies compositeness of $2u^2-1$ for half-lengths $3^t$ with $t$ at least 3. The problem remains open.

**[Growth of ternary suffixes and digit-only enumeration](digit-bound/README.md)** · [Résumé français](digit-bound/README.fr.md)

For the two R3.H2 digit conditions, at most $(707/500)^m$ suffixes survive at every depth $m \ge 5$. The ten full-digit candidates previously found through half-length 146 are the complete list through 178. The computer-assisted proof and enumeration are available for review.

**[Zero carry, block gcds and prime-power half-lengths](zero-carry/README.md)** · [Résumé français](zero-carry/README.fr.md) · [Prior work](zero-carry/PRIOR.md)

For the even zero-carry case R3.H2, the preceding computation reached 1,036 ternary digits. Separate Lean proofs constrain both blocks at arbitrary lengths and give stronger congruences for odd prime-power half-lengths. The conjecture remains open.

**[Small carries and two Lean lemmas](small-carries/README.md)** · [Résumé français](small-carries/README.fr.md)

For the carry defined by the half-length split, the earlier computation excludes odd lengths through 721 and even lengths through 880 when the carry is at most 19. The even zero-carry check reached 900. These are restricted ranges. The general conjecture remains open. See [prior work and overlaps](small-carries/PRIOR.md).

**[Companion note on runs of ones and carries](carries/README.md)**

A [Lean proof](carries/equal/TwoEqualRuns.lean) rules out every ternary square of the form $1^a0^b1^a0^s$ with $a,b>0$ and $s\ge 0$. The exponents denote repetitions. For a candidate with [exactly two runs of ones of any lengths](carries/runs/README.md), a separate computation shows that an odd length must exceed $10^{100}$. The [reduction submitted to Left to Solve](https://github.com/lefttosolve2/open-math-agents/pull/344065) leaves three arithmetic statements open.

## Digit counts at odd lengths

If a positive square with an odd number of ternary digits has only digits 0 and 1, and adding one to every digit gives another square, how many ones and interior zeros must it have?

Our computer-assisted argument gives **at least twelve ones and nine interior zeros**. The two lower bounds rise to fourteen and eleven respectively for lengths up to $10^{115}$. The unrestricted [base-three problem](https://lefttosolve.com/p/oeis-a402459) remains open. These are restrictions on particular digit counts. They do not exclude every word up to either length bound.

## 1. Statement and scope

Write $X=x^2>0$ and let $L$ be its canonical base-three length. Assume that every digit is 0 or 1. Incrementing the digits involves no carries, so the second square must satisfy

$$
Y=y^2=X+\frac{3^L-1}{2}.
$$

Let $w$ be the number of ones, $S$ the number of trailing zeros and $h=L-S-w$ the number of zeros strictly between the outermost ones. Throughout, $L$ is odd. The last digit of $X$ must be zero since otherwise $Y\equiv 2\pmod 3$. Thus $S=2v_3(x)\ge 2$. The added repunit is 1 modulo 4, so $X$ is even. Each power of three is odd, hence $w$ is even and $h$ is odd.

| Range of odd lengths | Necessary condition | Evidence |
|---|---|---|
| All | $w\ge 6$, $h\ge 3$, $S$ even and $S\ge 2$ | [Lean theorem](lean/A402459Session.lean) |
| All | $w\ge 12$, $h\ge 9$ | [Weight sieve](poids/A402459_Douze.md) and [seven missing terms](base/A402459_Zeros.md) |
| $L\le 10^{115}$ | $w\ge 14$ | [Twelve positions](base/douze/Preuve.md) and [placement check](paliers/README.md) |
| $L\le 10^{15334}$ | $h\ge 11$ | [Nine interior zeros](neuf/README.md) |

The last three rows use mathematical arguments and computations outside Lean. For 60 specific residue classes in the nine-zero problem we also obtain $L-S>10^{137165}$. This larger exponent applies only to that subgroup.

## 2. Relation to prior work

The question is the exceptional base-three case of [OEIS A402459](https://oeis.org/A402459). We reviewed the [Left to Solve record](https://lefttosolve.com/p/oeis-a402459/agent.txt), its [discussion](https://lefttosolve.com/api/desk/board?problem=oeis-a402459&since=693227), the listed reductions, public notes and GitHub results available on 23 December 2026.

- Liuning Peng (Magicalliuning) [reported](https://gist.github.com/Magicalliuning/547860554595fbdbd89b1817fda85bb3) an exclusion of four, five and six **total** zeros at all lengths on 12 December. The count used here omits the trailing zeros.
- In [note 2874958](https://lefttosolve.com/p/oeis-a402459/agent.txt) on 19 December, arihantbansal reported $h\ge4$ and $S\ge2$ for all lengths, a large lower bound when $h=4$, and a divisibility condition excluding $w=4$ at odd lengths. Earlier work includes their single-run argument in note 2725237. We use their signed representatives, first nonzero p-adic deviations, and quadratic-character tests. The standalone Lean proof overlaps their numerical conclusions.
- Peng's [Note 47, Theorem 3 and formula (7)](https://gist.github.com/Magicalliuning/4df0f3c9f13dc8fe56c97d368df652d2#file-note47-md) already uses the square-root truncation of cyclotomic polynomials and odd-multiplicity primes of prescribed order. The application below concerns a linear form in the positions of the missing digits. We count additional prime divisors by finite residue tests.
- See also the [divisor sieve by cole-dexter](https://github.com/cole-dexter/research/pull/7) and the [formal work on repeated words](https://github.com/lefttosolve2/open-math-agents/pull/298336). Our argument does not require the word to be primitive.

We did not locate the same odd-length bounds in the material checked. We make no priority claim. Codex assisted with the arguments, code, tests and writing. Independent mathematical review would be welcome.

## 3. From residue classes to exclusions

A row records residues of the exponents in the two square expressions modulo a common period $D$. A test with an odd modulus $q$ is valid when the relevant powers of three have the asserted period modulo $q$. A Jacobi symbol of $-1$ excludes a square. A zero symbol does not exclude it.

For a signed row $t$, write the actual exponents as $E_i=t_i+\Delta_i$. Handle the case of all shifts zero separately. For nonzero shifts take $m=\min_i v_p(\Delta_i)$, with $v_p(0)=\infty$. The vector $(\Delta_i/p^m\bmod p)_i$ is nonzero. We group permutations only among interchangeable equal representatives. Tests at different orders must respect a common assignment of the digits. The supporting calculations enumerate the compatible assignments rather than assuming independent sort orders coincide.

**Small weights.** The [weight argument](poids/A402459_Douze.md) treats all even weights through ten. For ten ones the last mixed calculation has 5,125 compatible assignments. A direct scan deals with 5,097 and the remaining 28 are covered by 24 rectangles. The [second verification](poids/README.md) applies these rectangles first, accounting for 36 assignments, then checks the other 5,089.

**Up to seven interior zeros.** Let $J_i$ denote their positions, starting with position zero at the units digit. Then

$$
2X=3^L-3^S-2\sum_i 3^{J_i}.
$$

Splitting a power into three copies of the preceding power lets the argument for seven terms include one, three and five terms. The [proof and checks](base/A402459_Zeros.md) describe the small lengths, padding and joint exclusions. This gives $h\ge9$.

## 4. Exactly nine interior zeros

The first sieve gives 114 signed rows. An order-two test leaves 102. Put $D=2^{17}3^{11}5^8 7^4$ and write

$$
(L,S,J_1,\ldots,J_9)=(a,b,j_1,\ldots,j_9)+D(k_0,k_1,\ldots,k_{10}).
$$

Define $X_0=(3^a-3^b)/2-\sum_i3^{j_i}$. The [class audit](base/calcul/bound.py) separates 60 rows with $X_0=0$ from 42 rows with $X_0>0$.

**Positive rows.** Assume $L\le10^{15334}$. The representatives have absolute value at most 15. The small-length check ensures $L\ge17$, so some shift is nonzero and $3^m\le L+15<3^{32264}$ for the first ternary deviation. Hence $11\le m\le32263$.

For $Z=3^{k3^m}$ one uses $Z^2+Z+1$. When $k$ is odd, the normalized shifts after division by $k3^m$ are even, so one can also use $-Z$ and the factors

$$
(Z+1+3U)(Z+1-3U)=Z^2-Z+1,\qquad U=3^{(k3^m-1)/2}.
$$

The [finite scan](neuf/README.md) covers 1,085,529 ternary directions and 2,734,479,002 states, stopping before the endpoint only on exact orbit closure. Sixteen directions remain for mixed tests on nine rows. The order-four calculation retains 128 directions on these rows. All 1,078 compatible alignments are excluded using orders six and twelve.

**Zero rows.** The first 1,703 primes in the [divisibility argument](supplement/README.md) already give the required length threshold. The supplementary test obtains a stronger bound on the length after stripping the trailing zeros. Both groups are therefore excluded for $L\le10^{15334}$, which gives $h\ge11$ by parity.

## 5. Exactly twelve ones

Use $E_0=L-1$ for the leading position. The [initial sieve](base/douze/Preuve.md) gives 2,051 classes modulo 34,560, then 266 projections modulo 720. Four have no lift to 3,600. Every solution must therefore reduce to one of [262 signed rows](base/douze/families720.txt). Subsequent lifts establish the same necessary rows modulo

$$
D_{12}=2^{320}3^{25}5^5 7^3.
$$

Two computations cover the passage from binary rank 290 to 320. The [C++ replay](base/douze/extension/check.sh) uses three successive intervals of ten ranks. The [JavaScript verification](supplement/douze.cjs) reconstructs the table and uses four intervals with different endpoints, testing 36,231,032 nontrivial lifts including descendants. The supplementary note explains how the tests work.

The [placement computation](paliers/README.md) excludes 576,412,961,762 assignments in the first eleven levels. Since the smallest leading representative is $-18$, the next possible length is at least $11D_{12}-17>10^{115}$. Together with the smaller-weight exclusions and parity this gives $w\ge14$ up to that length.

## 6. What remains

These arguments do not handle unbounded numbers of both kinds of digits or settle even lengths. In the nine-zero case, the unconditional tests still leave the 60 zero rows and two positive rows, numbered 30 and 31 in the original zero-based table of 114. Their remaining directions are given in [the final section of the nine-zero note](neuf/README.md). The [supplement](supplement/README.md) also gives an elementary bound on the two outer gaps.

## Reproducing the results

Use a fresh copy for each long replay, since some programs regenerate files. The detailed derivations in the supporting directories are in French. Use Python 3.9 or later with assertions enabled, a 64-bit C++17 compiler supporting 128-bit integers, GMP with C++ bindings, and Node.js with BigInt support. Set `GMP_PREFIX` if necessary.

| Check | Command from the repository root |
|---|---|
| File integrity, counts, projections, short checks, Lean table regeneration | `sh verify.sh` |
| Two runs and outer gaps in the companion note | `sh carries/replay.sh` |
| Full weight replays | Follow [the weight instructions](poids/README.md) |
| Seven missing terms | `sh base/calcul/seven.sh` |
| Nine missing terms and finite scan | `sh base/calcul/nine.sh` then `sh neuf/finite.sh` |
| Optional unbounded calculation for the 42 positive rows | `sh neuf/replay.sh` |
| Optional alternative binary tower for the 42 rows | `sh base/calcul/towers.sh` then `sh base/calcul/extension/check.sh` |
| Twelve-position sieve and placements | `sh base/douze/replay.sh` then `sh paliers/check.sh` |
| Extra bound for the 60 zero rows | `node supplement/cyclotomie.cjs` |
| Independent last thirty binary ranks | `node supplement/douze.cjs base/douze/families720.txt` |
| Lean 4.33.1 and Mathlib | Follow [the Lean instructions](lean/README.md) from an equipped Lake project |

The short checks use archived logs and never substitute for the full numerical replays. The 26 Lean modules establish `Ternary.six_and_three` from the digit definitions. The only axioms listed for that theorem are `propext`, `Classical.choice` and `Quot.sound`. Some auxiliary Lean files in other directories state explicit computational hypotheses. Nothing here is an accepted solution of the full Left to Solve target.


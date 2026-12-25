# Descent along odd prime-power half-lengths

Work in R3.H2 with $T=3^n$, $y=T-u$, $y^2-x^2=(T^2-1)/2$. For an odd prime $l$ and $t\ge0$ put
$$
 D_t=(9^{l^t}-1)/8,\qquad H_t=D_{t+1}/D_t.
$$
For $n=l^t$, the positive integers $g=(y-x)/2,h=(y+x)/2$ have product $D_t$. The parity follows from the equal parity of $y-x,y+x$ and their even product.

## Checked results

[Tower.descend](Descent.lean) proves that for any $0\le j\le t$ there are $a\mid g,b\mid h$ with $ab=D_j$ and
$$
 g\equiv a,\quad h\equiv b\pmod{l^{j+1}}.
$$
Indeed, a prime $p\mid H_s$ has 9 of order $l^{s+1}$ modulo $p$. If the order divided $l^s$, the geometric sum defining the layer would give $p=l$, which would force $9=1$ modulo the odd prime $l$ by Fermat. Thus every divisor of the layer is 1 modulo $l^{s+1}$. Split off the layers one at a time.

For $l=3$, $1\le j\le t$, [Tower.transfer](Transfer.lean) and [Tower.branch](Branch.lean) give the extra digit
$$
 u\equiv-a-b\pmod{3^{j+2}}.
$$
Here $D_t\equiv D_j$ to the higher precision and $a,h\equiv1\pmod3$. Expand $gh-ab=(g-a)h+a(h-b)$. This proves the sum congruence since $u+g+h=T$. The theorem applies directly to the equality and size bounds, even without the digit tests. See [the final signature](Branch.log). The three files should be built in dependency order with the same Mathlib project as the previous contribution.

## When this test alone loses all further power

The following argument is written, separate from the Lean proofs. Set $l=3$. Call a layer $i$ (from level $i-1$ to $i$) flexible if $H_{i-1}$ has a divisor $w$ not congruent to 1 modulo $3^{i+1}$. Since $H_{i-1}\equiv1\pmod{3^{i+1}}$, the choices $1,w,H_{i-1}/w$ give the three distinct lifts of 1 modulo $3^i$ to modulus $3^{i+1}$. The congruence for the whole layer follows from $2\cdot3^{i-1}\ge i+1$. Thus if the first $j$ layers are flexible, products of choices give every class $a\equiv1\pmod3$ modulo $3^{j+1}$, with $a\mid D_j$.

Restrict to $a\equiv4\pmod9$. Then $b=D_j/a\equiv7\pmod9$. The map $a\mapsto -a-b$ has image precisely all classes $7\pmod{27}$ modulo $3^{j+2}$. Indeed $D_j\equiv91\pmod{27}$ and the sum agrees with $13+7$ modulo 27 by the extra-digit argument. For two inputs $a,a'$ the sum difference is
$$
 (a-a')(1-D_j/(aa')).
$$
The second factor has 3-adic valuation exactly one, since $aa'\equiv7$ and $D_j\equiv1\pmod9$. Thus the map is well-defined and injective at the indicated precisions. Counting proves surjectivity. In particular every candidate suffix in this class can arise from some factor split under this congruence alone. This does not control the real sizes of the factors, nor the higher digits or exact square.

[layers.py](layers.py) checks explicit divisor witnesses for the first six layers with no primality assumption, then enumerates all products of choices. The [counts](layers.log) show all 243 eligible residues modulo $3^8$ at level 6. The small divisors are drawn from the Cunningham data used in the companion computation. No conjecture on future layers is assumed.

## Both square blocks for every odd prime

Write $T_s=3^{l^s}$ and define signed values for any ordered split $ab=D_s$ by

$$4C_s=(T_s-3)^2-8(a-1)(b-1),\qquad 4E_s=4(b-a)^2-4C_s T_s.$$

As $8ab=T_s^2-1$, one has $C_s=(T_s+1)/2-2(T_s-a-b)$. At the original H2 split these are precisely the high and low blocks of $x^2$. Indeed $E_t=u^2-(T_t-1)/2$ is in $[0,T_t)$ by the size hypotheses. The descended split need not satisfy those inequalities.

[Tower.blocks](Blocks.lean) proves that the split can be chosen so that **both** scaled blocks at level $j$ agree with those at level $t$ modulo $l^{j+2}$. The factor 4 is invertible. This includes the divisibility by $l^2$ at $j=0$ and gives restrictions at every intermediate level.

First, $T_t\equiv T_j\pmod{l^{j+1}}$ by lifting Fermat one power at a time. All factors are 1 modulo $l$ and both bases are 3 modulo $l$. Thus in the formula for $4C$ each product gains an extra power of $l$ when replacing the two factors by their descended values. This also applies to the square of the difference and to $4CT$, since $l\mid 4C$. The argument uses no assumption on digit frequencies.

## Replay

From the Mathlib checkout for Lean 4.33.1 run `lake env sh /absolute/path/to/formal/verify.sh`. This compiles the nine files and the companion Norms module in a temporary directory and compares theorem statements and axiom lists to the supplied logs. The witness enumeration is separate and runs with `python3 -B layers.py`.

## Interface to the finite calculations

[Window.bridge](Bridge.lean) starts with the exact assumptions of R3.H2 and the hypothetical equality. It proves that $x^2$ has length $2n$, has no ternary 2, and that $(3^n-u)^2$ is the incremented square. The proof uses the earlier, unchanged [H2Suffix.lean](H2Suffix.lean) for the preliminary bound $n\ge6$. It concatenates the two legal blocks and complements them inside a repunit. This justifies applying the general finite exclusions to R3.H2. The Lean proof does not certify the C++ enumeration.

[Window.lean](Window.lean) proves the two interval bounds and the prime assignment step used by the interval test. The additional [Norms module](../tower/Norms.lean) verifies identities and finite implications used in the [tower notes](../tower/Tower.md).

## Compositeness

[Composite.lean](Composite.lean) proves non-primality from the product split and the three possible residues. [H2Composite.lean](H2Composite.lean) obtains these inputs directly from H2 and also proves strict positivity above 1. See the [compiled result](H2Composite.log). The check covers half-lengths of the form $3^t$ for $t$ at least 3. It does not formalize the broader reciprocity argument.

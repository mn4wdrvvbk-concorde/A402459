# A change of basis over several powers of three

Work on a subsequence of $n$ tending to infinity. Let $U_j=3^{e_j}$, where $e_j=O(n)$ are integral and every nonzero fixed integral combination of these exponents tends to $+\infty$ or $-\infty$. Write $K=\mathbb Q(U_1,\ldots,U_s)$. This setting allows any fixed finite list of powers of three with exponents $O(n)$ after passing to a subsequence and replacing them by rational constants times Laurent monomials in the $U_j$. See the [independence argument](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h3/Independence.md) for the separation step.

Take a column $v$ of $r$ rational sequences, with denominators powers of three only and numerator and denominator sizes $3^{O(n)}$. Suppose no nontrivial $K$-linear relation among these entries holds on any infinite subsequence. Let $M_w$ be invertible $r$ by $r$ matrices over $K$ with fixed algebraic coefficients adjoined at the places $w=\infty,3$. Then
$$
\liminf_{n\to\infty}\frac1n\sum_{w=\infty,3}
\left(\sum_{i=1}^r\log_3 |(M_w v)_i|_w -\log_3|\det M_w|_w\right)\ge0. \tag{1}
$$
This formulation allows substitution of any separate *upper bounds* on the logarithms. A fixed coefficient field at 3 can be taken inside $\mathbb Q_3$.

**Proof.** Suppose the sum is below $-\epsilon n$ on a subsequence. All displayed quantities, except possibly zero entries of $M_w$, have nonzero magnitudes between $3^{-O(n)}$ and $3^{O(n)}$ eventually. For the linear forms this follows by clearing denominators and applying the algebraic norm bound, since simultaneous evaluation of every element of $v$ is rational and a relation with algebraic constants implies one with rational constants by expanding in a field basis. For every fixed Laurent polynomial the monomial of greatest absolute magnitude dominates at either place, by exponent separation.

At each place separately, the given system of forms can be triangularized while not increasing its product by more than a constant factor. In the first column select as pivot a row $i$ maximizing
$$
|(M_w)_{i1}|_w/|(M_w v)_i|_w.
$$
After row exchange clear that column in the other rows. Each value has magnitude at most twice its previous magnitude, by the pivot choice. Repeat in the remaining submatrix. There are finitely many possible pivot sequences for fixed $r$, so the triangular systems can be fixed on a further subsequence. Division by each diagonal entry gives upper triangular matrices with unit diagonal. Their products of form magnitudes are bounded above by the original products divided by the determinant magnitudes, up to constants.

For each triangular row clear its denominators by a Laurent polynomial, then divide by the largest monomial of that denominator at the place. This changes its magnitude by a bounded factor. Its diagonal entry now has a nonzero constant coefficient, and all other monomials in that entry have strictly smaller magnitude. All entries are Laurent polynomials.

Use rational coordinates $U^a v_i$ for $a\in[0,J]^s\cap\mathbb Z^s$. At each place use the corresponding scaled triangular rows for interior $a$, meaning every required monomial shift at both places stays in the box. Use the original coordinate rows elsewhere. These are independent fixed algebraic forms. Indeed first order by $i$. Within each resulting diagonal block the order of the magnitudes of $U^a$ at that place makes the matrix triangular with nonzero diagonal. The interior fraction tends to 1 with $J$ and the powers $U^a$ cancel across the two places at each label. Each boundary label has log cost $O(n)$ independently of $J$. Taking $J$ sufficiently large and fixed gives a strictly negative linear log bound for the product over all these forms. Clearing a common power of three does not change the product and gives an integer vector of norm $3^{O_J(n)}$. The two-place [Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) now yields a nonzero fixed rational relation on an infinite subsequence. Collecting monomials gives a nonzero $K$-linear relation, impossible.

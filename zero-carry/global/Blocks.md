# Fixed collections of blocks in the even zero-carry case

This is an asymptotic necessary condition, with no numerical threshold. It applies the [quotient estimate](Quotient.md) and [leading coefficient obstruction](Height.md). Here H2 means R3.H2, distinct from the hypotheses of earlier reductions.

## Statement

Assume a hypothetical H2 counterexample with $x>0$. Write $T=3^n$, $y=T-u$, $x^2=y^2-(T^2-1)/2$, and $h=\lceil n/2\rceil$. Positive $u$ satisfies $(T-1)/2\le u^2<T$. Define the two words
$$
A=2u-1,\qquad B=T-1-u^2
$$
of widths $h+1$ and $n$, written with leading zeros if needed. These are legal words, with digits 0 or 1. Positions start at zero from the units. We have
$$
x^2=(T^2-1)/2-TA-B.
$$
Thus the $2n$ trits of $x^2$ consist of the complements in $\{0,1\}$ of $B$ and $A$ read from the units, then $n-h-1$ ones. For $n$ sufficiently large the width of $A$ is exact, with leading 1. Indeed $2\sqrt{(T-1)/2}-1>(3^h-1)/2$ for large $n$, and $A<3^{h+1}$. Its complement therefore begins with a zero at the high end.

**Block theorem.** For each fixed positive integer $r$ and each $\epsilon>0$, all sufficiently large H2 counterexamples satisfy the following condition. Delete the initial run of ones from $x^2$, keeping all $n+h+1$ remaining trits. Any $r$ blocks of equal length at least $\epsilon n$, at distinct starting positions of this remaining word, are linearly independent over $\mathbb Q$ together with the all-ones vector of that length. Blocks may overlap or straddle the join. The same holds for any mix of blocks of $A,B$ of the indicated widths, with distinct positions required only within each word.

In particular the longest repeated substring in the remaining word has length $o(n)$. Every substring of positive fractional length has least period equal to its length minus $o(n)$. Indeed a shorter period would give two identical blocks of length equal to the difference. The theorem leaves the long forced run of ones in the full square untouched. It does not settle the existence of even one sufficiently long counterexample.

This addresses a restricted setting of the block-independence question in [Liuning Peng's work](https://gist.github.com/Magicalliuning/7df836b536891039de6bb51adfd55029/2569f9e586f1dd8b4ca4d99287dff2744f577702), described in [R2.H1 note 2520240](https://lefttosolve.com/api/desk/board?problem=oeis-a402459.R2.H1&since=0). The hypotheses and word being tested differ. Here there is no restriction on the prime factors of the length and no appeal to a Vojta conjecture. The conclusion concerns the active part after removing the initial run, under the specific H2 size assumptions.

## A consequence of the approximation obstruction

Put $d=y-x$, $f=y+x$ and $Q=(T^2-1)/2$. Then $df=Q$, $3\nmid df$ and $d/T=1-1/\sqrt2+O(T^{-1/2})$ by the formulas above. Along any sequence of counterexamples with $n$ tending to infinity, include any fixed finite collection of powers of three with exponents $O(n)$ in the separated power field $K$ of the [change-of-basis lemma](Transfer.md). Pass to subsequences so the normalized exponents have limits.

Suppose $S_1,S_2\in K$ are not both zero and every nonzero $S_a$ has $0<-w_\infty(S_a)\le a/2$. For any fixed $\delta>0$ the inequality
$$
|z-S_1u-S_2u^2|\le T^{-\delta},\qquad z\in\mathbb Z
$$
cannot hold indefinitely. Indeed $|z|\le T^{O(1)}$. The [earlier independence argument](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/h3/Independence.md) excludes a polynomial relation in $d$ alone over $K$ on any infinite subsequence. If a relation involving $z$ holds on some infinite subsequence, choose the least possible $z$-degree among such relations and pass to a subsequence realizing it. Otherwise retain the algebraically independent case. The [quotient argument](Quotient.md) excludes the independent case, and its inequality (1) contradicts the [width bound and coefficient comparison](Height.md) in the dependent case.

## From a block relation to an integer approximation

Suppose the block theorem fails infinitely often. Read all blocks from the units, reversing all vectors together if necessary. A nontrivial relation has coefficients that can be taken to be fixed integers on a subsequence. Indeed there are only finitely many sets of possible row types in $\{0,1\}^{r+1}$, and the space of relations depends only on the set of row types. A coefficient other than the one on the all-ones vector must be nonzero.

An interval crossing the join switches from the complement of $B$ to the complement of $A$ at most once. Cut the common row interval at all such switch points and keep a longest part. This leaves an interval of length at least $\epsilon n/(r+1)$. Absorb complements into coefficient signs and the constant term. We now have a relation
$$
\sum_i c_i d_{a_i}(j+b_i)=c_0,\qquad 0\le j<L, \tag{1}
$$
where $d_1,d_2$ are the trits of $A,B$ respectively, $a_i\in\{1,2\}$, and $b_i$ are positions within the corresponding words. The positions for each word remain distinct, and $L\gg n$. Remove zero coefficients.

Pass to a further subsequence. For each word cluster the $b_i$ by bounded differences, so that differences within a cluster are fixed and different clusters in the same word have distances tending to infinity. For a cluster with minimum $b$ write
$$
C(t)=\sum_{i\,\mathrm{in\ cluster}}c_i t^{b_i-b}.
$$
If every $C(1/3)=0$, write each $C(t)=(3t-1)D(t)$ with integral coefficients by Gauss's lemma. Let $E_j$ be the sum of the resulting digit forms given by $D$ at cluster starts $b+j$. Then $3E_{j+1}-E_j=c_0$ for $0\le j<L$. These integers are uniformly bounded. Since $2E_L-c_0=3^{-L}(2E_0-c_0)$, integrality forces $2E_j=c_0$ for all $j$ once $L$ is large. Thus (1) holds with the new cluster polynomials $D$ and right-hand side $c_0/2$. No cluster disappears and no digit is read beyond its original interval. Repeat until some cluster polynomial is nonzero at $1/3$, which takes boundedly many steps because the degrees decline.

Trim the first $t=\lfloor L/2\rfloor$ rows, replacing each surviving position $b_i$ by $b_i+t$ and $L$ by $L-t$. Now $b_i\gg n$ and each start is at least a positive fraction of $n$ below its respective word width. Keep notation (1). For $a=1,2$ let
$$
R_a=\sum_{a_i=a}c_i 3^{-b_i}.
$$
For each word with at least one nonvanishing cluster evaluation the leftmost such cluster, meaning the smallest start, dominates: other nonzero contributions are smaller by factors tending to zero. Consequently $R_1,R_2$ are not both zero and each nonzero $R_a$ has limiting weight strictly between $-a/2$ and 0, after extraction. Include all powers used here in $K$.

Multiplying (1) by $3^j$ and summing gives the integer congruence
$$
\sum_i c_i\left\lfloor\frac{W_{a_i}}{3^{b_i}}\right\rfloor
\equiv c_0(3^L-1)/2\pmod{3^L},\qquad W_1=A,\ W_2=B.
$$
Replacing floors by the unrounded quantities costs $O(1)$. Doubling and dividing by $3^L$ shows that
$$
2\cdot3^{-L}(R_1(2u-1)+R_2(T-1-u^2))
$$
is within $O(3^{-L})$ of an integer. The $T$ term is integral because every $b_i+L\le n$ for word $B$. The constant terms are $O(3^{-L})$. Thus one can take
$$
S_1=4\cdot3^{-L}R_1,\qquad S_2=-2\cdot3^{-L}R_2.
$$
For each nonzero coefficient its negative weight is the limiting value of $(b+L)/n$ for a dominating cluster, strictly positive and at most $a/2$ by the word width. The approximation obstruction applies and proves the theorem.

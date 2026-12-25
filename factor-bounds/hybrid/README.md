# A congruence in the middle-digit search

This is a finite test for **R3.H2 only**. It complements the interval calculation at even lengths where the published prime factors leave too many choices. Use the [earlier derivation](https://github.com/mn4wdrvvbk-concorde/A402459/blob/319bb135a49ec03dff308832ee770a44671ecf1a/zero-carry/center/README.md) for the initial and final digit trees. The new ingredient is using both roots in a congruence *before* rounding the middle.

## Input and local tests

Write $T=3^n$, $h=\lceil n/2\rceil$, $S=3^i$, $B=3^m$, $V=3^r$ with $r=h+1-i-m$, $D=SV$. Put $A=2u-1$, $P=\lfloor A/D\rfloor$, $Q=\lfloor Bu^2/T\rfloor$. The low tree tries all $v=u\bmod S$ and $x_0=x\bmod(S/3)$ consistent with the earlier [six-trit lemma](https://github.com/mn4wdrvvbk-concorde/A402459/blob/319bb135a49ec03dff308832ee770a44671ecf1a/small-carries/formal/H2Suffix.lean), $2x^2\equiv 2u^2+1\pmod S$, and the allowed low digits of $A$ and $u^2$. The high tree appends 0 or 1 to $P$, 1 or 2 to $Q$, retaining at depth $m$ and each earlier depth only
$$
 E=4BQ-FP^2>-4B,\quad 4E\le F(4P+1)-8B,\quad F=9\cdot3^{n\bmod 2}.
$$
The linked derivation applies since $h+1-2m\ge10$, $n/2-m\ge15$.

Set $2u=PD+SK+2v$, $x=x_0+Sz/3$. Thus $-2\le K\le V/2+1$. With $\alpha=3/\sqrt 2$ set
$$
 \theta=[\alpha(T-PD-(Q+3/4)/B)-2\alpha v-3x_0]/S .
$$
The earlier square-root estimate gives $|\theta-z-\alpha K|<0.54/(BS)$. In detail, $(T-2u-u^2/T)/\sqrt2$ differs from $x$ by at most $6/\sqrt T$ by subtracting squares. The unused trits of $u^2$ are 1 or 2, costing at most $(1/4+B/(2T))/B$ in replacing $u^2/T$ by $(Q+3/4)/B$.

## New congruences

Use the largest distinct odd primes specified in [jobs.txt](jobs.txt) or [boost.txt](boost.txt), with product $J_0$. They divide $(T^2-1)/2=(T-u-x)(T-u+x)$. Use every independent sign $w=\pm1$ at each prime, combined by the Chinese remainder theorem. Thus for some branch $x\equiv w(T-u)\pmod {J_0}$, even if a prime divides both factors.

* Ordinary version. Set $J=J_0$, $G=1$, $\kappa=0$, and choose $\lambda\equiv3w/2\pmod J$.
* Prime version. For $n=839,877$ the [earlier Lean theorem](https://github.com/mn4wdrvvbk-concorde/A402459/blob/319bb135a49ec03dff308832ee770a44671ecf1a/zero-carry/formal/Combined.lean) gives $2n\mid x$ and $u\equiv c_0=(T+1)/4\pmod{2n^2}$. Choose $w$ also zero modulo $4n$. This is possible since $T\equiv3\pmod n$, so $n$ does not divide the gap. Set $J=2nJ_0$, $G=4n^2$, $\lambda\equiv3w/2\pmod J$ using exact division, and $\kappa=2(S^{-1}\bmod G)(c_0-v)-PV$. Then $K\equiv\kappa\pmod G$.

In both versions
$$
 z+\lambda K\equiv\delta=3(S^{-1}\bmod J)(w(T-v)-x_0)-\lambda PV\pmod J.
$$
Indeed $w(PV+K)/2$ is integral, and reduction is valid even for the even modulus because $w$ is then even and $\lambda$ uses integer division. Put $Z=(z+\lambda K-\delta)/J$, $k=(K-\kappa)/G$, and $\beta=G(\alpha-\lambda)/J$. For each of two continued-fraction pairs $(p,q)$, the quantity
$$
 W=q(\theta-\delta)/J-(q\beta-p)V/(4G)-p\kappa/G
$$
is within $0.54q/(BSJ)+|q\beta-p|(V+8)/(4G)$ of $qZ+pk$. Rounding twice gives $k=\Delta(q_1\operatorname{round}(W_0)-q_0\operatorname{round}(W_1))$ where $\Delta=p_0 q_1-p_1 q_0=\pm1$. This recovers $K=\kappa+Gk$.

## Integer checks

The high part minus the low part of each $W$ is formed over the common denominator $4BSRJG$ with $R=2^{4n+256}$. Replace $\alpha$ by $\lfloor R\alpha\rfloor/R$. The change in $W$ is below $10qT/(SJR)$, less than $2^{-40}$ since $q<BSJ$. The program floors each affine contribution separately at scale $2^{40}$. The 500 units of slack include both truncated radius terms, the perturbation, and at most $i+m+2$ individual floors. The audit checks the exact stored radii, each below a quarter turn, and the determinant. Thus every true pair occurs in the two-dimensional window including wraparound, and the rounded integers computed with the perturbed phases are unchanged for a true pair. We keep residues modulo $2\cdot3^{10}$ so the next ten trits and parity can be tested before exact reconstruction. A true pair has $K+P$ even and the next ten trits are those of $K+\lfloor(2v-1)/S\rfloor$ and $vK+\lfloor v^2/S\rfloor$ respectively. For survivors use GMP and test the original digits and square.

Columns are sign index, number of primes, $n,i,m,r,p_0,q_0,p_1,q_1$, two radii, low and high counts, window matches, ten-trit survivors, reconstructions in range, full digit hits and squares. [audit.py](audit.py) checks dimensions, arithmetic bounds, congruence inputs, radii, determinants and coverage. It does not repeat the search. From a clean copy run `sh build.sh`, `sh build_boost.sh`, `sh replay.sh` and `while read n f i m; do python3 -B prime.py "$n" "$f" "$i" "$m"; done < boost.txt`. Remove the supplied prime log (877.log) in that copy before replay as the prime driver resumes at completed sign indices. The incomplete n=839 job is omitted. Run `python3 -B audit.py` and compare logs. The primality checks are in [intervals](../intervals/README.md).

# Even lengths with a positive carry and extra congruences

This is a finite test for selected H3 lengths. The methods used are the [earlier two-ended search](https://github.com/mn4wdrvvbk-concorde/A402459/tree/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/center) and the [zero-carry congruence search](../hybrid/). The positive carry affects both ends and the last exact tests. It does not change the slope of the middle approximation.

## Inputs and local tests

Write $L=2n$, $n$ odd, $T=3^n$, $h=(n+1)/2$, $c=\lfloor u^2/T\rfloor$, $u=T-y$ and $x^2=(T^2+1)/2-2Tu+u^2$. The computation uses
$$
 A=2u-c-1,\qquad b=u^2-cT,\qquad
 (T^2-1)/2-x^2=TA+(T-1-b).
$$
Every trit of $A$ must be 0 or 1. The $n$ trits of $b$ must be 1 or 2. In particular $u$ is a unit at 3 and $3\mid x$ by the square identity.

For the local check use $0\le c<548$ and the half-lengths in [jobs.txt](jobs.txt), all at least 769. At the bottom enumerate all $v=u\bmod729$ satisfying both digit tests on six trits and $2x^2\equiv 2v^2+1\pmod{729}$ for some $x$. At the top start at precision $j=0$ and use
$$
 B=3^j,\quad D=3^{h+1-j},\quad
 P=\lfloor A/D\rfloor,\quad Q=\lfloor Bu^2/T\rfloor,\quad E=4BQ-27P^2.
$$
Initially $Q=c$ and $P\in\{0,1,3,4,9\}$ by legality and $2u/3^{h+1}<2\sqrt{548/27}<10$. Appending trits $a\in\{0,1\}$ and $b'\in\{1,2\}$ to $P,Q$ changes $E$ to
$$
 9E+12Bb'-27(6Pa+a^2).
$$
Only retain prefixes for which
$$
 E>-4B,\qquad 4E\le27(4P+1)-8B .
$$
Indeed $t=2u/D-P$ satisfies $0<t<1/2+(c+1)/D$, and $\eta=Bu^2/T-Q$ lies in $[(1-B/T)/2,1)$. Thus $E=27(2Pt+t^2)-4B\eta$. The excess over the upper integer bound is less than
$$
 108(2P+1)(c+1)/D+108(c+1)^2/D^2+8B^2/T<1.
$$
Here $P<10B$ and $D/B\ge3^{230}$ for $n\ge769$, $j\le78$. The two filters together, with the upper check stopped at depth 16, retain precisely
$$
 0,1,8,12,62,65,66,67,75,80,81,82,108,110,116,126,127,129,135,136 .
$$
The [audit](audit.py) recomputes this list. The local filters do not exclude the retained values.

## The trees at the chosen precisions

For the three positive cases below 62, [even.cpp](even.cpp) uses exactly the low six-trit seeds found above. Their $v$ sets are $\{142,412\}$ for $c=1$, $\{20\}$ for $c=8$ and $\{20,142,412\}$ for $c=12$. Each root $x_0=x\bmod243$ has $x_0/3$ a unit at 3. At the top, $P$ initially belongs to $\{0,1\}$ since $2\sqrt{13/27}<2$. For the other retained cases, [extra.cpp](extra.cpp) tests the low seeds directly and allows initial $P\in\{0,1,3,4\}$ since $2\sqrt{137/27}<5$.

At depth $j\ge6$ put $d=3^j$, $v=u\bmod d$, $x_0=x\bmod(d/3)$. Reducing the root modulo $d/3$ preserves the square congruence modulo $d$ since $3\mid x$. Track
$$
 f=(2x_0^2-2v^2-1)/d,\qquad s=\lfloor v^2/d\rfloor,\qquad e=\lfloor(2v-c-1)/d\rfloor.
$$
All used seeds satisfy $2v\ge c+1$. For $v'=v+ad$, $x'_0=x_0+b'd/3$, test the next trits $e+2a$ and $s+2va$ modulo three. The new quotient must be integral and equals
$$
 (f-4va-2a^2d+4(x_0/3)b'+2(b')^2d/9)/3.
$$
For the first three carries this selects a unique $b'$. For larger carries the root may be divisible by 9. The program therefore enumerates all three $b'$ and keeps every integral update. This avoids an invalid inversion at a multiple root.

At completion of the lower tree take $S=3^i=d$. At completion of the upper tree use $B=3^m$, $V=3^{h+1-i-m}$ and $D=SV$. For integers $K,z$ one has
$$
 2u=PD+SK+2v,\quad x=x_0+Sz/3,\quad K+P\equiv0\pmod2,\qquad -2\le K\le V/2+1 .
$$
The bounds follow from the preceding bounds on $t$ and $S\ge3^{10}>c+1$. The first ten trits of $(2u-c-1)\mathbin{\mathrm{div}} S$ and $u^2\mathbin{\mathrm{div}} S$ are those of $K+e$ and $s+vK$ respectively. This follows by reducing $2u=2v+S(PV+K)$ modulo $S3^{10}$, using $3^{10}\mid S,V$. For the quadratic expression one expands $u^2$ directly after writing $u=v+S(PV+K)/2$.

## Congruence at a prime half-length

Let $J_0$ be a product of distinct listed odd primes dividing $(T^2-1)/2$. For every such prime $x\equiv\pm(T-u)$ since the squares are congruent. The program considers every combination of signs by the Chinese remainder theorem. The primality of the listed factors is checked separately by [primes.py](../intervals/primes.py).

For a prime half-length $n\ge5$ both extra congruences used in the zero-carry calculation still hold:
$$
 2n\mid x,\qquad u\equiv c_0=(T+1)/4\pmod{2n^2}.
$$
Here is a direct proof. Write $s'=y-x$ and $t'=y+x$. Their product is $(9^n-1)/2\equiv4\pmod8$, so both have exactly one factor of 2. Every odd prime divisor has order of 9 equal to $n$ since it divides $9^n-1$ and cannot divide 8. Thus each is 1 modulo $2n$, and $s',t'\equiv2\pmod{4n}$. This gives the first congruence and $y\equiv2\pmod{2n}$. By Fermat and $T\equiv3\pmod8$, write $T=3+4na$ with $a$ even. Put $y=2+2nd$. Substituting in $x^2=y^2-(T^2-1)/2$ gives $n\mid2d-3a$. Since $2d-3a$ is even, $u-c_0=n(3a-2d)$ is divisible by $2n^2$. No assumption on the carry occurred in the proof.

In this prime case lift the CRT choice $w$ to be zero modulo $4n$. This is possible since $n$ does not divide $(T^2-1)/2$ by Fermat. Set $J=2nJ_0$, $G=4n^2$, $\kappa=2(S^{-1}\bmod G)(c_0-v)-PV$. For composite $n$ take $J=J_0$, $G=1$ and $\kappa=-PV$. In either case
$$
 x\equiv w(T-u)\pmod J,\qquad K\equiv\kappa\pmod G.
$$

## Recovery and numerical error

Let $I=S^{-1}\bmod J$ and take $\lambda$ congruent to $3w/2$ modulo $J$, using the inverse of two for odd $J$ and exact integer division for even $J$. Then
$$
 \delta=3I(w(T-v)-x_0)-\lambda PV,\quad z=\delta-\lambda K+J\ell,\quad K=\kappa+Gt'
$$
for integers $\ell,t'$. With $\alpha=3/\sqrt2$ and $\beta=G(\alpha-\lambda)/J$ put
$$
 \theta=(\alpha(T-PD-2v-(Q+3/4)/B)-3x_0)/S .
$$
For the tested carries $u<\sqrt{137T}$. The square of $(T-2u-u^2/T)/\sqrt2$ minus $x^2$ equals $2u^3/T+u^4/(2T^2)-1/2$. Both roots are positive and greater than $T/2$, so the root error is at most $5000/\sqrt T$. Using the above interval for $\eta$,
$$
 |\theta-z-\alpha K|\le
 (15000 B/\sqrt T+\alpha/4+\alpha B/(2T))/(BS)<0.54/(BS)
$$
since $\lfloor n/2\rfloor-m\ge15$.

For each selected pair $(p,q)$ the phase
$$
 q(\theta-\delta)/J-(q\beta-p)V/(4G)-p\kappa/G
$$
differs from $q\ell+pt'$ by $q(\theta-z-\alpha K)/J+(q\beta-p)(K-V/4)/G$. The upper key is initialized at $P=P_0B,Q=cB$ and then each digit contribution is added. Dropping these initial terms would generally shift the phase. The code uses $R=2^{4n+256}$ and $a_0=\lfloor R\alpha\rfloor$. Substituting $a_0/R$ in the first residual costs at most $qT/(SJR)$, less than one unit at scale $U=2^{40}$ because $q<SBJ$ and $UBT<R$. The certified radius is
$$
 \left\lfloor\frac{54Uq}{100SBJ}\right\rfloor+
 \left\lfloor\frac{U(|qG(a_0-\lambda R)-pRJ|+qG)(V+8)}{4RJG}\right\rfloor+500 .
$$
The two downward roundings and fewer than 160 per-digit floors cost less than the slack. Both radii are below $U/4$, so the nearest integers $k_j=q_j\ell+p_jt'$ are unique. With $\Delta=p_0 q_1-p_1 q_0=\pm1$ recover
$$
 K=\kappa+G\Delta(q_1 k_0-q_0 k_1).
$$
As in the zero-carry search, the grid scans all bins meeting the cyclic radius window and then tests the exact scaled circular distances. Aggregating keys modulo $2\cdot3^{10}U$ preserves the residues of the nearest integers modulo $2\cdot3^{10}$, giving the parity and ten-trit tests above. Final reconstruction and both digit tests use arbitrary precision. The last check is the exact integer square equality.

The code uses one thread. The lower temporary entries, permanent entries and grid entries use 32, 24 and 24 bytes per leaf in total on the tested 64-bit platform. Their count is explicitly bounded by 9500000. The bin array has at most $2^{22}+1$ entries of four bytes. Lower tree arithmetic fits signed 128 bits since the magnitudes are below $100\cdot3^{65}$. Upper arithmetic fits signed 192 bits since $P<5B$, $Q<137B$ and the retained bounds on $E$ keep every intermediate below $10000\cdot3^{78}$. The stored low 128 bits suffice for $P$ itself. At most 79 residues below $2\cdot3^{10}U$ are added in each key, fitting unsigned 64 bits. The audit checks the product of the two leaf counts against the signed counter limit.

## Reproduction

The first three columns of each log give the zero-based CRT index, number of primes and carry. Next come $n,i,m,\log_3 V$, both $(p,q)$ pairs, both radii, the lower and upper leaf counts, matched pairs, pairs passing parity and ten-trit tests, pairs with $K$ in range, full digit hits and square hits. A pair count is local to one CRT choice. Aggregating counts does not certify distinct integers across the choices.


Only the six jobs needed through length 1676 are included. Run python3 -B audit.py for the recorded bounds. To repeat the calculation, run sh build.sh and then set EVEN_OUT to an empty directory before running python3 -B run.py. Compare the output logs by name.

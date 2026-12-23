# Why simultaneous end tests and an approximate square can survive

This is a construction of **false positives** for H2, not solutions. The low lifting step is [checked in Lean](../formal/LowLift.lean). The rest is an elementary argument.

Put $T=3^n$, $h=\lceil n/2\rceil$, $H=3^h$, $e=2h-n$ and $R(u)=(T^2+1)/2-2Tu+u^2$. Fix a positive integer $M$ prime to 3. For each of the three suffixes 20,142,412 modulo 729, and every sufficiently large $n$, there are positive integers $u,x$ satisfying

- $10u<T$, $(T-1)/2\le u^2<T$, $v_3(x)=1$, and the prescribed suffix,
- the low $i=\lfloor n/8\rfloor$ digits of $A=2u-1$ and $B=T-1-u^2$ are legal (0 or 1), as are the top $m+1$ and $m$ digits respectively in widths $h+1,n$, with $m=\lfloor n/8\rfloor$,
- $2x^2\equiv 2R(u)\pmod{M3^i}$ and $0<\sqrt{R(u)}-x=O_M(3^{-n/8})$.

The missing conditions are the interior digits and exact equality. In particular a nonzero error in the root, however small, matters.

## High intervals

Write $a=2u/H$ and $F(a)=3^e a^2/4=u^2/T$. At level $j$ consider the intervals
$$
 I=[p,p+1/2]/3^j,\qquad J=[q+1/2,q+1]/3^j
$$
where $p$ begins with 1 and uses 0,1 and $q$ has $j$ digits in 1,2. We can choose them nested with $|F(I)\cap J|\ge 1/(16\cdot3^j)$. At depth one take $(p,q)=(4,1)$ for $e=0$ and $(3,2)$ for $e=1$. Both give the required overlap.

Write $L=1/(2\cdot3^j)$. The two children of each interval are its outer thirds. On the first starting interval the derivative of $F$ lies in $[2/3,3/4]$, and on the second in $[3/2,7/4]$. When splitting an interval into two children and a gap, some child meets the other interval in length at least the minimum of the old overlap, the smaller child length and half the other interval's length minus half the gap length. Indeed if both children are met, the other interval either covers one child or lies within the parent. If only one is met, the same bound follows by considering whether the overlap reaches the gap.

For $e=0$ split $J$ first, retaining overlap at least $L/8$ because $|F(I)|\ge2L/3$. Then split $F(I)$, with gap at most $L/4$, retaining at least $L/24$. For $e=1$ first split $F(I)$, with gap at most $7L/12$, then $J$ against a child of length at least $L/2$. Again at least $L/24$ remains. This proves induction.

Take $F(a)$ in the central half of the overlap at depth $m$. This leaves a real interval for $u$ of length $\gg H/3^m$. Both $F(a)$ and $a$ are away from the endpoints by $\gg3^{-m}$, so replacing $a$ by $A/H=a-1/H$ preserves the prefix. Digitwise complementation gives the required digits of $B$.

## Congruence and approximation

Use [LowLift.all_lift](../formal/LowLift.log) to fix $u,x$ modulo $3^i$. Modulo $M$ take $u=T-1-r$, $x=r-1$, where $r=(T^2-1)/8$ is an integer. This solves the equality before reduction since $(1+r)^2-(r-1)^2=4r$. Combine by CRT into classes modulo $S=M3^i$. Write $u_0$ for the first allowed displacement in the real interval and $x_0$ for the chosen root residue. The interval holds $N\gg_M 3^{n/4}$ successive displacements $u_0+Sj$.

Take a convergent $p/q$ of $\sqrt2$ with $q\le\min(N,T^{1/4})$ as large as possible. Consecutive denominators grow by a factor at most three, so $q\gg_M T^{1/4}$. Set $\rho=(\sqrt{R(u_0)}-x_0)/S$ and $k=\lfloor q\rho\rfloor-16$. Take $0\le j<q$ with $pj\equiv k\pmod q$ and $x=x_0+S(k-pj)/q$. On the interval the derivative of $\sqrt{R(u)}$ differs from $-\sqrt2$ by at most $12/\sqrt T$ for large $n$, by differentiating and using $u<\sqrt T$. Thus
$$
 (\sqrt{R(u_0+Sj)}-x)/S=\rho-k/q+E,\qquad
 |E|\le 1/q+12q/\sqrt T\le13/q.
$$
Since $16/q\le\rho-k/q<17/q$, the asserted strict error bounds follow.

[examples.py](examples.py) uses integer arithmetic for both parities at $n=512,513,2048,2049$, $M=12320$, $i=\lfloor n/8\rfloor-6$, $m=\lfloor n/8\rfloor$. The six-digit adjustment keeps the modulus manageable. It lower-bounds the number of accurate trits by comparing $|R(u)-x^2|$ with $x/3^k$. See [examples.log](examples.log).

## Variable auxiliary modulus

The same construction allows a growing auxiliary modulus. Take $i\ge6$, $m\ge1$, $S=M3^i$, $\gcd(M,3)=1$. For any fixed $\epsilon>0$ assume
$$
 S\le T^{1/4-\epsilon},\qquad S^2 3^m\le T^{1/2-\epsilon}.
$$
Then the same conclusion holds, with error
$$
 0<\sqrt{R(u)}-x\ll S T^{-1/4}+ S^2 3^m T^{-1/2}\ll T^{-\epsilon}.
$$
Indeed the interval gives $N\gg\sqrt T/(S3^m)$ points uniformly and the chosen convergent has $q\gg\min(N,T^{1/4})$. Apply the preceding error bound $30S/q$. The constraints also guarantee the margin needed to replace $a$ by $A/H$. In particular when $i=m=\lfloor n/8\rfloor$ one may impose every such auxiliary modulus up to $T^{1/16-\delta}$ for fixed $0<\delta<1/16$, with root error $O(T^{-2\delta})$. Each modulus gives its own witnesses.

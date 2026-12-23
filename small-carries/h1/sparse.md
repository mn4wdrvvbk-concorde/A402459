# Normalized carries for H1

This is a necessary condition, not an exclusion of H1. The prefix method adapts the [even-length certificate](../h3/README.md) with a different sign and an independent normalization.

Suppose the forbidden equality holds. Strip $2s$ trailing zeros from the square, $s=v_3(x)$. Write $N=n-s$, $t=3^N$, $x/3^s=t+v$. By the [previous elementary bounds](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e94de4776d5a5629b6d7885f98d56e8d36/carries/gaps/README.md), $v$ is odd, prime to three, $0<v<t/4$, $v^2\ge t$. The normalized carry $C=\lfloor v^2/t\rfloor$ equals $\lfloor c/3^s\rfloor$ for the original H1 carry $c$. Put $A=2v+C$, $b=v^2-Ct$. Both use digits 0 and 1, and both are less than $t/2$.

**Result.** With $j=N-2g$ and $g$ the initial distance between ones, $C$ determines $j$ and hence the parity of $N$. The possible normalized carries have density zero. If $C$ has at most two nonzero ternary digits, then either
$$
C\in\{1,2,5,7,8,9,15,20,21,27,45,63,82,189,245,246,567,738,1701,2214,5103,15309\}
$$
or $C=4\cdot3^r$ with $r\ge0$, $j=r+2$ and $g>r$.

## Prefix bounds

Put $k=g$, $B=3^k$, $P=3^j$, $z=v^2/t=C+b/t$. We have $t=PB^2$ and $PB\le A<3PB/2$. Since $2v\le A<9v/4$,

$$
16C/9<P<81(C+1/2)/16.
$$

If $R=\lfloor\log_3 C\rfloor$, this forces $j=R+1$ or $R+2$. The upper bound follows from $C\le 3^{R+1}-1$. The endpoints have ratio less than three for $C\ge10$. For $C=5$ these inequalities still permit $P=27$, but this would require $27\le A/B<2\sqrt{27\cdot5.5}+5/3<27$. With this exception removed, for $C=1,\ldots,9$ the only possible $P$ values in order are $3,9,9,9,9,27,27,27,27$.

Write $A=B(p+f)$ with integer $p$ and $0\le f<1/2$. Then

$$
z=(p+f-C/B)^2/(4P).
$$

For fixed $j,p,k$, two distinct carries would have their $z$ values in the same order but separated by more than $1/2$. The corresponding square-root arguments $p+f-C/B$ would differ by less than $1/2$ in that order. The derivative of $w^2/(4P)$ on those positive arguments is at most $3/4$, impossible. When $k\ge j+2$, $C/B<1/16$, so the same reasoning works across all such $k$ since $(3/4)(1/2+1/16)<1/2$. Thus at most $(j+2)2^j$ carries occur for a given $j$ over all lengths, from the $2^j$ possible prefixes $p$. Summing gives $O(X^{\log_3 2}\log(2X))$ possible carries up to $X$.

The exclusion of $C=3$ is already covered by [Peng’s dk_three](../PRIOR.md). For $C=3$ the digits of $2v+3,v^2$ modulo 9 require $v\equiv-1\pmod9$. If $v=-1+3^i q$ with $i\ge2$ maximal, $i<N$ by size. At position $i$ the two digits would be $2q,-2q$ modulo three, impossible.

For $C=4\cdot3^r$ the size bounds force $P=3^{r+2}$. Put $v=2\cdot3^{r+k+1}+\delta$. Since $C\le z<C+1/2$ and $v$ is odd, $0<\delta<3^{k+1}/8$. If $k\le r$, the lowest $k$ digits of $A$ give all of $2\delta$, and the lowest $2k$ digits of $b$ give all of $\delta^2$. Both must be legal, forcing $\delta=2\cdot3^i$ by [rigidity](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e94de4776d5a5629b6d7885f98d56e8d36/carries/oeis-a402459.R3.lean), contrary to oddness.

## Finite exact checks

Run `python3 sparse.py` and compare with [tests.log](tests.log). The code lists possible values before the elementary removal of 3.

For $R\ge26$, put $q=C/P$. Then
$$
A/(PB)=2\sqrt{q+b/(tP)}+q/B.
$$
The normalized prefix lies in the ternary set $1.[01]\ldots$. For $a=j-R=1,2$ and leading digit $w=1,2$, take $q=w/3^a$ with an extra digit $h/3^{a+d}$ for $1\le d\le25$, or add the entire interval $[0,2/3^{a+26}]$. Skip $4\cdot3^r$. Use $0\le b/(tP)<1/(2\cdot3^{26})$. Test $1\le k\le25$ and the whole remaining range $0\le 1/B\le 3^{-26}$. The 5,278 boxes all miss the allowed set even at 50 digits after the point. Square roots are rounded outward by integer square roots.

For $R<26$ test $1\le k<j+16$ individually, then cover the tail by letting the subtracted $C/B$ vary from zero to $C/3^{j+16}$. The initial integer prefix $p$ is among $z_0-1,\ldots,z_0+3$ where $z_0=\lfloor\sqrt{4CP}\rfloor+\lfloor C/B\rfloor$, since $2\sqrt{P(C+1/2)}-2\sqrt{PC}<\sqrt{P/C}/2\le3/2$. In the tail $\lfloor C/B\rfloor=0$. Recursively bracket $A/B$ and $b/t$ by intervals $[m/3^i,(m+1/2)/3^i]$ for each allowed prefix. Reject disjoint square intervals using the exact displayed formula for $z$. When $i=k$ is reached test the complete root directly, and at depth 14 retain all remaining possibilities. The extra coarse rejection $P\ge5C+3$ in the code follows from $P<(2+v/t)^2(C+1/2)$ and $v/t<\sqrt{3/2}-1$.

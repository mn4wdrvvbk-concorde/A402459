# Elementary power-law digit counts in R3.H2

Let $u>0$ be an integer with $u^2<3^n$ and all $n$ ternary digits of $u^2$ in $\{1,2\}$. Put $h=\lceil n/2\rceil$. Assume $A=2u-1$ uses only digits 0 and 1. Count its digits in width $h+1$ including possible padding on the left. Write $w$ for the number of ones, $z$ for the number of zeros, and $t$ for the number of changes between consecutive digits within this width.

Put $m=(w+1)/2$, an integer since $A$ is odd. Then
$$
n\le m^3+2m^2,\qquad n\le(2z+2)^2+9,\qquad
2w\le \tfrac52(t+3)^2+9.
$$
In particular $w=\Omega(n^{1/3})$, $z=\Omega(n^{1/2})$, and $t=\Omega(n^{1/6})$ without a cutoff. These estimates do not require existence of the other square.

## The ones

Write $a=2u=A+1=\sum \alpha_i3^i$, with $\alpha_0\in\{1,2\}$ and all higher coefficients 0 or 1. Expand $a^2=\sum c_i3^i$ by ordinary polynomial convolution without carrying. Then $c_i\ge0$ and $\sum c_i=(2m)^2$. Write $b_i$ for the digits of $u^2$. The integers
$$
k_0=0,\qquad 3k_{i+1}=k_i+c_i-4b_i
$$
are integral by the identity of the two expansions. Every $k_i\ge-3$, since the low part of $4u^2$ computed as four times the low digits of $u^2$ is smaller than $4\cdot3^i$. For $0\le i<n$ one has
$$
c_i+k_i-k_{i+1}=4b_i+2k_{i+1}\ \ge\ 2\,\mathbf1_{k_{i+1}\ \mathrm{odd}}.
$$
Indeed $k_{i+1}=-3$ would require $b_i=2$ since $k_i+c_i\ge-3$. Also $k_n\le0$, as the full digit expansion of $u^2$ has been consumed while the uncarried expansion may have terms left. Since $-k_n=\sum_{j\ge n}c_j3^{j-n}\le3$, summing the left side gives at most $(2m)^2$ except when $c_{n+1}=1$, when the bound is $(2m)^2+2$. This exception requires $n=2h-1$, $k_n=-3$, $c_n=0$ and $b_{n-1}=2$.

List the $2m$ exponents with multiplicities in increasing order and pair them consecutively as $(s_j,r_j)$, with $s_j\le r_j$. Put $l_j=r_j-s_j$. Modulo 2 all off-diagonal terms cancel, so $k_{i+1}$ is odd precisely when $2s_j\le i<2r_j$ for some pair. Writing $L=\sum l_j$, there are $2L$ such indices for $0\le i<n$, except in the case $c_{n+1}=1$, when the last index is cut off and the count is $2L-1$. Thus $L\le m^2$ in general, or $L\le m^2+1$ in the exceptional case.

Now $u=\sum 3^{s_j}v_j$ where $v_j=(3^{l_j}+1)/2$ has digit sum $l_j+1$. The ternary digit sum is subadditive since carrying decreases it. For each diagonal term $v_j^2$ its digit sum is at most $2l_j+1$, as follows. Define $H=(9^k-1)/4=2\sum_{a=0}^{k-1}9^a$, of digit sum $2k$. By direct expansion,
$$
v_j^2=
\begin{cases}
9^kH+3H+1 & (l_j=2k),\\
9^{k+1}H+3\cdot9^k+3H+1 & (l_j=2k+1).
\end{cases}
$$
This gives the bound by subadditivity. Each cross term $2v_iv_j$ has digit sum at most $2+2\min(l_i,l_j)$ by expanding the factor with the larger index length. Hence
$$
n\le s_3(u^2)\le m^2+2\sum_j l_j+2\sum_{i<j}\min(l_i,l_j)
=m^2+(m+1)L-\sum_{i<j}|l_i-l_j|.
$$
This suffices unless $L=m^2+1$. Then $\sum_{i<j}|l_i-l_j|\ge m-1$, since for $m>1$ the lengths cannot all be equal and the cut between the minimum and higher values has at least $m-1$ pairs. Also $s_3(u^2)\ge n+2$ because $b_{n-1}=2$ and if every other digit were one we would have $2u^2=5\cdot3^{n-1}-1\equiv4\pmod8$, impossible since $n$ is odd. Together these give the claimed bound even in this case.

## A signed carry estimate

For any signed representation $4u=\sum \beta_i3^i$, write $c_i=\sum_{j+k=i}\beta_j\beta_k$, $C=(\sum|\beta_i|)^2$, and define $3k_{i+1}=k_i+c_i-16b_i$ with $k_0=0$. Then $\sum |c_i|\le C$. Let $D_i$ be the distance from $k_i$ to $[-16,-8]$. Both maps $v\mapsto(v-16b)/3$ for $b=1,2$ preserve that interval, so $3D_{i+1}\le D_i+|c_i|$. Summing gives $\sum_{i=1}^n D_i\le(8+C)/2$. At most this many indices for $1\le i\le n$ fall outside the interval.

Let $F$ count the nonzero $c_i$ for $0\le i<n$. Within the interval the only odd transitions for $c_i=0$ are $-13\to-15$ and $-11\to-9$; the destinations permit no further zero-coefficient step. Thus for $1\le i\le n$ with odd $k_i$ inside the interval either $i\ge n-1$, or $c_i$ or $c_{i+1}$ is nonzero. We conclude
$$
\#\{1\le i\le n:k_i\text{ odd}\}\le C/2+2F+6.
$$
Parity here means $k_i\equiv\sum_{2j<i}\beta_j\pmod2$ by the same cancellation as before.

## Zeros and changes

Let $E$ be the ternary word obtained from $A$ by interchanging 0 and 1 in width $h+1$. The equality $4u=3^{h+1}+1-2E$ gives $C\le(2z+2)^2$. For $0\le i<n$ the only coefficients possibly nonzero modulo four are $c_0=1$ and $c_{h+1}=\pm2\bmod4$ when present. Hence $F\le C/4+5/4$. The parity rule counts all $n$ indices, since the low constant is odd and $2(h+1)>n$. This proves the asserted bound on zeros.

Instead use $4u=2+(3-1)A$. Its coefficients are $2-A_0$ at zero, $A_{i-1}-A_i$ for $1\le i\le h$, and $A_h$ at $h+1$. Thus $C\le(t+3)^2$ and $F\le C$. The parity of $k_i$ is $A_{\lfloor(i-1)/2\rfloor}$, giving at least $2w-3$ odd indices. This proves the third estimate.

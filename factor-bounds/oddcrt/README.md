# Odd-length filters using congruences on both roots

We use the [odd-length trees and centered approximation](../odd/README.md) with additional congruences. This covers the 22 odd lengths between 769 and 899 where the [interval search](../intervals/check.log) did not certify $c<20$. It is a restricted finite search. In particular it says nothing about unbounded carries.

Write $L=2n+1$, $T=3^n$, $M=(3^L-1)/2$, $x=T+u$, $c=\lfloor u^2/T\rfloor$, $y^2=x^2+M$, $a=y-x$, $b=y+x$, so $ab=M$. We use the [same residue reduction](../../small-carries/center/README.md). For even $n$ only $c=3,4$ need testing. For odd $n$ the list is $7,9,12,13,15$.

## Congruence inputs

Our congruences have the form
$$
 x\equiv X_0\pmod A,\qquad y\equiv W x+Y_0\pmod C.
$$
Both moduli are coprime to 3. We use the following three variants.

1. For the 20 lengths other than 857 and 899, take the indicated initial segment of the [prime factors](../intervals/data.txt) of $M$. The selected primes are distinct. Put $A=1$, $C$ their product, $X_0=Y_0=0$. Each prime $p$ divides $a$ or $b$. Thus $y\equiv\pm x\pmod p$. Run all sign assignments, combining them into $0\le W<C$ by the Chinese remainder theorem. The audit checks membership in the [prime catalogue](../intervals/primes.txt) used by [primes.py](../intervals/primes.py). This uses the primality checks there.
2. At $L=857$, no factor list is needed. The length is prime by trial division. Every prime $p\mid M$ is odd, and the order of 3 modulo $p$ divides 857 and is greater than 1. Hence $p\equiv1\pmod{1714}$, giving $a,b\equiv1\pmod{1714}$. It follows that $857\mid x$ and $y\equiv1\pmod{857}$. Since $M\equiv1\pmod8$, the square residues $0,1,4$ give $4\mid x$ and $y$ odd. Take $A=3428$, $C=1714$, $X_0=W=0$, $Y_0=1$.
3. At $L=899=29\cdot31$, put $M_d=(3^d-1)/2$. The six selected distinct primes have product $J_0=M_{29}M_{31}$ and $\gcd(M/J_0,J_0)=1$, checked exactly. Assign these six primes in every way to $a$ and $b$, giving products $a_0,b_0$. Every prime of $M/J_0$ has order 899, since the only other possible orders greater than one are 29 and 31 and would put that prime in $J_0$. Thus $a\equiv a_0$ and $b\equiv b_0$ modulo 1798. Consequently $x\equiv(b_0-a_0)/2$ and $y\equiv(a_0+b_0)/2$ modulo 899. Here $M\equiv5\pmod8$, so $x\equiv2\pmod4$ and $y$ is odd. Take $A=3596$, $C=1798J_0$. Combine the two conditions on $x$ to get $X_0$. Choose $W\equiv0\pmod{1798}$ with $W\equiv1\pmod{a_0}$ and $W\equiv-1\pmod{b_0}$. Choose $Y_0$ odd, zero modulo $J_0$ and equal to $(a_0+b_0)/2$ modulo 899. This gives both congruences.

## Phase and error radius

Use $h=\lceil n/2\rceil$, $S=3^i$, $B=3^m$, $V=3^{h+1-i-m}$, $D=SV$. Put
$$
 P=\lfloor(2u+c)/D\rfloor,\quad U=\lfloor P/2\rfloor D,
 \quad u=U+Sk+v,\quad y=y_0+Sz,
$$
where $0\le v,y_0<S$, $-1\le k<V$. Define $\alpha=2/\sqrt{10}$ and
$$
 H=(5T+2U+2v+3Z/5)/\sqrt{10}.
$$
Then $|H+\alpha Sk-y|\le K/B$ as follows.

* In [oddcrt.cpp](oddcrt.cpp), $Z=(PD/2+D/8)^2/T$ and $K=1$. The [centering estimate](../odd/README.md) still works for $m\ge10$ since $0.126\cdot5.2\cdot3^{-10}<0.001$, so the bound $u+U_*<8.001\sqrt T$ remains valid.
* In [prime857.cpp](prime857.cpp) and [case899.cpp](case899.cpp), $Q=\lfloor Bu^2/T\rfloor$ is tracked by the upper tree, starting at $c$ and appending each chosen square digit. Use $Z=(Q+1/4)/B$. The remaining digits of $u^2$ are 0 or 1, so $|Z-u^2/T|\le1/(4B)$. The Taylor remainder from the original calculation is below $500/\sqrt T$. Thus $K=1/20$ suffices since $3/(20\sqrt{10})+500\cdot3^{68-150}<1/20$.

Let $I_A,I_C$ be inverses of $S$ modulo $A,C$, with $I_1=0$. Set $\lambda=W-C$ except at 857 where $\lambda=0$. Write
$$
 d=I_A(T+U+v-X_0),\quad
 F=\frac{(H-y_0)/S-I_C(W(T+U+v)+Y_0-y_0)}{C},
 \quad \gamma=\frac{A(\alpha-\lambda)}{C}.
$$
Then $(k+d)/A$ is an integer and $z-I_C(W(T+U+v)+Y_0-y_0)-\lambda k$ is divisible by $C$. Substitution gives an integer $j$ such that
$$
 |F+\gamma k/A-j|\le K/(SBC).
$$
For any coprime $p,q$ with $q>0$ this implies
$$
 \left|qF-\frac{pd}{A}-\left(qj-p\frac{k+d}{A}\right)\right|
 \le \frac{Kq}{SBC}+\frac{V}{A}|q\gamma-p|.
$$
The phase $qF-pd/A$ splits into one term depending only on the high prefix and one linear in $v,y_0$. The program stores the negative of the latter. In the first variant $d=0$. In the second and third variants the factor $C/A$ in the scaled correction is $1/2$ and $J_0/2$, respectively.

For each of two approximants the program tests circular distance using the [two-dimensional grid](../odd/README.md). Let $N$ be the nearest integer to the first phase. Then
$$
 k\equiv A\big((-p)^{-1}N\bmod q\big)-d\pmod{Aq}.
$$
The test requires $Aq>V+1$, so this recovers at most one $k\in[-1,V)$. Final digit and square tests are exact.

## Fixed-point bounds and checks

Set $R=2^{4n+256}$, $r_0=\lfloor R\alpha\rfloor$. For $\gamma_0=A(r_0/R-\lambda)/C$, the program uses
$$
 |q\gamma-p|\le |q\gamma_0-p|+Aq/(CR).
$$
The two terms in the resulting radius are separately floored after scaling by $2^{64}$ and 20 is added. The original implementation bounds still apply. In particular $q<SBC$, so the extra denominator $C$ cancels in bounding the effect of replacing $\alpha$. Terms involving congruences use exact integer arithmetic before fixed-point reduction. With $m\le68$, both $\lfloor P/2\rfloor^2$ and $Q$ are below $2^{220}$. The 256 extra fractional bits and the final truncations therefore cost less than the allowance for both phases and for nearest-integer recovery.

For the expanded top depth 68, the only such run has even $n$ and $c\le4$. At each surviving node with $B'=3^j$, $P<1.5B'$ and the two top inequalities give $|E|<17B'$ for $E=4B'Q-9P^2$. This also holds at the root. A prospective child has absolute error below $260B'$ before testing. Thus all signed comparisons fit since $130000\cdot3^{67}<2^{127}$. The low tree uses $i\le41$.

## Reproduction

Run in this directory with Python 3.9 or later, a C++17 compiler supporting signed and unsigned 128-bit integers, a 64-bit unsigned long and GNU MP with gmpxx. Set `GMP_PREFIX` if needed.

```sh
python3 -B audit.py
python3 -B samples.py
sh replay.sh
```

The [audit](audit.py) checks residue classes, CRT assignments, approximation errors, radii, parameter ranges, coverage, final counts and common tree sizes. It re-enumerates small trees and compares each available matching tree size with the session 8 logs. The [sample checker](samples.py) extracts the first 48 low and 48 high entries from selected cases of all three programs. It compares each of the two scaled keys per entry with an independently floored expression obtained with Python integers and an exact integer square root. The [full replay script](replay.sh) starts without any partial logs and compares each regenerated log byte for byte. It runs one case at a time.

Each row ends with the 15 fields of the [centered search](../odd/README.md). In the 20 general CRT cases three extra fields appear at the beginning, giving the number of selected primes, sign index and grid exponent. The 899 rows have only the sign index as an extra field. Sign indices start at zero and use lexicographic order on the selected primes in file order with $+1$ before $-1$. The 857 rows have no extra field. The [audit output](audit.log) reports length, row count, matched pairs, recovered middle blocks, legal digit checks and exact solutions.

The code generators `make.py`, `make857.py` and `make899.py` may optionally be run in that order to derive the three sources from [fast.cpp](../odd/fast.cpp).

## Results and scope

The [22-length audit](audit.log) covers 1726 rows, 17,264,716 matched pairs and 7,324,069 recovered middle blocks. No block passed every digit test. At length 857 the two rows recovered 3,783,058 middle blocks. At length 899 the 320 rows recovered 3,391,794. The [independent sample check](samples.log) verified 1536 phase keys across eight inputs.

Together with the [four earlier odd lengths](../odd/README.md) and the [interval checks](../intervals/check.log), these computations cover every odd length from 723 to 899 for $3\le c\le19$. They rely on the same carry reduction as the session 8 calculation. A complete repeat of every new log is available via the replay script. The checks reported above are the audit and sample checks.

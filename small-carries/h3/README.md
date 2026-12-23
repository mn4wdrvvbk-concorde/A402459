# Positive carries at even lengths in A402459

These are necessary conditions for a failure of [H3](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e/carries/oeis-a402459.R3.lean). They do not prove H3. The general size and parity bounds below are elementary. The two-digit classification uses a finite exact computation and the established exclusion through 160 digits.

## Results

Write $T=3^n$, $y=T-u$, $c=\lfloor u^2/T\rfloor>0$ and let $a=2u-c-1$, $b=T(c+1)-u^2-1$. The hypotheses give $10u<T$, $3\mid x$, $0\le a,b<T/2$, and $a,b$ have only digits 0 and 1 in base three. We assume the forbidden equality

$$
2x^2+2(b+Ta)+1=T^2.
$$

Put $h=\lfloor\log_3 a\rfloor$, $k=n-h$, $j=2h-n$, $P=3^j$, $B=3^k$ and $p=\lfloor a/B\rfloor$.

1. **The positive carry fixes the parity of $n$.** It determines $j$ uniquely, with $n=j+2k$, $k\ge 2$ and $j\ge 1$.
2. **The carry set has density zero.** For any fixed $j$, at most $(j+1)2^j$ different carries can occur over *all* lengths. When $k\ge j+2$, the leading $j+1$ digits of $a$ determine $c$ by $c=\lfloor p^2/(4P)\rfloor$, independently of $k$.
3. **Sparse positive carries.** If the ternary expansion of $c$ has just one nonzero digit, then $c\in\{1,2,27,81\}$. If it has exactly two nonzero digits, either $c=4\cdot3^r$ for some $r\ge0$, with $j=r+2$ and $k\ge j-1$, or
$$
c\in\{8,20,21,45,82,135,245,738,1701,2214,5103,6642,45927\}.
$$

## Size and parity

Set $z=u^2/T=c+1-(b+1)/T$. As $c\ge1$ and $10u<T$, we have $T>100$ and hence $T\ge243$. Thus
$$
c+\frac{497}{1000}<z<c+1,\qquad
a=2u-c-1>2u\left(1-\frac{c+1}{20c}\right)\ge\frac95 u.
$$
Here $z\ge c+1/2-1/(2T)$, so the slight relaxation in the lower bound is intentional. Since $3^h\le a<3^{h+1}/2$ and $a<T/5$ we have $k\ge2$ and
$$
\frac{16}{9}\left(1-\frac{c+1}{20c}\right)^2\left(c+\frac{497}{1000}\right)<P<4(c+1).
$$
For $c=1,2$ the only possibilities are respectively $3,9$. For $c\ge3$ the ratio of upper to lower endpoint is decreasing and already less than 3 at 3. Consequently $j$ is unique and positive. Writing $R=\lfloor\log_3 c\rfloor$, the same inequalities give $R+1\le j\le R+2$. These bounds also imply $c<z<25P/36$.

## Counting

Write $a=B(p+f)$, where $0\le f\le(B-1)/(2B)$. Then
$$
z=\frac{(p+f+(c+1)/B)^2}{4P}.
$$
The derivative of $t^2/(4P)$ on the range from $p$ to the parenthesized argument is less than $5/6$, by $z<25P/36$. Suppose two carries at the same $j,p,k$ differ by $d\ge1$. The corresponding $z$ values differ by more than $d-503/1000\ge497d/1000$. But their difference is at most
$$
\frac56\left(\frac{B-1}{2B}+\frac dB\right)\le\frac{25}{54}d
$$
since $B\ge9$. This proves uniqueness.

For $k\ge j+2$ we have $B\ge 9P$ and hence
$$
0\le z-\frac{p^2}{4P}
<\frac56\left(\frac12+\frac{25P/36+503/1000}{9P}\right)<\frac{497}{1000}
$$
using $P\ge3$. Thus $c<p^2/(4P)<c+1$. There are $2^j$ possible prefixes $p$ of length $j+1$ and $j$ exceptional values of $k$ from $2$ through $j+1$. This proves the claimed count. Summing over $3^j<4(C+1)$ gives $O(C^{\log_3 2}\log(2C))$ possible carries $c\le C$.

## Finite input and residue filter

The equality implies $x^2=(T^2-1)/2-(b+Ta)$. Since $a<T/5$ has no digit 2, its length is at most $n-1$, so $b+Ta\le(T^2/3-1)/2$. Therefore $x^2$ has exactly $2n$ digits in 0 and 1, and incrementing them gives $(T-u)^2$. We use the two existing Lean checks [through 128 digits](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a402459.R1.H1.lean) and [through 160 digits](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a402459.R1.H2.R1.H1.lean) to infer $n\ge81$. In the second check take $d=y-x,e=y+x$. Indeed $2de=T^2-1$, $4d<e<6d$ follows by squaring $3y<5x$ and $5y>7x$ using $T^2/3\le x^2\le(T^2-1)/2$, and $e=d+2x$.

Reducing the equality modulo 9 gives $b\equiv4$ and $u^2\equiv4$, hence $u\equiv2,7$. Since $a\equiv0,1,3,4$, we must have $c\not\equiv5,6,7\pmod9$.

## Exact interval certificate

Run `python3 sparse.py` with Python 3.9 or later. No floating point arithmetic is needed.

For $R\ge15$, put $s=j-R\in\{1,2\}$, $q=c/P$. The normalized prefix
$$
\frac{a}{PB}=2\sqrt{q+(z-c)/P}-\frac{q+1/P}{B}
$$
has ternary form $1.[01][01]\ldots$, padding with zeros. If the leading digit of $c$ is $w$, a second nonzero digit $v$ at distance $d$ gives $q=(w+v/3^d)/3^s$. The script uses exact values for $1\le d<16$ and a single interval from $w/3^s$ to $(w+2/3^{16})/3^s$ for larger distances or no second digit. For $2\le k<16$, $1/P\le3^{-\max(16,81-2k)}$. For $k\ge16$ we use $0\le1/B\le3^{-16}$ and $1/P\le3^{-16}$. Square roots are rounded down on the grid $3^{-30}$ by integer square root, and one grid step is added to upper bounds. The function `prefixes` descends through the 30 fractional digits, using the interval $[p/t,(p+1/2)/t]$ for every prefix $p$ at scale $t$. All 1845 boxes are excluded. The sole omitted pattern is $q=4/9$, i.e. $c=4\cdot3^r$ with $j=r+2$.

For $R<15$ we have $j\le16$, $k\ge33$ and $(c+1)/B\le3^{-18}$. Enumerate both indices $j$ and all $p$ with $\lfloor p^2/(4P)\rfloor=c$ and legal digits. At scale $m=3^i$, $0\le i\le12$, choose prefixes $A=\lfloor ma/B\rfloor$ and $b'=\lfloor mb/T\rfloor$. With $D=3^{12}$, the quantity $z$ belongs to both
$$
\left[\frac{(A/m)^2}{4P},\frac{((A+1/2)/m+1/D)^2}{4P}\right],\qquad
\left[c+1-\frac{b'+1/2}{m}-\frac1D,c+1-\frac{b'}m\right).
$$
The script checks intersection after clearing denominators and appends independently 0 or 1 to both prefixes. The printed pairs $(c,j)$ are necessary candidates only.

Finally, for $c=4\cdot3^r$ the size bounds force $P=9\cdot3^r$. Then $a/(PB)>4/3-(4/9+1/P)/B>7/6$. A legal prefix above $7/6$ must start with $1.1$, so it is at least $4/3$. Thus $z\ge c+2(c+1)/(3B)$, giving $B>2(c+1)/3>8P/27>P/9$ and $k\ge j-1$.

# Minimum counts of digits and transitions

The following bounds apply to putative counterexamples with $0\le c<20$, after the [bounded checks](../center/README.md). A transition is a change between consecutive digits within the ordinary ternary expansion of $x^2$.

| Length | Additional condition | Ones at least | Zeros at least | Transitions at least |
|---|---|---:|---:|---:|
| $2n$ | none | $\lfloor n/2\rfloor+68$ | 71 | 67 |
| $2n+1$ | $c\notin\{4,12\}$ | 36 | $\lfloor n/2\rfloor+52$ | 35 |
| $2n+1$ | $c=4$ | 6 | $\lfloor n/2\rfloor+56$ | 7 |
| $2n+1$ | $c=12$ | 5 | $\lfloor n/2\rfloor+57$ | 4 |

For the even case $n\ge441$, and for the odd case $n\ge361$. Define $A$ as in the bounded check and $B=u^2-cT$ for odd lengths, $B=T-1-(u^2-cT)$ for even lengths. Count digits in the two legal blocks $A,B$, each padded to width $n$. The odd square is the concatenation of 1, $A$ and $B$. The even square is the digitwise complement of the concatenation of $A$ and $B$ within the alphabet 0,1.

[density.cpp](density.cpp) uses the two recurrences in the bounded check. On the low side it only requires the other square root to exist modulo 729. For odd lengths the extra square digit after the last chosen digit is already fixed because $3\mid u$. The affine carry at depth six is at least $-1$ and remains so, making the negative quotient branch exact. The high side retains 61 digits of $A$ starting at weight $3^{\lceil n/2\rceil+1}$ and 60 of $B$ starting at $3^{n-1}$. These do not overlap the 43 low digits for odd lengths or 60 for even lengths. An additional $\lfloor n/2\rfloor-1$ leading positions of $A$ are zero, so the odd expansion starts with an extra transition.

Each line of [density.log](density.log) contains the length parity, carry, parity of $n$, low and high depths, then two groups of ten values. Each group gives the number of paths, the minimum ones in each block, minimum zeros in each, minimum total ones, minimum total zeros, minimum transitions in each, and minimum total transitions. Minima can occur on different paths. Add the low and high minima in each column. These bounds allow independent choices at the two ends and omit all transitions outside the counted slices except the forced initial one for odd lengths. To reproduce, compile with C++17 and 128-bit integer support and run without arguments.

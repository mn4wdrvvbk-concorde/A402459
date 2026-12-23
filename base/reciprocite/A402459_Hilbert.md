# Une preuve courte du transfert des symboles

Cette annexe justifie les transferts utilisés pour les ordres 3, 6, 9 et 12, ainsi que l’accélération des orbites longues. Elle utilise la formule du produit pour le symbole de Hilbert quadratique. L’[autre preuve](A402459_Reciprocite.md) se fait par des matrices rationnelles.

## 1. Identification du symbole

Soit $\zeta$ une racine primitive d’ordre $n\in\{3,6,9,12\}$, $K=\mathbb Q(\zeta)$, $H=F(\zeta)\ne0$ avec $F\in\mathbb Z[Z]$, $N=|N_{K/\mathbb Q}(H)|$, et $q$ la partie de $N$ première à 6. Écrivons $\beta=1-U\alpha$.

Dans le test ordinaire, $U$ est impair positif et divisible par 3, $\alpha=\zeta^{-1}$, et $M=N_{K/\mathbb Q}(\beta)=\Phi_n(U)$. Posons $V=U$.

Dans le test scindé, $n=3$ ou $9$, $r=n/3$, $U$ est impair positif et
$$
\alpha=\pm\sqrt{-3}\,\zeta^{-(n+1)/2},\qquad V=-3U^2.
$$
On a $-3/\alpha^2=\zeta$, donc $\alpha$ engendre $K$. Comme $\sqrt{-3}\in K$, l’élément $\alpha$ est entier dans $K$. Les deux choix de signe donnent pour $M$ les polynômes
$$
M_\pm=1+3^r U^{2r}\pm3^{(r+1)/2}U^r,
$$
éventuellement dans l’ordre inverse. En effet, $\alpha^{-1}$ est racine de $\Phi_n(-3U^2)=M_+M_-$. Chaque facteur a degré $[K:\mathbb Q]$ et terme constant 1, et le changement de signe échange les deux.

Dans tous les cas, $M$ est positif, impair et premier à 3. À tout idéal premier $\mathfrak p\mid\beta$, on a $U\alpha\equiv1$, donc $\zeta\equiv V$ et $H\equiv F(V)$. Ainsi
$$
\gcd(F(V),M)=1
\quad\Longleftrightarrow\quad
(H)\ \text{et}\ (\beta)\ \text{sont premiers entre eux}.
$$
En effet, si un premier rationnel $p$ divise les deux entiers, au moins une place au-dessus de $p$ divise $\beta$, et toute telle place divise $H$. La réciproque découle de la même congruence. Cette condition n’impose aucune coprimalité de $M$ avec $N$.

Supposons la coprimalité vérifiée. Le produit des symboles locaux $(H,\beta)_{\mathfrak p}$ pour $\mathfrak p\mid\beta$ est alors le symbole de Jacobi $J(F(V),M)$. Pour le voir, le premier local est impair et $H$ une unité, d’où
$$
(H,\beta)_{\mathfrak p}=
\left(\frac{F(V)}p\right)^{f_{\mathfrak p}v_{\mathfrak p}(\beta)}
$$
par la formule du symbole de Hilbert aux places impaires. Les exposants se somment à $v_p(M)$ au-dessus de chaque premier rationnel $p$.

## 2. Périodicité

Si $U'\equiv U\bmod 24q$, tous les idéaux premiers divisant $H$ au-dessus de premiers rationnels autres que 2 et 3 voient la même réduction de $\beta$ et $\beta'$. Un symbole nul reste donc nul, et réciproquement. Dans les autres cas appliquons la formule du produit.

- Aux places impaires divisant $H$, le quotient $\beta'/\beta$ est une unité congrue à 1 modulo la place, y compris au-dessus de 3. C’est un carré par le lemme de Hensel.
- Aux places au-dessus de 2, le quotient est dans $1+8\mathcal O_{K_{\mathfrak p}}$ puisque $M$ est impair. Il est donc encore un carré par Hensel.
- Toutes les places archimédiennes sont complexes. Aux autres places finies impaires où les deux éléments sont unités, le symbole est 1.

Les contributions hors des places divisant $\beta$ ou $\beta'$ restent ainsi inchangées. Le produit global vaut 1, donc le symbole de Jacobi voulu dépend uniquement de $U\bmod24q$. Cet argument permet aussi de retirer les puissances répétées des premiers de $q$.

## 3. Réduction supplémentaire pour certaines orbites longues

Prenons le test ordinaire avec $n=9$ et supposons que le programme vérifie explicitement une racine commune $\xi$ de $\Phi_9$ et $F$ modulo $q>1$. Alors
$$
 J(F(U),\Phi_9(U))=
 J(F(U_0),\Phi_9(U_0))\,
 J(1-U\xi^{-1},q),
$$
où $U_0>0$ est congru à $U$ modulo 24 et à 0 modulo $q$.

En effet, $\mathcal O_K=\mathbb Z[\zeta]$. L’évaluation en $\xi$ donne une surjection $\mathcal O_K\to\mathbb Z/q\mathbb Z$. Son noyau $I$ contient $(H)$ et a norme $q$. Comme la norme de $(H)$ vaut $N$, les deux idéaux ont exactement les mêmes facteurs premiers, avec multiplicités, à l’écart de 2 et 3. Pour chaque $p\mid q$, la partie au-dessus de $p$ de $I$ est la puissance d’un unique idéal de degré résiduel 1, d’exposant $v_p(q)$. En effet le quotient localisé est $\mathbb Z/p^{v_p(q)}\mathbb Z$, qui possède un seul idéal maximal, avec corps résiduel $\mathbb F_p$. En cette place $\beta$ se réduit à $1-U\xi^{-1}$.

Si cette réduction est nulle pour un tel $p$, les deux membres de la formule sont nuls par la section 1. Sinon les contributions des places divisant $H$ hors de 2 et 3 sont exactement les signes de Legendre de $1-U\xi^{-1}$ élevés aux exposants $v_p(q)$. La contribution correspondante de $U_0$ est 1. Les autres contributions sont traitées comme à la section 2. La formule du produit donne l’identité annoncée.

Enfin, si $F$ est tordu par $Z\mapsto Z^{k^{-1}\bmod9}$, la racine commune devient $\xi^k$ et la norme ne change pas. Si $U=Z^k$ avec $Z=3^{3^j}$, on obtient le facteur $J(1-(Z/\xi)^k,q)$. Le premier facteur ne dépend que de $k\bmod18$, puisque cette classe fixe l’automorphisme ainsi que la parité de $k$ et donc $U\bmod24$. Les programmes vérifient la racine et les facteurs constants avant toute utilisation. Les cas sans racine certifiée sont traités directement.

Pour la réciprocité utilisée ici, voir J. S. Milne, [Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFT.pdf), sections sur les symboles de Hilbert et la formule du produit. Le [contrôle accéléré](A402459_ControleRapide.md) contient aussi une preuve matricielle.


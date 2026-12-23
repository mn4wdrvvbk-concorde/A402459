# A402459 — Réciprocité par matrices rationnelles

*Note de travail du 23 décembre 2026. Argument mathématique à relire, sans vérification Lean. Il peut remplacer la section 4 de la note sur les six termes.*

Le but est d'établir la périodicité des symboles de Jacobi au moyen de la seule réciprocité quadratique sur les entiers. On travaille avec des matrices rationnelles. Les notations locales désignent des congruences sur les fractions de dénominateur premier à un entier premier $p$. Il n'est pas nécessaire de construire un corps de nombres, sa décomposition en idéaux premiers, ni un corps de nombres $p$-adiques.

## 1. Énoncé

Soit $n\in\{3,9\}$, $r=n/3$, et $F\in\mathbb Z[Z]$. Posons
$$
\Phi(Z)=Z^{2r}+Z^r+1,\qquad
N=|\operatorname{Res}(\Phi,F)|=\left|\prod_{\Phi(\zeta)=0}F(\zeta)\right|.
$$
Supposons $N\ne0$. Les deux types de tests sont les suivants.

| Paramètre | $M(U)$ | $V(U)$ |
|---|---|---|
| $U$ positif impair et multiple de 3 | $1+U^r+U^{2r}$ | $U$ |
| $U$ positif impair | $1\pm3^{(r+1)/2}U^r+3^rU^{2r}$ | $-3U^2$ |

Le signe de la seconde ligne est fixé. Dans les deux cas, $M(U)$ est positif, impair et premier à 3.

**Lemme.** Si $U,U'$ respectent les conditions de la même ligne et
$$
 U'\equiv U\pmod{24\prod_{p\mid N,\ p>3}p},
$$
alors
$$
 \left(\frac{F(V(U'))}{M(U')}\right)
 =
 \left(\frac{F(V(U))}{M(U)}\right).
$$
Les parenthèses désignent le symbole de Jacobi, y compris la valeur zéro. Le produit porte sur les nombres premiers distincts. La période $24$ fois la partie de $N$ première à 6 employée par le programme convient donc. La section 6 explique comment supprimer le facteur 3 si les conditions sur les représentants restent vérifiées.

## 2. Un outil de réciprocité rationnelle

Pour $a,b\ne 0$ rationnels, écrivons $a=p^i u$, $b=p^j v$ avec $u,v$ unités de $\mathbb Z_{(p)}$, l'anneau des rationnels de dénominateur premier à $p$. Les congruences de telles unités utilisent l'inverse du dénominateur. Pour $p$ impair, notons $\chi_p$ le symbole de Legendre et posons
$$
 [a,b]_p=\chi_p((-1)^{ij}u^jv^i).
$$
Pour $p=2$, posons $\epsilon(u)=(u-1)/2\bmod 2$, $\omega(u)=(u^2-1)/8\bmod 2$ et
$$
 [a,b]_2=(-1)^{\epsilon(u)\epsilon(v)+i\omega(v)+j\omega(u)}.
$$
Enfin $[a,b]_\infty=-1$ si $a,b$ sont tous deux négatifs et $+1$ sinon.

Ces signes sont symétriques, multiplicatifs dans chaque variable et inchangés par multiplication d'une variable par un carré. Leur produit sur tous les indices vaut 1. En effet, par multiplicativité il suffit de le vérifier sur $-1,2$ et les premiers impairs. Pour deux premiers impairs distincts on obtient la réciprocité quadratique usuelle. Pour les couples avec $-1$, avec $2$, ou pour deux premiers identiques, ce sont les deux lois complémentaires ou un calcul direct. Seul un nombre fini de signes diffèrent de 1.

On utilisera également
$$
[a,-a]_p=1,\qquad [a,1-a]_p=1\quad(a\ne1).
$$
La première relation se lit sur les formules. Pour la seconde, si $p$ est impair et que $v_p(a)>0$, $1-a$ est congru à 1 modulo $p$. Si les deux valuations sont nulles le signe est également 1. Le cas où $v_p(1-a)>0$ est symétrique. Lorsque $p=2$ et $i=v_2(a)>0$, on distingue $i\ge3$, $i=2$ et $i=1$. Dans le premier cas $1-a\equiv1\pmod8$, dans le deuxième $1-a\equiv5\pmod8$ et $i$ est pair, et dans le dernier $\epsilon(1-2u)=1$, $\omega(1-2u)=\epsilon(u)$. Les deux rationnels $a,1-a$ ne peuvent pas être simultanément des unités modulo 2. Pour toute valuation négative de $a$, utiliser $1-a=-a(1-a^{-1})$. L'indice réel est immédiat.

Pour une forme symétrique rationnelle non dégénérée $G$, diagonalisée en $\langle a_1,\ldots,a_s\rangle$, définissons
$$
 h_p(G)=\prod_{i<j}[a_i,a_j]_p.
$$
Ce signe est indépendant de la diagonalisation. Pour le voir, les permutations et les changements d'échelle par carrés préservent le signe, de même que le changement binaire
$$
 \langle a,b\rangle\ \simeq\ \langle a+b,ab(a+b)\rangle\quad(a+b\ne0).
$$
En effet, appliquer la seconde relation ci-dessus à $a/(a+b)$ donne l'égalité des deux signes binaires. Les interactions avec les autres termes ne dépendent que du déterminant à un carré près. Ces changements permettent de placer en tête tout vecteur de valeur non nulle. Après mise à l'échelle, il est somme de vecteurs orthogonaux. Deux termes de cette somme de valeurs $a,b$ avec $a+b\ne0$ peuvent être remplacés par leur somme et un vecteur orthogonal, en gardant seulement leur somme dans l'expression du vecteur choisi. Avec au moins trois termes non nuls, il existe toujours une telle paire, et avec deux termes la somme a valeur non nulle par hypothèse. On conclut par récurrence sur le complément orthogonal du vecteur choisi, en prenant comme vecteur le premier de l'autre diagonalisation.

Il en résulte
$$
 \prod_{p\le\infty} h_p(G)=1,\qquad
 h_p(G\perp J)=h_p(G)h_p(J)[\det G,\det J]_p.
$$
La notation du produit comprend tous les premiers et l'indice réel.

### Stabilité par perturbation

Fixons une matrice symétrique rationnelle inversible $G$ et une matrice $S$ à coefficients dans $\mathbb Z_{(p)}$ telle que $GS$ soit symétrique. Si $S\equiv I\pmod p$ pour $p$ impair, ou $S\equiv I\pmod8$ pour $p=2$, alors
$$
 h_p(GS)=h_p(G).
$$
Les déterminants ont aussi les mêmes signes de couplage contre tout rationnel non nul, car leur rapport est une unité congrue à 1 modulo $p$, ou modulo 8 pour $p=2$.

Pour démontrer la stabilité de $h_p$, ce signe ne varie pas sous une perturbation rationnelle de la matrice dont les entrées sont divisibles par une puissance de $p$ suffisamment grande. En effet, transportons la perturbation dans une base diagonalisant la matrice fixe. Ses mineurs principaux initiaux restent non nuls, avec mêmes valuations et mêmes parties unités modulo $p$ ou 8. L'élimination symétrique fournit alors les quotients de ces mineurs comme coefficients diagonaux, ce qui conserve le signe.

Il suffit donc d'approcher $GS$ par des matrices rationnellement congruentes à $G$. On part de $R_0=I$ puis on prend
$$
 R_{j+1}=R_j+\tfrac12 R_j^{-1}(S-R_j^2).
$$
Ces matrices commutent entre elles et avec $S$, et sont auto-adjointes pour $G$. Si $S-R_j^2$ est divisible par $p^t$, la nouvelle erreur est divisible par $p^{2t-2v_p(2)}$. En effet, elle est l'opposé du carré du terme ajouté. Partant de $t=1$ ou de $t=3$ à 2, la précision croît strictement et les matrices restent congrues à $I$ modulo $p$. Ainsi $R_j^{\mathsf T}G R_j=G R_j^2$ convient pour $j$ assez grand.

Enfin, si $p$ est impair, une matrice symétrique à coefficients dans $\mathbb Z_{(p)}$ de déterminant unité a signe $+1$. Elle se diagonalise avec des pivots unités. Si aucun coefficient diagonal n'est une unité, un coefficient hors diagonale l'est, et la somme des deux vecteurs correspondants fournit un pivot unité, car 2 est inversible.

## 3. La matrice associée au test

Posons $d=2r$, $f(t)=t^d M(1/t)$ et $R=\mathbb Q[t]/(f)$. L'algèbre $R$ est ici un espace de dimension $d$ muni de la multiplication des polynômes modulo le polynôme unitaire $f$. Aucune hypothèse d'irréductibilité n'est nécessaire. Appelons $\lambda$ l'extraction du coefficient de $t^{d-1}$ dans le représentant réduit.

Pour $J\in R$, notons $m_J$ sa matrice de multiplication dans la base $1,t,\ldots,t^{d-1}$ et $q_J$ la forme bilinéaire de matrice $\lambda(Jt^{i+j})_{0\le i,j<d}$. On a $q_J=q_1 m_J$. La matrice $q_1$ a des 1 sur l'antidiagonale et des zéros du côté où $i+j<d-1$, donc $\det q_1=\pm1$.

Définissons
$$
 \beta=1-Ut,\qquad H=F(V(t^{-1})),\qquad
 G_U=q_{H\beta}\perp q_{-\beta}.
$$
Le terme constant de $f$ est 1 ou $3^r$. Ainsi $t^{-1}$ et $H$ ont des coefficients entiers à des puissances de 3 au dénominateur près. On a
$$
 \det m_\beta=M(U),\qquad |\det m_H|=N.
$$
Pour la première égalité, la matrice de multiplication par $t$ est la matrice compagnon de $f$. Pour la seconde, on peut évaluer les polynômes aux $d$ racines complexes de $f$, qui sont distinctes. Dans le premier test, leurs inverses parcourent toutes les racines de $\Phi$. Dans le second, les racines de $M$ se projettent bijectivement par $X\mapsto-3X^2$ sur ces mêmes racines. En effet, $\Phi(-3X^2)=M_+(X)M_-(X)$ a $2d$ racines simples, et chaque paire opposée se répartit entre les deux facteurs puisque $r$ est impair. Dans cette base d'évaluation, les matrices de multiplication sont diagonales.

La matrice $G_U$ est inversible, de déterminant $\det(m_H)M(U)^2$ car $d$ est pair. Son signe réel ne dépend pas de $U$. Les deux modèles de $M$ sont strictement positifs sur toute la droite réelle, par discriminant négatif en la variable $U^r$. Le nombre de signes négatifs de $G_U$ est donc constant par continuité, puisqu'aucune valeur propre ne traverse zéro. On peut aussi constater la constance locale de la signature par les mineurs principaux dans une base diagonalisant la matrice en un point.

## 4. Contribution aux nombres premiers impairs

Écrivons $M=M(U)$ et $V=V(U)$ pour ce paragraphe. Si $p\mid M$, alors $p>3$ et $U$ est une unité modulo $p$. L'évaluation $t\mapsto U^{-1}\bmod p$ est bien définie dans le quotient modulo $f$, car $f(U^{-1})=U^{-d}M$. Elle donne $H\mapsto F(V)$. Ainsi $p\mid F(V)$ entraînerait $p\mid N$, car la multiplication par $H$ ne serait pas inversible modulo $p$. Tout zéro du symbole de Jacobi se transporte donc de $U$ à $U'$ par la congruence imposée, et réciproquement. Désormais on suppose les deux symboles non nuls.

### La droite singulière et son complément fixe

Lorsque $p\mid M$, introduisons le polynôme
$$
 w=U^{d-1}\frac{f(1/U)-f(t)}{1/U-t}.
$$
Il est de degré $d-1$, à coefficients entiers. On vérifie
$$
 \beta w=M,\qquad \lambda(w)=U^{d-1}.
$$
Modulo $p$, le noyau de la multiplication par $\beta$ est la droite engendrée par $w$. En effet, l'image est l'idéal engendré par le polynôme linéaire $1-Ut$, de quotient de dimension 1 sur $\mathbb F_p$. De plus, $tw=U^{-1}w$ modulo $p$, donc
$$
 \lambda(Hw)\equiv F(V)\lambda(w)\not\equiv0\pmod p.
$$

Pour $J=H$ ou $1$, notons $W_J=\ker(z\mapsto\lambda(Jz))$. Sur le réseau $\mathbb Z_{(p)}[t]/(f)$, la droite de $w$ et $W_J$ se complètent puisque $\lambda(Jw)$ est une unité. Elles sont orthogonales pour $q_{J\beta}$ par l'identité $q_{J\beta}(w,z)=M\lambda(Jz)$. On obtient donc
$$
 G_U\simeq C_U\perp P_U,\qquad
 C_U=q_{H\beta}|_{W_H}\perp q_{-\beta}|_{W_1},
 \qquad P_U=\langle M\lambda(Hw),-M\lambda(w)\rangle.
$$
Le signe du plan est exactement
$$
 h_p(P_U)
 = [\lambda(Hw)/\lambda(w),-M\lambda(w)]_p
 = \chi_p(F(V))^{v_p(M)}.
$$
La première égalité utilise $[a,-a]_p=1$. Son déterminant a valuation paire et partie unité, à un carré près, égale à $-\lambda(Hw)\lambda(w)$.

### Nombres premiers qui ne divisent pas $6N$

Si $p\nmid 6N$ et $p\nmid M$, la matrice $G_U$ a déterminant unité, donc $h_p(G_U)=1$. Si $p\nmid 6N$ et $p\mid M$, le complément $C_U$ a déterminant unité, car la valuation $2v_p(M)$ du déterminant de $G_U$ est entièrement portée par le plan $P_U$. Les bases de décomposition ont déterminant unité sur le réseau. Ainsi $h_p(C_U)=1$ et $[\det C_U,\det P_U]_p=1$. Il vient
$$
 h_p(G_U)=\chi_p(F(V))^{v_p(M)}
$$
en convenant que le facteur de droite vaut 1 lorsque $p\nmid M$, même si $p\mid F(V)$.

### Nombres premiers $p>3$ qui divisent $N$

Ici $U'\equiv U\pmod p$. Si $p\nmid M$, alors $p\nmid M(U')$ aussi. La multiplication par $\beta'/\beta$ est une matrice à coefficients dans $\mathbb Z_{(p)}$ congrue à l'identité modulo $p$, car $m_\beta$ a déterminant unité. Le lemme de stabilité, appliqué aux deux blocs à la fois, donne $h_p(G_U)=h_p(G_{U'})$.

Si $p\mid M$, il divise également $M(U')$. Les réseaux $W_J$ restent les mêmes pour $U$ et $U'$. Pour comparer les deux restrictions, considérons
$$
 L_U:W_J\longrightarrow (\mathbb Z_{(p)}[t]/(f))/\langle1\rangle,
 \qquad z\longmapsto\beta z\bmod\langle1\rangle.
$$
Le quotient est celui des **modules**, par la droite des constantes. Modulo $p$, la flèche a noyau nul. En effet, si $\beta z$ est constant, l'évaluation en $t=U^{-1}$ impose que ce soit zéro. Alors $z$ appartient à la droite de $w$, qui ne rencontre $W_J$ qu'en zéro. Les deux modules sont libres de rang $d-1$. La matrice de $L_U$ est donc inversible sur $\mathbb Z_{(p)}$.

Ainsi $S_J=L_U^{-1}L_{U'}$ est congru à l'identité modulo $p$. Pour $z,z'\in W_J$, on a
$$
 q_{J\beta'}(z,z')=q_{J\beta}(z,S_J z'),
$$
car $\beta'z'-\beta S_J z'$ est constant et $\lambda(Jz)=0$. Par stabilité, $C_U$ et $C_{U'}$ ont même signe et leurs déterminants ont les mêmes couplages. Les déterminants des deux plans ont également les mêmes couplages puisque $w'\equiv w\pmod p$ et que le facteur $M^2$ est un carré. En conséquence,
$$
 \frac{h_p(G_U)}{h_p(G_{U'})}
 =
 \frac{\chi_p(F(V(U)))^{v_p(M(U))}}
 {\chi_p(F(V(U')))^{v_p(M(U'))}}.
$$
C'est précisément le cas où il aurait été erroné d'imposer que $N$ et $M$ soient premiers entre eux.

## 5. Conclusion aux indices 2 et 3

Aux deux indices, $M(U)$ et $M(U')$ sont des unités. La matrice de multiplication par $\beta'/\beta$ est donc entière au sens local et congrue à l'identité modulo 8 à l'indice 2, modulo 3 à l'indice 3. La stabilité s'applique à $G_U$ même si $H$ a des dénominateurs en 3. Ces deux signes sont inchangés.

En multipliant les quotients des signes de $G_U$ et $G_{U'}$ sur tous les indices, le produit vaut 1 par la section 2. Comme le signe réel et ceux de 2 et 3 sont inchangés, la section 4 donne précisément le quotient des deux symboles de Jacobi. Ceci démontre le lemme.

## 6. Période raccourcie et précautions de calcul

Le facteur 3 du module peut être retiré à condition de conserver les domaines de la section 1. Pour le premier test, les deux paramètres sont déjà multiples de 3. Pour le deuxième, on a $f(t)\equiv t^d\pmod3$. La matrice $S$ de multiplication par $\beta'/\beta$ est donc, modulo 3, l'identité plus une matrice nilpotente d'indice au plus $d\le6$. Par conséquent $S^9\equiv I\pmod3$. Sur les deux blocs simultanément, $G_U S^9$ est rationnellement congru à $G_U S=G_{U'}$ par le changement de base $S^4$, puisque $S$ est auto-adjoint. La stabilité appliquée à $S^9$ conclut.

Ainsi on peut suivre les paramètres modulo
$$
 8\prod_{p\mid N,\ p>3}p.
$$
Lors du retour au test non scindé, il faut choisir un représentant de $U$ divisible par 3, par exemple en lui ajoutant zéro, une ou deux fois ce module. Pour éviter cette précaution, le module avec 24 est directement utilisable. On ne peut pas déduire du présent argument qu'un premier de valuation paire dans $N$ peut être ignoré. Il peut encore produire des zéros du symbole de Jacobi.

Le remplacement de $F$ par $2F$ multiplie le résultant absolu par $2^d$ et ne change donc pas les modules ci-dessus. Il faut néanmoins conserver le facteur 2 dans le **numérateur du symbole** s'il intervient dans l'identité avec le carré.

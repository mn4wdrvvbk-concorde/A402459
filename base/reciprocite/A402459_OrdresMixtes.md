# A402459 — Réciprocité pour les ordres mixtes 6 et 12

Cette annexe utilise la [preuve matricielle du lemme de réciprocité](A402459_Reciprocite.md). Elle couvre également l’ordre 18 sans scission. On note $J(c,M)$ le symbole de Jacobi de dénominateur $M$ impair positif.

## 1. Modèles et directions

Soit $n\in\{6,12,18\}$, avec les polynômes
$$
 \Phi_6(Z)=Z^2-Z+1,\qquad
 \Phi_{12}(Z)=Z^4-Z^2+1,\qquad
 \Phi_{18}(Z)=Z^6-Z^3+1.
$$
Écrivons $d=\deg\Phi_n$. Les trois polynômes sont de la forme $Z^{2r}-Z^r+1$ avec $r=1,2,3$ respectivement. Ils divisent $Z^n-1$, sont unitaires, réciproques et strictement positifs sur la droite réelle.

Soient $E_i,t_i$ tels que $E_i-t_i$ soit divisible par $2^\ell3^m$, avec $\ell\ge11$, $m\ge6$. Posons
$$
 b_i=\frac{E_i-t_i}{2^\ell3^m},\qquad
 Y=3^{2^\ell3^m k},
$$
où $k>0$ est un diviseur de $5^5 7^4$. On exige que $k$ divise chacun des $b_i$. Cela découle d'une congruence initiale $E_i\equiv t_i\pmod D$ lorsque $k\mid D$, car $k$ est premier à 6. On pose $a_i\equiv k^{-1}b_i\pmod n$ avec $0\le a_i<n$. Alors
$$
 3^{E_i-t_i}=Y^{b_i/k}\equiv Y^{a_i}\pmod{\Phi_n(Y)}.
$$
Les exposants négatifs s’interprètent par inversion, car $Y$ et 3 sont des unités modulo $\Phi_n(Y)$. Pour $x^2=\sum_i 3^{E_i}$ et $y^2=x^2+(3^{E_0+1}-1)/2$, choisir $s$ entier pair non négatif tel que $s+t_i\ge0$ pour tout $i$. Les deux polynômes
$$
 P_k(Z)=4\sum_i3^{s+t_i}Z^{a_i},\qquad
 Q_k(Z)=P_k(Z)+2\cdot3^{s+1+t_0}Z^{a_0}-2\cdot3^s
$$
donnent respectivement les carrés $(2\cdot3^{s/2} x)^2$ et $(2\cdot3^{s/2}y)^2$ modulo $\Phi_n(Y)$ en $Z=Y$. Un symbole $-1$ suffit donc à rejeter la direction. On ne multiplie pas le polynôme par une puissance arbitraire de $Z$ sans justification. Dans cette application $Y$ est un carré premier au module, ce qui justifie aussi les rotations des coefficients modulo $Z^n-1$.

## 2. Période sûre

Soit $F$ l’un des polynômes et $N=|\operatorname{Res}(\Phi_n,F)|\ne0$. Soit $N_0$ le plus grand diviseur de $N$ premier à 6. **Pour $U>0$ impair et multiple de 3, le symbole $J(F(U),\Phi_n(U))$ dépend seulement de $U\bmod 24N_0$.**

En effet, appliquons les sections 2 à 5 de la note matricielle avec
$$
 M(U)=\Phi_n(U),\quad V(U)=U,\quad f(t)=t^d\Phi_n(1/t)=\Phi_n(t),
 \quad H=F(t^{-1}),\quad \beta=1-Ut.
$$
Toutes les hypothèses du cas non scindé restent valables.

* Les inverses des racines complexes de $f$ parcourent exactement les racines simples de $\Phi_n$. La valeur absolue du déterminant de multiplication par $H$ vaut donc $N$. Les coefficients de $H$ dans la base des puissances de $t$ sont entiers, car le terme constant de $f$ vaut 1.
* Le déterminant de multiplication par $\beta$ vaut $\Phi_n(U)$. Il est impair, premier à 3 et strictement positif, de même signe pour tous les paramètres réels. La forme rationnelle double de la section 3 reste non dégénérée sur la droite réelle.
* Pour $p\mid\Phi_n(U)$, l’évaluation $t\mapsto U^{-1}\bmod p$ envoie $H$ sur $F(U)$. La formule de la droite singulière et de son complément de la section 4 utilise uniquement le caractère unitaire de $f$, la relation $f(U^{-1})=U^{-d}M(U)$ et cette évaluation. Elle donne les mêmes contributions, zéros compris.
* Pour $U'\equiv U\pmod{24N_0}$, les paramètres sont congrus modulo tous les premiers $p>3$ divisant $N$, modulo 8 et modulo 3. La stabilité rationnelle et la formule du produit de la section 5 concluent.

La permutation des racines primitives par l’exposant $k^{-1}$ conserve $N$. Les deux polynômes $P_k,Q_k$ ont chacun leur norme propre, indépendante de $k$. Si la norme est nulle, l’évaluation est divisible par $\Phi_n(U)$ et ne fournit pas de symbole négatif.

Pour le calcul, on peut partir de $Z_{11,6}=3^{2^{11}3^6}\bmod 24N_0$ et suivre les deux opérations $Z\mapsto Z^2$ et $Z\mapsto Z^3$ modulo $24N_0$. L’ensemble fini atteint depuis cet état est exactement celui des $3^{2^\ell3^m}$ pour $\ell\ge11,m\ge6$, car les deux opérations commutent. Chaque état initial et transitoire compte. Il suffit de vérifier qu’une liste d’états contient l’état initial et est stable sous ces deux opérations. Un rejet peut dépendre de l’état via le choix de $k$, en évaluant le polynôme correspondant en $Z^k$.

Si l’on alterne les deux polynômes pour différentes valeurs de $(\ell,m)$, il faut préserver la synchronisation des deux états, par exemple en travaillant avec le PPCM des deux modules ou avec des paires d’états. On ne doit pas conclure de deux couvertures partielles non synchronisées.

## 3. Calcul des résultants

À l’ordre 6, pour $F(Z)\equiv a+bZ\pmod{\Phi_6}$, on a $N=a^2+ab+b^2$.

À l’ordre 12, écrire $F(Z)=A(Z^2)+Z B(Z^2)$. Réduire $A(T)^2-T B(T)^2$ modulo $T^2-T+1$ en $a+bT$. Alors $N=a^2+ab+b^2$. En effet, on regroupe les racines $z,-z$ de $\Phi_{12}$ par leur carré $T$, racine de $\Phi_6$.

À l’ordre 18, $\Phi_{18}(Z)=\Phi_9(-Z)$, donc utiliser le résultant du polynôme $F(-Z)$ avec $\Phi_9(Z)$.

## 4. Quand une scission est-elle disponible ?

Pour $Y=W^2$, on a $\Phi_{18}(W^2)=W^{12}-W^6+1=\Phi_{36}(W)$. Ce dernier polynôme est irréductible sur $\mathbb Q$. Il n’existe donc pas de décomposition polynomiale rationnelle non triviale due au seul fait que $Y$ est un carré. Cette observation ne conclut rien sur la primalité d’une valeur particulière.

En revanche,
$$
 \Phi_9(W^2)=\Phi_9(W)\Phi_{18}(W).
$$
Un test d’ordre 9 sur $F(W^2)$ peut ainsi se faire séparément sur ces deux modules. Le second relève du lemme précédent appliqué à $F(Z^2)$, dont le résultant absolu avec $\Phi_{18}$ égale celui de $F$ avec $\Phi_9$, puisque $z\mapsto z^2$ est une bijection des racines primitives d’ordre 18 vers celles d’ordre 9.

Enfin, la scission
$$
 \Phi_{18}(3X^2)=(1+27X^6+9X^3)(1+27X^6-9X^3)
$$
requiert un exposant de 3 impair. Elle peut être obtenue en remplaçant $Y$ par $Y_0=3^{3^m k}=3X^2$ et les exposants normalisés par $2^\ell b_i/k$. Comme ces derniers sont tous pairs, c’est exactement le test scindé d’ordre 9 sur $-Y_0$ avec les directions $2^\ell b_i$ modulo 9. Il n’apporte pas de nouvelle information s’il a déjà été exécuté sous cette forme.

## 5. Conventions de calcul à partir des directions séparées

Lorsque les données proviennent d’un calcul dyadique et d’un calcul triadique séparés, elles sont de la forme
$$
 w_i\equiv(E_i-t_i)/2^\ell\pmod4,\qquad v_i\equiv(E_i-t_i)/3^m\pmod3.
$$
Écrivons $s_2=(-1)^\ell$ et $s_3=(-1)^m$. Alors $b_i\equiv s_3w_i\pmod4$ et $b_i\equiv s_2v_i\pmod3$. Il faut d'abord apparier les coordonnées d'indice identique. Pour un bloc de valeurs égales de $t_i$, fixer le tri choisi pour $w$ et parcourir toutes les permutations distinctes de $v$ dans ce bloc, sauf permutations entre valeurs égales de $w$. L'indice dominant reste toujours distingué.

À l’ordre 12, $j_i=9w_i+4v_i$ réalise les deux congruences brutes. Puisque $k^2\equiv1\pmod{12}$, l’exposant à évaluer est
$$
 a_i\equiv k(9s_3+4s_2)j_i\pmod{12}.
$$
À l’ordre 6, $-Y$ est une racine cubique de l’unité modulo $\Phi_6(Y)$, ce qui donne
$$
 Y^{a_i}\equiv(-1)^{w_i}(-Y)^{k s_2 v_i}\pmod{\Phi_6(Y)}.
$$
On peut donc construire un polynôme en la variable $-Y$ sur les trois classes de $v_i$, en signant les coefficients avec $(-1)^{w_i}$. Pour des coefficients $a,b,c$ dans cette base, l'évaluation réduite au signe de la substitution près est $a-c-(b-c)Y$ et la norme vaut $(a-c)^2-(a-c)(b-c)+(b-c)^2$.

Pour conserver les parités, il faut remplacer l’état $Z$ de la section 2 par $(Z,s_2,s_3)$, de signes initiaux $(-1,+1)$. Les transitions sont $(Z^2,-s_2,s_3)$ et $(Z^3,s_2,-s_3)$, avec la première composante réduite modulo la période sûre. Le résultat du test n’est pas supposé constant quand $Z$ revient sans les deux signes.

Enfin $Y\equiv1\pmod8$, donc $\Phi_n(Y)\equiv1\pmod8$ et les symboles de $2$ et de $-1$ valent $+1$. Les symboles de $Y$ et de $-Y$ valent également $+1$, car $Y$ est un carré premier au module. On peut ainsi retirer des facteurs 2 et 9 des polynômes, ou faire tourner les coefficients en multipliant par une puissance de la variable, sans changer le symbole de Jacobi. Retirer un facteur 2 conserve le symbole, mais on n’affirme pas que 2 soit un carré modulo chaque facteur premier. La norme et la période doivent être celles du polynôme effectivement testé, ou des multiples justifiés de celles-ci.

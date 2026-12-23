# A402459 — Contrôle alternatif des longues orbites à huit termes

Cette annexe explique comment remplacer, dans les derniers tests non scindés d’ordre 9, un symbole de Jacobi de dénominateur $Y^6+Y^3+1$ par un symbole de dénominateur constant. La méthode ne requiert ni primalité de la norme ni factorisation de la norme. Elle repose sur la réciprocité matricielle détaillée dans [A402459_Reciprocite.md](A402459_Reciprocite.md). Le calcul principal sur les grands entiers n’a pas besoin de cette annexe.

## 1. Réduction à un symbole plus petit

Soit $F$ un polynôme entier et $\Phi(Z)=Z^6+Z^3+1$. Notons $N=|\operatorname{Res}(\Phi,F)|\ne0$ et $q$ sa partie première à 6. Supposons $q>1$ et donnons un entier $\xi$ vérifiant
$$
 F(\xi)\equiv\Phi(\xi)\equiv0\pmod q.
$$

Dans le second contrôle, une telle racine commune est vérifiée pour chacun des 72 cas concernés. On pose $J(a,b)$ pour le symbole de Jacobi de $a$ modulo $b$.

**Lemme.** Pour $U>0$ impair et divisible par 3, choisir $U_0>0$ tel que $U_0\equiv U\pmod{24}$ et $U_0\equiv0\pmod q$. Alors
$$
 J(F(U),\Phi(U))
 =
 J(F(U_0),\Phi(U_0))\; J(1-U\xi^{-1},q).
$$
Le premier symbole de droite est non nul. Il sert de facteur constant pour toute la classe de $U$ modulo 24. Les inverses modulo $q$ existent car $\Phi$ a terme constant 1.

### 1.1. La seule direction singulière de $H$

Reprenons les notations de la note matricielle. Ici $f=\Phi$, $H=F(t^{-1})$, $M(U)=\Phi(U)$ et $G_U=q_{H\beta}\perp q_{-\beta}$ avec $\beta=1-Ut$. Fixons un premier $p\mid q$ et $e=v_p(q)$. La forme linéaire d’évaluation en $\alpha=\xi^{-1}\bmod p^e$ s’annule sur l’image de la multiplication par $H$ modulo $p^e$. Sa première coordonnée vaut 1. On peut donc la prendre comme première ligne d’un changement de base de déterminant 1. La première ligne de la matrice obtenue est divisible par $p^e$. En la divisant par $p^e$, le déterminant devient une unité puisque $v_p(\det m_H)=e$. Les cinq autres lignes sont donc indépendantes modulo $p$. Ainsi la multiplication par $H$ a exactement un noyau de dimension 1 sur $\mathbb F_p$.

Le polynôme $f$ est sans racine multiple modulo $p$ car il divise $t^9-1$ et $p>3$. Le théorème chinois sépare donc le facteur linéaire $t-\alpha$ du reste dans $\mathbb F_p[t]/(f)$. L’algèbre se décompose en une droite $L_\alpha$ où $t$ agit par $\alpha$, et une algèbre complémentaire. Les deux composantes sont orthogonales pour toutes les formes $q_J$ car leurs produits croisés sont nuls. Le noyau de la multiplication par $H$ est exactement $L_\alpha$. La forme $q_1$ est non dégénérée sur chacune des composantes car elle est non dégénérée sur l’ensemble. Par conséquent, modulo $p$, le radical de $G_0$ est cette droite dans le premier bloc.

Si $1-U\alpha=0$ modulo $p$, alors $p\mid\Phi(U)$ et $p\mid F(U)$. Réciproquement, une annulation simultanée donne une composante commune, nécessairement $L_\alpha$ par l’unicité prouvée ci-dessus. Tout premier causant un zéro du symbole divise $q$ par la section 4 de la note matricielle. Les zéros de la formule coïncident et le symbole de référence est non nul. Supposons désormais $s=1-U\alpha\ne0$ modulo $p$ à chaque premier considéré.

### 1.2. Calcul du signe rationnel en $p$

Pour une matrice symétrique entière en $p$, de corang 1 après réduction, notons $\Delta$ le déterminant de la forme induite sur le quotient par son radical, à un carré près dans $\mathbb F_p^\times$. Si la valuation de son déterminant initial vaut $e$, son signe $h_p$ est $\chi_p(\Delta)^e$. En effet, en relevant une base du quotient, on isole par élimination orthogonale un bloc de déterminant unité et une unique direction de valuation $e$. Le bloc unité a signe 1. Son interaction avec la dernière direction donne la formule. On notera $\Delta_0$ cette classe pour $G_{U_0}$, dont la réduction est celle de $G_0$.

Si $p\nmid M(U)$, les deux blocs sont modifiés par multiplication par $\beta$, avec la même droite radicale dans le premier. Le déterminant de la multiplication sur le quotient du premier bloc vaut $M(U)/s$, celui sur le second vaut $M(U)$. La classe résultante est donc $\Delta_0/s$ à un carré près. On obtient
$$
 h_p(G_U)/h_p(G_{U_0})=\chi_p(s)^e.
$$

Si $p\mid M(U)$, la droite tuée par $\beta$ correspond à $\gamma=U^{-1}\bmod p$ et diffère de $L_\alpha$. Notons $h=F(U)\bmod p\ne0$. Les deux copies de $L_\gamma$ portent dans $G_0$ une forme de déterminant $-h$ à un carré près. En effet, si $z$ engendre cette droite, les coefficients sont $h\lambda(z^2)$ et $-\lambda(z^2)$, avec $\lambda(z^2)\ne0$.

Appliquons la décomposition $G_U\simeq C_U\perp P_U$ de la note matricielle. Les deux droites de $P_U$ se réduisent précisément aux deux copies de $L_\gamma$. Elles appartiennent au radical modulo $p$ de $G_U$, donc la réduction du complément $C_U$ est isométrique au quotient par ces deux droites. Ce quotient peut aussi se calculer en supprimant la composante $\gamma$ dans la décomposition chinoise. Le radical restant est $L_\alpha$ dans le premier bloc. Sur les composantes restantes, $\beta$ est inversible. Son déterminant intervient deux fois à l’exception de la direction $\alpha$ du premier bloc. Ainsi
$$
 \Delta(C_U)=\frac{\Delta_0}{(-h)s}\quad\text{à un carré près}.
$$
La valuation du déterminant de $C_U$ vaut $e$ car le plan $P_U$ porte les deux valuations $v_p(M(U))$. La partie unité de $\det P_U$ vaut $-h$ à un carré près et sa valuation est paire. Le couplage des deux déterminants est donc $\chi_p(-h)^e$. Le signe propre de $P_U$ vaut $\chi_p(h)^{v_p(M(U))}$. Au total,
$$
 \frac{h_p(G_U)}{h_p(G_{U_0})} = \chi_p(s)^e\chi_p(F(U))^{v_p(M(U))}.
$$
Cette formule inclut le cas précédent en posant le dernier facteur égal à 1 si $p\nmid M(U)$.

Pour les premiers hors de $6N$, seuls interviennent les facteurs du symbole initial de Jacobi et du symbole de référence. Aux indices 2, 3 et réel, les signes sont inchangés. Le produit sur tous les indices vaut 1. On obtient donc le lemme, puisque $\prod_{p\mid q}\chi_p(1-U\alpha)^{v_p(q)}=J(1-U\xi^{-1},q)$.

## 2. Application aux directions

Soit $F_k$ le polynôme de degré inférieur à 9 obtenu en remplaçant $Z$ par $Z^{k^{-1}\bmod9}$ modulo $Z^9-1$. Comme $k$ est premier à 3, son résultant absolu avec $\Phi$ est inchangé. La racine commune est $\xi^k$, car $\xi^9=1$ et $\xi^3$ satisfait $1+\xi^3+\xi^6=0$ modulo $q$. Pour $Z=3^{3^j}$ et $U=Z^k$, la classe de $U$ modulo 24 vaut 3 pour $k$ impair et 9 sinon. Il suffit de précalculer des signes $c_{k\bmod18}$ avec le symbole de référence. Le test devient
$$
 J(F_k(Z^k),\Phi(Z^k))=c_{k\bmod18}\;J(1-(Z\xi^{-1})^k,q).
$$

Le programme fait évoluer $Z$ par cubage modulo $q$, à partir de 3. Il couvre tous les indices depuis 0 inclus, même si seuls les indices strictement positifs sont nécessaires. Pour chaque ligne, la longueur de cycle proposée n’est acceptée qu’après vérification du retour exact au point de départ choisi après 61 transitions.

## 3. Reproduction

Le fichier `audit_eight.py` accepte comme premier argument le chemin du répertoire des tables à huit termes, puis comme deuxième argument le chemin du fichier des 18 familles. Par défaut, il utilise les répertoires voisins `../eight` et `../eight_sieve`. Il vérifie la couverture de toutes les directions modulo 3 et 9 par comparaison de multisets, les 54 073 normes par déterminants entiers, les rotations et les facteurs carrés admis, puis le rattachement de chacune des 126 directions reportées à au moins un des 72 cas longs. Il régénère `quick.in`. Le nombre de lignes et ces contrôles n’attestent pas à eux seuls les exclusions de la première passe des calculs courts. Il faut aussi ses journaux ou la rejouer.

Lancer dans le répertoire de cette note, avec les assertions activées et Python 3.9 ou ultérieur.

```sh
python3 audit_eight.py
c++ -O3 -std=c++17 quick.cpp -o quick
./quick < quick.in > quick.log 2> exceptions.log
python3 finish_eight.py
```

Le contrôle alternatif des longues orbites n’emploie pas GMP. Il suppose un compilateur disposant des entiers non signés de 128 bits. Le programme C++ vérifie le retour exact. Le script final vérifie la couverture et impose que toute exception du test non scindé se trouve avant l’indice 6, donc avant le début du cycle contrôlé en 61. Il exige ensuite un témoin scindé pour chacune de ces exceptions. Le script `sh replay_alt.sh` enchaîne les contrôles et compare les journaux.

Sur 1 151 101 476 états et 72 polynômes, le seul indice à reprendre est $j=1$ du polynôme 8025. Pour $k=1$, $X=3$, $Y=27$, le facteur $1+27X^6-9X^3=19441$ donne $J(7968,19441)=-1$ après réduction de $F(-27)$. Si le crible impose déjà $j\ge6$, aucun secours n’est nécessaire.

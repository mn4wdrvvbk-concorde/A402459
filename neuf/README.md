# A402459 — Neuf zéros intérieurs imposent plus de $10^{15\,334}$ chiffres

**Proposition assistée par ordinateur.** Soit $x^2>0$ sans chiffre 2 en base 3. On suppose que l'incrément de chacun des chiffres donne un autre carré $y^2$. Si la longueur $L$ est impaire et si l'écriture de $x^2$ contient exactement neuf zéros entre les deux 1 extrêmes, alors $L>10^{15\,334}$.

La [réduction de départ](../base/A402459_Zeros.md) exclut par ailleurs un, trois, cinq ou sept zéros intérieurs. Leur nombre est impair. Ainsi, jusqu'au seuil annoncé, toute solution de longueur impaire en aurait **au moins onze**, en plus d'au moins deux zéros finaux. La démonstration de la présente proposition utilise des calculs externes à Lean.

## 1. Deux cas de nature différente

Pour $E=(L,S,J_1,\ldots,J_9)$, où $S$ est le nombre de zéros finaux et les $J_i$ les positions des zéros intérieurs, on a
$$
 2x^2=3^L-3^S-2\sum_i 3^{J_i},\qquad
 2y^2=2x^2+3^L-1.
$$
Le crible de départ ramène à 114 lignes signées et le calcul d'ordre 2 en laisse 102. La [table](../base/calcul/h9.txt) est numérotée à partir de zéro. Pour une de ces lignes $t=(a,b,j_1,\ldots,j_9)$, à permutation des trous près,
$$
 E_i=t_i+\Delta_i,\qquad 2^{17}3^{11}5^8 7^4\mid\Delta_i.
$$
Posons $X_0=(3^a-3^b)/2-\sum 3^{j_i}$.

- Sur 60 lignes, $X_0=0$. La section 5.1 de la [preuve de départ](../base/A402459_Zeros.md) donne déjà la borne souhaitée. Un entier strictement positif, majoré par $3^9\lfloor L/D\rfloor$ avec $D=2^{17}3^{11}5^8 7^4$, est divisible par 1 703 premiers distincts. Le produit est contrôlé exactement par [bound.py](../base/calcul/bound.py).
- Les 42 [autres lignes](../base/calcul/roots.txt) ont $X_0>0$. Pour les écarter, il suffit désormais de travailler sous l'hypothèse $L\le10^{15\,334}$. C'est cette observation qui permet de borner le nombre de rangs à tester, y compris pour des périodes très longues.

## 2. Borne du rang ternaire

Chaque $|t_i|$ est au plus 15 et $0\le E_i\le L$. Les écarts ne sont pas tous nuls, car $L\ge17$ et $a\le15$. Avec $v_3(0)=+\infty$, posons $m=\min_i v_3(\Delta_i)$. Alors
$$
  3^m\le\max_i |\Delta_i|\le L+15<3^{32264}.
$$
La dernière inégalité se vérifie en entiers. Il suffit donc d'étudier $11\le m\le32263$. On n'a besoin de calculer ni $3^L$ ni $3^{3^m}$ en entier.

## 3. Test ternaire

Posons $v_i=(\Delta_i/3^m)\bmod3$. La direction $v$ n'est pas nulle. Pour chaque valeur signée de trou qui apparaît $c$ fois, les $c$ composantes correspondantes peuvent être triées. La première et la deuxième coordonnée sont distinctes par leur fonction, même si leurs résidus coïncident. Le nombre de directions pour une ligne est donc $9\prod_c\binom{c+2}{2}-1$, le produit portant sur les groupes de trous de même résidu. Le total est **1 085 529**.

Soit $h$ le plus petit entier pair non négatif rendant les $t_i+h$ positifs ou nuls. Formons
$$
 F(Z)=2\cdot3^{h+a}Z^{v_0}-2\cdot3^{h+b}Z^{v_1}
       -4\sum_{i=1}^9 3^{h+j_i}Z^{v_{i+1}},\qquad
 G(Z)=F(Z)+2\cdot3^{h+a}Z^{v_0}-2\cdot3^h.
$$
Pour $k\mid2^{17}5^8 7^4$, $k<8000$, posons $Y=3^{k3^m}$. Modulo $Y^2+Y+1$, les deux évaluations en $Y^k$ sont congrues à $4\cdot3^h x^2$ et $4\cdot3^h y^2$, puisque $k^{-1}\equiv k\bmod3$. Quand $k$ est impair, posons $U=3^{(k3^m-1)/2}$. Comme $Y=3U^2$, les deux facteurs $Y+1\pm3U$ ont pour produit $Y^2-Y+1=\Phi_3(-Y)$. Pour ce produit, on remplace $Y$ par $-Y$ dans l’évaluation et on calcule $F((-Y)^k),G((-Y)^k)$. En effet les entiers $\Delta_i/(k3^m)$ sont pairs. Modulo $Y+1\pm3U$, on a $-Y\equiv1\pm3U$. Les trois dénominateurs sont impairs, positifs et premiers à 3. Un symbole de Jacobi négatif est incompatible avec un carré, y compris pour un dénominateur composé.

[finite.cpp](finite.cpp) réduit les formes modulo $Z^2+Z+1$, autorise les rotations par $Z$ d'ordre impair et retire les facteurs carrés 4 et 9. Il applique les [identités de réciprocité](../base/reciprocite/A402459_Ordre3.md). Pour une forme réduite $g(A+BZ)$ primitive après division par $g$, la partie première à 6 de $g(A^2-AB+B^2)$ suffit pour le résidu variable. Les signes prennent aussi en compte les résidus modulo 24 et le choix de conjugaison. Une forme nulle ou trop grande reste ouverte.

L'état de rang $j$ est représenté par $z_j=3^{(3^j-1)/2}$ modulo le module de la forme et par la parité de $j$. On a $z_0=1$, $w_j=3z_j^2$ et $z_{j+1}=z_jw_j$. Un retour à l'état du rang 64, parité incluse, permet d'arrêter le calcul. À défaut de période courte on parcourt tous les rangs utiles jusqu'à 32 263 inclus. Pour éliminer une direction il suffit qu'une même forme fournisse à chaque rang au moins un test négatif. Le choix du test peut dépendre du rang.

Les journaux [r30](r30.log), [r31](r31.log), [r0](r0.log) et [r1](r1.log) portent sur quatre ensembles disjoints. Les rapports donnent au total 2 734 479 002 états testés, avec réutilisation des formes déjà traitées. Le contrôle arithmétique [cross.cpp](cross.cpp) confronte séparément les signes calculés à GMP sur 8 966 532 évaluations, deux conjugaisons et six choix de signe ou de parité par forme. Ce contrôle est un test de cohérence. Les identités mathématiques et le rejeu sont nécessaires.

## 4. Fermeture des seize reports

Les [seize directions](residue) sans certificat ternaire sont réparties sur neuf lignes, d'indices 46, 48, 50, 51, 52, 53, 55, 64 et 68. Le calcul à la période complète sur ces neuf lignes donne exactement les mêmes seize reports.

1. Repartir des directions d'ordre 2 conservées pour ces indices dans [f9_2](../base/calcul/f9_2). Les relever à l'ordre 4 en respectant les permutations entre trous équivalents. Le [calcul](four.log) écarte 62 328 des 62 456 directions. Conserver les 112 échecs et les 16 reports de période.
2. Pour les 128 directions binaires restantes, associer de toutes les façons possibles les composantes d'une des seize directions ternaires de la même ligne. Seules les coordonnées de trous de même représentant s'échangent. Deux tableaux identiques à permutation simultanée près sont équivalents. Le nombre total de ces associations vaut 1 078, recompté par dénombrement des tableaux de contingence.
3. Appliquer les [tests mixtes](../base/reciprocite/A402459_OrdresMixtes.md) d'ordres 6 et 12. Les écarts autorisent tous les $k\mid5^5 7^4$. On peut élargir le domaine aux rangs $\ell\ge11$ et $m\ge6$. Pour chaque forme acceptée, toute l'orbite sous élévation au carré et au cube, avec les deux parités, est couverte. Le [journal](mix9.log) indique 1 078 associations exclues et aucune restante.

Cela écarte les 42 lignes sous l'hypothèse de longueur de la section 2. Avec les 60 lignes déjà traitées, la proposition suit.

## Reproduction et contrôle indépendant

Depuis la racine du dossier de la session, dans une copie de travail, exécuter `sh base/calcul/nine.sh` puis `sh neuf/finite.sh`. Le premier script contrôle le crible de base, y compris le produit des premiers. Le second vérifie la partie nouvelle. `cd neuf && python3 -B verify.py` est une vérification courte des dénombrements et des raccordements. Il ne recalcule pas les milliards de symboles.

Au total, 40 des 42 lignes sont exclues même sans borne sur la longueur. Seules les lignes 30 et 31 nécessitent encore la borne sur le rang ternaire dans cette branche. Les 60 lignes où $X_0=0$ restent elles aussi ouvertes au-delà du seuil.

Le script complémentaire [replay.sh](replay.sh) pousse la méthode sans borne sur $m$ pour une partie des lignes. Il utilise un second passage avec des périodes plus longues. Les exclusions valables pour toute longueur sont comptées séparément des résultats à longueur bornée. L'extension des puissances de 2 de la [première méthode](../base/calcul/extension/check.sh) reste disponible comme contrôle indépendant de la partie ternaire, sur une plage plus courte.

## Forme nécessaire au-delà du seuil

Dans les deux lignes de valeur positive qui restent ouvertes, on peut encore préciser la direction binaire. Les lignes concernées sont
$$
 (3,-8,-8,-7,-6,-5,-4,-3,0,1,2),\qquad
 (3,-6,-7,-7,-7,-5,-4,-3,0,1,2).
$$
Pour $\ell=\min_i v_2(\Delta_i)$, la direction $\Delta/2^\ell$ modulo 4 est nécessairement
$$
 (0,c,c,c,c,c,c,c,0,0,0),\qquad c\in\{1,3\}.
$$
En effet le premier calcul d'ordre 4 conserve ces deux possibilités dans chaque ligne, avec 124 reports de période pour la ligne 30 et 32 pour la ligne 31. Le second calcul élimine tous les reports par retour exact à l'état du rang 64, à partir de $\ell=17$. Les indices sont toujours ceux de la table complète des 114 lignes, en commençant à zéro.

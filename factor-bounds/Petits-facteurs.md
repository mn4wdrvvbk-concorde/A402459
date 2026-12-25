# Bornes sur les deux facteurs et cas de 1 678 chiffres

25 décembre 2026 · [A402459](README.md) · mn4wdrvvbk-concorde avec Codex · Document de travail soumis à relecture

## Objectif

Le test concerne les deux facteurs particuliers S et R de 2u² − 1 définis dans la [note principale](Factorisation.md). Il ne porte pas sur tous les diviseurs de 2u² − 1. Il complète le [test du facteur unité](Unite.md) en couvrant de nombreuses valeurs à la fois.

## 1. Une forme commune aux deux parités

Écrivons T = 3ⁿ et supposons n ≥ 500. On reprend g = ad, h = vp, av = (T − 1)/2 et dp = (T + 1)/4 si n est impair. Si n est pair, av = (T − 1)/4 et dp = (T + 1)/2. Les entiers g, h sont les deux valeurs (y ± x)/2 dans un ordre quelconque. On peut les échanger pour étudier S puis R.

Posons (A,B,σ) = (d,v,1) lorsque n est pair et (v,d,−1) lorsque n est impair. On a pgcd(A,B) = 1 et 3 ∤ AB. Dans les deux cas A est impair. Pour n impair B l’est aussi. Avec b = B − A, le facteur étudié K et l’équation g + h = T − u prennent la forme

**K = A² − 2b² > 0 et 4ABu = TK + σ(A² − 2B²).**

Pour toute précision k ≤ n, cela fixe u modulo 3ᵏ par le rapport z = B/A, via u ≡ σ f(z) avec f(z) = 1/(4z) − z/2. Les chiffres de 2u − 1 doivent appartenir à {0,1} et ceux de u² à {1,2}. Seuls ces chiffres seront utilisés dans le filtre.

## 2. Représentants réduits

Soit ε = 1 + √2. En multipliant A + b√2 par une puissance de ε², on obtient x + y√2 entre √K/ε et ε√K. Le conjugué est dans le même intervalle et les coordonnées vérifient **x² − 2y² = K, x > 0, 2|y| ≤ x et x² ≤ 2K**. La transformation préserve les parités et le pgcd. Le programme énumère ces couples primitifs, x impair et 3 ∤ K. Le couple de départ s’écrit (x + y√2) ε^(2r₀ + 4j) avec r₀ égal à 0 ou 1 et j entier signé.

Il y a un seul choix de r₀ pour lequel les deux coordonnées A et B sont des unités modulo 3. En effet, sur les quatre directions possibles [x:y] modulo 3, la multiplication par ε² envoie [x:y] sur [y:−x]. Les directions permises sont [1:0] et [1:1]. La multiplication par ε⁴ conserve chaque direction. Après application éventuelle de ε², notons a + b₀√2 le représentant retenu.

Les paramètres du programme satisfont K ≤ 10⁹. Pour n ≥ 500, on peut écarter |j| ≤ 10. En effet dans ce cas A, B < 3¹⁰⁰ par les bornes précédentes, alors que T ≤ TK ≤ 4AB√T + A² + 2B² serait impossible.

Réciproquement A ≥ √K · ε^(4|j|−3)/2 puisque les deux conjugués de x + y√2 sont au moins √K/ε. On a 4AB > A² et |A² − 2B²| < 4AB, car 1 − 1/√2 < B/A < 1 + 1/√2. Ainsi **ε^(8|j|−6)/4 ≤ A²/K < 4AB/K < 2√T** par u ≥ √((T − 1)/2). Comme ε⁵ > 3⁴, on obtient n > (64/5)|j| − 14. Il suffit donc de tester 10 < |j| ≤ N pour couvrir 500 ≤ n ≤ ⌊64N/5⌋ − 14.

## 3. Deux listes communes à tous les facteurs

On travaille sur des couples (a,b) représentant a + b√2. Leur rapport pertinent est z = 1 + b/a. On peut changer le signe du test en remplaçant z par 1/(2z), car f(1/(2z)) = −f(z). Cette transformation s’obtient par conjugaison suivie d’une multiplication par 2 − √2. Elle envoie (a,b) sur (2a + 2b,−a − 2b) et transforme le décalage j en −j.

Posons E = ε⁴ = 17 + 12√2. À un facteur scalaire inversible près, toute direction autorisée à la précision 3^(D+1) s’écrit de manière unique (1 + c√2)Eʳ avec c = 0 ou 1 selon que b/a vaut 0 ou 1 modulo 3, et 0 ≤ r < 3ᴰ. En effet, le coefficient de √2 dans E^(3ⁱ) a valuation 3-adique exactement i + 1. Cela découle de la formule du cube, car le coefficient rationnel est une unité et celui de √2 est déjà multiple de 3. Une puissance d’exposant premier à 3 conserve cette valuation par le binôme. Deux puissances ont donc même direction à la précision demandée exactement quand les exposants sont égaux modulo 3ᴰ. Le nombre de directions de chaque type est 3ᴰ.

Deux rapports z,z′ de même type vérifient f(z) − f(z′) = −(z − z′)(1 + 2zz′)/(4zz′). Le second facteur du numérateur est multiple de 3. La direction modulo 3^(D+1) fixe donc les chiffres de u jusqu’à 3^(D+2). Pour le signe positif, on part des valeurs 2 et 7 modulo 9 pour les types 0 et 1. La procédure `tree` prolonge chaque indice de trois façons à chaque niveau, en testant les deux nouveaux chiffres. Le couple peut être réduit à chaque opération modulo 3^(D+2).

## 4. Recherche par intervalles

Pour chaque représentant, `offset` détermine l’indice r₀′ de sa direction par groupes de H chiffres. Après annulation des i premiers chiffres de l’indice, le coefficient irrationnel b est divisible par 3^(i+1). La table compare (b/3ⁱ)/a modulo 3^(H+1) aux valeurs préétablies pour E^(t·3ⁱ) avec 0 ≤ t < 3ᴴ. Le programme vérifie que chaque table est une permutation, multiplie par la puissance inverse et vérifie à la fin que b est divisible par 3^(D+1).

En parité paire, il faut rechercher r₀′ + j modulo 3ᴰ dans la liste du type correspondant. En parité impaire, le coefficient y du représentant doit être pair. La conjugaison décrite plus haut donne pour indice r* − r₀′ − j, où r* est l’indice de la direction obtenue en transformant le représentant universel 1 + c√2. Il suffit de chercher un intervalle de rayon N dans chacune des listes triées, avec report éventuel de part et d’autre de 0.

À chaque rencontre, `exact` recalcule le couple de Pell avec l’indice j signé, modulo 3¹⁵⁰. La division par 4AB est réalisée par huit itérations de Newton. Le programme vérifie que chaque rencontre passe effectivement les D + 2 chiffres initiaux et interrompt le calcul si elle atteint 150 chiffres. Les opérations sur les couples, indices et congruences longues sont en BigInt. Pour H ≤ 10, les petites tables utilisent des entiers ordinaires. Même le produit intermédiaire de l’inversion modulo 3^(H+1) est inférieur à 3³³ < 2⁵³.

## 5. Résultats et reproduction

Pour **K ≤ 10⁶ et N = 10¹²**, les deux listes ont 9 682 et 41 720 indices. Le calcul traite 252 575 représentants pour n pair et 126 277 pour n impair. Les 1 080 rencontres paires et 520 rencontres impaires échouent toutes au plus tard au 51ᵉ chiffre. Une seconde implémentation qui utilise quatre listes sans conjugaison a retrouvé ces deux décomptes. Pour **K ≤ 10⁹ et N = 10¹⁶**, les deux listes ont 172 760 et 743 830 indices. Le calcul traite 252 583 601 représentants en parité paire et 126 291 743 en parité impaire. Les contrôles exacts éliminent les 3 226 322 rencontres paires et les 1 612 872 rencontres impaires. Les plus longues suites admissibles comptent respectivement 75 et 68 chiffres. Ces deux maxima ont été retrouvés par relèvement direct pour K = 516 262 297 et K = 278 499 769. On obtient donc S et R strictement supérieurs à un milliard pour 500 ≤ n ≤ 127 999 999 999 999 986.

Les sorties donnent la borne sur K, celle sur |j|, les deux tailles de listes, puis les effectifs des représentants réduits, des représentants pairs, des représentants impairs et des deux types de rencontres. Suivent les longueurs maximales de suffixes valides, un exemple de chaque maximum sous la forme (a,b₀,j), puis le temps en millisecondes.

Programme de reproduction · [js/small.js](js/small.js)

## 6. Calcul par progressions arithmétiques pour K ≤ 10⁶

Pour élargir la plage de n, on inverse l’ordre de la recherche. Les indices des représentants réduits sont rangés dans des intervalles. On parcourt ensuite les directions admissibles sans enregistrer la liste complète. On utilise **D = 80**, donc une précision de 82 chiffres pour u. Le calcul du décalage se fait par blocs de huit chiffres, selon la section 4.

On commence par l’arbre des directions jusqu’à 42 chiffres puis on écrit l’indice r = r₀ + 3⁴⁰k avec 0 ≤ r₀ < 3⁴⁰. Écrivons (−ε⁴)^(3⁴⁰) = x + y√2. Alors ν₃(y) = 41 et x ≡ 1 modulo 3⁸² puisque x² − 2y² = 1 et x ≡ 1 modulo 3. Ainsi (x + y√2)ᵏ vaut 1 + ky√2 modulo 3⁸². Le signe commun du couple ne change pas u.

Comme y² est nul à cette précision et que les dénominateurs sont des unités, u est affine en k modulo 3⁸². Posons u₀ et u₁ les valeurs pour k = 0 et 1, et Δ = u₁ − u₀. On a 3⁴² | Δ. Après suppression des 42 premiers chiffres, les deux expressions à tester sont donc **X + kU et Y + kV modulo 3⁴⁰**, avec X et Y obtenus par division entière des résidus de 2u₀ − 1 et u₀² par 3⁴², et U,V obtenus en divisant exactement les résidus de 2Δ et 2u₀Δ par 3⁴².

À chaque nouveau chiffre i de k, les valeurs interdites sont (2 − X)U et −YV modulo 3. Le programme contrôle que U et V sont des unités. On conserve chacun des chiffres permis et l’on remplace X,Y par les parties entières de (X + iU)/3 et (Y + iV)/3, sans changer les pentes. On s’arrête d’abord à P chiffres au total, avec P ≤ 72. Sur ces P − 42 chiffres, les sommes intermédiaires sont inférieures à 3³¹ et les divisions par 3 sont exactes pour la prise de partie entière.

Chaque représentant d’indice h donne un intervalle [h − N, h + N] modulo q = 3^(P−2). La table est divisée en 3ᴸ cellules de largeur q/3ᴸ > N. Chaque intervalle en rencontre donc au plus trois. L’indice de la cellule de r vaut ⌊k/3^(P−42−L)⌋. Pour les deux jeux de paramètres ci-dessous, le quotient est inférieur ou égal à 3¹⁵ en valeur absolue et, s’il est non entier, sa distance au bord est au moins 3⁻¹⁷. La conversion en double précision conserve donc sa partie entière.

À chaque rencontre on détermine j par différence, modulo q, en appliquant le changement de signe prévu en parité impaire. On garde seulement 10 < |j| ≤ N. L’indice complet modulo 3⁸⁰ est maintenant connu. Les progressions arithmétiques évaluées en entiers longs contrôlent les chiffres jusqu’à la précision 82. Chaque survivant est recalculé directement modulo 3¹⁵⁰ à l’aide du représentant et de l’indice signés.

**Contrôle croisé pour 500 ≤ n ≤ 10²⁵.** Avec N = 781 250 000 000 000 000 000 001, P = 68 et L = 15, les deux arbres comptent 17 213 360 et 74 259 444 feuilles. On trouve 583 431 rencontres en parité paire et 290 860 en parité impaire. Après les 82 premiers chiffres, il en reste 12 et 2. Les plus longues suites admissibles atteignent 85 et 82 chiffres respectivement. Une autre implémentation qui utilise la linéarité dès 40 chiffres et recalcule chaque candidat dès 78 chiffres retrouve les mêmes 874 291 rencontres et le même maximum de 85 chiffres.

**Calcul étendu pour 500 ≤ n ≤ 10²⁸.** Avec N = 10²⁷, P = 72 et L = 13, les deux arbres ont 54 387 478 et 234 669 628 feuilles. Les 29 169 376 rencontres paires et 14 581 497 impaires se réduisent à 8 924 et 4 367 contrôles exacts après 82 chiffres. Aucun n’atteint 95 chiffres. Les deux maxima de 94 et 92 chiffres ont également été vérifiés par relèvement direct, un chiffre à la fois, sans inversion de Newton.

Programme de reproduction · [js/deep.js](js/deep.js)

## 7. Utiliser aussi les premiers chiffres

En combinant les représentants de la section 2 et le [filtre logarithmique du facteur unité](Unite.md), on atteint **500 ≤ n ≤ 10⁴⁰ pour K ≤ 10 000**. Les modifications portent sur la constante réelle, la parité et l’ordre des recherches. Pour appliquer les estimations dès n = 500, il suffit d’utiliser W ≥ 3²⁵⁰. Ici P ≤ 3⁵², donc le terme en P²/W est inférieur à 3⁻¹⁴⁵ et le terme 80/W est négligeable devant 10⁻⁷/B.

Écrivons le représentant sous la forme a + b√2, avant toute transformation de parité. Posons λ = ε(a + b√2)²/K, τ = signe(j) et H = λ^τ ε^(8|j|)/√2. Alors **4AB/K = 2 + H + 1/(2H)** par développement. Comme ε⁻¹ ≤ λ ≤ ε⁷ et |j| > 10, on conserve |u/W − W/H| < 20/W pour W = 3^(n/2). Dans ce paragraphe seulement, B désigne encore la coordonnée de Pell.

Pour les préfixes, posons C = 1 en parité paire et C = 3 en parité impaire, κ = √C. À la précision P, on utilise x = ⌊Pκ(2u − 1)/W⌋ et y = ⌊Pu²/W²⌋. Comme W/κ = 3^⌊n/2⌋, les deux expressions prennent bien des chiffres ternaires. À P = 1 on a y = 0 et x = C. En parité impaire, la valeur entière 2 est exclue car le chiffre 2 est interdit. On retient x² ≤ 4CP(y + 1) et (2x + 1)² ≥ 8CP(2y + 1). La correction avant arrondi dans la seconde inégalité est au plus (8x + 4)Pκ/W + 12CP²/W², inférieure à 1.

Prenons à présent J = 3³⁰, N = 3¹² et B = 3⁵², et écrivons |j| = s + Jk avec 0 ≤ s < J. Le résidu logarithmique exact à P = B est

**Z = 16(s + Jk) log ε + 2τ log λ − log 2 − 2 log(2B/x) − (n + n mod 2) log 3.**

Le dernier coefficient de log 3 est pair. On divise donc par 2 log 3. La fraction continue porte sur 8J log ε/log 3, avec la même convention de logarithmes entiers à l’échelle 3²⁴⁰ que dans le certificat du facteur unité. On trouve q = 4 174 062 575 264 527 064 320 805, et ⌊64Jq/5⌋ − 6 dépasse 10⁴⁰. On vérifie q|D|/L₃ + q·3²⁴⁰/(2BL₃) < 1 dans les notations du certificat. Les trois décalages −1, 0, 1 suffisent. Les quotients de nombres éventuellement négatifs sont arrondis vers le bas en retirant d’abord le reste euclidien. Cela traite aussi s = 0.

La fonction `logPos` ramène son argument dans [1,3] en multipliant ou divisant par des puissances de trois. Pour λ, l’emploi de la racine carrée entière dans a + b√2 est sans conséquence à la précision requise. En effet, |b| < 1 000 pour K ≤ 10 000 après réduction et multiplication éventuelle par ε², et a + b√2 ≥ 1/ε. L’erreur sur le résidu logarithmique reste inférieure à 10⁻⁷/B avec les marges du certificat du facteur unité. En particulier, |Z| ≤ 1/B.

Pour chaque préfixe, on enregistre h = cI modulo q, où c est la partie entière de q·2 log(2B/x)/(2 log 3) avec les logarithmes calculés et I l’inverse du numérateur de la réduite modulo q. L’adresse est h modulo N. Pour la partie basse de partie entière a et le décalage e, on calcule z = (e − a)I modulo q. Il faut k = z + h ou k = z + h − q. Les deux adresses testées assurent que k est dans la classe requise modulo N. Les trois mots binaires de 32 bits conservent h exactement, car q < 2⁹⁶.

Pour tester les 12 chiffres supplémentaires, les formules deviennent dₓ = −(log 3)(x/q) F₀ et dᵧ = (x² − 4CBy)/(4CB) + xdₓ/(2CB), avec F₀ défini comme dans le certificat associé. Les quantités visées sont Bκ(2u − 1)/W − x et Bu²/W² − y. Puisque x ≤ 3,5B et q ≥ B/3, le coefficient de F₀ est inférieur à 12 en valeur absolue. La marge de 10⁻⁶ reste suffisante. On termine par le contrôle exact des 150 chiffres de poids faible avec l’indice signé du représentant d’origine.

| K maximal | Parité de n | Préfixes | Indices signés bas | Visites de table | Contrôles exacts | Dernier chiffre valide |
|---|---|---|---|---|---|---|
| 1 000 | Paire | 357 469 | 24 098 356 | 97 261 228 | 1 344 | 53 |
| 1 000 | Impaire | 4 633 669 | 10 755 444 | 562 663 968 | 3 764 | 53 |
| 10 000 | Paire | 357 469 | 231 489 812 | 934 292 636 | 13 026 | 54 |
| 10 000 | Impaire | 4 633 669 | 114 520 636 | 5 991 091 169 | 40 658 | 57 |

Les deux dernières lignes incluent les deux premières. Les maxima de 54 et 57 chiffres ont été contrôlés à nouveau par relèvement direct pour K = 2 351 et K = 6 577. Il faut exécuter les deux parités séparément pour limiter la mémoire occupée par les tables. Pour rejouer les deux premières lignes, remplacer 10000 par 1000 dans les appels finaux.

Programme de reproduction · [js/middle.js](js/middle.js)

## 8. La longueur de 1 678 chiffres

**Pour n = 839, les deux facteurs S et R dépassent 10³⁶.** Cette longueur reste ouverte. Le calcul délimite la taille des facteurs nécessaires par l’étude d’un réseau de dimension deux. Les opérations sont entières. Cette vérification ne dépend pas du calcul partiel sur les répartitions de signes.

**Congruences.** Posons T = 3⁸³⁹, U = (T − 1)/2 et V = (T + 1)/4. Pour chaque orientation, on a A | U, B | V, b = B − A et K = A² − 2b². Les entiers U et V sont impairs. Comme 839 est premier, l’ordre de 3 modulo chaque premier qui les divise est 839 ou 1 678. Les ordres 1 et 2 ne donneraient que le premier 2. Il s’ensuit que A et B valent 1 modulo m = 1 678.

**Changement de coordonnées.** Écrivons W = √T. De 4ABu = TK − A² + 2B² et |A² − 2B²| < 4AB, avec 0,7W < u < W, il vient 0,99 < 4AB/(KW) < 1,5. Comme 1/4 < B/A < 2, cela donne 1/9 < A²/(KW) < 1,5. En particulier 1,9 < (A + |b|√2)/A < 2 par l’identité de norme.

Soit C + P√2 = ε²⁶². On a 1,5 < ε²⁶²/T^(1/4) < 2. Les deux vérifications entières 16(5C + 7P)⁴ > 81·625·T et (2C + 3P)⁴ < 256T suffisent par 7/5 < √2 < 3/2. Posons x + y√2 = (A + |b|√2) ε^(−262). Les variables x, y sont ici des coordonnées auxiliaires. Le rapport (x + y√2)/√K est compris entre 19/60 et 2√1,5 / 1,5. Comme x² − 2y² = K, on obtient 0 < x < 2√K et |y| < x. D’autre part (x,y) ≡ (C,−P) ≡ (1 445,184) modulo m.

**Énumération.** Pour K ≤ 10³⁶, il suffit donc de parcourir le carré |x|, |y| ≤ L = 2·10¹⁸. Les 64 derniers chiffres donnent par l’arbre de la section 3, avec le signe négatif, toutes les directions de (A,b) modulo q = 3⁶³. À chaque direction on applique les deux choix de signe de b puis la multiplication par ε^(−262). Le résultat (r,s) est primitif modulo 3 puisque les deux opérations ont déterminant ±1.

Le point cherché vérifie **sx ≡ ry modulo q**. L’une des deux coordonnées de la direction est inversible. Si r est inversible, on écrit y ≡ hx modulo q avec h = s/r. Une base du réseau homogène est (1,h),(0,q). Dans l’autre cas on échange x et y. On impose simultanément (x,y) ≡ (C,−P) modulo m. Comme m est premier à q, il suffit de translater un point de cette classe par un multiple de m sur une coordonnée pour obtenir une origine admissible, puis de multiplier les deux vecteurs de base par m. Le déterminant absolu est m²q.

Après réduction de la base par échanges et soustractions de multiples entiers, notons O l’origine, e et f les deux vecteurs, Δ = det(e,f) > 0. Tous les points cherchés sont O + i e + j f. L’inégalité |det((x,y), f)| ≤ L(|f₁| + |f₂|) fournit les deux bornes de i par division entière. L’inégalité symétrique avec e fournit celles de j. Le programme teste tout ce rectangle d’indices. Il contrôle ensuite le carré, le signe et la taille de K, puis les divisibilités A | U et B | V. Aucun test de primalité des grands entiers n’est nécessaire.

Les compteurs donnent successivement le nombre de directions, celui des réseaux après les deux choix de signe, le nombre de couples d’indices du rectangle, les points conservés après les tests sur x, y, K, ceux vérifiant A | U et enfin ceux vérifiant aussi B | V. Un contrôle sur cinq instances réduites énumère directement les rapports B/A modulo 3^(D−1) puis tous les points de la boîte de résidus (1 445,184) modulo 1 678, sans réduction de réseau. À K maximal égal à 10¹⁰ et D de 6 à 10, les deux méthodes donnent les mêmes nombres de directions (6, 6, 6, 10, 14) et de passages après les bornes (222, 69, 19, 9, 2), avec les multiplicités des directions. Cinq contrôles réduits pour D de 6 à 10 et K ≤ 10¹⁰ donnent 222, 69, 19, 9 et 2 passages après les bornes. Le programme [check839.js](js/check839.js) vérifie aussi les deux inégalités sur l’unité et les deux divisions des cofacteurs.

| Direction de départ | Directions finales | Réseaux | Couples testés | Après les bornes | A divise U | Les deux divisibilités |
|---|---|---|---|---|---|---|
| (1,0) | 23 491 204 | 46 982 408 | 387 116 879 | 19 105 738 | 0 | 0 |
| (1,1) | 5 448 402 | 10 896 804 | 89 790 124 | 4 429 050 | 0 | 0 |
| Total | 28 939 606 | 57 879 212 | 476 907 003 | 23 534 788 | 0 | 0 |

**Conséquence pour les deux cofacteurs connus.** D’après les [tables de Cunningham](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt), on peut retirer de U le produit 333923 · 9171895546319811169 et de V le produit 512582017 · 71434402066861 · 45698047925548726501. Les quotients ont respectivement 376 et 358 chiffres décimaux. Les deux divisions sont exactes.

Chacun des deux facteurs de U dépasse T^(1/4)·10¹⁸/3. Chacun de ceux de V dépasse T^(1/4)·10¹⁸/5, puisque B²/(KW) = (B/A)·4AB/(4KW) > 0,99/16. En répartissant les facteurs retirés entre les deux côtés, on obtient une contrainte sur les quotients. Le premier devrait se décomposer en deux facteurs chacun supérieur à 10⁹³ et le second en deux facteurs chacun supérieur à 10⁷⁵. Cette exigence ne porte pas sur la taille de chaque facteur premier.

Programme de reproduction · [js/fixed839.js](js/fixed839.js)

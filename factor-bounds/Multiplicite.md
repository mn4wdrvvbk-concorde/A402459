# Solutions de même longueur et répartition des puissances premières

25 décembre 2026 · [A402459](README.md) · mn4wdrvvbk-concorde avec Codex · Document de travail soumis à relecture

## Nombre de solutions de même longueur

**Proposition.** Fixons un entier m ≥ 1. Supposons qu’il existe au moins m solutions distinctes de H2 à chacune d’une suite de demi-longueurs n tendant vers l’infini. Alors, pour T = 3ⁿ, chaque puissance première pᵉ divisant T − 1 ou T + 1 vérifie **pᵉ ≤ T^(2⁻ᵐ + o(1))**. De plus chacun de ces deux entiers a au moins 2ᵐ diviseurs premiers impairs distincts pour n assez grand.

Par exemple, pour tout ε > 0 fixé et n assez grand, une puissance première supérieure à T^(1/4 + ε) dans l’un des deux voisins de T impose au plus une solution. Au-dessus de T^(1/8 + ε), il en reste au plus deux. Les seuils de longueur ne sont pas effectifs. L’argument ne prétend pas établir l’existence de solutions.

On n’utilise que l’équation y² − x² = (T² − 1)/2, les signes positifs et y = T − u avec 0 < u ≤ T^(1/2+o(1)). Le raisonnement vaut donc également pour une suite de retenues sous-exponentielles en longueur paire. Il s’appuie sur le [théorème des sous-espaces, formule (1.1)](https://arxiv.org/pdf/math/0408381#page=2) et sur un lemme d’interpolation démontré ci-dessous.

## 1. Un lemme sur les exposants des monômes

Soit P un polynôme rationnel non nul en m variables. Son support est l’ensemble des vecteurs d’exposants j de ses monômes non nuls. Pour un choix de signes σᵢ = ±1, la largeur wσ est la différence entre le maximum et le minimum de σ·j sur ce support. On note E la moyenne uniforme sur les 2ᵐ choix de signes.

Si λ est un réel non nul sans puissance entière strictement positive rationnelle et si P s’annule à l’ordre k au point (λ,…,λ), alors **E wσ ≥ k**. En cas d’égalité P est, à une constante près, un monôme multiplié par un produit de différences Yᵢ − Yⱼ. Les répétitions de facteurs sont permises.

**Démonstration.** En une variable, après extraction d’un monôme, la largeur est le degré. L’égalité imposerait une puissance de Y − λ, impossible à coefficients rationnels pour un degré positif. Supposons le lemme établi en m − 1 variables. Retirons le monôme commun maximal, sans changer l’ordre ni les largeurs. Soit L le degré en Yₘ. Si L est nul, on conclut par récurrence. Sinon, écrivons P = Σ PⱼYₘʲ, avec P₀ et P_L non nuls.

Les deux coefficients extrêmes ont un ordre au moins k − L au point diagonal. En développant en puissances de Yₘ − λ, les coefficients de degré j ont un ordre au moins k − j dans les autres variables. On obtient la borne annoncée en revenant aux puissances de Yₘ.

Pour des signes fixés sur les m − 1 premières variables et un dernier signe positif, on peut minorer le maximum en utilisant la couche L et majorer le minimum en utilisant la couche 0. Le signe négatif échange les deux couches. En faisant la moyenne, on trouve E wσ(P) ≥ L + (E wσ(P₀) + E wσ(P_L))/2 ≥ k.

En cas d’égalité, toutes ces bornes sont exactes pour chaque choix de signes. Les deux couches extrêmes ont ordre k − L et sont des monômes fois des produits de k − L différences. Leurs parties de Taylor d’ordre k − L sont proportionnelles, celle de P₀ valant (−λ)ᴸ fois celle de P_L. En effet à cet ordre seule la puissance (Yₘ − λ)ᴸ intervient. Si les deux monômes ont pour degrés totaux b₀ et b_L, la proportionnalité impose b₀ − b_L = L puisque les produits de différences ont des coefficients rationnels et que λ n’a pas de puissance positive rationnelle.

Les deux couches ont donc le même degré total après multiplication par les puissances de Yₘ. Pour tous les signes positifs, le maximum et le minimum sont atteints sur ces couches. Ainsi P est homogène. Pour un seul signe négatif en position i < m, le maximum est atteint sur la couche L. Par homogénéité le minimum de l’exposant i dans cette couche est donc le minimum global, qui vaut zéro. Il s’ensuit que le monôme de P_L est constant, et que P est homogène de degré k.

Comme P s’annule à l’ordre k au point diagonal, le développement de Taylor donne P(λ + Z₁,…,λ + Zₘ) = P(Z₁,…,Zₘ). En itérant et par identité polynomiale, cette invariance vaut pour toute translation diagonale. Donc P = P₀(Y₁ − Yₘ,…,Yₘ₋₁ − Yₘ), ce qui donne bien la classification.

## 2. Coordonnées et poids

Gardons une parité de n fixée. Pour chaque solution, posons gᵢ = (yᵢ − xᵢ)/2 et hᵢ = (yᵢ + xᵢ)/2. Le produit gᵢhᵢ vaut (T² − 1)/8. Prenons U = (T − 1)/2 pour n impair ou (T − 1)/4 pour n pair. Alors Yᵢ = gᵢ/U s’écrit Aᵢ/Bᵢ sous forme irréductible, avec Aᵢ | T + 1 et Bᵢ | T − 1. Les Yᵢ sont distincts car le produit gᵢhᵢ est fixé.

Les Yᵢ tendent vers la même valeur λ, égale à 1 − 1/√2 ou à 2 − √2 selon la parité, avec une erreur T^(−1/2+o(1)). Le conjugué de λ a une valeur absolue différente, ce qui vérifie l’hypothèse du lemme. À la place 3, chaque Yᵢ est une unité.

Considérons les polynômes en T, Y₁,…,Yₘ de degré au plus I en T et J dans chaque Yᵢ. Posons J pair et r = J/2. Pour un vecteur d’exposants j et une partie S de {1,…,m}, écrivons j(S) = Σᵢ∈S jᵢ. Au coefficient de Yʲ, imposons en T = −1 et en T = 1 des ordres au moins égaux respectivement à

**max_S [r|S| − j(S)] et max_S [r|S| − Σᵢ∈S(J − jᵢ)].**

Ce sont les sommes des parties positives des r − jᵢ et des jᵢ − r. On note W l’espace obtenu. L’évaluation de chaque polynôme rationnel de W multipliée par ∏ Yᵢ^(-r) est entière à dénominateur fixe près, car chaque Aᵢ divise T + 1 et chaque Bᵢ divise T − 1. Ce facteur de normalisation ne change les poids ni à la place réelle ni en 3.

Au réel, développons dans T et Yᵢ − λ avec les poids 1 et −1/2. En 3, développons dans T et Yᵢ avec les poids −1 et 0. Le poids d’un polynôme est le maximum sur ses monômes. Il majore le logarithme de la valeur absolue en base T à o(1) près. Les poids sont additifs sur les produits.

Pour chaque place on somme les poids d’une base adaptée, c’est-à-dire compatible avec tous les sous-espaces de poids majoré. Ces sommes sont additives pour le passage à un sous-espace puis au quotient muni de la filtration induite, par additivité des dimensions à chaque niveau. Une somme totale strictement négative force une relation rationnelle sur une sous-suite infinie, par le théorème des sous-espaces appliqué aux coordonnées entières et aux formes fournies par les deux bases adaptées. Le détail de cette étape figure aussi aux [sections 5 et 6 de la note sur les répétitions](Repetitions.md).

Divisons la somme totale par I(J + 1)ᵐ et faisons tendre I vers l’infini à J fixé. Pour la boîte complète on obtient −mJ/4 en moyennant les poids des monômes. Pour W il faut ajouter la moyenne sur j des deux ordres imposés. En effet la codimension est leur somme par interpolation en T. Dans le quotient correspondant, une classe peut être représentée par un polynôme de degré en T borné indépendamment de I au réel, ou par les degrés I − O(1) à I en 3 puisque T est inversible aux deux centres. Le coût par dimension retirée est donc −I + O(1).

La somme normalisée pour W tend ainsi vers m[r(r + 1)/(J + 1) − J/4], puis vers m/4 quand J tend vers l’infini.

## 3. Indépendance des rapports

Il n’existe pas de polynôme fixe non nul en T et les m rapports qui s’annule sur une sous-suite infinie. Démontrons-le par récurrence sur m. Pour m = 0, c’est immédiat. Si une telle relation existe, prenons un facteur irréductible Q sur une sous-suite infinie. Il dépend de Yₘ par récurrence. Toute relation sur une sous-suite infinie de celle-ci est un multiple de Q, sinon un résultant en Yₘ contredirait l’étape précédente.

Notons dᵢ le degré de Q en Yᵢ, D leur somme, et Qⱼ(T) le coefficient de Yʲ. Pour chaque S, définissons les entiers

**a_S = minⱼ [ord₋₁ Qⱼ + j(S)] et b_S = maxⱼ [j(S) − ord₁ Qⱼ].**

Les ordres utilisés pour les deux contraintes sont donc a_S et d(S) − b_S, avec d(S) = Σᵢ∈S dᵢ. Ce sont des poids minimaux de développements locaux, additifs sur les produits. Les multiples de Q dans W sont exactement Q fois la boîte aux degrés réduits par ceux de Q, les seuils r|S| étant réduits respectivement de a_S et de d(S) − b_S.

Pour préciser le calcul, dans cette boîte réduite posons Jᵢ = J − dᵢ. Le premier maximum porte sur r|S| − j(S) − a_S et le second sur r|S| − Σᵢ∈S(Jᵢ − jᵢ) − d(S) + b_S. À une proportion O(1/J) de vecteurs j près, aucune coordonnée n’est à distance bornée du seuil r. Les maxima sont donc atteints sur les mêmes parties qu’avant soustraction des constantes. Ces parties sont asymptotiquement uniformes, et l’erreur moyenne sur la correction est O(1/J) car toutes les constantes sont fixes.

Pour chaque i les deux moyennes non corrigées donnent r(r + 1)/(Jᵢ + 1). Après soustraction de Jᵢ/4, il reste 1/4 + dᵢ/2 + o(1). En ajoutant le poids de Q et la correction moyenne, la somme normalisée des multiples de Q tend donc, dans l’ordre I puis J, vers **m/4 + C**, où

**C = w∞(Q) + w₃(Q) + D/2 − E_S[a_S + d(S) − b_S].**

Les moyennes s’entendent sur toutes les parties, y compris la partie vide. Le facteur de normalisation supplémentaire ∏(Jᵢ + 1)/(J + 1)ᵐ tend vers 1 après combinaison des termes. Si C > 0, le quotient par les multiples de Q a un coût strictement négatif pour des degrés suffisamment grands. Ses bases adaptées donnent des formes sur les valeurs du quotient puisque Q s’annule. Le théorème des sous-espaces impose une relation supplémentaire, impossible. Il reste à démontrer C > 0.

## 4. Stricte positivité

Retirons toute puissance commune de T. Notons N le degré en T et P le coefficient de Tᴺ. Alors w₃(Q) = 0 et w∞(Q) ≥ N − k/2, où k est l’ordre de P au point diagonal. Posons L_S = N + b_S − a_S. Ces quantités sont positives ou nulles puisque les ordres d’un même coefficient en −1 et 1 ont somme au plus N. Ainsi C ≥ E_S L_S − k/2.

Pour tout j du support de Q, on a a_S − j(S) + j(Sᶜ) − b_{Sᶜ} ≤ N. En utilisant aussi l’inégalité pour la partie complémentaire, on obtient une largeur du support de P dans la direction positive sur S et négative ailleurs au plus égale à L_S + L_{Sᶜ}. Le lemme donne **2 E_S L_S ≥ E wσ(P) ≥ k**.

En cas d’égalité pour C, toutes les bornes sur les largeurs sont exactes et P est homogène par le lemme. Sa largeur dans la direction toute positive est nulle. Il s’ensuit L_∅ = 0. Or L_∅ = N, car un facteur T − 1 ou T + 1 ne peut diviser la relation irréductible Q. Donc N = 0 et Q = P. Un monôme fois un produit de différences ne peut s’annuler sur des rapports tous non nuls et distincts. Cela achève la récurrence.

## 5. Répartition des puissances premières

Traitons le signe T + 1. Pour chaque pᵉ divisant exactement T + 1, posons tᵢ = νₚ(Aᵢ)/e. Pour chaque z dans [0,1], la partie S(z) contient les i tels que tᵢ ≥ z. Notons M_S la somme sur les p concernés de e log p multiplié par la longueur de l’ensemble des z pour lesquels S(z) = S. Les M_S ont somme log(T + 1). Nous allons montrer que **M_S/log T → 2⁻ᵐ pour toute partie S**.

Fixons S₀. Dans le premier maximum de la section 2, changeons seulement le seuil r|S₀| en r|S₀| + l, où l est un entier strictement positif.

Pour l > 0, la variation de la codimension moyenne est au plus **l[2⁻ᵐ + Oₘ((l + 1)/J)]**. En effet, si aucun jᵢ n’est à distance ≤ l de r, seul le choix S₀ déjà maximal peut augmenter le maximum. Les indices proches des seuils ont la proportion d’erreur indiquée.

En chaque p, le premier maximum est au moins la moyenne des expressions prises sur S(z). On obtient donc, après normalisation par ∏ Yᵢ^(-r), une valuation au moins égale à e l fois la longueur de l’ensemble correspondant à S₀. C’est un entier, car les tᵢ sont des multiples de 1/e. Si p = 2, les deux voisins de T peuvent être divisibles par p. On peut alors ignorer cette place pour le gain supplémentaire puisque ν₂(T ± 1) = O(log n) par la formule de relèvement de l’exposant. Le premier 3 ne divise aucun des deux voisins.

Extraire le diviseur commun ainsi obtenu diminue le coût normalisé de l M_{S₀}/log T à o(1) près lorsque I tend vers l’infini, après extraction d’une sous-suite où les rapports convergent. Comme il n’y a aucune relation, on doit avoir

**0 ≤ m/4 + l[2⁻ᵐ − lim M_{S₀}/log T + Oₘ((l + 1)/J)].**

On fait tendre J vers l’infini à l fixé puis l vers l’infini. Chaque limite est au plus 2⁻ᵐ et leur somme vaut 1. Elles valent donc toutes 2⁻ᵐ. L’argument pour T − 1 est identique avec les Bᵢ et le second maximum.

## 6. Pourquoi une grande puissance première ne peut pas se partager

Il faut encore exclure qu’une seule puissance première fournisse une masse importante à plusieurs parties S. Pour une coordonnée i fixée, dans la somme des parties positives qui définit le premier maximum, remplaçons max(0,r − jᵢ) par

**max(0,r − jᵢ, ⌈(r − jᵢ)/2⌉ + l).**

Le surcoût moyen est O((l + 1)²/J), car il n’y a une modification que près du seuil. Pour t = tᵢ entre 0 et 1/2, une combinaison convexe des bornes de pentes 0 et 1/2 donne un gain de valuation au moins égal à 2el t. Entre 1/2 et 1, les pentes 1/2 et 1 donnent 2el(1 − t). De nouveau le théorème des sous-espaces, puis les limites en I, J et l dans cet ordre, imposent

**Σ e log p · min(tᵢ,1 − tᵢ) = o(log T).**

Il en va de même de l’autre côté. À chaque pᵉ affectons désormais la seule partie S(1/2). La masse réaffectée est au plus la somme des erreurs précédentes sur les m coordonnées. Chaque partie a encore une masse (2⁻ᵐ + o(1)) log T. Comme la contribution de 2 est négligeable, chacune doit contenir au moins un premier impair et aucune puissance première ne peut dépasser la masse d’une seule partie. Cela établit la proposition.

## 7. Répartition dans chaque facteur polynomial fixé

Fixons q ≥ 1 et b ≥ 0, puis restreignons-nous aux n ≡ b modulo q. Posons X = 3^((n−b)/q), de sorte que T = 3ᵇXᑫ. Choisissons une factorisation dans ℤ[X] de 3ᵇXᑫ + 1 ou 3ᵇXᑫ − 1 en FG, avec F non constant. Chacune des 2ᵐ parties de la section 6 reçoit, à l’intérieur même de |F(X)|, une masse logarithmique **(2⁻ᵐ + o(1)) log |F(X)|**.

En particulier |F(X)| possède au moins 2ᵐ premiers impairs distincts dès que n est assez grand sur cette suite, et sa plus grande puissance première est au plus |F(X)|^(2⁻ᵐ+o(1)). Le choix de q et F doit être fixé avant de faire tendre n vers l’infini.

**Justification.** L’indépendance obtenue dans les sections 3 et 4 s’étend à X et aux Yᵢ. Une relation polynomiale en X donnerait une relation non nulle en T par produit sur les q substitutions X ↦ ζX avec ζᑫ = 1. Le produit, invariant par ces substitutions et par conjugaison galoisienne, est un polynôme rationnel en Xᑫ et en les Yᵢ.

On reprend les sections 2 et 5 avec degré I en X et poids 1/q et −1/q pour X aux deux places. Les ordres imposés sur les coefficients deviennent des divisibilités par des puissances des polynômes 3ᵇXᑫ ± 1. Leur coût est inchangé, car une unité d’ordre impose q conditions et chaque condition coûte I/q + O(1) avant normalisation. Les polynômes ont un terme constant non nul, ce qui permet d’utiliser les degrés les plus hauts à la place 3.

Au signe choisi, imposons F^a G^c sur un coefficient, où c est le maximum initial et a le maximum modifié de la section 5 pour S₀. Comme FG est sans racine multiple, la codimension correspondante est a deg F + c deg G à I assez grand. Seul le surcoût se trouve donc multiplié par deg F/q.

À un premier impair divisant le voisin choisi, notons e sa valuation dans ce voisin et f sa valuation dans F(X). La borne sur la valuation du coefficient est fa + (e − f)c. On peut ainsi combiner les deux moyennes sur S(z). Le gain supplémentaire est au moins f l fois la longueur de l’ensemble des z donnant S₀. On peut arrondir ce gain à l’entier supérieur, la valuation après normalisation étant entière. Cette écriture couvre aussi les premiers communs à F(X) et G(X).

Les mêmes limites donnent pour chaque partie une masse au plus (2⁻ᵐ deg F/q + o(1)) log T. La somme vaut log |F(X)| = (deg F/q + o(1)) log T. Toutes les bornes sont donc atteintes asymptotiquement. L’erreur de réaffectation de la section 6 ne peut qu’être plus petite quand on remplace e par f.

## 8. Application aux demi-longueurs impaires divisibles par de grandes puissances de trois

Supposons n = h·3ᵗ, avec h impair, 3 ∤ h et t tendant vers l’infini. Notons ω le nombre de diviseurs premiers distincts. L’existence d’au moins une solution sur cette suite impose simultanément

**ω(T + 1) − 2t → +∞ et ω(T − 1) − t → +∞.**

Pour 1 ≤ j ≤ t, posons A = 3^(h·3^(j−1)) et X = 3^((h·3^(j−1)−1)/2). On passe de A à A³. Du côté de T − 1, le facteur nouveau est A² + A + 1. Du côté de T + 1, il se décompose en deux facteurs premiers entre eux par l’identité

**A² − A + 1 = (A + 1 − 3X)(A + 1 + 3X).**

Ces facteurs sont impairs, congrus à 1 modulo 3, et les deux derniers ont pour différence 6X. Tous dépassent 1 sauf éventuellement A + 1 − 3X lorsque A = 3. Pour chaque premier p qui les divise, la valuation en 3 de l’ordre de 3 modulo p est précisément j. En effet, dans le premier cas A a ordre 3 modulo p et dans les deux autres A a ordre 6. Les étages sont donc disjoints, et p ≡ 1 modulo 2·3ʲ.

Fixons D. Pour les D derniers étages, posons d = t − j + 1. On a q = 2·3ᵈ, b = 3ᵈ et X = 3^((n−b)/q). Chacun des trois facteurs est un facteur polynomial fixe du voisin correspondant, car A = 3X² et T = A^(3ᵈ). La section 7 exige donc au moins 2ᵐ premiers impairs dans chacun de ces facteurs pour t assez grand à D fixé. Les autres étages fournissent toujours au moins un premier par facteur non trivial. On obtient les deux limites en choisissant D arbitrairement grand.

**Exemple pour n = 3ᵗ.** Les deux nouveaux facteurs de T + 1 ont chacun taille T^(1/3+o(1)). Le nouveau facteur de T − 1 a taille T^(2/3+o(1)). Le facteur restant de chaque voisin vaut 3^(n/3) ± 1. En présence d’une solution, la plus grande puissance première de T + 1 est donc au plus T^(1/6+o(1)) et celle de T − 1 au plus T^(1/3+o(1)). Les éventuels diviseurs communs entre le dernier étage et le précédent diviseraient 3, ce qui est impossible.

On ne dispose pas ici de seuil effectif pour ces conséquences. Elles ne suffisent pas à exclure les demi-longueurs de la forme 3ᵗ.

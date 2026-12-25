# Factorisation de 2u² − 1 et cas des puissances de trois

25 décembre 2026 · [A402459](README.md) · mn4wdrvvbk-concorde avec Codex · Document de travail soumis à relecture

## Factorisation pour toute demi-longueur non divisible par 8

**Proposition.** Soient n ≥ 2, T = 3ⁿ, x, y, u des entiers avec x > 0, y = T − u, 0 < 10u < T et y² − x² = (T² − 1)/2. Si 8 ne divise pas n, alors **2u² − 1 est composé**. Ce résultat porte sur une condition nécessaire. Il n’exclut pas les contre-exemples pour lesquels ce nombre est composé. Il s’agit d’une preuve écrite, distincte du contrôle Lean sur les puissances de trois.

### Réduction à une suite de Pell

Comme y² − x² est multiple de 4, les deux entiers x, y ont même parité. Posons g = (y − x)/2 et h = (y + x)/2. On a gh = (T² − 1)/8 et g + h = T − u. Pour n impair, prenons U = (T − 1)/2 et V = (T + 1)/4. Pour n pair, prenons U = (T − 1)/4 et V = (T + 1)/2. Dans les deux cas UV = gh et U, V sont premiers entre eux. Répartissons les facteurs en écrivant g = ad, h = vp, U = av et V = dp, tous positifs.

| Parité de n | S | R | Identité de signe |
|---|---|---|---|
| Impair | v² − 2(v − d)² | a² − 2(a − p)² | 2Sa² = 4(u − 1)g + T − 1 |
| Pair | d² − 2(v − d)² | p² − 2(a − p)² | Sa² = (u − 1)g + U |

En remplaçant gh par UV et g + h par T − u, on obtient les identités de la table et RS = 2u² − 1. Par échange de (a,d) avec (v,p), les deux facteurs sont donc strictement positifs. Pour exclure la valeur 1, il suffit d’étudier S avec les deux orientations.

Écrivons ε = 1 + √2 et εʳ = Cᵣ + Pᵣ√2 pour r entier. Si S = 1, l’équation de Pell donne v = C₂ⱼ pour n impair ou d = C₂ⱼ pour n pair, avec j entier. En effet toute unité positive de norme 1 est une puissance de ε², comme on le voit en la ramenant dans [1, ε²[. Dans cet intervalle le coefficient de √2 est entier, compris entre 0 inclus et 2 exclu, et la valeur 1 imposerait un carré égal à 3.

Si j = 0 alors v = d = 1 et u = T − U − V ≥ (T − 1)/4, impossible. Comme ε² ≡ −√2 modulo 3, tout j impair donnerait 3 | C₂ⱼ, impossible puisque 3 ne divise pas UV. Posons m = ν₂(2j) ≥ 2 et Lₘ = C_(2ᵐ). Alors Lₘ divise C₂ⱼ, car Xʳ + X⁻ʳ est divisible par X + X⁻¹ dans les polynômes de Laurent pour r impair, avec quotient entier invariant par conjugaison en X = ε^(2ᵐ). Il reste à exclure Lₘ | 3ⁿ − 1 si n est impair et Lₘ | 3ⁿ + 1 si n est pair avec 8 ∤ n.

### Obstruction par réciprocité

Pour m = 2, on a L₂ = 17 et 3 est d’ordre 16 modulo 17, ce qui exclut les deux cas. Prenons m ≥ 3. La récurrence Lₘ₊₁ = 2Lₘ² − 1 donne ν₂(Lₘ − 1) = 2m. Tout premier ℓ divisant Lₘ vérifie ℓ ≡ 1 modulo 2^(m+2). En effet, en écrivant ε^(2^(m−1)) = A + B√2, on a Lₘ = 2A² − 1, donc 2 est carré modulo ℓ. Dans ce corps premier, ε^(2^(m+1)) = −1, donc ε a ordre 2^(m+2).

Posons N = 2ᵐ, ζ une racine primitive N-ième de l’unité, K = ℚ(ζ), √2 = ζ₈ + ζ₈⁻¹ où ζ₈ = ζ^(N/8), λ = ε⁴ et ξ = (λ − ζ)/(1 − ζ). On va appliquer la formule du produit aux symboles de Hilbert (3,ξ) d’ordre N. Les outils classiques sont la [réciprocité et la définition par l’application d’Artin](https://www.math.columbia.edu/~chaoli/doc/ExplicitReciprocity.html), les [propriétés du symbole](https://web.math.ucsb.edu/~agboola/teaching/2021/fall/225A/neukirch.pdf#page=353) et la [formule aux places modérées, § 4.1](https://www.mathi.uni-heidelberg.de/~otmar/papervenjakob/explizitreciprocityLaw.pdf#page=8).

**Norme.** L’élément ξ est entier. Le dénominateur est une unité hors de 2 et, en 2, λ − 1 est de valuation 5/2 pour ν₂(2) = 1, contre 2^(1−m) pour 1 − ζ. La norme de λ − ζ sur ℚ(√2) est λ^(N/4) − √2 λ^(N/8) + 1, en groupant les exposants congrus à ±1 modulo 8. C’est λ^(N/8)(2Lₘ₋₁ − √2). Sa norme rationnelle vaut 4Lₘ₋₁² − 2 = 2Lₘ. Celle de 1 − ζ vaut 2, donc la norme de ξ vaut Lₘ.

**Places au-dessus de 3.** L’ordre de 3 modulo N vaut 2^(m−2), par ν₂(3^(2ʳ) − 1) = r + 2 pour r ≥ 1. Il y a donc deux places, échangées par conjugaison complexe puisque −1 n’est pas une puissance de 3 modulo 8. Leur corps résiduel a cardinal q = 3^(2^(m−2)). Comme λ ≡ −1 modulo 3, ξ est une unité et ξ/ξ̄ ≡ −1. La conjugaison inverse les racines de l’unité. En ramenant les deux symboles dans un seul corps résiduel, leur produit se réduit à (ξ/ξ̄)^((q−1)/N), à inversion près. Il vaut **−1** puisque l’exposant est impair.

**Place au-dessus de 2.** Pour r ≥ 2, écrivons Kᵣ = ℚ₂(ζᵣ), où ζᵣ est désormais d’ordre 2ʳ et ζᵣ₋₁ = ζᵣ². Pour 0 ≤ j ≤ m − 3, posons r = m − j et ξⱼ = (λ^(2ʲ) − ζᵣ)/(1 − ζᵣ). On a ν₂(ξⱼ − 1) = j + 5/2 − 2^(1−r) > j + 2. Il existe donc une unique racine 2ʲ-ième βⱼ de ξⱼ avec ν₂(βⱼ − 1) > 1, et ν₂(βⱼ − 1) > 2. En effet, pour ν₂(z − 1) > 2, le lemme de Hensel fournit une racine carrée proche de 1 et la valuation diminue de 1 à chaque extraction.

On remplace (3,βⱼ) d’ordre 2ʳ par (3,√βⱼ) d’ordre 2^(r−1), puis par (3,Norme(√βⱼ)) du même ordre dans Kᵣ₋₁, par compatibilité de l’application d’Artin avec la norme et antisymétrie. La racine choisie est celle dont l’écart à 1 a valuation > 1. Pour r > 3, la norme de ξⱼ vaut ξⱼ₊₁ car l’automorphisme relatif fixe λ et envoie ζᵣ sur −ζᵣ. L’unicité précédente identifie donc Norme(√βⱼ) à βⱼ₊₁.

Au dernier pas, r = 3 et j = m − 3. L’automorphisme relatif envoie λ sur λ⁻¹. En posant i = ζ₃², la norme de ξⱼ vaut 1 + 2i P_(4·2ʲ). Comme P₄ = 12 et P₂ₖ = 2CₖPₖ, son écart à 1 a valuation j + 3. L’élément η = Norme(√βⱼ) vérifie donc ν₂(η − 1) = 2. Dans ℚ₂(i) le corps résiduel est 𝔽₂, donc ν₂(η + 3) > 2. On obtient η = −3w² avec w unité. Le symbole final (3,η)₄ est trivial car (3,−3)₄ = 1 et (3,w)₂ = (−3,w)₂ = 1. En effet −1 est un carré et l’extension obtenue en adjoignant √(−3) est quadratique non ramifiée, comme le montre X² + X + 1 modulo 2. Toute unité est une norme dans cette extension.

**Autres places.** Les places complexes sont triviales. Aux places restantes, les deux arguments sont des unités sauf au-dessus des premiers ℓ | Lₘ. Chacun de ces premiers est totalement décomposé dans K. À une place de valuation e sur ξ, le symbole est donné par 3^(±e(ℓ−1)/N) modulo ℓ. Si Lₘ | 3ⁿ − 1 pour n impair, l’ordre de 3 est impair, donc ce symbole vaut 1. Si Lₘ | 3ⁿ + 1 pour n pair, la valuation 2-adique de cet ordre vaut 1 + ν₂(n). Pour ν₂(n) = 1, le symbole vaut encore 1. Pour ν₂(n) = 2, il vaut (−1)ᵉ lorsque ν₂(ℓ − 1) = m + 2 et 1 sinon.

Dans ce dernier cas, la somme des e correspondant à ν₂(ℓ − 1) = m + 2 est paire. En effet la norme Lₘ est le produit des ℓᵉ et Lₘ ≡ 1 modulo 2^(m+3), puisque 2m ≥ m + 3. Ainsi les places autres que celles de 3 ont toujours un produit égal à 1. Le produit global serait −1, contradiction. Cela démontre la proposition.

**Limite de la méthode.** Pour n = 8, d = 17, v = 5, a = 328 et p = 193, les deux divisibilités sont satisfaites et S = 1. On trouve u = 20 et 2u² + 1 = 801 < 6 561. Ce cas ne répond pas à H2. Il montre que 10u < T ne suffit pas pour garantir S > 1 lorsque 8 divise n. Ici 799 = 17 · 47 reste composé.

## Lorsque 8 divise n, vérification ciblée du facteur unité

**Sous les conditions de chiffres de H2, S et R dépassent 1 pour tout n ≤ 56 521 544 366 954 938 019 059 244 262.** L’argument précédent couvre les n non multiples de 8. Pour les autres, on ajoute ici u² < T ≤ 2u² + 1, tous les chiffres de 2u − 1 dans {0,1} et les n chiffres de u² dans {1,2}. Les petites demi-longueurs n < 84 relèvent des [calculs antérieurs sur les chiffres](../digit-bound/README.md).

Si S = 1, la réduction de Pell donne d + b√2 = ε^(4t) et v = d + b avec t entier signé. L’échange des deux côtés traite R = 1. Les identités g = d(T − 1)/(4v), h = v(T + 1)/(2d) et d² − 2(v − d)² = 1 donnent **4dvu = T + d² − 2v²**. Comme |b| < d/√2, on a v > d/4. Ainsi T > (4u − 4)dv > √T · dv pour n ≥ 84. On a aussi dv > ε^(8|t|)/16 > 3^(6|t|)/16 pour t non nul. Il vient n > 12|t| − 6. À la borne annoncée, |t| < 3⁵⁸.

Modulo 3ᵏ, pour k ≤ n, l’équation donne u = (1/z − 2z)/4 avec z = v/d. Ici z ≡ 1 modulo 3 puisque ε⁴ ≡ −1 modulo 3. En particulier u ≡ 2 modulo 9. La valeur de u modulo 3ᵏ dépend seulement de t modulo 3^(k−2) pour k ≥ 2. En effet, ε^(4·3^(k−2)) ≡ −1 modulo 3^(k−1) par élévations au cube. Le rapport z reste inchangé à cette précision et la différence des valeurs de la fonction en z et z′ contient le facteur (z′ − z)(1/(zz′) + 2), avec le second terme multiple de 3.

On part donc d’une classe à k = 2, puis on teste trois prolongements de t à chaque étape. À k = 60, chaque classe a au plus deux représentants signés dans l’intervalle recherché. On garde chacun de ces entiers fixé et on prolonge seulement les chiffres de u. On utilise 4dv ≡ 1 modulo 3 pour trouver le chiffre suivant.

| k | 55 | 56 | 57 | 58 | 59 | 60 |
|---|---|---|---|---|---|---|
| Classes | 409 186 | 545 792 | 727 866 | 970 666 | 1 293 714 | 1 723 682 |

Sur les 3 447 364 représentants testés, seul t = −3 386 879 469 392 927 170 761 847 638 atteint 83 chiffres. Aucun n’atteint 84. Ce contrôle a été reproduit indépendamment en arithmétique entière. Il porte exclusivement sur l’éventualité S = 1 ou R = 1.

Programme de reproduction · [js/unit-direct.js](js/unit-direct.js)

## Diviseurs communs avec des polynômes fixés

**Résultat asymptotique.** Soit F un polynôme entier non nul fixé. Le long de toute suite hypothétique de contre-exemples à H2 avec n croissant, on a **pgcd(F(T), 2u² − 1) = T^o(1)**. Autrement dit, pour tout δ > 0, ce pgcd est inférieur à T^δ à partir d’un certain rang. La preuve ne fournit pas ce rang. Elle donne aussi la répartition des facteurs en reprenant le problème sous l’angle du théorème des sous-espaces.

Gardons une parité et une orientation fixes. Posons A = d et B = v. Ils sont premiers entre eux et premiers à 3, avec A | T + 1 et B | T − 1. Comme A/B = g/U et g = (T − u ± x)/2, on a A/B = λ + O(T^(−1/2)) où λ vaut 1 ± 1/√2 en parité impaire et 2 ± √2 en parité paire. En effet x/T = 1/√2 + O(T^(−1/2)). Le point essentiel est que λ est irrationnel et non nul.

Nous montrons plus généralement que, pour toute forme homogène entière H de degré positif telle que H(0,1)H(1,0) ≠ 0 et tout F fixé de degré positif avec F(0) ≠ 0, **pgcd(F(T), H(A,B)) = T^o(1)**. On obtient l’énoncé initial en prenant H égal à la forme S, puis à la forme R avec l’autre orientation. Les facteurs T de F sont inoffensifs puisque 3 ne divise pas 2u² − 1. Le cas d’un polynôme constant non nul est immédiat.

### Construction des formes

On peut supposer F et H sans facteurs multiples. En effet remplacer leurs parties sans facteurs multiples par des puissances assez grandes ne réduit le pgcd qu’à une constante multiplicative près comme majorant des valeurs initiales. Notons f et h leurs degrés et G le pgcd étudié. Extrayons une sous-suite telle que log A / log T et log B / log T tendent vers γ, et log G / log T vers θ. Les limites existent après extraction car les rapports sont bornés et A/B tend vers une constante positive.

Prenons les N = (I + 1)(J + 1) monômes Xⁱ Yʲ Z^(J−j), avec 0 ≤ i ≤ I et 0 ≤ j ≤ J. Dans cet espace sur ℚ, imposons une annulation d’ordre au moins r aux deux points (−1,[0:1]) et (1,[1:0]), et d’ordre au moins b aux fh points définis par F(X) = H(Y,Z) = 0. Une annulation d’ordre r signifie que tous les termes de degré total inférieur à r dans les coordonnées locales disparaissent. La codimension est au plus **D = r(r + 1) + fh b(b + 1)/2**. En effet les conditions se comptent après extension au corps de décomposition et sont stables par conjugaison.

Choisissons une base entière P₁,…,Pₘ de l’espace obtenu sur ℚ, où m ≥ N − D. Aux valeurs (T,A,B), chaque coordonnée est divisible par (AB)ʳ, par développement aux deux premiers points. Elle est aussi divisible par Gᵇ à un dénominateur fixe près. Pour le voir, passer à la carte Z = 1. L’idéal (F(X), H(Y,1)) est l’intersection des idéaux maximaux deux à deux comaximaux de la grille sur un corps de décomposition. Sa puissance b est donc l’intersection de leurs puissances b. La représentation comme somme de multiples des Fⁱ H^(b−i) peut être choisie sur ℚ par système linéaire. Après élimination des dénominateurs, elle donne la divisibilité voulue aux premiers ne divisant pas B. La carte Y = 1 traite les autres premiers, car A et B sont premiers entre eux.

De plus, pgcd(G,AB) est borné par une constante dépendant seulement de H, par réduction de H modulo A et B. On peut donc choisir un entier fixe C > 0 tel que les coordonnées du vecteur **z = C(P₁,…,Pₘ)(T,A,B) / ((AB)ʳ Gᵇ)** soient entières. Pour I et J assez grands, on les suppose non toutes nulles. En effet (X² − 1)ʳ F(X)ᵇ Zᴶ appartient à l’espace si I ≥ 2r + fb et ne s’annule pas pour T assez grand.

### Estimation aux deux places

À la place réelle, ordonnons les monômes Xⁱ(Y − λZ)ʲ Z^(J−j) par poids décroissant i − j/2. À la place 3-adique, ordonnons les monômes initiaux par poids décroissant −i. Une élimination linéaire à chaque place donne une base dont chaque ligne utilise uniquement des poids au plus égaux à son pivot. Elle fournit m formes linéaires indépendantes en les coordonnées de z, à coefficients algébriques fixes. Toutes les valeurs réelles avant division sont majorées par une constante fois Bᴶ T^(poids), et les valeurs 3-adiques par une constante fois T^(poids). La division par (AB)ʳ Gᵇ a un coût 3-adique borné car F(0) ≠ 0.

La somme des poids de tous les monômes aux deux places est −NJ/4. Chaque base omet au plus D pivots, de poids au moins −J/2 à la place réelle et −I à la place 3-adique. Le logarithme du produit des valeurs absolues des 2m formes, divisé par log T, est donc majoré par

**m((J − 2r)γ − bθ) − NJ/4 + D(I + J/2) + o(1).**

Si le membre principal est strictement négatif, le [théorème des sous-espaces, formule (1.1)](https://arxiv.org/pdf/math/0408381#page=2) impose une relation linéaire fixe non triviale sur une sous-suite infinie. En effet la hauteur de z est au plus une puissance fixe de T. On peut diviser les coordonnées par leur pgcd pour appliquer l’énoncé projectif, ce qui ne peut augmenter le produit des valeurs absolues aux deux places. Une relation linéaire donne un polynôme non nul en T et A/B puisque les Pᵢ sont indépendants et homogènes de même degré en Y,Z.

### Exclusion des courbes et optimisation

Une telle courbe est impossible. Sur une composante irréductible portant une infinité des points rationnels, prenons le modèle projectif lisse. La composante est géométriquement irréductible, sinon les points rationnels seraient aux intersections de composantes conjuguées. Après retrait des singularités, les points se relèvent en points rationnels. La fonction X + 1/X ne prend sur eux que des valeurs dans ℤ[1/3]. Par le [théorème de Siegel, énoncé 1.1 de Bilu et Illengo](https://arxiv.org/pdf/0905.0418#page=1), cette fonction a au plus deux pôles géométriques. Or X est non constante et ses zéros et pôles sont exactement ces pôles. Il n’y a donc qu’un pôle de X, rationnel par unicité. Lorsque X tend vers l’infini, la fonction Y/Z tendrait en ce point vers une valeur rationnelle ou l’infini, ce qui contredit la limite λ.

Il faut donc que le majorant principal soit positif ou nul. Divisons par IJ² et laissons d’abord I tendre vers l’infini à J, r, b fixés, puis J tendre vers l’infini avec r/J → ρ et b/J → σ. Comme N − D ≤ m ≤ N, nous obtenons pour tous ρ, σ ≥ 0

**0 ≤ (1 − 2ρ)γ − σθ − 1/4 + ρ² + fh σ²/2.**

Le choix ρ = γ et σ = θ/(fh) donne 0 ≤ −(γ − 1/2)² − θ²/(2fh). Ainsi γ = 1/2 et θ = 0. Ce raisonnement vaut sur toute sous-suite convergente, ce qui conclut. Par l’identité de signe et u de l’ordre de √T, on retrouve aussi S, R = T^(1/2 + o(1)).

## Un résultat sans borne de longueur dans la branche n = 3ᵗ

Supposons H2 vérifiée par un contre-exemple et n = 3ᵗ avec t ≥ 3. Alors **2u² − 1 est composé**. Le raisonnement part de la décomposition en facteurs et des résidus admissibles. Le cas décrit ici est vérifié dans [Tower.h2_composite](formal/H2Composite.lean) à partir de [Tower.composite](formal/Composite.lean). Les bornes plus précises ci-dessous relèvent d’un argument écrit et d’une vérification entière en JavaScript.

Posons U = (T − 1)/2 et V = (T + 1)/4. Ces entiers sont impairs et premiers entre eux. Les deux facteurs g = (y − x)/2 et h = (y + x)/2 sont entiers impairs puisque 9ⁿ vaut 9 modulo 16 et que y − x et y + x ont même parité. On a donc gh = UV. Écrivons g = ad, h = vp, av = U et dp = V. On peut échanger les deux côtés. Posons S = 2d² − (v − 2d)² et R = 2p² − (a − 2p)².

On a u = av + 2dp − ad − vp et 2dp − av = 1. Par développement, RS = 2u² − 1 et 2Sa² = 4(u − 1)ad + T − 1. Les deux facteurs sont donc positifs et valent 1 modulo 8. Tout premier impair divisant leur produit rend 2 carré modulo ce premier. Tous leurs diviseurs valent donc 1 ou 7 modulo 8.

Par la [restriction sur les six derniers chiffres](https://github.com/mn4wdrvvbk-concorde/A402459/blob/319bb135a49ec03dff308832ee770a44671ecf1a/zero-carry/formal/H2Suffix.lean), u vaut 20, 142 ou 412 modulo 729. Les premiers du niveau j, dans le quotient de (9^(3ʲ) − 1)/8 par le terme précédent, donnent à 9 l’ordre 3ʲ. En effet, si l’ordre divisait 3^(j−1), le quotient géométrique se réduirait à 3 modulo ce premier, impossible puisque 3 ne divise pas le produit. Ainsi tous les facteurs valent 1 modulo 3 et les niveaux j ≥ 4 sont invisibles modulo 81.

Comme 8g(u + g) vaut 1 modulo 243 et g vaut 1 modulo 3, la branche 20 disparaît. Pour 142 les deux résidus de g et h modulo 81 sont 34 et 67. Pour 412 ce sont 76 et 79. Les deux sont distincts dans chaque paire, puisque g + h = T − u. On oriente g pour qu’il vaille 34 ou 79.

À la demi-longueur 27, les facteurs de U sont 13, 757, 109, 433, 8 209 et ceux de V sont 7, 19, 37, 19 441, 19 927. Au-delà, les deux produits précédents divisent respectivement U et V car les exposants relatifs sont impairs. On obtient donc v et d modulo 81 par produits de sous-ensembles de ces listes. La relation 2gv + d = Td impose 2gv + d ≡ 0 modulo 81.

**Filtre supplémentaire.** Pour une valeur candidate k de S, si un premier q divise v, alors k ≡ −2d² modulo q, et −2k doit être un carré non nul. Si q divise d, alors k ≡ −v² et −k doit être un carré non nul. L’échange des côtés donne les mêmes conditions pour R. Le code ci-dessous utilise ces conditions seulement pour les premiers au plus égaux à 757.

| u modulo 729 | S modulo 81 | R modulo 81 | Borne sur S | Borne sur R |
|---|---|---|---|---|
| 142 | 16 | 55 | ≥ 97 | ≥ 1 513 |
| 142 | 43 | 28 | ≥ 30 337 | ≥ 1 081 |
| 412 | 43 | 55 | ≥ 30 337 | ≥ 1 513 |

Le programme énumère les classes sans le filtre quadratique, puis toutes les valeurs k admissibles de 1 à 30 337. Il faut enfin que le produit des classes de S et R soit celui de 2u² − 1 modulo 81. Les minima sont ceux des conditions nécessaires testées. Ils ne prouvent pas que les valeurs sont atteintes.

Programme de reproduction · [js/layers.js](js/layers.js)

## Répartition simultanée et borne sur les facteurs de la dernière couche

Les minima du premier tableau sont obtenus séparément. Un contrôle indépendant des 1 024 répartitions des dix premiers montre que leurs deux minima ne peuvent jamais être réalisés simultanément dans la même ligne. Le calcul suivant utilise cette dépendance et le produit modulo 729. Il fournit une contrainte effective sur les deux facteurs de la dernière couche pour **t ≥ 6**.

Écrivons Z = 3^(n/3), A₁ = Z² + Z + 1, B₁ = Z² − Z + 1. Soient D le plus petit de pgcd(A₁,g) et pgcd(A₁,h), et F le plus petit des deux pgcd correspondants pour B₁. Posons M = DF. Alors **M > 4 282 · Z^(1/4)** pour la branche 142 et **M > 6 108 · Z^(1/4)** pour la branche 412.

Les facteurs de la dernière couche sont premiers aux précédents par l’ordre de 9, et A₁ et B₁ sont premiers entre eux. Si les deux grandes parts A₁/D et B₁/F divisent le même membre, alors M ≥ A₁B₁/max(g,h) > Z car g + h < T = Z³. Cela suffit. Sinon, réorientons g pour qu’il porte A₁/D. Écrivons g = (A₁/D)Fcb et h = D(B₁/F)c′b′ avec cc′ = (Z − 1)/2 et bb′ = (Z + 1)/4. Dans les notations précédentes, on a alors a = (A₁/D)c, d = Fb, v = Dc′ et p = (B₁/F)b′.

Posons q = M(g/A₁ + h/B₁ − Z) = F²cb + D²c′b′ − ZDF. Par développement, K = 2q² − M² = SJ avec J = 2(Db′)² − (Fc − 2Db′)². Les variables de cette dernière forme quadratique sont premières entre elles. J est impair, vaut 1 modulo 8, et tous ses diviseurs positifs valent ±1 modulo 8. En effet, pour un premier impair divisant J, la réduction de la forme modulo ce premier donne une racine carrée de 2.

Les premiers de la dernière couche valent 1 modulo 3ᵗ, donc D, F, A₁/D et B₁/F valent 1 modulo 729. Ainsi J ≡ R modulo 729. Sur les trois premiers niveaux, tout premier de U qui ne divise pas v divise c. Il impose que −2J soit un carré non nul. De même, tout premier de V qui ne divise pas d divise b′ et impose que −J soit un carré non nul. Le masque qui filtre J est donc exactement le complément de celui de S. On teste les deux orientations pour J négatif.

| Branche | K positif | K négatif |
|---|---|---|
| 142 | K ≥ 55 020 049 | K ≤ −63 212 087 |
| 412 | K ≥ 1 838 114 953 | K ≤ −111 948 383 |

Pour passer à M, posons W = q/M et choisissons ε = 1 si 2g = y − x, ε = −1 sinon. On a W = [εZx − (Z² + 1)u − Z]/(Z⁴ + Z² + 1). La différence T/√2 − x est positive et inférieure à 3u par différence des carrés. Ainsi |W − ε/√2| ≤ [3Zu + (Z² + 1)u + Z + (Z² + 1)/√2]/Z⁴ < 1,01u/Z², car Z ≥ 3²⁴³ et u² ≥ (Z³ − 1)/2. Comme u < Z^(3/2), on a aussi |W + ε/√2| < 1,42. Finalement |K| < 3M²u/Z², ce qui donne les deux bornes annoncées.

La deuxième partie de `layers.js` complète la première. Pour chaque classe de résidus, `minimum` renvoie une borne inférieure. Lorsque la recherche atteint cinq millions, cette valeur est retenue par défaut comme borne. Ce choix ne suppose aucune existence. Les deux lignes de sortie donnent la branche, le nombre de relèvements testés, les minima de K positif et de |K| négatif, puis le plus petit facteur en valeur absolue.

Programme de reproduction · [js/layers.js](js/layers.js)

## Renforcement par les équations de Pell

**Pour t ≥ 6, les deux branches vérifient en fait DF > 1 000 000 · Z^(1/4).** Voici la preuve et un certificat autonome. Les constantes précédentes sont conservées pour isoler l’effet du premier test.

Dans le cas où les deux grandes parts sont du même côté, M > Z suffit. Dans l’autre cas, les deux facteurs de K sont de la forme k = 2Y² − X². Pour S, prendre (X,Y) = (v − 2d,d). Pour J, prendre (X,Y) = (Fc − 2Db′,Db′). Dans les deux cas, les coordonnées sont impaires et premières entre elles. Pour J, cela découle de la séparation des niveaux et de la coprimalité des deux côtés. Les deux coordonnées de J modulo 81 sont celles du masque complémentaire puisque F, D, A₁/D et B₁/F valent 1 modulo 81.

Soit α = X + Y√2 et η = 1 + √2. En multipliant α par une puissance entière de η² = 3 + 2√2, on peut obtenir un représentant z + w√2 dont la valeur absolue est comprise entre √|k|/η et η√|k|. Le conjugué est dans la même plage en valeur absolue puisque le produit vaut −k. Le changement de coordonnées préserve le pgcd et les parités.

Si k > 0, les deux conjugués sont de signes opposés. Les formules pour la somme et la différence donnent |z| ≤ |w| ≤ √k. Si k < 0, les signes sont les mêmes et 2|w| ≤ |z| ≤ √(2|k|), avec |w| ≤ √(|k|/2). Ces inégalités découlent aussi de η + 1/η = 2√2 et η − 1/η = 2. On peut donc tester tous les représentants réduits pour |k| sous un seuil donné.

Le programme applique la matrice inverse (z,w) ↦ (3z − 4w, 3w − 2z). Sa période est 108 modulo 81. Le même exposant doit mener de la paire initiale au représentant réduit modulo chacun des premiers affectés au masque. Pour les cinq premiers de U, la droite de départ est X + 2Y = 0. Pour les cinq premiers de V, c’est Y = 0. Les orbites de ces droites donnent, pour chaque premier, une classe d’exposant modulo la période de l’orbite. Deux classes sont compatibles si elles coïncident modulo le pgcd de leurs périodes. Une incompatibilité suffit à éliminer la paire. La droite du premier 433 a une période de 108, ce qui permet de parcourir directement les valeurs compatibles modulo 162 et 433.

Le seuil N vaut 72 millions pour les masques sans 433, deux milliards pour ceux avec 433, et 31 milliards pour le masque 990. Une case qui n’a aucune solution sous son seuil conserve N comme borne inférieure. Toutes les valeurs intermédiaires entières sont inférieures à 2⁵³ en valeur absolue, sauf les produits finaux qui utilisent BigInt. La compatibilité modulo 729 est vérifiée avant de multiplier les minima.

| Branche | Relèvements | Deux facteurs positifs | Second négatif | Premier négatif |
|---|---|---|---|---|
| 142 | 396 | 3 001 608 000 000 | 3 007 000 000 000 | 3 001 608 000 000 |
| 412 | 180 | 3 026 000 000 000 | 6 046 000 000 000 | 3 026 000 000 000 |

Toutes les bornes sur |K| dépassent 3 · 10¹². Comme |K| < 3M²u/Z² et u < Z^(3/2), on obtient M > 10⁶ Z^(1/4). Un second calcul, énumérant en premier le plus petit des deux facteurs en valeur absolue puis les valeurs admissibles du plus grand, a également exclu |K| ≤ 3 · 10¹². Il s’agit d’un résultat assisté par calcul, sans formalisation Lean de ce dernier test.

Programme de reproduction · [js/pell.js](js/pell.js)

## Plusieurs couches à la fois

On peut appliquer le même argument à toute tranche supérieure de la tour qui laisse au moins cinq niveaux en dessous. Fixons 1 ≤ j ≤ t − 5 et posons k = 3ʲ, Z = 3^(n/k), A₁ = (T − 1)/(Z − 1), B₁ = (T + 1)/(Z + 1). On définit D, F et M = DF comme précédemment pour ces nouveaux A₁ et B₁. Alors les deux inégalités suivantes sont simultanées.

**M > 10⁶ · T^(1/4)/√Z** et **M > c₀ · √T/Z²**, où c₀ vaut 97 pour la branche 142 et 1 513 pour la branche 412. La première redonne la borne précédente pour j = 1. Pour j ≥ 2, l’exposant de T de la seconde est supérieur à celui de la première.

Les facteurs de A₁ et B₁ proviennent tous des niveaux au moins égaux à 6. Les premiers des niveaux inférieurs sont disjoints et les facteurs supérieurs valent 1 modulo 729. Si les grandes parts sont du même côté, M > A₁B₁/T > T/Z² suffit, puisque Z ≥ 3²⁴³ et k ≥ 3. Dans l’autre cas, gardons l’orientation et la décomposition g = (A₁/D)Fcb et h = D(B₁/F)c′b′. La formule q = F²cb + D²c′b′ − ZDF reste inchangée. Les arguments sur S et J dépendent seulement de cc′ = (Z − 1)/2, de bb′ = (Z + 1)/4 et des congruences déjà vérifiées. On a donc encore |K| > 3 · 10¹².

Cette fois W = [ε(T − Z)x − (ZT − 1)u − (T − Z)]/(T² − 1). L’écart à ε/√2 est majoré par [3Tu + ZT/√2 + ZTu + T]/(T² − 1) < 1,01 Zu/T. Ici u² ≥ (T − 1)/2 et Z ≥ 3²⁴³. Comme Zu/T < 1/√Z, on obtient |K| < 3M² Zu/T. Cela établit la première borne.

La seconde borne vient d’une identité entière supplémentaire. Posons w = h/B₁ − g/A₁. En développant de deux façons la même expression, on trouve

**M(w − ZW − 1) = M(Tu + εx − 1)/(A₁B₁) = 2cb′S.**

En effet, le membre de gauche vaut M(Z² − 1) − (Z + 1)F²cb − (Z − 1)D²c′b′. Après substitution, il vaut 2cb′[4(Fb)(Dc′) − 2(Fb)² − (Dc′)²], soit 2cb′S. Comme A₁B₁ > T²/Z², Tu + εx − 1 < 2T√T et S ≥ c₀ dans les deux orientations, on obtient le résultat. Cette partie est une démonstration écrite. Elle réutilise le certificat de Pell pour la première borne seulement.

## Contrôle direct des derniers chiffres pour les niveaux plus élevés

Une autre borne utilise seulement les chiffres et les diviseurs admissibles de K. Pour la dernière couche et t ≥ 100, elle donne **M > 3³² · Z^(1/4)**, où 3³² vaut 1 853 020 188 851 841. Le seuil t = 100 correspond à une demi-longueur au moins égale à 3¹⁰⁰. Ce contrôle n’exclut donc aucune des longueurs ouvertes proches de la plage calculée.

Dans le cas opposé, D, F, A₁ et B₁ valent 1 modulo 3ᵗ. On a donc K ≡ 2u² − 1 modulo 3ᵗ. Pour un entier d entre 6 et t, écrivons B = 3ᵈ et l = u² modulo B. Les chiffres de u² sont tous 1 ou 2. Les deux valeurs de départ 142 et 412 modulo 729 donnent l ≥ (B − 1)/2 + 117. Ainsi B < 2l − 1 < 2B. Son représentant entre 0 et B − 1 est pair, alors que K est impair. Si |K| ≤ B, il faut nécessairement K = −H avec H = 2B + 1 − 2l, et H ≡ 7 modulo 8.

Pour tester H, on écarte les multiples d’un entier positif inférieur à 250 valant 3 ou 5 modulo 8. Puis on relève u chiffre par chiffre dans l’équation 2u² + H − 1 ≡ 0. Le relèvement est unique, car 4u est une unité modulo 3. Dès que le nouveau chiffre de 2u − 1 vaut 2, le cas est exclu. Deux calculs entiers, par retenues puis par évaluation directe des carrés, ont donné les mêmes comptes.

| d | t minimal testé | Suffixes à d chiffres | Après les tests sur H | Plus grande précision atteinte |
|---|---|---|---|---|
| 40 | 60 | 11 746 | 1 374 | 59 |
| 55 | 89 | 881 234 | 107 849 | 88 |
| 65 | 100 | 15 661 361 | 1 911 905 | 99 |

Aucun cas n’atteint la précision demandée. Par conséquent |K| > 3ᵈ. On retrouve M > 3^((d−1)/2) · Z^(1/4) grâce à |K| < 3M²/√Z. Dans le cas où les deux grandes parts sont du même côté, M > Z suffit directement.

Programme de reproduction · [js/gap.js](js/gap.js)

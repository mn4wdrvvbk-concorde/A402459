# Répétitions de blocs et diviseurs communs

25 décembre 2026 · [A402459](README.md) · mn4wdrvvbk-concorde avec Codex · Document de travail soumis à relecture

## Énoncé

Supposons qu’il existe des contre-exemples à H2 pour des demi-longueurs n arbitrairement grandes. Écrivons T = 3ⁿ, y = T − u, y² − x² = (T² − 1)/2, avec x, u entiers positifs et u² < T ≤ 2u² + 1. Les mots considérés sont les écritures ternaires ordinaires de 2u − 1 et de u². Pour H2, le premier utilise les chiffres 0 et 1, le second les chiffres 1 et 2.

**Proposition.** Dans chacun des deux mots, la plus grande longueur d’un bloc qui apparaît à deux positions distinctes est o(n). Les occurrences peuvent se chevaucher et leur distance peut varier avec n. En particulier, pour tout ε > 0, au-delà d’un seuil non explicite, toutes les fenêtres de longueur ⌈εn⌉ d’un même mot sont distinctes.

Il s’agit d’une condition nécessaire. Des mots binaires peuvent satisfaire cette condition. L’argument ne conclut donc pas à lui seul à l’impossibilité de H2. C’est une démonstration écrite, sans formalisation Lean. Elle utilise le [théorème des sous-espaces dans sa version à plusieurs places, formule (1.1)](https://arxiv.org/pdf/math/0408381#page=2).

## 1. De deux blocs identiques à un entier approché

Raisonnons par contradiction sur une suite infinie, avec une parité de n fixée. Soit M = 2u − 1 pour a = 1 et M = u² pour a = 2. Fixons a après extraction. Supposons que deux blocs de longueur ℓ ≥ εn commencent aux positions b − s et b, à compter des unités numérotées à partir de zéro, avec 1 ≤ s ≤ b. Posons R = 3ˢ. Les écritures de RM et M coïncident sur les positions b à b + ℓ − 1. Il existe donc un entier U divisible par 3^(b+ℓ) tel que |(R − 1)M − U| < 3ᵇ. On l’obtient en retranchant la différence des deux restes modulo 3ᵇ.

Après extraction, notons ρ = lim s/n, δ = lim b/n et η = lim ν₃(U)/n. L’entier U est non nul pour n assez grand, puisque M est de l’ordre de T^(a/2) et b + ℓ ≤ an/2 + O(1). On a

**ρ ≤ δ, η ≥ δ + ε, log |U| / log T → α = ρ + a/2.**

Dans la suite les poids mesurent les logarithmes en base T. Posons Δ = η − δ > 0.

## 2. Coordonnées rationnelles et développements réels

Posons g = (y − x)/2 et h = (y + x)/2. Ces entiers positifs vérifient gh = (T² − 1)/8 et g + h = T − u. Écrivons U₀ = c₁(T − 1), V₀ = c₂(T + 1), avec (c₁,c₂) = (1/2,1/4) si n est impair et (1/4,1/2) sinon. Ce sont deux entiers premiers entre eux de produit gh. Écrivons Y = g/U₀ = A/B sous forme irréductible. Alors A | T + 1, B | T − 1 et h = V₀/Y.

On a u = Tφ(Y) + ψ(Y), avec φ(Y) = 1 − c₁Y − c₂/Y et ψ(Y) = c₁Y − c₂/Y. Puisque x/T = 1/√2 + O(T^(−1/2)), la différence t = Y − λ est O(T^(−1/2)), où λ = (1 − 1/√2)/(2c₁) est quadratique irrationnel et zéro simple de φ. Posons c = φ′(λ), e = φ″(λ)/2 et f = ψ(λ).

Écrivons F = (R − 1)Fₐ, avec F₁ = 2cTt et F₂ = c²T²t² + 2ceT²t³ + 2cfTt. Par Taylor, M − Fₐ = O(1). Ainsi **E = U − F** vérifie |E| ≤ T^(δ+o(1)). En attribuant à T, R, t les poids 1, ρ, −1/2, le poids de F est α. Sa partie de poids maximal est un monôme non nul en t de degré a multiplié par Tᵃ et par la partie dominante de R − 1.

## 3. Traitement de la distance variable

Deux descriptions suffisent après extraction. Si une relation linéaire entière p n − q s = constante avec q > 0 se produit infiniment souvent, fixons-la, puis fixons le reste de n modulo q. Prenons X = 3^⌊n/q⌋. Ainsi T = c₀Xᑫ, R = c₃Xᵖ avec des constantes rationnelles positives, p ≥ 0. Lorsque p = 0, R est une constante ≥ 3.

Sinon prenons X = T et q = 1, et traitons R comme une variable indépendante. Aucune relation polynomiale fixe non nulle entre X et R ne peut alors se produire infiniment souvent. Dans une somme nulle de monômes à coefficients fixes, les deux plus grands termes en valeur absolue ont un rapport borné. Les exposants de 3 correspondants diffèrent donc d’un entier borné, ce qui ramènerait au premier cas après extraction.

On a toujours T = c₀Xᑫ. Les formules avec une variable R indépendante utilisent une borne H sur son degré. Dans le premier cas on substitue R dès le début, on omet cette variable et tous les facteurs H + 1.

## 4. Espaces de polynômes et divisibilité

Travaillons sur ℚ avec les monômes Xⁱ Rʰ Yʲ Uˡ pour 0 ≤ i ≤ I, 0 ≤ h ≤ H, 0 ≤ j ≤ J, 0 ≤ l ≤ L. La lettre U désigne aussi l’indéterminée qui sera évaluée en l’entier approché. Pour Y, on homogénéise au degré J. Posons J pair et r = J/2.

Aux q racines de T = −1, imposons une annulation d’ordre r en (X,Y) au point Y = 0. Aux q racines de T = 1, imposons-la en (X,1/Y) au point Y = ∞, en utilisant le polynôme renversé Y′ᴶP(X,R,1/Y′,U). Ces conditions portent séparément sur chaque coefficient en R et U. Une annulation d’ordre r signifie que tous les termes de degré total inférieur à r dans les deux coordonnées locales disparaissent. Notons W l’espace ainsi défini.

Pour des ordres rξ éventuellement différents aux 2q points, la codimension est exactement (H + 1)(L + 1) Σξ rξ(rξ + 1)/2 si J ≥ max rξ et I est assez grand. Cela résulte de l’interpolation en X aux racines distinctes, coefficient par coefficient en Y. On peut compter après extension des scalaires. Les conditions utilisées sont stables par conjugaison.

Pour les ordres tous égaux à r, le coefficient de Yʲ est divisible par (T + 1)^max(r−j,0) et par (T − 1)^max(r−J+j,0). Ainsi, à dénominateur fixe près, chaque évaluation de **BᴶP(X,R,A/B,U)/(AB)ʳ** est entière. Ce facteur commun Bᴶ/(AB)ʳ = (B/A)ʳ est borné en valeur absolue réelle pour chaque J fixé et est une unité en 3. Cela évite de supposer connue la taille individuelle de A et B.

## 5. Calcul des poids aux deux places

À la place réelle on développe un polynôme dans les variables X,R,t,E, en remplaçant Y par λ + t et U par E + F. Le poids w∞ est le maximum des poids des monômes avec les poids respectifs 1/q, ρ, −1/2, δ. À la place 3-adique, w₃ est défini sur les variables initiales X,R,Y,U avec les poids −1/q, −ρ, 0, −η. Les deux poids majorent les logarithmes en base T des valeurs absolues correspondantes à o(1) près, pour tout polynôme fixé. Ils sont additifs sur les produits, car les parties dominantes de deux polynômes ont un produit non nul.

Pour un espace muni d’un tel poids, notons σ la somme des poids d’une base adaptée aux sous-espaces de poids ≤ z. C’est la somme minimale sur toutes les bases. Pour un sous-espace muni du poids induit et son quotient muni du poids minimal des représentants, les deux sommes s’additionnent pour donner celle de l’espace initial. En effet, pour chaque z, les dimensions des sous-espaces filtrés s’additionnent. Les bases adaptées sont choisies séparément à chaque place, avec coefficients algébriques.

Sur la boîte complète, la somme des deux σ, divisée par I(H + 1), lorsque I tend vers l’infini, vaut à une erreur O((L + 1)³) près

**(J + 1)(L + 1)(−J/4 − ΔL/2).**

Voici le contrôle des bords de la boîte. En 3 la base initiale suffit. Au réel on voudrait utiliser Xⁱ Rʰ tʲ Eˡ. La projection des développements sur les monômes de la boîte en X,R,t,E est inversible, car triangulaire en l à diagonale 1 en partant de Xⁱ Rʰ tʲ Uˡ. Un déterminant non nul donne la somme des poids souhaités comme borne inférieure. Pour la borne supérieure, prenons les monômes souhaités lorsque le développement en variables initiales tient dans la boîte, et gardons Uˡ à la place de Eˡ sinon. Cette famille reste triangulaire. La perte par monôme est au plus (α − δ)L. Les exceptions sont dans les dernières O(L) couches de i, h ou j puisque F a degré borné. Après division par I(H + 1), on fait tendre I puis H vers l’infini, les autres paramètres fixés. Il ne reste que l’erreur O((L + 1)³) due à j. Sans variable R, seul le premier passage à la limite est requis.

Les contraintes d’annulation ajoutent, après la même division, **(L + 1) Σξ rξ(rξ + 1)/(2q)**. En effet, dans le quotient par ces contraintes, on peut représenter toute classe par des polynômes de degré en X borné indépendamment de I par interpolation. Le poids réel du quotient est donc borné pour H, J et L fixés. À la place 3, on peut au contraire utiliser uniquement les plus hauts degrés I − O(1) à I en X, puisque X est inversible aux racines considérées. Le poids par dimension du quotient y est donc −I/q + O(1). On soustrait ces deux contributions du coût de la boîte complète. Pour les bornes inférieures, tous les monômes développés ont un poids réel au moins égal à −(J + 3L)/2 et un poids à la place 3 au moins égal à −I/q − ρH − ηL.

## 6. Pourquoi une somme strictement négative est impossible

Prenons une base rationnelle d’un espace de polynômes de W, modulo les relations qui s’annulent le long de la suite. Supposons qu’aucune combinaison rationnelle non nulle de cette base ne s’annule sur une sous-suite infinie. Cette condition sera vérifiée à chaque emploi. Évaluons la base en multipliant par le facteur commun de la section 4 et par un dénominateur fixe pour obtenir un vecteur entier.

À chaque place, les représentants d’une base adaptée du quotient fournissent des formes linéaires algébriques indépendantes sur ce vecteur, puisque les relations éliminées valent zéro sur la suite. Si σ∞ + σ₃ est strictement négatif, le produit des valeurs absolues de toutes ces formes est ≤ T^(−c) pour une constante c > 0 et n assez grand. La hauteur du vecteur est au plus une puissance fixe de T. Le passage au vecteur primitif ne peut augmenter ce produit. Le théorème des sous-espaces impose alors sur une sous-suite infinie une relation rationnelle non triviale, contradiction. Une relation algébrique sur les coordonnées rationnelles fournit bien une relation rationnelle en décomposant les coefficients sur une base du corps de nombres.

## 7. Coût minimal d’une relation

Soit P(X,R,Y) non nul à coefficients rationnels, de degré en Y au plus D, homogénéisé au degré D. Notons μξ des ordres d’annulation imposés aux 2q points, coefficient par coefficient en R. Posons μ = Σξ μξ et

**C(P) = w∞(P) + w₃(P) + D/2 − μ/(2q).**

Fixons un coefficient non nul de Rʰ, ou le polynôme entier en l’absence de R indépendant. Les termes ±ρh se compensent. Le coût du coefficient seul ne dépasse donc pas C(P). Retirons sa plus petite puissance de X, ce qui ne change pas son coût. Soit N son degré restant en X. Chaque indice j apparaissant en Y satisfait

**(Σ₋ μξ − N)/q ≤ j ≤ D − (Σ₊ μξ − N)/q,**

où les sommes portent respectivement sur T = −1 et T = 1. En effet le coefficient de Yʲ doit avoir des zéros d’ordres au moins max(μξ − j,0) au premier groupe et max(μξ − D + j,0) au second. Si le coefficient de Xᴺ s’annule à l’ordre k en λ, l’écart entre ses indices extrêmes en Y vaut au moins 2k, car le conjugué quadratique de λ est aussi racine d’ordre k et λ est non nul. Il vient

**C(P) ≥ N/q − k/2 + D/2 − μ/(2q) ≥ k/2 ≥ 0.**

En cas de coût nul, la largeur D − μ/q + 2N/q est nulle. Un seul j est possible et N = 0, car pour chaque j la somme des ordres requis donne N ≥ μ − qD. Cet unique j est le même pour tous les coefficients de R. Ainsi P est un monôme en Y multiplié par un polynôme en X,R. Plus précisément, si la partie dominante en t d’un coefficient fixé de R contient un terme Xⁱtᵃ, le coefficient de plus haut degré en X s’annule à un ordre k ≥ a. Un degré plus élevé en X doit être compensé par un ordre en t au moins aussi élevé. Dans cette situation C(P) ≥ a/2.

## 8. Passage au quotient par une relation

Excluons d’abord une relation fixe entre X,R,Y sur une suite infinie. Si elle existe, choisissons-en un facteur irréductible Q qui s’annule infiniment souvent et restreignons-nous à cette sous-suite. Il dépend de Y par la section 3. Toute autre relation sur une sous-suite infinie est divisible par Q, sinon un résultant en Y fournirait une relation non nulle entre les variables de base. On travaille alors avec L = 0 et d = 0 dans les calculs suivants.

Une fois cette première possibilité éliminée, traitons X,R,Y,U. S’il existe une relation, on procède de même avec un polynôme irréductible Q de degré d ≥ 1 en U. Le résultant en U assure de nouveau que toute relation sur une sous-suite infinie est multiple de Q. S’il n’existe aucune relation, on utilise W directement.

Notons D le degré de Q en Y et μξ ses ordres d’annulation exacts aux 2q points, en prenant le minimum sur les coefficients en U et R. Posons **C₀ = w∞(Q) + w₃(Q) + D/2 − μ/(2q)**. Les multiples de Q dans W sont exactement Q fois la boîte réduite des degrés de Q dans chaque variable, munie des ordres max(0,r − μξ). Cela vient de l’additivité des degrés et des ordres d’annulation sur les produits. Au centre Y = ∞, on utilise le renversement aux degrés respectifs J, D et J − D.

Divisons la somme des poids par I(H + 1)J et faisons tendre successivement I, puis H s’il y a lieu, puis J pair vers l’infini, en gardant L fixé. La contribution de W est **(L + 1)(1/4 − ΔL/2)**. En effet on additionne le coût de la boîte et celui des contraintes de la section 5 avec r = J/2. Les erreurs de bord disparaissent après division par J. On peut lire ces passages à la limite comme des bornes supérieures et inférieures successives. Pour obtenir un coût strictement négatif, on choisit en pratique L, puis J, puis H s’il y a lieu, puis I, à chaque fois assez grand au regard des choix précédents.

Par multiplicativité, la contribution des multiples de Q, pour L ≥ d, est **(L − d + 1)(1/4 − Δ(L − d)/2 + C₀)**. Pour expliciter ce calcul, avant division par J et à une erreur bornée pour L fixé, la quantité entre parenthèses provient de

**(J − D + 1)[−(J − D)/4 − Δ(L − d)/2 + w∞(Q) + w₃(Q)] + Σξ (r − μξ)(r − μξ + 1)/(2q).**

Il suffit de retrancher cette contribution de celle de W par additivité des filtrations. Le coût limite du quotient vaut donc

**d/4 − Δd(d − 1)/2 − (L − d + 1)(Δd + C₀).**

Le quotient est de dimension au moins deux pour les boîtes assez grandes. Un coût limite strictement négatif donne une boîte finie à coût négatif, interdite par la section 6.

## 9. Contradictions finales

Pour d = L = 0, C₀ est strictement positif par la section 7. En effet, si Q était un monôme en Y fois un polynôme en X,R, il ne pourrait s’annuler infiniment souvent puisque Y ≠ 0 et que les variables de base n’ont pas de relation. Le coût limite −C₀ est donc négatif. Cela justifie l’indépendance utilisée pour la seconde étape.

Si aucune relation ne fait intervenir U, le coût de W est négatif pour L > 1/(2Δ). Sinon écrivons Q = Σ Qₗ Uˡ, d ≥ 1. Les ordres μξ sont encore des ordres imposés à tous les Qₗ, homogénéisés au degré D. Le coefficient de Eᵈ après substitution U = E + F est Q_d. Par conséquent

**w∞(Q) ≥ w∞(Q_d) + dδ et w₃(Q) ≥ w₃(Q_d) − dη.**

On en déduit Δd + C₀ ≥ C(Q_d) ≥ 0. Si l’inégalité est stricte par rapport à zéro, un L assez grand rend le coût du quotient négatif. Il reste à exclure l’égalité.

Dans ce dernier cas C(Q_d) = 0 et les deux inégalités de poids sont des égalités. Par la section 7, Q_d est un monôme en Y multiplié par un polynôme en X,R. Sa partie dominante à la place réelle est donc indépendante de t. Le coefficient de E^(d−1) vaut Q_(d−1) + dFQ_d et son poids réel est au plus w∞(Q_d) + δ. Comme α > δ, il faut que Q_(d−1) soit non nul, de poids réel w∞(Q_d) + α, et que sa partie dominante soit l’opposée de celle de dFQ_d.

Cette partie dominante est un multiple non nul de tᵃ, avec coefficient en X,R. La section 7, appliquée à un coefficient de R qui porte un tel terme, donne **C(Q_(d−1)) ≥ a/2**. Mais à la place 3, w₃(Q_(d−1)) ≤ w₃(Q_d) − η. Ainsi

**C(Q_(d−1)) ≤ α − η = a/2 + ρ − η < a/2.**

Cette contradiction conclut la preuve.

## 10. Conséquences pour les chiffres

Pour une longueur de fenêtre ⌈εn⌉ qui tient dans le mot, même le nombre minimal de positions différentes entre deux fenêtres distinctes tend vers l’infini, dès qu’il existe au moins deux fenêtres. En effet, avec au plus C différences, on obtiendrait deux blocs identiques de longueur au moins (⌈εn⌉ − C)/(C + 1).

Un bloc périodique de longueur proportionnelle à n doit donc avoir une période minimale qui ne diffère de sa longueur que de o(n). En particulier aucune suite constante de chiffres ne peut occuper une proportion positive de l’écriture. Ces conclusions sont asymptotiques et ne remplacent pas une recherche à longueur fixée.

## 11. Comparaison entre les deux mots

On peut comparer aussi un bloc de 2u − 1 et un bloc de u², après avoir harmonisé les deux alphabets. Écrivons toujours les positions b − s et b, mais autorisons s = 0 pour deux mots différents. Notons M₁, M₂ les entiers portant respectivement ces deux blocs, de degrés a₁ et a₂ dans u. Si le chiffre du second bloc vaut celui du premier plus une constante entière h, alors RM₁ − M₂ + h(3^(b+ℓ) − 3ᵇ)/2 est à distance < 3ᵇ d’un multiple de 3^(b+ℓ). Pour éviter les demi-entiers, on peut multiplier l’expression par 2 et absorber les termes en 3^(b+ℓ) et 3ᵇ dans le multiple et l’erreur. Le même raisonnement, avec une somme, s’applique si les deux chiffres ont une somme fixe.

On remplace donc F par 2(RFₐ₁ ± Fₐ₂). Le poids dominant est α = max(ρ + a₁/2, a₂/2). En cas d’égalité, les deux puissances de t sont différentes et ne s’annulent pas. L’entier U est de taille au plus T^(α+o(1)). S’il était nul ou exponentiellement plus petit pour une infinité d’indices, la seule estimation à employer est |U − F| ≤ T^(δ+o(1)) et la divisibilité par 3^(b+ℓ). On peut donc attribuer à U à la place 3 le poids −η avec **η = lim (b + ℓ)/n**, même pour U = 0. Toute l’argumentation précédente reste valable puisque δ < η et δ < α. La seconde inégalité découle de b + ℓ ≤ a₂ n/2 + O(1).

Dans la section 9, si la partie dominante de F contient une puissance tᵃ, on a α − η < a/2 pour chacune des puissances présentes. Lorsque plusieurs termes interviennent, prendre la plus petite puissance de t dans la partie dominante du produit. Le coefficient de plus haut degré en X considéré à la section 7 s’annule à un ordre au moins égal à cette puissance. La contradiction demeure.

En particulier, après soustraction de 1 à chacun des chiffres du second mot, les fenêtres de taille proportionnelle à n sont distinctes aussi entre les deux mots. Le nombre minimal de différences entre fenêtres de cette taille tend vers l’infini, même si on permet de complémenter les chiffres de l’une des fenêtres.

Pour le carré x², les n chiffres inférieurs sont ceux de u² diminués d’une unité. Les n chiffres supérieurs sont le complément chiffre à chiffre de 2u − 1 dans un mot de n chiffres sur {0,1}. Cela résulte de x² = T[(T − 1)/2 − (2u − 1)] + [u² − (T − 1)/2]. Une fois retirée la plage initiale de 1 correspondant au remplissage par des zéros de 2u − 1, le même résultat de non-répétition vaut pour le mot restant. En effet, en découpant les deux fenêtres aux deux éventuelles jonctions, on conserve un couple de sous-blocs de longueur au moins un tiers de la longueur d’origine.

## 12. Diviseurs communs avec une somme de puissances de trois

**Corollaire.** Fixons k et C. Soit Dₙ un entier non nul de la forme Σᵢ cᵢ 3^eᵢ, avec au plus k termes, des coefficients entiers |cᵢ| ≤ C et des exposants entiers entre 0 et Cn. Les exposants peuvent dépendre de n. Alors, uniformément sur ces entiers, **pgcd(Dₙ,2u² − 1) = T^o(1)**.

En particulier, si un premier p divise 2u² − 1 et vérifie p ≥ T^ε pour un ε > 0 fixé, alors l’ordre multiplicatif de 3 modulo p, divisé par n, tend vers l’infini. Sinon on prendrait Dₙ = 3^ordₚ(3) − 1. La conclusion ne suppose pas qu’un tel grand facteur premier existe.

### Réduction à des variables indépendantes

Supposons un échec sur une suite infinie et fixons les coefficients après extraction. En choisissant une sous-suite sur laquelle le nombre de relations affines rationnelles indépendantes entre n et les eᵢ est maximal, toute relation supplémentaire ne vaut qu’un nombre fini de fois. Prenons pour base des exposants n et certains des eᵢ, modulo les constantes rationnelles. Après élimination linéaire et choix des restes de ces exposants modulo un dénominateur commun q, écrivons X = 3^⌊n/q⌋ et Rⱼ = 3^⌊eⱼ/q⌋ pour les autres exposants de base. On a T = c₀Xᑫ. Après extraction les poids ρⱼ = lim log Rⱼ / log T existent. Les variables de base ne satisfont aucune relation polynomiale fixe sur une sous-suite infinie, par le raisonnement des deux plus grands termes de la section 3.

À un facteur puissance de 3 près, Dₙ est la valeur d’un polynôme fixe non nul P(X,R₁,…,Rₛ) à coefficients entiers. En effet, chaque terme est d’abord un monôme de Laurent multiplié par une puissance fixe de 3. On élimine les exposants négatifs en multipliant par un monôme commun. Comme 3 ne divise pas 2u² − 1, ce changement ne modifie pas le pgcd. Le cas d’un P constant est immédiat.

Les sections 4 à 8 avec L = 0 s’appliquent en remplaçant Rʰ par ∏ Rⱼ^hⱼ. Les poids ±Σ ρⱼhⱼ s’annulent dans la somme. On prend le même degré maximal H pour toutes ces variables et l’on divise par (H + 1)ˢ à la place de H + 1. La preuve du coût non négatif vaut coefficient par coefficient et l’argument du résultant en Y est inchangé. On en conclut que **X, R₁,…,Rₛ, Y n’ont aucune relation polynomiale fixe sur une sous-suite infinie**.

### Ajout des conditions de divisibilité

Pour toute forme homogène entière non nulle G de degré g ≥ 1 telle que G(0,1)G(1,0) ≠ 0, posons D′ = pgcd(P(X,R₁,…,Rₛ), G(A,B)). Supposons que D′ ≥ T^θ avec θ > 0 sur une sous-suite. On peut enlever le facteur puissance de 3 de D′ lorsque G(A,B) est premier à 3, ce qui sera le cas dans l’application. Plus généralement, la démonstration porte ici sur la partie de D′ première à 3.

Dans W, avec L = 0 et chaque degré de base borné par I, imposons aussi que le polynôme appartienne à l’idéal **(P, G(Y,1))ᵇ**. Pour le comptage, désignons par f la somme des degrés partiels de P. La codimension supplémentaire est au plus b²fg(I + 1)ˢ. En effet l’idéal contient Pᵇ et G(Y,1)ᵇ. Modulo ce dernier, il suffit des degrés en Y strictement inférieurs à bg. Pour les variables de base, la multiplication par Pᵇ est injective sur la boîte à degrés diminués des degrés partiels de Pᵇ. Cela laisse au plus bf(I + 1)ˢ dimensions par puissance restante de Y. Ces réductions agissent sur des groupes de variables disjoints.

Les nouvelles évaluations, à dénominateur fixe près, sont divisibles par D′ᵇ après homogénéisation. Pour les premiers divisant B, on utilise la seconde carte. Les deux descriptions de l’idéal y sont compatibles puisque Y est inversible modulo G(Y,1)ᵇ. Plus explicitement, dans la carte renversée on a l’appartenance après inversion de la nouvelle variable Z, puis on élimine cette inversion car G(1,0) ≠ 0 rend Z inversible modulo G(1,Z)ᵇ. Enfin pgcd(D′,AB) est borné en fonction de G. La division par (AB)ʳ reste donc possible simultanément, quitte à utiliser une constante fixe.

Pour justifier la majoration de poids avec des degrés de base égaux, remarquons que W est le produit tensoriel de l’espace en X,Y soumis aux conditions de la section 4 et de la boîte complète en R₁,…,Rₛ. Les poids de leurs monômes se compensent exactement entre les deux places. Le coût total initial de W est donc (I + 1)^(s+1) fois (J/4 + o(1)) pour I tendant vers l’infini à J fixé. La dimension est (I + 1)^(s+1) fois (J + 1 + o(1)).

En passant au sous-espace supplémentaire, chaque dimension retirée augmente la somme d’au plus J/2 + I(1/q + Σρⱼ), d’après les poids minimaux aux deux places. En divisant le vecteur entier par la partie de D′ᵇ première à 3, supposée au moins égale à T^(bθ), on gagne bθ par dimension conservée. Après division par (I + 1)^(s+1), le coût est donc majoré, pour I tendant vers l’infini, par

**J/4 + b²fg(1/q + Σρⱼ) − bθ(J + 1) + o(1).**

Choisissons b avec bθ > 1/4, puis J pair assez grand et enfin I assez grand. On obtient une somme strictement négative, impossible en l’absence de relation. Le procédé vaut pour les deux orientations de g,h. En parité impaire, la forme G à employer est B² − 2(B − A)². En parité paire, c’est A² − 2(B − A)². Les deux orientations donnent des facteurs dont le produit est 2u² − 1, par développement à partir de gh et g + h. Ces facteurs sont premiers à 3 et les valeurs de G aux deux axes sont non nulles. Cela conclut.

## 13. Longueurs impaires et retenues sous-exponentielles

Les arguments de non-répétition des sections 1 à 11 s’étendent à une suite de longueurs paires ou impaires dont la retenue c vérifie log(1 + c) = o(n). Cette extension concerne les mots définis ci-dessous, sans les éventuels zéros de remplissage en tête du premier.

En longueur 2n, on reprend T = 3ⁿ, u = T − y, c = ⌊u²/T⌋. Les mots sont 2u − c − 1 et u² − cT. Le second s’écrit sur n chiffres, tous 1 ou 2. On a u = T^(1/2+o(1)) et Y − λ = O(T^(−1/2+o(1))). Cela change seulement les facteurs T^o(1) dans les estimations de poids. Le terme c + 1 dans le premier mot contribue au plus T^(ρ+o(1)) à l’erreur. Quand le second mot intervient, le terme cT est déjà divisible par 3^(b+ℓ) pour le mot à la position b et le terme RcT l’est pour le mot à la position b − s. Ils sont donc absorbés par l’entier U.

En longueur 2n + 1, on écrit x = T + u et c = ⌊u²/T⌋. Les mots sont 2u + c et u² − cT, ce dernier écrit sur n chiffres en autorisant le remplissage par des zéros. La preuve ci-dessous utilise seulement u ≤ T^(1/2+o(1)) et remplace systématiquement la valuation effective de U par la borne η = lim (b + ℓ)/n comme à la section 11.

Posons g = y − x, h = y + x, si bien que gh = (3T² − 1)/2. Sur le corps K = ℚ(√3), écrivons z = 1/√3 et Y = g/(T − z). Alors h = 3(T + z)/(2Y), et

**u = T[3/(4Y) − Y/2 − 1] + z[3/(4Y) + Y/2].**

Aux deux plongements réels de K, Y tend vers λ = √(5/2) − 1 avec une erreur T^(−1/2+o(1)). Ce nombre est quadratique irrationnel sur K et zéro simple de la fonction entre les premiers crochets. Le même développement de Taylor fournit F. Les termes en z ont leurs signes conjugués, sans modifier les poids. Pour l’application du théorème des sous-espaces, on prolonge chaque plongement de K en fixant λ. Les deux poids réels calculés coïncident, puisque les développements sont conjugués par l’automorphisme qui change le signe de √3 et fixe √10. Avec les valeurs absolues normalisées ils comptent chacun pour moitié.

Dans la section 4, les deux groupes de points correspondent maintenant à T = −z et T = z. Au lieu de multiplier par Bᴶ/(AB)ʳ, on utilise directement Y⁻ʳ. Pour j ≥ r le coefficient contient (T − z)^(j−r) qui efface le dénominateur de Y^(j−r). Pour j < r, le coefficient contient (T + z)^(r−j) et l’on utilise (T + z)/Y = 2h/3. À dénominateur fixe près, toutes les coordonnées sont donc des entiers de K. À l’unique place au-dessus de 3, g et h sont des unités car leur produit l’est. La valuation de Y y reste bornée, de même que celle du facteur de normalisation.

Le théorème des sous-espaces est utilisé sur K aux deux places réelles et à la place au-dessus de 3. La borne sur le produit brut suffit puisque les coordonnées sont entières hors de ces places. Le produit des normes locales du vecteur aux places considérées est au moins sa hauteur multiplicative. Les relations à exclure ont maintenant leurs coefficients dans K. Dans la section 7, le fait que λ ait encore degré deux sur K conserve la même borne sur l’ordre d’annulation. Le reste de la preuve est inchangé.

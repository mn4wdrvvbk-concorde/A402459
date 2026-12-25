# Exclusion du facteur unité

25 décembre 2026 · [A402459](README.md) · mn4wdrvvbk-concorde avec Codex · Document de travail soumis à relecture

## Portée de la vérification

On traite exclusivement l’obstruction S = 1 ou R = 1 dans la factorisation de 2u² − 1 étudiée dans la [note principale](Factorisation.md). Pour H2, l’argument de réciprocité élimine déjà tout n non divisible par 8. Pour 8 | n, le calcul ci-dessous élimine le facteur unité jusqu’à **n = 10⁶⁰**. La recherche complète des contre-exemples à H2 s’arrête beaucoup plus tôt.

On part de la réduction de Pell de la note principale. Si 8 | n et si l’un des facteurs vaut 1, on peut orienter les variables pour avoir, avec ε = 1 + √2 et j entier signé non nul,

**d + b√2 = ε^(4j), v = d + b, F = 4dv, C = d² − 2v², Fu = 3ⁿ + C.**

Les cas n ≤ 518 sont couverts par [la recherche antérieure](../zero-carry/README.md). De 519 à 900, le calcul entier de la section 5 de [la note sur les petits facteurs](Petits-facteurs.md) suffit. Nous supposerons donc n > 900. On a u² < 3ⁿ ≤ 2u² + 1. Les chiffres de 2u − 1 sont dans {0,1}, ceux de u² dans {1,2}. Posons W = 3^(n/2), w = u/W et H = ε^|8j+1| / √2.

## 1. Bornes réelles

Comme v/d est dans (1 − 1/√2, 1 + 1/√2), on a |C| < F et d² < F. En développant le produit on trouve **F = 2 + H + ε^(−|8j+1|)/√2**. De |w − W/F| < 1/W et w ≥ √((1 − W⁻²)/2) on déduit F < 2W et |w − W/H| < 20/W. Pour la seconde inégalité, on utilise F ≥ W/(1 + 1/W) et H > F − 3.

Comme ε⁵ > 3⁴ et 2W > ε^(8|j|−1)/√2, on a n > (64/5)|j| − 4. Pour une borne entière Jq sur |j|, il suffit donc de tester |j| < Jq pour couvrir **n ≤ ⌊64Jq/5⌋ − 6**.

## 2. Chiffres de poids faible

Posons J = 3ᴿ, N = 3ᵀ, B = 3ᵁ et M = JN. Ici R, T, U désignent les paramètres du programme. Pour le calcul à 10⁵⁰, ils valent 41, 12, 63. Tous les calculs sur les couples de Pell sont effectués modulo 9M. Remplacer ε⁴ par β = −ε⁴ ne change que le signe commun de d et b, donc ni F ni C. Pour le calcul à 10⁶⁰, ils valent 52, 13, 72.

Le rapport z = v/d vaut 1 modulo 3. Pour chaque k ≤ n, u ≡ (1/z − 2z)/4 modulo 3ᵏ. Comme expliqué dans la note principale, j modulo 3^(k−2) détermine cette valeur pour k ≥ 2. En particulier u ≡ 2 modulo 9. Parmi les trois suffixes 20, 142 et 412 modulo 729 du [lemme de suffixe](https://github.com/mn4wdrvvbk-concorde/A402459/blob/319bb135a49ec03dff308832ee770a44671ecf1a/zero-carry/formal/H2Suffix.lean), seul 20 convient. En énumérant les 81 classes de j, on obtient j ≡ 9 ou 80 modulo 81. On peut le vérifier en itérant (d,b) ↦ (17d + 24b,12d + 17b) depuis (1,0) et en testant C − 20F ≡ 0 modulo 729.

À chaque étape, si u est connu modulo m, le chiffre suivant vaut ((C − Fu)/m) modulo 3 puisque F ≡ 1 modulo 3. On teste les chiffres correspondants de 2u − 1 et de u², puis les trois relèvements de j. Lorsque m = M, on peut tester les deux chiffres jusqu’à la précision 9M. La procédure conserve chaque j modulo M et prépare les deux signes.

## 3. Chiffres de poids fort

À la précision P = 3ⁱ ≤ B, prenons x = ⌊P(2u − 1)/W⌋ et y = ⌊Pw²⌋. Ce x est un préfixe et ne désigne pas ici la racine du carré initial. Au départ (x,y) = (1,0). On ajoute simultanément 0 ou 1 à x et 1 ou 2 à y en base trois. La légalité des chiffres restants donne

**x ≤ 2Pw ≤ x + 1/2 + P/W et y + 1/2 − P/(2W²) ≤ Pw² < y + 1.**

Ainsi x² ≤ 4P(y + 1) et (2x + 1)² ≥ 8P(2y + 1). Pour la dernière inégalité, l’erreur due à P/W est au plus (8x + 4)P/W + 12P²/W², inférieure à 1 puisque P ≤ 3⁷² et W ≥ 3⁴⁵¹. Les deux côtés sont entiers. Ce test n’écarte donc aucun vrai préfixe.

## 4. Rapprochement par fraction continue

Écrivons j = σ(s + Jk) avec σ = ±1, 0 < s < J et 0 ≤ k < q. La classe basse détermine s ainsi que t = k modulo N. Posons S = 3²⁴⁰. Les entiers E, L₃, L₂ du programme approchent S fois les logarithmes naturels de ε, 3 et 2. Le programme calcule une réduite p/q de la partie fractionnaire de 2JE/L₃, avec B/3 ≤ q ≤ B, et I inverse de p modulo q. Posons D = pL₃ − q(2JE modulo L₃).

À P = B, posons Hₓ égal à l’approximation entière de S log(2B/x). La quantité

**Z = 2(8(s + Jk) + σ)E − L₂ − 2Hₓ − nL₃**

vérifie |Z| ≤ S/B. En effet, en logarithmes exacts, Z/S correspond à 2 log(x/(2B·W/H)). On a x ≥ 1,4B et 0 ≤ 2Bw − x ≤ 1/2 + B/W, donc la valeur absolue est inférieure à 0,73/B en tenant compte de |w − W/H|. Les erreurs numériques sont détaillées plus bas.

Écrivons q[2(8s + σ)E − L₂]/(8L₃) = a + f et 2qHₓ/(8L₃) = c + g avec a,c entiers et f,g dans [0,1). Comme 8 divise n, en multipliant Z par q/(8L₃) et en réduisant modulo q, on obtient un entier e tel que

**pk + a − c ≡ e modulo q et qZ/(8L₃) = e + f − g − kD/L₃.**

Le programme contrôle q|D|/L₃ + qS/(8BL₃) < 1. Avec |f − g| < 1, il vient |e| < 2. Il suffit de parcourir −1, 0, 1. Si z = −aI modulo q et h = (c + e)I modulo q sont les représentants entre 0 et q − 1, alors k = z + h ou z + h − q. Les classes basses sont donc rangées à l’adresse (t − z) modulo N. Chaque préfixe consulte seulement h et h − q modulo N pour chaque e.

## 5. Contrôle numérique et vérification finale

La fonction log évalue 2 Σᵢ z^(2i+1)/(2i+1) avec z = (a − b)/(a + b) entre 0 et 1/2. Les erreurs de troncature sur z et z² sont au plus 1/S et 2/S. Par récurrence, l’erreur sur chaque puissance impaire est ≤ 4/S. Il y a au plus 200 itérations car S·2⁻⁴⁰¹ < 1. Si la récurrence entière s’arrête plus tôt, la première puissance omise est ≤ 4/S et la queue géométrique est ≤ 12/S. Une marge de 3 000/S couvre chaque logarithme, y compris l’arrondi inférieur de √2 par la méthode de Newton.

Pour Hₓ, on tronque x à ses 30 premiers chiffres fractionnaires à l’échelle B, ce qui donne t₀. On retranche à log(2B/t₀) le premier terme 2(x − t₀)/(x + t₀) de log(x/t₀). L’erreur supplémentaire est inférieure à 3⁻⁹⁰ + 1/S. Comme Jq ≤ 3¹²⁴ et n ≤ 13·3¹²⁴ dans les calculs présentés, l’erreur totale sur Z/S est inférieure à 10⁻⁷/B. En effet on peut la majorer par 10⁶·3¹²⁴/S + 2·3⁻⁹⁰. Le changement de W/H en w ajoute au plus 80/W.

Le programme garde une approximation de f − zD/L₃ arrondie vers zéro au pas 2⁻²⁹. Pour un décalage t′ valant h ou h − q, il calcule F₀ = e + f − g − (z + t′)D/L₃ à cette précision. Les deux valeurs comparées aux prochains chiffres sont

**dₓ = −4(log 3)(x/q) F₀ et dᵧ = (x² − 4By)/(4B) + x dₓ/(2B).**

Pour une vraie rencontre, les quantités visées sont B(2u − 1)/W − x et Bw² − y. La première formule est le développement au premier ordre de x(exp(−Z/(2S)) − 1) et la seconde celui du carré. Le reste de chaque développement est inférieur à 10/B. Le facteur 4(log 3)x/q est inférieur à 20, car q ≥ B/3 et x ≤ 1,5B. L’erreur due au stockage est donc ≤ 20·2⁻²⁹. Les opérations flottantes n’interviennent qu’après réduction des entiers. Les rapports convertis sont de taille bornée, en particulier |t′D/L₃| < 1 et |(x² − 4By)/(4B)| < 2 aux préfixes conservés. Une marge de 10⁻¹¹ couvre les arrondis en double précision. Au total chaque erreur est inférieure à 10⁻⁶.

On autorise donc un dépassement de 10⁻⁶ aux bornes et un décalage d’une unité après multiplication par 3¹², puisque 10⁻⁶ · 3¹² < 1. Le programme énumère tous les mots admissibles de 12 chiffres et leurs voisins immédiats. Il rejoue ensuite l’arbre inférieur dans le même ordre pour retrouver chaque indice sélectionné. Enfin il recalcule exactement C/F modulo 3¹³⁵ par exponentiation et inversion de Newton. Huit itérations suffisent, car la précision double à partir d’un chiffre. La table de 210 bits couvre les exposants |j| < 3¹²⁴. Aucun candidat ne passe les 135 chiffres.

## 6. Reproduction

Le programme s’exécute en JavaScript avec BigInt. La première ligne de résultats compte les classes basses, les préfixes hauts, les visites de table, les tests successifs sur les chiffres, les classes basses concernées, les contrôles exacts et les survivants. Le temps final en millisecondes dépend de la machine.

| R, T, U | Classes basses | Préfixes | Visites | Après les 12 chiffres | Contrôles exacts | Survivants |
|---|---|---|---|---|---|---|
| 37, 11, 50 | 97 428 | 200 818 | 1 325 076 | 10 | 3 | 0 |
| 41, 12, 63 | 409 186 | 8 445 925 | 78 026 471 | 441 | 229 | 0 |
| 52, 13, 72 | 12 913 136 | 112 477 314 | 10 932 072 164 | 89 797 | 45 044 | 0 |

Pour la deuxième ligne q = 622 238 127 623 342 968 080 239 707 717 et ⌊64Jq/5⌋ − 6 = 290 494 578 874 159 635 290 179 266 421 855 333 073 507 299 480 966. Une implémentation indépendante, sans le filtre intermédiaire sur 12 chiffres, a retrouvé les mêmes nombres de classes basses et de préfixes, puis éliminé tous ses candidats par vérification directe. Pour la troisième ligne q = 17 414 929 966 730 075 019 392 369 174 593 704 et ⌊64Jq/5⌋ − 6 = 1 440 246 894 210 439 166 536 192 107 088 854 451 082 482 052 190 824 975 496 493. Les 89 797 rencontres concernent 89 634 indices de la liste de poids faible. Une fois la contrainte 0 ≤ k < q appliquée, les 45 044 contrôles entiers ont tous échoué. La vérification à 10⁶⁰ repose sur cette implémentation.

Programme de reproduction · [js/unit.js](js/unit.js)

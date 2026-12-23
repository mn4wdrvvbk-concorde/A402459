# A402459 — Quatre chiffres 1 en longueur impaire

## Résultat inconditionnel vérifié par Lean

Soit M un carré positif, écrit en base 3 sans chiffre 2. Supposons que l’incrément de chacun de ses chiffres donne encore un carré. Si sa longueur L est impaire et si M a exactement quatre chiffres 1, alors

- L ≥ **4 191 264 003**.
- Pour les quatre positions e > b > c > a, numérotées à partir de zéro depuis la droite, le quadruplet **(e,a,b,c)** appartient modulo D = **698 544 000** aux quatre classes suivantes.

| e | a | b | c |
|---:|---:|---:|---:|
| 0 | −2 | −1 | −1 |
| 2 | 2 | 2 | 2 |
| −4 | −2 | −1 | −1 |
| −2 | −2 | −2 | −2 |

Il s’ensuit que b−c ≥ D et e−a ≥ D+2. Ces conditions portent sur des positions réelles de chiffres et sont valables sans limite de longueur. Pour toute longueur impaire strictement inférieure à 4 191 264 003, **il faut au moins six chiffres 1**. Le résultat ne tranche pas le cas de quatre chiffres 1 au-delà du seuil.

Les théorèmes principaux sont `Ternary.Four.shape`, `gaps`, `lower_length` et `at_least_six`. Ils utilisent l’énoncé ternaire de LeftToSolve via `Nat.digits` et `Nat.ofDigits`. La note publique d’arihantbansal sur les positions de quatre chiffres 1 dans `work/agent402.txt` motive cette étude. La réduction ci-dessus est obtenue indépendamment des grands cribles de la session 4. Aucune priorité n’est revendiquée.

## Vérification

Depuis la racine d’un projet Lake utilisant Lean et Mathlib v4.33.1 avec les dépendances installées, remplacer le chemin suivant par le chemin réel et lancer

```sh
sh /chemin/vers/A402459_session5/lean/check.sh
```

Le prérequis `A402459OddSix.lean` de la session précédente est inclus. Le script compile les quatre modules sur un cœur et efface les fichiers intermédiaires. Le [journal de compilation](check.log) indique les axiomes employés. Le fichier `make.py` sert uniquement à régénérer les données et le code des étapes de `A402459Tables.lean`. Python n’est pas requis pour vérifier la preuve.

## Argument

1. Les lemmes sur les chiffres réels de la session 4 donnent e=L−1 et a pairs. Si M=x² et le second carré vaut y², alors 2y²+1=2x²+3^(e+1), et x² ≡ 2e modulo 8.
2. Chaque masque de module q possède une période t avec 3^t ≡ 1 modulo q. Le noyau vérifie que les deux masques binaires contiennent respectivement tous les i² et 2i²+1 modulo q, en parcourant les i de 0 à q−1. La primalité de q n’intervient pas.
3. Pour passer d’une période d à df, chaque coordonnée peut recevoir indépendamment les décalages 0,d,…,(f−1)d. Lean vérifie que chaque relèvement vérifiant les contraintes nécessaires figure dans la table suivante. Les masques utilisés ont des périodes divisant df. Le calcul conserve l’ordre des quatre coordonnées et n’utilise aucun tri pour éliminer des possibilités.
4. Le premier passage jusqu’à 240 puis la projection à 120 donnent quatre lignes. Plusieurs relèvements conduisent à 24 lignes modulo 2 794 176 000. Leur projection modulo D donne les quatre classes annoncées. Le lemme `long` utilise directement les 24 lignes et les inégalités a<c<b<e pour en déduire e≥4 191 264 002.
5. Les lemmes de parité et d’exclusion de deux chiffres 1 donnent alors `at_least_six`.

Les certificats emploient `decide +kernel`. Aucun symbole de Jacobi, transfert de réciprocité, calcul natif admis, hypothèse de couverture ou résultat d’un programme extérieur n’entre dans les théorèmes.

## Lemme indépendant pour neuf zéros intérieurs

Le module [A402459SimplePrime.lean](A402459SimplePrime.lean) vérifie séparément le passage de la divisibilité par un nombre premier à une contrainte linéaire sur les exposants. Dans le même environnement, lancer

```sh
sh /chemin/vers/A402459_session5/lean/check_simple_prime.sh
```

Le théorème `Ternary.SimplePrime.obstruction_ternary` suppose que la somme des coefficients est nulle et que la somme pondérée par les puissances de $3^D$ vaut $2·3^8 x^2$. Il suppose aussi la propriété d’Euclide pour $q≥5$, qui doit diviser $3^D−1$ exactement une fois. Il en déduit les deux divisibilités utilisées dans la [preuve](../A402459_Zeros.md). L’énumération des nombres premiers et le crible qui produisent ces hypothèses sont extérieurs à Lean.

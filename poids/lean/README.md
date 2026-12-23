# A402459 — Réductions vérifiées avec Lean

Utiliser un projet Lake avec Lean et Mathlib 4.33.1 et leurs dépendances déjà installées. Ouvrir le terminal à la racine du projet Lake et adapter le chemin du script.

```sh
sh /chemin/vers/A402459_session4/lean/check.sh
```

Le [journal de compilation](final.log) contient les résultats obtenus pour les huit modules.

Le script compile chaque module dans l’ordre des dépendances et efface les fichiers intermédiaires. Les commandes `#print axioms` précisent les dépendances logiques des principaux résultats.

## Portée

- `A402459OddSix.lean` part des chiffres canoniques de `Nat.digits 3 m` et de la valeur reconstruite par `Nat.ofDigits` après incrément. En longueur impaire, le théorème `restrictions` établit sans crible externe que la longueur vaut au moins 17, que le carré initial est divisible par 36 et que le nombre de chiffres 1 est pair et au moins égal à 4. Le module démontre aussi une réduction à des sommes de puissances de 3 avec répétitions. La décomposition d’un terme en trois termes égaux préserve le terme dominant. Le lemme `to_n` généralise cette réduction à tout nombre pair de termes jusqu’à 28.
- `A402459Directions.lean` extrait une direction non nulle modulo 3, vérifie les identités de puissances et les tests cycliques positifs et négatifs aux ordres 3 et 9.
- `A402459Bridge.lean` relie les tables de 6 et 8 termes à l’énoncé. Les bornes de 8 et 10 chiffres 1 supposent respectivement le crible `Sieve` et la couverture `FamilyCoverage` correspondants.
- `A402459Mixed.lean` étend la réduction à 10 termes, avec directions simultanées en bases 2 et 3 et tests mixtes. `at_least_twelve` suppose `Sieve10` et `Coverage10`.
- `A402459Finite.lean` donne une condition suffisante bornée `Pass` pour chaque crible. Les exposants sont ramenés modulo 24D ou 36D₁₀. Les permutations se relèvent même si des résidus coïncident. Le lemme `mixed_mod` vérifie la compatibilité des deux cycles avec la base des tests mixtes. Les lemmes `one_cycle` et `two_cycles` traitent le passage d’une vérification bornée aux indices arbitraires sous hypothèse explicite de transfert.
- `A402459Rectangles.lean` prouve qu’un rectangle fini couvre le quadrant entier si les transitions commutent, si les deux retours prescrits sont vérifiés et si le test est validé sur toutes ses cases. Le théorème `rows` traite aussi le second parcours où les lignes se terminent dès la première répétition d’un état.
- `A402459Returns.lean` vérifie par calcul dans le noyau Lean les deux retours pour chacun des six jeux de paramètres des 24 rectangles. Le théorème `cover_record` suppose encore que le test considéré réussit à l’intérieur du rectangle. Le script [controle_tables.py](../controle_tables.py) vérifie la correspondance avec les données utilisées en C++.
- `A402459Session4.lean` regroupe les conclusions conditionnelles `weight_ge_ten` et `weight_ge_twelve`. Les deux hypothèses explicites, `residues` et `directions`, portent sur le crible et les directions.

**Limites.** Les tables sont des données. Lean ne certifie ici ni leur exhaustivité, ni la couverture de toutes les directions, ni la réciprocité arithmétique qui permettrait de transférer les calculs des symboles de Jacobi. Les bornes 8, 10 et 12 sont donc des implications conditionnelles dans ces fichiers. Aucun appel au programme de crible n'est admis comme preuve par Lean.


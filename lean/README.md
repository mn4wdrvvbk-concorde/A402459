# A402459 — Preuves Lean sans limite de longueur impaire

Un entier positif $m$ est un carré et son écriture en base 3 n'utilise que les chiffres 0 et 1. On suppose que l'incrément de chacun de ses chiffres donne encore un carré. Si sa longueur $L$ est impaire, alors

- il comporte **au moins six chiffres 1**,
- il comporte **au moins trois zéros entre les deux 1 extrêmes**,
- le nombre $s$ de zéros à droite est pair et vaut au moins deux.

Ces trois conclusions sont réunies dans [A402459Session.lean](A402459Session.lean), théorème `Ternary.six_and_three`. Il utilise directement `Nat.digits` et `Nat.ofDigits`. La position du 1 le plus à droite, numérotée à partir de zéro, donne $s$. Le nombre de zéros intérieurs vaut $L-s-w$, où $w$ est le nombre de 1.

La nouvelle étape pour le poids est [A402459Six.lean](A402459Six.lean), théorème `Ternary.Orders.at_least_six`. Elle exclut quatre chiffres 1 à **toute** longueur impaire. La preuve précédente dans [A402459Shape.lean](A402459Shape.lean) ne donnait la borne de six 1 que pour $L<4\,191\,264\,003$. Le cas d'un seul zéro intérieur possède une [preuve séparée](INTERIEUR.md).

La conjecture générale reste ouverte. Ces preuves laissent notamment en suspens les longueurs paires et les longueurs impaires avec au moins six 1 et au moins trois zéros intérieurs. Des arguments assistés par ordinateur des sessions précédentes et des notes publiques sur LeftToSolve donnent des bornes numériques plus fortes. Le résultat présenté ici porte sur la vérification intégrale dans Lean.

## Reproduire la vérification

Depuis la racine d'un projet Lake équipé de Lean et Mathlib v4.33.1, avec les modules de Mathlib déjà installés, exécuter

```sh
sh /chemin/vers/lean/check.sh
```

Le script compile les 26 modules locaux dans un répertoire temporaire, sur un cœur, puis efface ce répertoire. La variable facultative `SIX_MATHLIB` peut fournir le chemin d'une compilation locale complémentaire de la même version de Mathlib, notamment pour le symbole de Jacobi. Voir [check.log](check.log) pour les résultats de `#print axioms`. Les seuls axiomes du théorème final sont `propext`, `Classical.choice` et `Quot.sound`.

Les tables sont écrites dans les fichiers Lean. Le noyau vérifie les calculs finis avec `decide +kernel`. Aucune hypothèse de couverture, sortie de calcul externe ou exécution native admise n'entre dans le résultat. En contrôle facultatif, `python3 /chemin/vers/lean/regenerate.py` reproduit les six nouveaux modules de tables en mémoire et compare leur contenu octet par octet. Ce contrôle exige Python 3.9 ou plus récent et n'écrit aucun fichier.

## Lire la preuve

[QUATRE.md](QUATRE.md) détaille les certificats des quatre classes. Les modules se lisent par groupes.

| Étape | Fichiers dont le nom commence par A402459 |
|---|---|
| Chiffres réels, parité, premier crible | OddSix, Four, Tables, Shape |
| Un zéro intérieur | Cubic, OneHole |
| Évaluation du symbole de Jacobi et réciprocité | Jacobi, Affine |
| Tests d'ordres 2, 3, 4 et 6 | Orders, Cycle, Filter, FilterA à FilterD |
| Facteur de $\Phi_6$ et réunion des tests | Split, Valuations, Join |
| Relèvement supplémentaire et ordre 12 | Extra, Quartic, Order12, Tree, Twelve, Last |
| Raccordement à l'énoncé | Six, Session |

La formalisation de départ suit la déclaration LeftToSolve de @rodolfoquint. L'identité de décalage est également utilisée dans la note de @jiyongparkphysics. La stratégie des représentants signés et du premier écart non nul s'inspire des notes d'@arihantbansal. Les modules OddSix, Four, Tables et Shape sont repris des sessions précédentes. Travail assisté par OpenAI Codex, sans revendication de priorité.

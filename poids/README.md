# A402459 — Douze chiffres 1 en longueur impaire

**Résultat partiel du 23 décembre 2026, à relire.** Si un carré positif écrit en base 3 sans chiffre 2 reste un carré après incrément de chacun de ses chiffres et si sa longueur est impaire, alors son écriture initiale contient **au moins douze chiffres 1**. La longueur impaire peut être arbitrairement grande.

La [note de preuve](A402459_Douze.md) explique pourquoi un calcul fini donne une borne valable sans limite de longueur. La preuve s’appuie sur des calculs externes à Lean et sur un argument de réciprocité. Elle laisse ouverts les poids pairs à partir de douze en longueur impaire, ainsi que le cas général des longueurs paires.

Le [projet en anglais](notes.md) est une contribution partielle préparée pour [LeftToSolve](https://lefttosolve.com/p/oeis-a402459). Il faudrait rendre le dossier de vérification accessible avec la note lors d’une éventuelle soumission. Aucun envoi n’a été effectué.

## Par où commencer

Depuis la racine du dossier décompressé, avec Python 3.9 ou ultérieur et les assertions activées, lancer

```sh
sh verify.sh
```

Le contrôle prend quelques dizaines de secondes sur la machine de travail. Il vérifie les petites longueurs, les tables signées, les correspondances avec Lean, l’énumération des directions et les normes de la partie à dix termes, le traitement des reports et les décomptes des longues orbites. Il s’appuie sur les journaux fournis pour les tests numériques lourds. Les fichiers vides comme `ten/rest32` et `ten_long28/q28.err` correspondent à des listes d’exceptions vides et font partie du dossier.

Le manifeste permet de contrôler l’intégrité des **fichiers extraits** avant de relancer les programmes. Sous macOS, utiliser `shasum -a 256 -c MANIFEST.sha256`. Sous Linux, utiliser `sha256sum -c MANIFEST.sha256`.

## Rejouer les calculs numériques

Prévoir Python 3.9 ou ultérieur, un compilateur C++17 avec `long` sur 64 bits et `__uint128_t`, ainsi que les bibliothèques C et C++ de GMP avec leurs en-têtes. Sur le Mac de travail, les scripts trouvent GMP via Homebrew. Ailleurs, on peut fixer `CXX` et `GMP_PREFIX` si nécessaire. Conserver les assertions Python et C++ activées. Les calculs utilisent jusqu’à trois processus en parallèle et demandent au total plusieurs dizaines de minutes sur la machine de travail.

Garder le dossier complet, y compris les dossiers voisins référencés par les scripts. Travailler dans une copie, car plusieurs tables et journaux sont régénérés. Pour le résultat principal à douze chiffres 1, lancer

```sh
sh ten/reproduce.sh
sh verify.sh
```

Le premier script rejoue le [crible à dix termes](ten_sieve/README.md), puis les tests d’ordres 2, 4, 3, 6, 12 et 9, y compris les [familles 28](ten_long28/README.md) et [50](ten_long50/README.md). Il importe des routines de `eight` qui lisent `eight_sieve/families.txt`. Le script de vérification rapide relit aussi les journaux à huit termes. La preuve du résultat principal se suffit de la branche à dix termes et des arguments mathématiques.

Pour rejouer le second calcul des ordres 6 et 12, lancer `sh audit_ten/replay_mix.sh`. Le programme vérifie les 24 rectangles, puis traite les autres couplages par un parcours ligne par ligne. Comme il utilise les rectangles dès le début, il leur rattache 36 couplages, dont les 28 reports du premier calcul.

Pour contrôler également le résultat intermédiaire à dix chiffres 1, lancer

```sh
sh eight/reproduce.sh
sh reciprocite/replay_alt.sh
sh verify.sh
```

Le premier script vérifie le [crible à huit termes](eight_sieve/README.md) et les deux ordres 3 et 9, dont 72 polynômes à longues orbites à partir du rang 6. Le deuxième contrôle les directions et les normes, puis reprend ces 72 cas par une autre formule dès le rang 0. Un test scindé règle le cas 8025 au rang 1. Cette dernière étape sert à la formulation Lean qui demande la couverture dès le rang 1.

Deux tests de non-régression facultatifs comparent les formules explicites des ordres 3 et 4 aux symboles de Jacobi calculés directement. Ils couvrent respectivement 451 632 et 509 600 cas. Les justifications générales se trouvent dans les annexes [d’ordre 3](reciprocite/A402459_Ordre3.md) et [d’ordre 4](reciprocite/A402459_Ordre4.md).

```sh
python3 reciprocite/test_ordre3.py
python3 reciprocite/test_ordre4.py
```

## Où vérifier les décomptes

| Partie | Résultat attendu | Journal |
|---|---|---|
| Crible et directions à dix termes | 70 familles, 5 125 couplages mixtes, 165 780 directions d’ordre 9 | [Calcul principal](verification_dix.log) |
| Deuxième énumération à dix termes | 20 574 directions d’ordre 2, 163 276 d’ordre 4 et 24 rectangles | [Contrôle binaire et mixte](audit_binary.log) |
| Seconde méthode mixte | 5 089 couplages par parcours des lignes et 36 par rectangles | [Recalcul mixte](audit_mix.log) |
| Normes et directions en base 3 à dix termes | 175 312 directions d’ordre 3, puis six familles à l’ordre 9 | [Contrôle ternaire](audit_ternary.log) |
| Huit termes | 31 122 directions d’ordre 3, puis 24 984 d’ordre 9 et 126 reports couverts | [Calcul à huit termes](full_eight.log) |
| Seconde méthode à huit termes | 72 polynômes, une exception traitée par le test scindé | [Contrôle alternatif](audit_eight.log) |

Dans les journaux, `failed`, `skipped` et `deferred` désignent des cas reportés à un autre test. Leur résolution est détaillée aux sections 5 et 6 de la note. Le journal principal rassemble deux exécutions successives sur une copie du dossier, le crible puis le programme de vérification des directions. Les fichiers `ten/n9_*.log` conservent les calculs courts par famille. Les programmes de reproduction réunissent ces sorties dans le journal courant.

## Portée de la formalisation

Le [guide Lean](lean/README.md) et le [journal de compilation](lean/final.log) documentent huit modules vérifiés avec Lean et Mathlib 4.33.1. Le noyau vérifie les restrictions élémentaires, les réductions et les retours des six jeux de paramètres des rectangles. Le théorème [weight_ge_twelve](lean/A402459Session4.lean) dépend explicitement des hypothèses `residues` et `directions`. Leur justification repose sur le crible, les calculs de symboles et les arguments mathématiques de la note. Une formalisation intégrale reste à faire.

Pour la relecture mathématique, commencer par la [preuve par les symboles de Hilbert](reciprocite/A402459_Hilbert.md) ou par la [preuve matricielle](reciprocite/A402459_Reciprocite.md). Les deux explications traitent le passage de très grands exposants à des résidus calculables. La note principale indique les travaux antérieurs et ne revendique aucune priorité.

# A402459 — Douze chiffres 1 en longueur impaire

## Énoncé et portée

Soit $X=x^2>0$ sans chiffre 2 en base 3. Soit $L$ sa longueur, supposée impaire. Supposons que $Y=X+(3^L-1)/2$ soit aussi un carré. Si $X$ contient exactement douze chiffres 1, alors
$$
 L\ge 2D+1,\qquad D=2^a3^{25}5^5 7^3,
$$
où $a$ est le dernier rang vérifié dans [extension/levels.txt](extension/levels.txt). Le test [audit12.py](audit12.py) évalue cette formule et contrôle la table de départ. Le dernier rang est précisé dans le bilan à la racine du dossier.

Cette borne ne nécessite aucun des tests de réciprocité du dossier des directions. Elle repose sur le crible initial et les relèvements de cette section. Pour passer de « exactement douze » à « au moins quatorze en dessous de la borne », il faut aussi [l’exclusion indépendante des poids inférieurs](../../poids/A402459_Douze.md) et la parité. En effet, $Y-X\equiv1\pmod4$ impose $X\equiv0\pmod4$, donc le nombre de 1 est pair.

## 1. Passage à une table stable

Numérotons les positions depuis les unités. Écrivons $E_0=L-1$ pour le chiffre de tête et $E_1,\dots,E_{11}$ pour les onze autres chiffres 1. Ces exposants sont distincts et
$$
 X=\sum_{j=0}^{11}3^{E_j},\qquad
 Y=X+(3\cdot3^{E_0}-1)/2.
$$
Le minimum est la valuation 3-adique de $X$. Il est pair et au moins 2, car une unité 1 donnerait à $Y$ le chiffre 2. Le chiffre de tête a un exposant pair.

Le [crible de départ](README.md) laisse 2 051 classes modulo 34 560, puis 266 projections modulo 720. Quatre de ces projections n'ont aucun relèvement satisfaisant les tests modulo la période 3 600. Les [262 lignes restantes](families720.txt) sont des représentants signés, le dominant en tête, les autres triés. Leurs sommes rationnelles sont des carrés. Ce fait ne suffit pas à exclure les quatre autres lignes, d’où le test séparé. Les 262 lignes sont distinctes même modulo 120, et tous leurs coefficients sont strictement entre −60 et 60.

Pour une période $d$ multiple de 120, dire que la table est nécessaire signifie que tout témoin vérifie $E_j\equiv t_j\pmod d$ pour une de ses lignes $t$, après permutation des onze dernières coordonnées. On peut raccorder des périodes par PPCM. En effet le résidu d'un exposant réel modulo 120 identifie son représentant signé, et toute permutation ambiguë se fait entre des représentants identiques.

## 2. Règle de relèvement

Pour chaque ligne $t$ nécessaire modulo $d$, on parcourt $t_j+d k_j$ avec $0\le k_j<p$. Cela couvre tous les résidus modulo $pd$. On peut ordonner les $k_j$ entre coordonnées non dominantes identiques. Les programmes par blocs peuvent autoriser des permutations supplémentaires aux frontières, qui ajoutent des cas à contrôler.

Un module impair $q\ge5$ n'est utilisé qu'après le contrôle exact $3^{pd}\equiv1\pmod q$. Les puissances de 3 sont donc inversibles et périodiques, y compris pour un représentant négatif. On écarte un cas si l'une des deux expressions n'est pas un carré dans une table exhaustive, ou si un symbole de Jacobi vaut $-1$. Dans les programmes à grands entiers on teste $4X$ et $4Y$. Le facteur 4 est un carré inversible. Ces rejets restent valables pour des modules composés. Le test de primalité probable du générateur intervient uniquement pour proposer des modules. Les vérifications avec les fichiers fournis utilisent des exponentiations exactes.

On suit les descendants de chaque déplacement non nul jusqu'à extinction. À partir du rang visé, aucune nouvelle branche ne part des représentants fixes. Seules les branches déjà apparues continuent. Dès qu'elles sont toutes éteintes, la table est nécessaire au rang visé. Les derniers rangs explorés ne sont pas automatiquement acquis.

## 3. Enchaînement

| Étape | Calcul | Conséquence |
|---|---|---|
| Départ | [initial.sh](initial.sh) et projection | Période 720, donc aussi 120 |
| Première série | [suite/lower.sh](suite/lower.sh) | Période $d_0=43\,545\,600=2^{10}3^5 5^2 7$ |
| Facteur 5 | [suite/late.sh](suite/late.sh), début | Trois facteurs 5 supplémentaires |
| Facteur 7 | [sept/check.sh](sept/check.sh) | Deux facteurs 7 supplémentaires à partir de $d_0$ |
| Facteurs 2 et 3 | [suite/late.sh](suite/late.sh), suite | $2^{32}3^{25}5^5 7$ |
| Raccordement | Unicité modulo 120 | $2^{32}3^{25}5^5 7^3$ |
| Derniers facteurs 2 | [extension/check.sh](extension/check.sh) | $D$ |

Pour la première série, la table est d'abord nécessaire modulo 600. Les huit décalages apparus à cette étape sont écartés au niveau 3 000. Le test séparé à 4 200 ne garde que les lignes inchangées. Les progressions $4\,200\to340\,200$ par facteurs 3 et $12\,600\to1\,612\,800$ par facteurs 2 donnent $d_0$ par PPCM. Ensuite, pour chaque relèvement d'un facteur 5 au-delà de $d_0$, quatre décalages subsistent un niveau et disparaissent au suivant. On recommence à partir des 262 lignes fixes. Le calcul des puissances de 7 traite séparément $d_0$ et $7d_0$ et ne conserve aucun déplacement. Les deux programmes de cette étape diffèrent seulement par le nombre de masques précalculés et les messages de progression.

## 4. Longueur minimale

Si $L\le2D+1$, le dominant est de la forme $E_0=t_0+jD$ avec $j\in\{0,1,2\}$. Pour chaque autre résidu $r$ de multiplicité $c_r$, il faut au moins $c_r$ positions disponibles, soit
$$
 \left\lfloor\frac{E_0-1-r}{D}\right\rfloor-\left\lfloor\frac{1-r}{D}\right\rfloor\ge c_r.
$$
Le [comptage direct](audit12.py) ne laisse que $E_0=2D$, ligne 133 du fichier, indice 132 à partir de zéro. Un [second calcul](suite/A402459_Longueur12.md) place les positions par ordre croissant et obtient le même minimum. L'exemple de placement atteste seulement l'optimalité pour ces contraintes de résidus. Rien ne dit que les deux entiers correspondants soient des carrés.

## Reproduction

Dans une copie de travail, exécuter `sh replay.sh` pour tout le calcul de cette section. Les scripts écrivent des fichiers intermédiaires dans leurs répertoires. Le contrôle rapide à la racine examine les tables, les congruences des dernières listes de modules et les minima. Il ne refait pas tous les rejets.

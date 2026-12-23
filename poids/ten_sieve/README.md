# A402459 — Crible de dix termes, longueur impaire

## Condition obtenue

Supposons $x^2=\sum_{j=0}^9 3^{E_j}$ où $E_0=L-1$ est pair et au moins un autre exposant est pair. Supposons aussi $y^2=x^2+(3^{L}-1)/2$. Lorsque les dix chiffres 1 sont distincts, le minimum est pair par valuation 3-adique, ce qui justifie la seconde contrainte de parité.

Alors le vecteur des dix exposants est congru à l'une des **70 lignes de families.txt**, à permutation des neuf dernières colonnes près. La période finale testée est $D=2^{11}3^6 5^5 7^4=11\,202\,105\,600\,000$. Les coordonnées signées des 70 lignes sont comprises entre −18 et 23. Leurs sommes, évaluées comme nombres rationnels, donnent toutes de vraies paires de carrés rationnels, ce qui explique pourquoi ces lignes résistent aux tests locaux. Cette condition nécessaire ne démontre pas à elle seule l'absence de solutions.

## Reproduction

- Lancer `./reproduce.sh` avec un compilateur C++17 (Clang ou GCC). Le script est local et monothread. Il vérifie la table des 70 lignes et compare les différents contrôles aux journaux conservés. Une exécution complète demande quelques minutes. Aucun téléchargement, aucun autre dossier du dépôt et aucune bibliothèque externe ne sont nécessaires.
- Lancer `./initial.sh` pour la seule étape de projection modulo 120, en une trentaine de secondes sur Apple Silicon.
- Lancer `python3 families.py` pour vérifier que les lignes sont distinctes et donnent bien des carrés rationnels, et retrouver les nombres de relèvements à permutation près.

Le calcul ne repose pas sur une certification Lean. Les entrées mathématiques sont les deux sommes, les contraintes de parité et les modules explicites. Les programmes vérifient que chaque module impair $q$ employé à la période $d$ satisfait $3^d\equiv1\pmod q$. Ils calculent les carrés possibles par tabulation des restes ou utilisent le symbole de Jacobi pour rejeter les valeurs de symbole −1. La primalité des modules n'est pas nécessaire. La division par deux du répunit est effectuée modulo $q$ en ajoutant $q$ à un numérateur impair.

## 1. Crible initial

Pour $E_0$ pair, le répunit vaut 1 ou 5 modulo 8 selon que $E_0$ vaut 0 ou 2 modulo 4. Comme les carrés modulo 8 valent 0, 1 ou 4, la seule possibilité est $x^2\equiv 2E_0\pmod 8$. Il reste 100 classes après cette contrainte et les conditions de parité.

Les programmes pre.cpp, mid.cpp et post.cpp relèvent successivement les classes entre les périodes suivantes. La projection intermédiaire des résultats vers 120 est seulement affichée, jamais utilisée comme entrée de l'étape suivante avant la fin du tableau.

| Période | Classes après crible | Projection modulo 120 |
|---:|---:|---:|
| 4 | 30 | |
| 12 | 2 204 | |
| 24 | 51 632 | |
| 48 | 31 932 | |
| 240 | 1 535 | |
| 720 | 297 | 103 |
| 1 440 | 2 736 | 103 |
| 2 880 | 1 096 | 95 |
| 5 760 | 607 | 72 |
| 11 520 | 435 | 71 |
| 23 040 | 332 | 70 |

À chaque étape, le crible utilise les nombres premiers $5\le q\le10^6$ tels que $3^d\equiv1\pmod q$ et que la période précédente ne traitait pas encore. Quelques modules supplémentaires sont explicités dans mid.cpp et post.cpp. Pour des résidus non dominants égaux à la période précédente, on ne conserve que les relèvements triés. Ce tri ne perd aucune possibilité puisque chacune des deux quantités testées dépend de ces exposants par leur seule somme de puissances.

Le passage de 48 à 240 est le plus lourd. On sépare les dix coordonnées en deux blocs de cinq. Le premier contient la coordonnée distinguée. Les tris sont imposés à l'intérieur de chaque bloc, puis, si les deux coordonnées de la frontière étaient égales, à travers celle-ci. Pour chacun des modules 11, 31, 61, 241 et 271, un masque binaire par résidu $s$ indique quelles secondes moitiés de somme $b$ rendent $s+b$ carré modulo ce module. Pour une première moitié de somme $a$, on intersecte les masques de $a$ et de $a+R_L$ pour chacun des cinq modules. Les positions communes sont exactement celles qui survivent aux dix tests. Les modules restants sont testés individuellement. Les 189 986 976 000 paires avant contrôle de frontière sont ainsi traitées par paquets de 64. Après la frontière et les cinq modules, il reste 254 432 489 paires à examiner individuellement.

## 2. Relèvements de la table signée

Un relèvement de la période $d$ à $pd$ d'une ligne signée $t$ s'écrit $t+dk$ avec $0\le k_j<p$. On trie uniquement les indices des blocs d'égaux parmi les neuf dernières coordonnées. Pour une ligne de multiplicités $m_i$ le nombre de relèvements est $p\prod_i\binom{p+m_i-1}{m_i}$. Les programmes emploient à chaque étape des lignes de données « ancienne période, multiplicateur, liste de modules ».

1. Les deux premières lignes de lift57.in imposent successivement 600 et 4200. À chaque étape de ce fichier les seuls survivants ont toutes les coordonnées de $k$ nulles.
2. À partir de 4200, extra.cpp et extra.in imposent cinq triplements successifs. Lors de chaque passage de $d$ à $3d$, on suit les descendants des relèvements non nuls aussi longtemps que nécessaire, jusqu'à la troisième génération au plus. Dès que cette liste est vide, la seule information retenue est que $t$ est exact modulo $3d$. On repart de tous les représentants signés initiaux à cette nouvelle période. Une autre branche démarre à 12 600 et impose huit doublements par le même raisonnement.
3. Les branches donnent respectivement 1 020 600 et 3 225 600. Leur PPCM est 261 273 600. Pour les combiner, il suffit d'observer que la ligne est déterminée par les résidus modulo 120 et qu'au sein d'une ligne deux coordonnées égales modulo 120 sont égales comme entiers. Ainsi les congruences sur chaque exposant individuel portent sur le même entier signé, malgré les permutations autorisées.
4. Les six dernières lignes de lift57.in multiplient alors cette dernière période trois fois de suite par 5 puis 7. Le nombre de relèvements par étape est 95 158 375 pour $p=5$ et 2 420 435 066 pour $p=7$, relèvements nuls compris. En fin de calcul, on vérifie la période annoncée et l'absence de relèvements non nuls.

Les modules employés sont inférieurs à $10^8$. Les sommes de dix termes et du répunit sont donc inférieures à $11\cdot10^8$ et tiennent sur 32 bits signés. Les produits modulaires de puissances et les grandes périodes utilisent 64 bits signés. Les scripts ne désactivent pas les assertions.

## 3. Audit du point critique à la période 240

Le programme audit.cpp est lancé à la fin de initial.sh. Il vérifie la primalité des quatorze modules du passage 48 → 240 par division d'essai, puis emploie le critère d'Euler, indépendamment des masques et du code de Jacobi. Il calcule le répunit par récurrence. Les 1 535 sorties vérifient toutes les conditions et se projettent bien sur les classes précédentes. Un second dénombrement combinatoire donne 189 986 976 000 paires avant contrôle de frontière et 176 444 049 375 après ce contrôle.

Pour détecter d'éventuelles omissions, il recalcule sans masques 66 375 000 relèvements de quatorze classes d'entrée choisies pour couvrir diverses configurations, dont une égalité à la frontière. Les listes de sorties coïncident exactement, y compris les quatre survivants de cet échantillon. Ce contre-calcul indépendant est partiel pour les rejets. L'exhaustivité repose sur le calcul principal et l'argument des masques.

Les secondes moitiés sont au plus $5^5=3125$ et tiennent dans les 49 mots de 64 bits du programme. Chaque masque est initialisé à zéro, seuls les indices de moitiés réelles sont activés. Les bits de remplissage du dernier mot ne sont donc jamais sélectionnés par l'intersection. La fonction de décompte des zéros de poids faible ne reçoit jamais zéro. Lorsque la dernière coordonnée du premier bloc a le même ancien résidu que la première du deuxième bloc, on impose l'ordre des relèvements à la frontière, même si les ordres dans les blocs ont été traités séparément. Les classes de résidus distinctes ne sont triées entre elles qu'après contrôle, lorsqu'on canonise le résultat.

L'audit contrôle aussi les effectifs de relèvement des 70 lignes par les formules combinatoires pour les multiplicateurs 2, 3, 5 et 7. Le plus grand module de ce dossier est 96 948 097. Les sommes à dix termes et le répunit restent inférieurs à 1 066 429 067, les produits modulaires sont inférieurs à $10^{16}$. Dans extra.cpp, les relèvements dont les coordonnées sont stockées sur 32 bits ont des périodes qui ne dépassent pas 12 902 400. Dans lift57.cpp, les grandes puissances sont évaluées à l'aide d'exposants sur 64 bits et les vecteurs sur 32 bits n'enregistrent que des indices. Les entrées vérifiées sont celles livrées ici, sans option de compilation désactivant les assertions.

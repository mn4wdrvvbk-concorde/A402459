# A402459 — nouvelles vérifications et restrictions arithmétiques

25 décembre 2026 · [Dossier et programmes](README.md) · [Antériorité](PRIOR.md)

**A402459 reste ouverte.** Le contrôle sans restriction de retenue atteint 730 chiffres ternaires consécutifs. Le [journal récapitulatif](checks/coverage.log) donne aussi la liste de 488 longueurs supplémentaires, sans extrapolation aux lacunes. La première longueur non couverte est 731.

| Hypothèse | Domaine exclu par calcul |
|---|---|
| Aucune condition de retenue | Longueurs 1 à 730, puis 488 cas supplémentaires |
| Longueur impaire, retenue au plus 19 | Jusqu’à 899 |
| Longueur paire, retenue inférieure à 62 | Jusqu’à 1 676 |
| Longueur paire, retenue inférieure à 27 354 747 282 878 089 802 | Jusqu’à 1 536 |
| Longueur paire sans retenue, R3.H2 | 899 des 900 premières longueurs paires. Seule 1 678 reste ouverte dans cette plage |

Pour une longueur $L$, on pose $n=\lfloor L/2\rfloor$, $T=3^n$ et $c=\lfloor u^2/T\rfloor$. La variable $u$ vaut $T-y$ en longueur paire et $x-T$ en longueur impaire, où $x^2$ est le premier carré et $y^2$ celui obtenu en augmentant ses chiffres.

**Le théorème [Tower.h2_composite](formal/H2Composite.lean) est vérifié par Lean.** Pour une solution de H2 avec $n=3^t$ et $t\ge3$, le nombre $2u^2-1$ serait composé. La [preuve écrite par réciprocité](Factorisation.md) propose la même conclusion lorsque 8 ne divise pas $n$. Cette extension n’est pas formalisée.

Le [calcul du facteur unité](Unite.md) traite les multiples de 8 jusqu’à $n=10^{60}$. À 1 678 chiffres, le [calcul par réseaux](Petits-facteurs.md) impose à chacun des deux facteurs particuliers $S,R$ de dépasser $10^{36}$. Ces résultats ne donnent aucune exclusion générale à ces tailles.

Les textes sur les [répétitions](Repetitions.md) et la [multiplicité](Multiplicite.md) sont des arguments asymptotiques soumis à relecture. Le programme de contrôle des journaux vérifie les paramètres, les conditions arithmétiques et les plages couvertes. Les grandes énumérations C++ restent distinctes des preuves Lean.

# A402459 — résultats partiels sur H2

23 décembre 2026 · mn4wdrvvbk-concorde avec Codex · Note de recherche soumise à relecture · [Antériorité](PRIOR.md)

**H2 reste ouverte.** Cette note étudie en priorité le cas pair sans retenue de la [réduction R3](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/carries/oeis-a402459.R3.lean). La [conjecture en base trois](https://lefttosolve.com/p/oeis-a402459) demande si un carré positif écrit uniquement avec des 0 et des 1 peut devenir un autre carré lorsqu’on augmente simultanément chaque chiffre d’une unité.

Dans H2 la longueur vaut $2n$, avec $n\ge2$. On pose $T=3^n$, $u=T-y$ et $y$ est la seconde racine. Il faut exclure des entiers $u,x>0$ vérifiant
$$
10u<T,\quad u^2<T\le 2u^2+1,\quad 3\mid x,\qquad
x^2=R(u)=\frac{T^2+1}{2}-2Tu+u^2
$$
lorsque $A=2u-1$ et $B=T-1-u^2$ ne contiennent que des 0 et des 1 en base trois. Le second test équivaut à exiger que les $n$ chiffres de $u^2$ valent 1 ou 2.

## Ce que les calculs excluent

- **H2 jusqu’à 1 036 chiffres ternaires.** Le [calcul précédent](https://github.com/mn4wdrvvbk-concorde/A402459/tree/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/center) couvrait $n\le450$. La [nouvelle recherche](center/README.md) couvre $451\le n\le518$. Elle combine les deux extrémités de $u$ et de son carré avec deux approximations rationnelles de $3/\sqrt2$ pour reconstituer les chiffres intermédiaires. Le [journal](center/search.log) conserve une ligne par exposant. Le [contrôle](center/audit.log) vérifie la continuité des longueurs, les paramètres et les marges d’erreur. Sur ces 68 exposants, aucun des 965 930 blocs reconstitués ne passe tous les tests de chiffres. Une seconde implémentation a retrouvé tous les décomptes sur [deux petites tailles](center/cross.log). Le [second calcul à 998 et 1 000 chiffres](center/alternate.log) a reconstitué 117 580 blocs en modifiant la profondeur de recherche. Aucun ne passe les tests. Les décomptes des deux calculs peuvent se recouper. La recherche exhaustive reste un calcul C++.
- **Tests sur les seuls chiffres.** Même en supprimant l’égalité avec $x^2$, les deux conditions sur $A,B$ ne laissent que [dix entiers](real/Digits.md) jusqu’à $n=146$. Le dernier apparaît à $n=15$. Ce contrôle indépendant prolonge la borne précédente de 106.

## Ce que l’on peut démontrer

**Deux contraintes valent à toute longueur.** Si $x^2=CT+E$ avec $0\le E<T$, alors $\gcd(C,E)$ et $\gcd(C-1,E+T)$ sont chacun un carré ou le double d’un carré. Au moins l’un des deux est un carré. Le [théorème Lean](formal/BlockGCD.lean) s’applique sans condition de chiffres. La [preuve courte](direct2/BlockGCD.md) donne trois exemples d’exclusion.

**Les derniers chiffres ne suffisent pas.** La [condition nécessaire antérieure](https://github.com/mn4wdrvvbk-concorde/A402459/blob/653bd0617ebb427158afd3c9d3fa9dd93169c777/small-carries/formal/H2Suffix.lean) impose $u\bmod729\in\{20,142,412\}$. La [preuve Lean](formal/LowLift.lean) établit que chacune des trois branches survit à toute profondeur finie pour les deux tests de chiffres bas et la congruence du carré correspondante. Le [journal Lean](formal/LowLift.log) précise les quantificateurs. Une restriction sur la taille de $u$ ou une condition sur les autres chiffres peut bien sûr supprimer ces candidats.

**Même une très bonne approximation peut tromper.** La [construction simultanée](local/README.md) ajoute des chiffres aux deux extrémités, une congruence auxiliaire et une racine presque entière. Les [exemples exacts](local/examples.log) pour $n=2048,2049$ ont $0<\sqrt{R(u)}-x<3^{-245}$. L’écart strict exclut l’égalité avec ce $x$. Les chiffres du milieu restent libres. La note donne aussi une version où le module auxiliaire grandit avec $n$.

**Une autre voie passe par les diviseurs.** Pour chaque $u$, la [réduction par fractions continues](direct2/Factors.md) associe au plus un candidat à chaque diviseur positif de $4u^2-2$. Elle donne également des factorisations simultanées du bloc supérieur de $x^2$, de son prédécesseur et de $2u^2-1$. Le critère de reconstruction est effectif. Les estimations sur la taille des facteurs sont asymptotiques. Les 698 [exemples de contrôle](direct2/check.log) relâchent l’exigence $T=3^n$.

**Si $n$ est une puissance de trois, la branche 20 est exclue.** Le [théorème de synthèse](formal/Combined.lean) applique directement les hypothèses de H2 à toutes les puissances de nombres premiers impairs. Le [journal](formal/Combined.log) donne l’énoncé et les axiomes employés. Écrivons $x^2=CT+E$ avec $0\le E<T$. Pour $n=\ell^t$ et $\ell$ premier impair, [Lean établit](formal/PrimePower.lean) que les deux blocs sont multiples de $4\ell^2$. Il en découle pour $t\ge1$ que $u\equiv (3^\ell+1)/4\pmod{2\ell^2}$. Quand $\ell=3$, la [preuve Lean directe](formal/PowerThree.lean) impose $u\equiv1\pmod3$. Elle exclut donc 20 et ne laisse que 142 et 412 parmi les trois résidus connus. Le [journal](formal/PowerThree.log) donne les hypothèses exactes. La [note de factorisation](direct2/Factors.md) rattache ces deux branches à la répartition des facteurs premiers 19 et 37 dans $(T+1)/2$. Les [huit cas](direct2/assignment.log) restants sont vérifiés en Python.

**Les chiffres doivent changer suffisamment souvent.** Les [bornes de comptage](real/Counts.md) et leur [renforcement](real/Runs.md) impliquent notamment $n\le 5(t+3)^4$, où $t$ compte les changements entre chiffres successifs de $A$ écrit sur $\lceil n/2\rceil+1$ positions. La [note sur les périodes](real/README.md) relie certaines répétitions à l’existence d’un autre nombre premier de Wieferich en base trois.

## Arguments asymptotiques à relire

Le résultat central proposé concerne les [répétitions dans le carré](global/Blocks.md). Sur toute suite hypothétique de contre-exemples de taille croissante, après retrait de la suite initiale imposée de 1, la longueur de la plus longue sous-chaîne répétée serait $o(n)$. Le même phénomène concernerait [la racine entière](global/Root.md). L’argument donne une indépendance linéaire de tout nombre fixé de blocs de longueur proportionnelle à $n$. Il ne fournit aucun seuil effectif et reste compatible avec des mots très irréguliers.

La démonstration utilise successivement le [changement de base](global/Transfer.md), la [complétion des matrices](global/Saturation.md), le [calcul sur le quotient](global/Quotient.md) et la [borne de hauteur](global/Height.md). Les prolongements portent sur les [coupures des puissances](global/Cuts.md), les [ordres multiplicatifs](global/Orders.md), les [facteurs complémentaires](factors/README.md), les [six mots simultanés](factors/SixWords.md) et les [puissances de facteurs auxiliaires](factors/Powers.md). Ces travaux prolongent les notes précédentes et discutent notamment les arguments de Liuning Peng. Aucune priorité n’est revendiquée.

## Vérification

Lean a vérifié les deux lemmes de LowLift et [la partie algébrique des factorisations](formal/Factor.lean), dont le [journal](formal/Factor.log) donne la portée exacte. Le [journal de Upper](formal/Upper.log) confirme la classification du bloc supérieur à partir des résidus. Le choix du convergent et les restrictions de divisibilité complémentaires restent des preuves écrites. Les preuves écrites et les résultats informatiques restent soumis à relecture.

**Conséquence pour H3.** Si $n=\ell^t$ avec $\ell$ premier impair, écrivons $x^2=DT+F$ avec $0\le F<T$ et $c=\lfloor u^2/T\rfloor$. Le [théorème PrimePower.positive](formal/PrimePower.log) donne $2\ell\mid x$, $D\equiv c\pmod{4\ell^2}$ et $F\equiv-cT\pmod{4\ell^2}$. Pour $n=3^t$, le [lemme PowerThree.carry](formal/PowerThree.log) impose $u\equiv7\pmod9$ et $c\bmod9\in\{0,1,3,4\}$. La borne de recherche numérique concerne uniquement H2.

Depuis ce dossier, avec Python 3.9 ou supérieur et shasum, lancer `sh verify.sh`. Le script vérifie les empreintes, les exemples, les petits tests numériques et les paramètres de la recherche. Le recalcul exhaustif nécessite C++17 et GNU MP. Voir les [instructions pour les chiffres seuls](real/Digits.md) et lancer `sh center/replay.sh` pour la recherche principale. Pour Lean, depuis un projet Mathlib sous Lean 4.33.1, lancer `lake env sh` suivi du chemin absolu de [formal/verify.sh](formal/verify.sh). Ce script recompile les huit fichiers dans un dossier temporaire et compare les journaux. [H2Suffix.lean](formal/H2Suffix.lean) est repris à l’identique de la session précédente. Les sept autres fichiers sont propres à cette session.

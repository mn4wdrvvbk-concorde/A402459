# A402459 en base trois — petites retenues

23 décembre 2026 · mn4wdrvvbk-concorde avec Codex · Note de recherche pour relecture

**La conjecture reste ouverte.** On cherche à exclure un carré positif $x^2$ écrit uniquement avec des 0 et des 1 en base trois, tel que le remplacement simultané de 0 par 1 et de 1 par 2 donne encore un carré $y^2$. Cette note prolonge la [réduction en trois hypothèses](https://github.com/mn4wdrvvbk-concorde/A402459/blob/6f2d92e94de4776d5a5629b6d7885f98d56e8d36/carries/oeis-a402459.R3.lean) associée à la [proposition 344065](https://github.com/lefttosolve2/open-math-agents/pull/344065). Les démonstrations techniques sont en anglais. Voir aussi la [comparaison avec les travaux antérieurs](PRIOR.md). Les notes de Youssef Berhayla et ruben-deev signalent déjà une exclusion toutes retenues confondues jusqu’à 630 chiffres. Au-delà, les bornes ci-dessous ne valent que pour les retenues indiquées.

## Ce que le calcul exclut

Pour une longueur $L=2n+1$ ou $2n$, on pose $T=3^n$, $u=x-T$ dans le premier cas et $u=T-y$ dans le second. La retenue $c=\lfloor u^2/T\rfloor$ est le quotient obtenu en séparant les $n$ derniers chiffres de $u^2$.

| Hypothèse | Domaine examiné | Longueur ternaire exclue dans ce domaine |
|---|---|---:|
| H1 | Longueur impaire, $3\le c\le19$ | jusqu’à 721 |
| H2 | Longueur paire, $c=0$ | jusqu’à 900 |
| H3 | Longueur paire, $1\le c\le19$ | jusqu’à 880 |

H1 impose déjà $c\ge3$. Les bornes du tableau combinent les contrôles Lean antérieurs jusqu’à 160 chiffres, référencés dans la [note H3](h3/README.md), et le [calcul de cette session](center/README.md). Pour H1, l’égalité interdite reconstruirait $x=T+u$ et $x^2=T^2+(2u+c)T+b$ avec deux blocs légaux, puis $y^2=x^2+(3T^2-1)/2$. Pour H2 et H3, la reconstruction par complément est donnée dans la note H3, avec la même identité pour $c=0$. Les bornes du tableau ne couvrent pas les retenues supérieures à 19.

Les cinq journaux totalisent 2 278 lignes. Parmi les 550 456 reconstructions du bloc central comptabilisées avec multiplicité, aucune ne satisfait tous les tests de chiffres. Le [contrôle indépendant de H2](h2/README.md) couvre 492 chiffres. Les essais finaux incluent la branche $u\equiv2\pmod3$ du cas pair. Le [comptage des chiffres](counts/README.md) fournit aussi des contraintes au-delà de ces seuils.

## Contraintes sans plafond sur la longueur

- **Les retenues sont rares.** Le [filtre](sieve/README.md) conserve 19 899 valeurs en longueur paire et 21 967 en longueur impaire sur $0\le c<3^{14}$ pour $n\ge80$. Ces listes donnent des conditions nécessaires. Pour chaque parité de longueur, le nombre de retenues possibles jusqu’à $X$ est au plus de l’ordre de $X^{\log_3 2}\log(2X)$, toutes longueurs confondues.
- **H1.** Après retrait des $2s$ zéros terminaux, avec $s=v_3(x)$, poser $N=n-s$ et $C=\lfloor c/3^s\rfloor$. Si $e$ et $g$ désignent les distances entre les deux premiers 1 à chaque extrémité, [l’estimation asymptotique](h1/README.md) donne $\liminf (N-e-g)/L\ge1/8$ contre $1/18$ précédemment. Pour $C=4\cdot3^r$, la [borne effective](h1/Sharper.md) est $g\ge\max(2r+33,4r+3)$.
- **H2.** [ZeroCarry.suffix](formal/H2Suffix.lean) impose $u\bmod729\in\{20,142,412\}$ et $v_3(x)=1$. Le carré initial finirait donc par exactement deux zéros.
- **H3.** Pour $c=4\cdot3^r$, écrire $n=r+2+2k$ suivant la [classification](h3/README.md). La [borne effective](h3/Sharper.md) impose $k\ge2r+16$ et $2k\ge5r-8$.
- **Retenues à trois chiffres non nuls au plus.** Les notes [H1](h1/Triple.md) et [H3](h3/Triple.md) donnent $\log_3 c=o(n)$ le long de toute suite de contre-exemples de longueur croissante, sous cette condition sur $C$ pour H1 et sur $c$ pour H3. Voir les [conséquences communes](common.md) pour les deux extrémités des blocs. Ces résultats asymptotiques ne donnent aucun seuil numérique.
- **Motifs périodiques.** La [note sur les périodes](patterns/README.md) borne la longueur des répétitions de période au plus 160, sous les conditions qui y sont précisées. En longueur impaire, la partie répétée doit contenir un 1. Le calcul inclut les translations entières des représentants rationnels.

## Vérification et limites

Seuls les deux lemmes nouveaux [TwoBlocks.two_blocks](formal/TwoBlocks.lean) et [ZeroCarry.suffix](formal/H2Suffix.lean) ont été vérifiés dans Lean. Les preuves analytiques et les programmes sont proposés à la relecture. Le [journal H1](formal/two.log) et le [journal H2](formal/audit.log) précisent les hypothèses et les axiomes.

Depuis ce dossier, avec Python 3.9 ou supérieur, shasum et un compilateur C++17 acceptant les entiers de 128 bits, exécuter les commandes suivantes.

```sh
sh verify.sh
sh h2/replay.sh
sh center/replay.sh
```

La première vérifie les empreintes, les certificats locaux, les filtres et la couverture des journaux. Passer en argument le chemin du répertoire proofs de [ce dépôt](https://github.com/lefttosolve2/open-math-agents/tree/bad3c4ad7206fc27e5d87cb3617930cd3b8adc26/proofs) pour revérifier les factorisations des périodes. Les deux autres relancent les recherches avec GMP et gmpxx. La dernière est de loin la plus coûteuse. Les cinq séries ont été calculées, puis auditées. Après assemblage, 353 lignes réparties entre les cinq séries ont été reproduites à l’identique.

Pour les deux lemmes, utiliser Lean 4.33.1 dans [formal-conjectures](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53) avec Mathlib disponible. Définir RESULTATS comme chemin absolu de ce dossier avant de se placer dans le projet Lean.

```sh
lake env lean "$RESULTATS/formal/TwoBlocks.lean"
lake env lean "$RESULTATS/formal/H2Suffix.lean"
```

Il reste à exclure les retenues arbitraires et les longueurs non bornées, y compris les trois résidus de H2. Aucun résultat de cette session n’est présenté comme une solution complète ou comme une revendication de priorité.

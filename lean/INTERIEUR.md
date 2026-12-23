# A402459 — Trois zéros intérieurs au minimum

Soit $m>0$ un carré dont les chiffres en base 3 appartiennent à $\{0,1\}$. Supposons que l'incrément de chaque chiffre donne aussi un carré, et que la longueur $L$ soit impaire. Notons $s$ le nombre de zéros à droite et $w$ le nombre de chiffres 1. Alors

$$s\ge2,\qquad s\equiv0\pmod2,\qquad L-s-w\ge3.$$

Le théorème `Ternary.OneHole.three_holes` part directement de `Nat.digits` et de `Nat.ofDigits`. La soustraction $L-s-w$ compte exactement les zéros entre les deux 1 extrêmes. La preuve vaut pour toute longueur impaire. Elle laisse ouvertes les configurations avec au moins trois zéros intérieurs. La note publique d'arihantbansal mentionne déjà l'exclusion de petits nombres de zéros. L'apport ici est une preuve courte par réciprocité quadratique, vérifiée dans Lean.

## Vérification

Depuis la racine d'un projet Lake avec Lean et Mathlib v4.33.1 et leurs dépendances installées, exécuter

```sh
sh /chemin/vers/lean/check.sh
```

Le script compile sur un cœur, avec un répertoire temporaire effacé à la fin. La variable facultative `SIX_MATHLIB` peut fournir le chemin d'une compilation locale complémentaire de la même version de Mathlib, notamment pour le symbole de Jacobi. Voir [le journal](check.log) pour les axiomes rapportés par Lean.

## Preuve

1. [A402459OddSix.lean](A402459OddSix.lean), repris de la session précédente, donne $s$ pair positif et $w$ pair, au moins quatre. Donc $L-s-w$ est impair et positif. Supposons qu'il vaille un.
2. [A402459OneHole.lean](A402459OneHole.lean) somme les positions réelles des 1. Après division du premier carré par $3^s$, on obtient un carré $x^2$. Posons $e=L-s-1$ et notons $j$ la position du zéro intérieur après suppression des $s$ zéros terminaux. Si le second carré vaut $y^2$, on a
   $$2x^2+1+2\cdot3^j=3^{e+1},\qquad 2y^2+1=3^s(2x^2+3^{e+1}).$$
   Comme $2y^2+1$ est non nul modulo 5, on doit avoir $1+2\cdot3^j\not\equiv 2\cdot3^{e+1}\pmod5$. Cette condition, la parité de $e$ et la première équation modulo 5, 16, 13 et 73 imposent $12\mid e$ et $12\mid j$. Lean vérifie directement les 144 couples modulo 12.
3. [A402459Cubic.lean](A402459Cubic.lean) écrit $e=4du$ et $j=4dv$, où $d$ est une puissance de 3 divisible par 3, avec $u,v$ non simultanément multiples de 3. Choisissons $k$ parmi $1,2,4$ et posons $z=3^{kd}$ et $M=z^2+z+1$. Alors $z^3\equiv1\pmod M$ et
   $$2x^2\equiv 3z^a-1-2z^b\pmod M,\qquad (a,b)\equiv (4/k)(u,v)\pmod3.$$
   Si $u\equiv0$, prendre $k=1$. Sinon, $k=2$ et $4$ échangent les résidus 1 et 2. Il suffit de traiter les cinq lignes ci-dessous.

| $(a,b)$ | $k$ | Facteur carré appliqué | Résidu obtenu modulo $M$ |
|---|---|---|---|
| $(0,1)$ | 1 | $z^2$ | $-2(z+2)$ |
| $(0,2)$ | 1 | $1$ | $2(z+2)$ |
| $(1,0)$ | 2 ou 4 | $z^2$ | $3(z+2)$ |
| $(2,2)$ | 2 ou 4 | $1$ | $-(z+2)$ |
| $(1,2)$ | 2 ou 4 | $z^2$ | $4-z$ |

Les cinq résidus ont pour symbole de Jacobi $+1$ modulo $M$. En effet les symboles de $2$ et $z+2$ valent $-1$, avec $M=(z-1)(z+2)+3$. Pour $k=1$, le symbole de $-1$ vaut $+1$. Pour $k$ pair, les symboles de $3$ et $-1$ valent $-1$ et celui de $4-z$ vaut $+1$, par $M=(z+5)(z-4)+21$, $z\equiv9\pmod{24}$ et $z\equiv1\pmod7$. Or deux fois un carré a pour symbole $0$ ou $-1$, contradiction.

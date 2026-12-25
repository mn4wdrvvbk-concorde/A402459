# A402459 — croissance des suffixes et recherche sur les chiffres

25 décembre 2026 · [mn4wdrvvbk-concorde](https://github.com/mn4wdrvvbk-concorde) avec Codex · [Preuve et références en anglais](README.md)

**Contribution partielle. Le problème et le cas R3.H2 restent ouverts.** Pour une longueur paire $2n$ sans retenue, on pose $T=3^n$ et $y=T-u$. Dans $y^2=(T-2u)T+u^2$, les deux blocs de $n$ chiffres doivent être écrits avec des 1 et des 2. Ainsi $2u-1$ ne contient que des 0 et des 1 et le carré $u^2$ ne contient aucun zéro.

**À toute profondeur.** Pour $m$ chiffres de poids faible, on compte les résidus $u$ modulo $3^m$ respectant ces deux conditions. Dès $m=5$, il en reste au plus $(707/500)^m$. Pour prouver cette borne, on suit les retenues possibles en ajoutant un chiffre à la fois. On obtient une majoration récursive et on vérifie sur 20 classes de suffixes que cette majoration se propage à toute profondeur. Le coefficient total majorant vaut 0,916748 pour $m$ à partir de 63. Les premiers cas sont contrôlés directement.

**Recherche finie.** Pour $0<u<3^{89}$, on trouve exactement 1, 2, 5, 7, 20, 43, 140, 412, 3 785 et 3 787. Aucune valeur ne donne de contre-exemple à H2. Cette liste était déjà connue pour $n$ jusqu’à 146. Nous avons vérifié qu’elle reste complète jusqu’à 178 pour les deux seules conditions de chiffres. Le calcul distinct utilisant aussi l’équation en $x$ couvrait déjà une plage plus large.

Les programmes et les journaux sont joints. Avec Node.js 24, exécuter `node digits.js`, puis `node bound.js` et `node meet.js`. Cette preuve assistée par ordinateur reste à relire et ne dispose pas d’une formalisation Lean.

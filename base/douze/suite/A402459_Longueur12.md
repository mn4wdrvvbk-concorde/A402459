# A402459 — Longueur minimale pour douze chiffres 1

Soit $d>0$ pair. Une ligne $t=(t_0,\ldots,t_{11})$ de la table donne les résidus modulo $d$ des positions des douze chiffres 1, numérotées depuis les unités. La première position $E_0=L-1$ est la plus grande. Les onze autres sont interchangeables. Les résidus peuvent se répéter et être signés. Les positions réelles sont distinctes.

Pour une longueur impaire, $E_0$ est pair. Si $x^2=\sum 3^{E_i}$, alors $v_3(x^2)=\min_i E_i$ car la plus petite position intervient exactement une fois. Ce minimum est pair. S’il était nul, le carré augmenté serait congru à 2 modulo 3. Il est donc au moins 2.

## Calcul exact pour une ligne

Écrivons $g(r,b)=b+((r-b)\bmod d)$, premier entier de résidu $r$ au moins égal à $b$. Si $t_0$ est impair ou si les onze autres résidus sont tous impairs, la ligne est impossible. Sinon, posons
$$
 e=\min_{1\le i\le11,\ t_i\text{ pair}} g(t_i,2).
$$
Tout choix admissible a son minimum au moins égal à $e$. Pour chaque résidu non dominant $r$ de multiplicité $c_r>0$, les positions de ce résidu, rangées dans l’ordre croissant, sont donc terme à terme au moins
$$
 g(r,e),\quad g(r,e)+d,\quad\ldots,\quad g(r,e)+(c_r-1)d.
$$
Ces listes sont disjointes entre résidus distincts et leur réunion contient $e$. Elles réalisent donc ensemble les minima. Si $M$ est le maximum de leur réunion,
$$
 L_{\min}(t)=1+g(t_0,M+1).
$$
L'inégalité stricte entre le dominant et les autres est incluse, même si son résidu apparaît aussi parmi les onze autres. Remplacer $e$ par 2 et autoriser onze résidus impairs donne le calcul de comparaison sans parité du minimum.

## Portée et reproduction

Le minimum des $L_{\min}(t)$ est une borne inférieure sur la longueur d'un témoin si la table est exhaustive. Le placement qui atteint cette valeur ne garantit pas que les deux entiers soient des carrés. Le script ne vérifie pas l'exhaustivité du crible initial.

Depuis le répertoire du script, par exemple pour la période commune de départ, lancer

```sh
python3 -B longueur12.py --d 43545600 families.txt
```

Pour des fragments de même période, on peut passer plusieurs noms avec `--d 240`. L'option `--premieres 10` ne traite que les dix premières lignes de chaque fichier et ne donne aucune borne globale. Le programme conserve seulement une ligne témoin et des compteurs.

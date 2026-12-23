# A402459 — Crible direct des premières longueurs permises

## Résultats

Soit $X=x^2>0$ de longueur ternaire impaire $L$, sans chiffre 2. Supposons que $Y=X+(3^L-1)/2$ soit aussi un carré. Numérotons les positions depuis les unités. Un zéro intérieur est un zéro situé strictement entre le premier et le dernier 1.

Ce calcul utilise les tables de résidus et les périodes obtenues par les relèvements en amont. Pour les deux périodes indiquées, il donne les bornes suivantes.

| Hypothèse | Période $D$ à certifier en amont | Paliers écartés | Borne obtenue |
|---|---|---|---|
| Exactement neuf zéros intérieurs | $2^{700}3^{210}5^8 7^4$ | $0\le j\le12$ | $L\ge 13D+3>10^{321}$ |
| Exactement douze chiffres 1 | $2^{320}3^{25}5^5 7^3$ | $0\le j\le10$ | $L\ge 11D-17>10^{115}$ |

Ces bornes complètent le crible des résidus. Leur application aux témoins suppose que les relèvements aient bien atteint les rangs 700 et 320 respectivement. Le programme ne démontre ni ces relèvements ni l'inexistence d'un témoin à toute longueur.

## 1. Cas de neuf zéros intérieurs

On utilise les résultats préalables sur les neuf zéros intérieurs. Ils excluent $L<17$ et séparent deux cas. Les 60 lignes où la somme rationnelle initiale $X_0$ est nulle imposent déjà $L>10^{15334}$. Les 42 lignes restantes sont reproduites dans [roots.txt](roots.txt). Pour cette deuxième famille, la période ci-dessus doit être établie sur ces 42 lignes.

Une ligne est de la forme $(a,b,t_1,\ldots,t_9)$. Le palier $j$ correspond à $L=a+jD$. Écrivons $S$ pour le nombre de zéros finaux. Il est pair et au moins 2 puisque le chiffre des unités de $X$ doit être nul et que $X$ est un carré. Pour chaque ligne et chaque $j$ nous examinons toutes les possibilités
$$
      S\equiv b\pmod D,\qquad 2\le S<L-1 .
$$
Les neuf positions $J_i$ sont distinctes et satisfont, après permutation,
$$
      S<J_i<L-1,\qquad J_i\equiv t_i\pmod D .
$$
Le nombre à tester est
$$
                       X=\frac{3^L-3^S}{2}-\sum_i3^{J_i}.
$$
Dans cette table, $a$ vaut 3 ou 5. Après rejet des paliers jusqu'à 12 inclus, on a donc $L\ge13D+3$. Le programme vérifie que cette valeur ne dépasse pas $10^{15334}$, ce qui raccorde le résultat à la famille $X_0=0$.

## 2. Cas de douze chiffres 1

La table [families720.txt](families720.txt) contient 262 représentants signés $(a,t_1,\ldots,t_{11})$ dans l'ordre du calcul de départ. Le nom du fichier rappelle la première projection. Les relèvements doivent établir ces mêmes représentants pour la période $D$ du tableau des résultats.

Le palier $j$ correspond à l'exposant dominant $E_0=a+jD=L-1$. Les onze autres positions distinctes vérifient, après permutation,
$$
                       2\le E_i<L-1,\qquad E_i\equiv t_i\pmod D .
$$
On autorise aussi un minimum impair pour élargir le test. On vérifie
$$
                         X=3^{L-1}+\sum_i3^{E_i}.
$$
La plus petite valeur de $a$ dans la table est $-18$. Après rejet des paliers jusqu'à 10 inclus, $L\ge 11D-18+1=11D-17$.

## 3. Couverture et filtres

Le programme [paliers.cpp](paliers.cpp) calcule la valeur exacte de $D$, les positions et les puissances modulaires par entiers de précision arbitraire. Dans les deux cas, tous les résidus signés sont strictement compris entre $-60$ et $60$, et $D>120$. Par conséquent une position admissible $r+kD$ ne peut pas avoir $k<0$ ni $k>j$. Ces dernières valeurs dépasseraient l'exposant de tête. Le même encadrement vaut pour $S$ dans le premier cas. Il suffit de parcourir $k=0,\ldots,j$ puis de tester les inégalités exactes.

Pour un résidu $r$ de multiplicité $m$, soit $A_r$ la liste de ses positions admissibles. On énumère tous les sous-ensembles de $m$ éléments de $A_r$. Des résidus différents ne peuvent pas représenter la même position. Le produit des nombres $\binom{|A_r|}{m}$ est donc le nombre exact de placements pour la ligne, le palier et, le cas échéant, $S$ choisis. Le code contrôle le nombre d'options dans chaque liste et le produit des tailles des deux blocs décrits ci-dessous.

Le crible emploie les nombres premiers $5\le q\le512$ pour lesquels $3^D\not\equiv1\pmod q$. Ils sont obtenus par division d'essai et exponentiation exacte. Cette dernière condition sert à privilégier les modules qui distinguent les placements d'une même ligne. Le test porte sur les exposants complets, même lorsque $3^D$ n'est pas égal à 1 modulo $q$. On tabule tous les carrés modulo $q$, zéro compris. La division par 2 utilise $(q+1)/2$. Un placement est écarté dès que $X$ ou $Y$ n'est pas carré pour un de ces modules.

Pour examiner le produit des listes rapidement, on répartit les classes de résidus entières entre deux blocs. Le choix de la répartition vise uniquement à équilibrer le travail. Pour chaque module, écrivons $X=C+u+v$ avec $C$ la partie fixe, $u,v$ les contributions signées des deux blocs et $R=(3^L-1)/2$. Une paire est admissible exactement lorsque $C+u+v$ et $C+u+v+R$ figurent dans la table des carrés.

1. Les placements du second bloc sont rangés par contribution $v$ modulo 23. Pour chaque premier bloc, on parcourt seulement les groupes compatibles pour ce premier module.
2. Pour chacun des sept modules suivants, on construit des masques binaires indexés par $u$. Le bit d'un placement du second bloc est 1 exactement lorsque les deux tests de carrés réussissent. La condition est symétrique en $u,v$, ce qui permet de construire les masques en parcourant les contributions $v$. Chaque groupe modulo 23 possède son propre intervalle de mots de 64 bits, complété par des zéros.
3. L'intersection des sept masques donne tous les placements qui passent les huit premiers modules. Le code recontrôle ces huit conditions sur chaque bit retenu, puis teste directement les autres modules. Un placement qui subsisterait ferait sortir le programme en erreur.

Les huit premiers modules sont $23,47,53,59,67,79,83,89$. Le calcul en virgule flottante sert seulement à choisir une partition des classes. Les rejets sont entièrement entiers. Chaque résidu admet au plus 13 positions car $j\le12$. Même en oubliant les multiplicités, il y a au plus $13^{11}$ placements par ligne et par valeur de $S$. Les compteurs de 64 bits suffisent, y compris pour la somme sur les lignes et les valeurs de $S$. Les sommes de résidus et les produits par l'inverse de 2 tiennent dans 32 bits signés, puisque $q\le512$ et qu'il y a au plus onze positions variables.

## 4. Contrôles indépendants et reproduction

| Table | Placements examinés, tous paliers réunis | Survivants |
|---|---:|---:|
| [nine.log](nine.log) | 21 976 522 256 | 0 |
| [twelve.log](twelve.log) | 576 412 961 762 | 0 |

Les colonnes des journaux donnent successivement le palier, le nombre de couples ligne et valeur de $S$ permettant un placement (ou de lignes seules pour douze chiffres 1), le nombre de placements, les nombres qui passent un puis huit modules, et le nombre final de survivants.

Le contrôle [audit.py](audit.py) utilise une méthode différente. Il construit les progressions arithmétiques de positions par leur premier élément, recalcule les effectifs par coefficients binomiaux et vérifie, pour tous les paliers, le nombre de placements qui passent le test modulo 23. Pour ce dernier contrôle, il compte les sous-ensembles de taille donnée selon la somme de leurs puissances de 3 modulo 23 par programmation dynamique. Il teste $4X,4Y$ pour éviter toute division. Jusqu'à $j=3$ inclus, il énumère aussi les placements un par un et vérifie le résultat complet sans masques. Au-delà, le rejet après le premier filtre repose sur le programme C++.

Pour tout rejouer, utiliser un compilateur C++17 avec GMP et son interface C++, Python 3.9 ou plus récent et un shell POSIX. Dans ce répertoire, exécuter

~~~sh
sh check.sh
~~~

Le script compare aussi les tables aux fichiers d'origine si le dossier voisin de calcul est présent. Il recompile le programme, rejoue les deux cas, exécute les contrôles Python et compare les sorties aux journaux conservés. Le temps mesuré sur le Mac de travail est de l'ordre de 15 à 20 secondes, compilation comprise. Les variables d'environnement `CXX` et `GMP_PREFIX` permettent de choisir le compilateur et la racine d'installation de GMP.

Les quatre paramètres facultatifs de [check.sh](check.sh) sont les deux exposants de 2, puis le dernier palier à examiner dans chaque cas. Pour reproduire les valeurs de référence, la commande explicite est

~~~sh
sh check.sh 700 320 12 10
~~~

Avec d'autres paramètres, le programme vérifie uniquement les placements correspondant aux périodes ainsi indiquées. Pour appliquer le résultat à A402459 il faut toujours établir séparément les périodes de départ.


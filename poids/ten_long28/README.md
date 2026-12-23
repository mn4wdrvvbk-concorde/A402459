# A402459 — Famille 28, ordre 9, dix termes

Exécuter `sh replay28.sh` avec Python 3.9 ou ultérieur (assertions activées), un compilateur C++17 acceptant les entiers de 128 bits et GMP. La variable `GMP_PREFIX` permet d’indiquer le répertoire d’installation. Les données utilisées sont `../ten/fail3`, `../ten/n9_28.in` et `../ten/r9_28`. Les fonctions mathématiques communes sont dans `../reciprocite`.

Le contrôle suppose le crible antérieur, en particulier la famille
$(-2,-5,-5,-5,-4,-4,-3,-3,-2,-2)$, la divisibilité des écarts par $2^{11}\cdot 3^6\cdot5^5\cdot7^4$ et le report des trois directions modulo 3 de cette famille.

* `coverage28.py` contrôle les 43 740 relèvements distincts à permutation des neuf dernières positions de même exposant près, chacun des deux polynômes à rotation et facteurs carrés unités près, et les 40 500 normes par déterminants entiers. La rotation multiplie la valeur par une puissance de la racine d’ordre impair, donc par un carré unité.
* Le calcul court de `../ten/n9_28.log` donne 41 556 exclusions et reporte 2 184 lignes. Il s’agit d’une entrée du présent contrôle. Les 41 556 exclusions numériques courtes doivent être reproduites séparément.
* `setup28.py` choisit l’un des deux polynômes par ligne, de plus petit module. Il en reste 438 distincts sur 73 modules. Pour chaque norme de partie première à 6 égale à $q$, une période candidate est obtenue par recherche de répétition sous cubage à partir de $Z_{61}=3^{3^{61}}$ modulo $q$. Sa minimalité est inutile. Le retour exact est vérifié dans chaque parcours C++.
* Pour 432 polynômes, une racine commune avec $\Phi_9$ modulo $q$ est certifiée et le test de [l’annexe de réciprocité](../reciprocite/A402459_ControleRapide.md) s’applique. Les signes de référence sont recalculés pour chaque classe de $k$ modulo 18 première à 3. Le programme `quick28.cpp` cherche à chaque indice $m$ un diviseur positif $k<8000$ de $2^{11}\cdot5^5\cdot7^4$ donnant le symbole $-1$.
* Pour six polynômes, `direct28.cpp`, adapté du programme `../eight/big.cpp`, évalue directement le symbole modulo $\Phi_9(Y)$ avec GMP, en réduisant $Y=Z_m^k$ modulo $24q$ par [réciprocité](../reciprocite/A402459_Reciprocite.md). Le retour est ici vérifié modulo $24q$.
* Les deux parcours couvrent exactement les indices $6\le m<61+P$ pour une période $P$ avec retour en 61. La réduction modulo 24 est constante pour chaque parité de $k$. Le script `finish28.py` impose l’absence d’exception, vérifie les identifiants, les décomptes et la couverture de chacune des 2 184 lignes.

Les deux contrôles portent respectivement sur 853 323 060 et 1 583 274 états, soit 854 906 334 au total.

# A402459 — Famille 50, ordre 9, dix termes

Le script `sh replay50.sh` s’exécute avec les mêmes dépendances que [celui de la famille 28](../ten_long28/README.md), en réutilisant ses deux programmes C++ sans changement. Il régénère les tables à partir de `../ten/fail3`, `../ten/n9_50.in` et `../ten/r9_50`. Le crible antérieur doit fournir la famille $(2,-1,-1,-1,0,0,1,1,2,2)$ et la divisibilité des écarts par $2^{11}\cdot3^6\cdot5^5\cdot7^4$.

* `coverage50.py` vérifie les 33 504 normes par déterminants entiers, les 32 400 relèvements distincts des directions reportées modulo 3 et les deux polynômes correspondants, à rotation et facteurs carrés unités près.
* `setup50.py` retient sur chaque ligne un polynôme d’indicateur $-2$ de module minimal parmi ceux de cet indicateur. Un polynôme d’indicateur $-1$ a déjà échoué dans le calcul court et ne sert donc pas pour cette ligne.
* `periods.cpp` donne une période par itération du cubage depuis $Z_{61}=3^{3^{61}}$ modulo la partie $q$ de la norme première à 6. Les deux programmes C++ revérifient le retour exact. Les indices contrôlés sont $6\le m<61+P$ pour chaque période $P$.
* Pour les polynômes avec racine commune certifiée modulo $q$, `quick28.cpp` applique le [lemme de réduction à un symbole de dénominateur constant](../reciprocite/A402459_ControleRapide.md). Pour les autres, `direct28.cpp` utilise GMP et le [lemme matriciel](../reciprocite/A402459_Reciprocite.md) avec réduction modulo $24q$. Dans les deux cas, on exige un symbole de Jacobi égal à $-1$ pour au moins un diviseur positif $k<8000$ de $2^{11}\cdot5^5\cdot7^4$ à chaque indice.
* Le contrôle final `finish50.py` exige une correspondance exacte des identifiants et des résultats sans exception. Le script de reproduction utilise un seul lot et vérifie directement les données régénérées.

Le journal initial `../ten/n9_50.log` indique 30 852 exclusions courtes, à reproduire séparément, et 1 548 lignes reportées. Il faut donc vérifier 732 polynômes distincts sur 122 modules. Le calcul rapide couvre 726 polynômes et 1 715 600 556 états. Le calcul direct couvre les six autres et 1 925 052 états. Le total est de 1 717 525 608 états.

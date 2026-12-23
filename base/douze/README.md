# A402459 — Douze chiffres 1 et longueur impaire

On note E0 = L−1 l’exposant dominant. Les onze autres exposants sont interchangeables. Le crible demande que x² = somme des 3^Ei et y² = x² + (3^L−1)/2 soient deux carrés. Il ne prouve pas l’impossibilité de la configuration.

Reproduction avec `sh initial.sh` (deux processus pour le passage à 240, C++17, GMP et Python 3, détection de GMP dans ../calcul/env.sh). Le calcul principal est long. Chaque filtre vérifie que 3 élevé à la nouvelle période vaut 1 modulo le module impair utilisé. Il suffit de refuser un symbole de Jacobi négatif, même si le module est composé. Les autres filtres tabulent exactement les carrés.

À la période 4 on impose E0 pair et au moins un autre exposant pair (le plus petit exposant est pair par valuation 3-adique pour des chiffres distincts). Le répunit vaut 1 ou 5 modulo 8, ce qui impose x² = 2E0 modulo 8. Le programme pre.cpp relève successivement à 4, 12, 24 puis 48. Les résultats sont 55, 9 289, 505 683 et 894 008 classes. À chaque étape on trie les incréments au sein des blocs d’exposants non dominants égaux pour éviter les répétitions.

Le programme sieve.cpp traite les relèvements 48 → 240. Pour chaque classe, il sélectionne six des onze résidus non dominants parmi les plus rapprochés. Ce bloc B est translaté d’un nombre pair −d tel que son premier élément soit 0 ou 1. Les autres coordonnées forment A, avec le dominant en tête. L’heuristique de sélection du bloc n’intervient pas dans la correction. Les permutations entre résidus égaux ne sont contraintes qu’au sein de chaque bloc. Si une égalité se trouve à la frontière, cela peut créer des doublons, éliminés dans post.cpp.

Pour réutiliser les masques de B on multiplie les deux sommes par 3^(−d) modulo chaque module, ce qui préserve les carrés puisque d est pair. Les contributions de A et du répunit sont donc multipliées par cet inverse avant interrogation des masques. La contribution de B se calcule directement sur les exposants translatés. Pour chaque résidu a, le masque indexé par a représente les positions b du bloc B telles que a + somme(b) soit carré. On intersecte les deux masques correspondant à x² et y² pour chacun des six premiers modules. Les cinq premières intersections par paires sont précalculées à exposant dominant fixe. Les trois modules suivants sont contrôlés de la même façon sans masques. Pour les derniers tests on rétablit les coordonnées de B par addition de d. Il y a au plus 15 625 secondes moitiés, soit 245 mots de 64 bits, arrondis à 248 avec remplissage nul. Les sommes de douze termes et du répunit tiennent dans 32 bits signés pour les tests machine. Les produits modulaires utilisent 64 bits et les deux derniers modules utilisent GMP.

Les deux processus parcourent alternativement des blocs de 2 000 lignes après le même tri déterministe. Les sorties ne constituent un crible exhaustif que si les deux processus se terminent avec succès. Le programme post.cpp réunit les résultats puis relève aux périodes de post.in. Il exploite encore des masques à 720, avec deux blocs de six et contrôle de l’ordre à la frontière quand les résidus sont égaux. Le script moduli.py propose des modules à partir des valeurs cyclotomiques en 3. La complétude de cette liste et la primalité des modules ne sont pas nécessaires. Le script projection.py projette les résultats puis vérifie les identités rationnelles des représentants signés, indépendamment de la question des exposants distincts.

## Résultats

La phase à 240 a examiné 93 147 156 674 750 couples en environ 40 minutes sur les deux cœurs du Mac utilisé. Les 37 222 classes donnent successivement 965, 775, 2 969, 1 017, 1 429 et 2 051 classes aux périodes 720, 2 160, 4 320, 8 640, 17 280 et 34 560. Le fichier t34560.txt contient les 2 051 lignes signées. Les modules et les dénombrements de référence figurent dans periods.in et expected.log.

Le programme isolate.py ramène ces 2 051 lignes à 266 classes modulo 720. Il les sépare en 262 paires de carrés rationnels dans families720.txt et quatre autres lignes dans reject720.txt. Le fait qu’une ligne ne soit pas une paire de carrés rationnels ne permet pas de l’écarter à lui seul. Pour cette raison les quatre lignes sont toutes relevées vers 3 600 avec les 31 modules de reject.in. Les 585 937 500 paires de blocs ne donnent aucun survivant. Toute solution doit donc avoir pour résidus modulo 720 une des 262 lignes signées à permutation près des onze dernières coordonnées.

Pour refaire uniquement la dernière projection et l’élimination des quatre lignes, exécuter dans ce dossier les commandes suivantes.

```sh
sh compile.sh post
python3 -B isolate.py 34560 720
./post 720 reject720.txt <reject.in
test ! -s t3600.txt
```

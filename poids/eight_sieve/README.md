# Crible local pour huit chiffres 1

Pour rejouer les contrôles avec un compilateur C++17, lancer `./reproduce.sh` dans ce répertoire. Cette commande reconstruit les deux programmes dans un dossier temporaire, compare les résultats à `families.txt`, `bootstrap.log` et `lifts.log`, puis supprime les exécutables temporaires. Durée observée sur Apple Silicon, environ 45 secondes sur un seul cœur. Aucune connexion réseau requise.

## Énoncé vérifié

Supposons que $x^2=\sum_{j=0}^7 3^{E_j}$, avec $E_0=L-1$ pair et au moins un autre exposant pair, et que $y^2=x^2+(3^{L}-1)/2$ soit aussi un carré entier. Pour de vrais chiffres distincts, le minimum est pair par valuation 3-adique, ce qui donne le second exposant pair. Alors, modulo $D=120(5\cdot7\cdot11)^4=2\,636\,478\,075\,000$, le vecteur des exposants est l'une des **18 lignes de families.txt**, à permutation des sept dernières colonnes près. Les répétitions modulo $D$ sont autorisées. Cette condition nécessaire ne prouve pas l'absence de solutions.

## Vérification

1. Modulo 8, pour $E_0$ pair, le répunit vaut 1 ou 5 selon que $E_0$ vaut 0 ou 2 modulo 4. Les carrés modulo 8 appartiennent à $\{0,1,4\}$. La seule possibilité est donc $x^2\equiv 2E_0\pmod8$. Il y a 60 classes après ce test et les contraintes de parité.
2. Pour $d$ successivement égal à 4, 12, 24, 48, 240, 720, 1440 et 2880, le programme bootstrap.cpp garde les candidats dont les deux sommes sont des carrés modulo les premiers impairs $q\le 10^6$ satisfaisant $3^d\equiv1\pmod q$. Les tests de la période précédente ne sont pas répétés. À 1440 on ajoute 8194721 et 21523361, puis à 2880 on ajoute 96948097. Pour ces trois modules, le symbole de Jacobi doit être différent de −1. Leur primalité est inutile. Les restes sont obtenus directement à partir des puissances, la division par deux du répunit s'effectuant après ajout éventuel de $q$. On contrôle à chaque fois la période et l'imparité du module.
3. Les nombres de classes sont 17, 437, 4224, 1025, 235, 81, 344 et 213. Comme $120$ divise $2880$, les classes ainsi obtenues se projettent, après tri et déduplication, sur 18 classes de période 120, comparées au fichier texte de référence. Les coordonnées signées représentent les mêmes résidus.
4. Dans lifts.cpp, les 12 lignes de lifts.in donnent l'ancienne période $d$, le multiplicateur $p$, puis une liste de modules suffisants. On impose $3^{pd}\equiv1\pmod q$. Pour les modules au plus égaux à deux millions, la table exacte des carrés est calculée. Au-delà, on élimine seulement les symboles de Jacobi négatifs. Pour chaque famille signée $t$, le programme énumère $t+dk$ avec $0\le k_j<p$. Seuls les relèvements de coordonnées non dominantes identiques sont triés. Cette restriction énumère toutes les classes à permutation près car chaque permutation permise ne change aucune des deux sommes. Les seuls vecteurs admissibles à chaque étape ont $k=0$. Par récurrence, les 18 mêmes représentants signés suffisent à la période finale.
5. Pour une famille dont les multiplicités des sept dernières coordonnées sont $m_i$, le nombre de relèvements est $p\prod_i\binom{p+m_i-1}{m_i}$. Les totaux sur les familles sont 1 432 550, 18 919 208 et 635 501 196 pour $p=5,7,11$ respectivement, relèvements nuls compris.

Les produits modulaires de puissances utilisent des entiers signés de 64 bits, les modules sont strictement inférieurs à $10^8$. Les sommes de huit termes et du répunit restent inférieures à $9\cdot10^8$ et tiennent sur 32 bits signés. Les compteurs de relèvements utilisent des entiers 64 bits sur le matériel du test. Le résultat est une vérification par programme C++, sans certification Lean.

## Renforcement pour les puissances de 2 et 3

Le script `./extra.sh` vérifie, à partir de la table des 18 familles modulo 4200, un autre crible. Soit $p=2$ ou $3$. Pour établir que les représentants signés persistent modulo $pd$, on essaie d'abord leurs relèvements non nuls. À chaque étape de ce sous-calcul on relève uniquement les survivants, cette fois sans condition de non-nullité. Si après au plus deux étapes supplémentaires la liste est vide, aucun des relèvements non nuls de la première étape n'était possible. Le gain est **un seul** facteur $p$. On répète à partir du nouveau module.

- Pour $p=3$, on part de 4200 et gagne cinq facteurs 3 successifs, jusqu'à 1 020 600.
- Pour $p=2$, on part de 12 600 et gagne huit facteurs 2 successifs, jusqu'à 3 225 600.

On peut joindre les résultats des deux branches et ceux de la vérification principale. En effet, toutes les lignes signées sont distinctes modulo 120 et, à l'intérieur d'une ligne, deux coordonnées égales modulo 120 sont déjà égales comme entiers. Ainsi les congruences sur chaque exposant individuel portent sur le même entier signé, quelles que soient les permutations choisies. Elles ont donc lieu modulo le PPCM des périodes obtenues.

Le PPCM des deux branches vaut $261\,273\,600=2^{11}3^6 5^2 7$. Avec le crible principal, la période garantie vaut $2^{11}3^6 5^5 7^4 11^4=164\,010\,028\,089\,600\,000$.

# Exclusion de quatre chiffres 1 en longueur impaire

Écrivons les deux carrés $x^2,y^2$ et les positions des 1 sous la forme $e>b>c>a\ge0$. Les chiffres sont numérotés depuis la droite en commençant par 0. Alors
$$x^2=3^e+3^a+3^b+3^c,\qquad 2y^2+1=2x^2+3^{e+1}.$$
Le module [Six](A402459Six.lean) établit ces identités directement pour les chiffres de l'énoncé et en déduit une contradiction. Le premier module [OddSix](A402459OddSix.lean) donne déjà la parité du poids et la borne de quatre.

## Les quatre classes

Posons $D=698\,544\,000=128\cdot81\cdot67\,375$. Le crible de [Shape](A402459Shape.lean), à partir de [Four](A402459Four.lean) et [Tables](A402459Tables.lean), laisse quatre classes pour $(e,a,b,c)$ modulo $D$. Pour chaque représentant signé $t$, posons $\Delta=(e,a,b,c)-t$ et $H=-\min(0,t_0,t_1,t_2,t_3)$. Les écarts sont non négatifs et $\Delta_0>0$.

Pour $p=(u,v,w,r)$, notons $P_p(\Delta)=u3^{\Delta_0}+v3^{\Delta_1}+w(3^{\Delta_2}+3^{\Delta_3})+r$. Le tableau donne les coefficients de $4\cdot3^H x^2$ et de $4\cdot3^H y^2$, deux carrés puisque $H$ est pair.

| Classe | $t$ | $H$ | Premier carré | Second carré |
|---|---|---:|---|---|
| A | $(0,-2,-1,-1)$ | 2 | $(36,4,12,0)$ | $(90,4,12,-18)$ |
| B | $(2,2,2,2)$ | 0 | $(36,36,36,0)$ | $(90,36,36,-2)$ |
| C | $(-4,-2,-1,-1)$ | 4 | $(4,36,108,0)$ | $(10,36,108,-162)$ |
| D | $(-2,-2,-2,-2)$ | 2 | $(4,4,4,0)$ | $(10,4,4,-18)$ |

Pour la seule classe A, [Extra](A402459Extra.lean) vérifie que $13D$ divise aussi les quatre écarts. On examine les $13^4$ relèvements possibles à l'aide des modules 53, 79, 131, 157, 313, 521, 859, 911, 937, 1171 et 1249. Les seuls résidus restants sont ceux de $t$ modulo $13D$.

## Premiers écarts et ordres

[Valuations](A402459Valuations.lean) décompose $\Delta=lmG$ avec $l$ une puissance de deux au moins égale à 128, $m$ une puissance de trois au moins égale à 81 et $G$ un quadruplet de multiples de $67\,375$. Il y a au moins une coordonnée impaire et au moins une coordonnée non divisible par trois. La récurrence termine car $\Delta_0>0$. Pour A, $875\,875=13\cdot67\,375$ divise chaque coordonnée de $G$.

Pour l'ordre $n$, prendre $d$ et un diviseur positif $k$ du nombre indiqué ci-dessous. Posons $Z=3^{dk}$ et $v=\Delta/d\bmod n$. Puisque $k^2\equiv1\pmod n$, les exposants de $Z$ se réduisent à $kv_i\bmod n$.

| $n$ | $d$ | $k$ divise | Dénominateur $M$ du symbole |
|---:|---|---:|---|
| 2 | $l$ | $5\,457\,375$ | $(Z+1)/2$ |
| 3 | $m$ | $8\,624\,000$ | $Z^2+Z+1$ |
| 4 | $l$ | $5\,457\,375$ | $(Z^2+1)/2$ |
| 6 | $lm$ | $67\,375$ | $Z^2-Z+1$ |
| 12 | $lm$ | $875\,875$ | $Z^4-Z^2+1$ |

Tous les dénominateurs sont impairs et $Z^n\equiv1\pmod M$. Chaque ligne utilise les mêmes écarts. Ainsi les vecteurs modulo 2 et modulo 3 déterminent, à un changement de signe près modulo 3, les possibilités modulo 6. La réunion des tests est vérifiée dans [Join](A402459Join.lean).

## Certificats de Jacobi pour les ordres 2 à 6

Notons $J(u,M)$ le symbole de Jacobi et $\varepsilon(q,M)$ le signe de réciprocité quadratique pour deux entiers positifs impairs. Un carré modulo $M$ a un symbole positif ou nul. Le lemme `Ternary.Jacobi.step` de [Jacobi](A402459Jacobi.lean) exploite le fait suivant. Si $f\equiv gq\pmod M$ et $B^2 M\equiv N\pmod q$, alors
$$0\le cJ(f,M)\quad\Longrightarrow\quad
0\le cJ(g,M)\varepsilon(q,M)J(N,q).$$
On multiplie par $J(B,q)^2$, ce qui autorise même un facteur nul.

Aux ordres 2, 3, 4 et 6, [Orders](A402459Orders.lean) et [Cycle](A402459Cycle.lean) réduisent le carré choisi, éventuellement multiplié par $Z^{2r}$, à $f=c(a+bZ)$. Écrivons $EM=AZ^2+BZ+1$. On choisit $w$ pour que $q=(a+bZ)/w$ soit un entier positif impair, et $g=cw$. Pour $b\ne0$ la division polynomiale donne
$$(Eb)^2 M\equiv E(Aa^2-Bab+b^2)\pmod q.$$
Pour $b=0$, le certificat impose $q=1$. [Affine](A402459Affine.lean) vérifie le changement de module et les congruences requises. Avec un numérateur constant $u$, le symbole de Jacobi dépend du dénominateur impair modulo $4|u|$. Il suffit donc de suivre $3^d$ modulo une période finie propre à chaque ligne. Les certificats vérifient que l'état initial est couvert puis que l'ensemble des états est fermé par élévation au carré, au cube, ou les deux selon $d$. Une valeur de $k$ certifie la contradiction à chaque état.

Le facteur supplémentaire de [Split](A402459Split.lean) est utilisé pour B et D. Avec $k=1$ ou $5$ et $U=3^{(km-1)/2}$, le module $3U^2+3U+1$ divise $\Phi_6(3^{km})$, donc $\Phi_3(3^{2km})$. On remplace $Z=3^{2km}$ par $-2-3U$ modulo ce facteur. Il suffit de suivre $3^{(m-1)/2}$ dans les deux classes $517\,185$ et $202\,611$ modulo $695\,856$.

## Résidus conservés

Les tables [A](A402459FilterA.lean), [B](A402459FilterB.lean), [C](A402459FilterC.lean) et [D](A402459FilterD.lean) sont vérifiées par [Filter](A402459Filter.lean). Les coordonnées restent ordonnées. Le tableau compte les vecteurs conservés sur les vecteurs testés.

| Classe | Ordre 3 | Ordre 2 | Ordre 6 après 2 et 3 | Dernier filtre |
|---|---:|---:|---:|---|
| A | 2/80 | 4/15 | 2/8 | 4/16 à l'ordre 4, puis ordre 12 |
| B | 18/80 | 6/15 | 36/108 | Le facteur supplémentaire impose $v_0=0$ modulo 3, impossible pour les 36 |
| C | 0/80 | — | — | Aucun |
| D | 14/80 | — | — | Le facteur supplémentaire élimine les 14 |

## Ordre 12 pour la classe A

[Last](A402459Last.lean) établit que $G$ modulo 12 doit être l'une des quatre lignes suivantes, à permutation des deux dernières coordonnées près.
$$(9,3,1,11),\quad(9,3,5,7),\quad(3,9,1,11),\quad(3,9,5,7).$$

Le second carré se réduit modulo $M=Z^4-Z^2+1$ à $2\alpha Z+2\beta Z^3-18$. Le nombre $Z$ est lui-même un carré. Après multiplication par $Z$, on obtient $gA$ avec $g=\pm2$ et $A=p Z^2+q Z+r$ à coefficient dominant positif. Écrivons $C=(c+d'Z)/w$.

| $(\alpha,\beta)$ | $(p,q,r)$ | $(c,d',w)$ | $g$ | $h$ |
|---|---|---|---:|---:|
| $(12,-49)$ | $(37,9,-49)$ | $(-38189,10521,4)$ | −2 | −296 |
| $(-12,-37)$ | $(49,9,-37)$ | $(-49445,5877,16)$ | −2 | −1568 |
| $(12,37)$ | $(49,-9,-37)$ | $(49445,5877,2)$ | 2 | 196 |
| $(-12,49)$ | $(37,-9,-49)$ | $(38189,10521,2)$ | 2 | 148 |

[Quartic](A402459Quartic.lean) et [Order12](A402459Order12.lean) vérifient les deux restes
$$p^4 M\equiv hC\pmod A,\qquad (d')^2 A\equiv p^3 N\pmod C,\qquad N=1\,029\,613.$$
Le symbole de $p^3$ est celui de $p$, même s'il est nul. L'application successive du lemme de réciprocité impose donc
$$J(g,M)\varepsilon(A,M)J(h,A)\varepsilon(C,A)J(pN,C)\ge0.$$

[Tree](A402459Tree.lean) et [Twelve](A402459Twelve.lean) suivent $3^{lm}$ modulo $238\,936\,111\,232$, en partant de $3^{10368}$. Les 600 états sont fermés par élévation au carré et au cube. Pour chacune des quatre lignes et chacun des états, un multiplicateur $k$ valide donne une valeur strictement négative. Cette contradiction élimine la dernière classe.

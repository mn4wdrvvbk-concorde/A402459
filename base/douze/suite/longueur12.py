"""Minimum exact de L sous les seules contraintes de positions et de résidus.

Exemples :
    python3 -B longueur12.py t2160.txt
    python3 -B longueur12.py --d 240 a240 b240
    python3 -B longueur12.py --d 240 --premieres 10 a240
Les entrées doivent former un crible exhaustif pour conclure sur A402459.
"""
from argparse import ArgumentParser
from itertools import islice
from pathlib import Path
import re


def suivant(r, borne, d):
    """Premier entier de la classe r supérieur ou égal à borne."""
    return borne + (r-borne) % d


def minimum(t, d, pair=True):
    """Positions minimales (dominant puis les onze autres triées), ou None."""
    if len(t)!=12 or d<=0 or d%2:
        raise ValueError('Attendu : douze coordonnées et une période paire positive')
    if t[0]%2:
        return None
    r=[a%d for a in t[1:]]
    if pair:
        e=min((suivant(a,2,d) for a in r if a%2==0),default=None)
        if e is None:
            return None
    else:
        e=2
    autres=[]
    libre={}
    for a in r:
        j=libre.get(a,suivant(a,e,d))
        autres.append(j)
        libre[a]=j+d
    haut=suivant(t[0],max(autres)+1,d)
    return (haut,*sorted(autres))


def controler(t, w, d):
    if (len(w)!=12 or w[1]<2 or w[1]%2 or w[0]%2 or
        tuple(sorted(set(w)))!=w[1:]+w[:1] or
        (t[0]-w[0])%d or sorted(e%d for e in w[1:])!=sorted(e%d for e in t[1:])):
        raise ValueError('Erreur dans les positions obtenues')


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('fichiers',nargs='+',type=Path)
    parser.add_argument('--d',type=int,help='période paire, sinon déduite de t<d>.txt')
    parser.add_argument('--premieres',type=int,help='exploration, limite par fichier')
    args=parser.parse_args()
    d=args.d
    if args.premieres is not None:
        if args.premieres<1:parser.error('limite positive requise')
        print('EXPLORATION PARTIELLE, aucune borne globale')
    n=impossibles=ties=0
    best=brut=exemple=None
    for fichier in args.fichiers:
        match=re.fullmatch(r't([0-9]+)\.txt',fichier.name)
        if match:
            valeur=int(match[1])
            if d is None:d=valeur
            if d!=valeur:parser.error('périodes incompatibles')
        if not d or d<1 or d%2:parser.error('indiquer --d avec une période paire positive')
        with fichier.open() as f:
            lu=0
            for i,line in enumerate(islice(f,args.premieres),1):
                t=tuple(map(int,line.split()))
                if len(t)!=12:parser.error(f'{fichier}:{i} ligne incomplète')
                n+=1
                lu+=1
                u=minimum(t,d,pair=False)
                if u is not None:
                    brut=u[0]+1 if brut is None else min(brut,u[0]+1)
                w=minimum(t,d)
                if w is None:
                    impossibles+=1
                    continue
                controler(t,w,d)
                L=w[0]+1
                if best is None or L<best:
                    best=L
                    ties=0
                    exemple=fichier,i,t,w
                if L==best:ties+=1
            if not lu:parser.error(f'{fichier} vide')
    print(f'd = {d}, lignes = {n}, incompatibles = {impossibles}')
    print('Minimum sans contrainte de parité du plus petit exposant :',brut)
    if exemple is None:
        print('Aucune ligne compatible')
        return
    fichier,i,t,w=exemple
    print(f'Minimum avec parité : L = {best}, atteint par {ties} ligne(s)')
    print(f'Exemple de positions compatibles, sans test de carrés ({fichier}:{i})')
    print('Résidus  ',*t)
    print('Positions',*w)


if __name__=='__main__':
    main()

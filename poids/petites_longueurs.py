"""Contrôle des longueurs impaires de 1 à 15 par les paires de diviseurs."""
from math import isqrt
def has_two(n):
    while n:
        n,d=divmod(n,3)
        if d==2:return True
    return False
for length in range(1,16,2):
    R=(3**length-1)//2
    count=0
    for d in range(1,isqrt(R)+1):
        if R%d:continue
        e=R//d
        if (d+e)%2:continue
        x=(e-d)//2
        y=(e+d)//2
        if not (3**(length-1)<=x*x<=R):continue
        if y*y!=x*x+R:raise ArithmeticError('Invalid pair')
        count+=1
        if not has_two(x*x):raise ArithmeticError((length,x,y))
    print(length,count,'pairs tested, no solution')

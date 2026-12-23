"""Small exact checks for the two-prime elimination and finite periodic tests."""
from math import gcd,isqrt,lcm
def factors(n):
    k=2; a=set()
    while k*k<=n:
        while n%k==0:
            a.add(k);n//=k
        k+=1
    if n>1:a.add(n)
    return a
def order(p):
    assert factors(p)=={p}
    h=p-1
    for q in factors(h):
        while h%q==0 and pow(3,h//q,p)==1:
            h//=q
    return h
def height(p,h):
    e=1
    while pow(3,h,p**(e+1))==1:e+=1
    return e
def check(largest):
    todo={11,largest};orders={}
    while todo:
        p=max(todo);todo.remove(p)
        if p in orders: continue
        h=order(p);e=height(p,h)
        assert e==(2 if p in [11,1006003] else 1)
        orders[p]=h
        todo.update(factors(h)-{2,3})
    print(largest,sorted(orders.items()))
    m=lcm(*(h for p,h in orders.items() if p!=largest))
    print("relative orbit divisor",gcd(m,orders[largest]))
    if largest==11:
        assert gcd(m,5)==1
        H=sorted(pow(3,j,11) for j in range(5))
        for sign in [1,-1]:
            a=sorted((sign*x)%11 for x in H)
            assert max(y-x for x,y in zip(a,a[1:]+[a[0]+11]))*2<11
    else:
        assert orders[largest]==1006002
        assert gcd(m,orders[largest])==6
        assert 3**13>largest and 2**13<orders[largest]//6
for p in (11,1006003):check(p)

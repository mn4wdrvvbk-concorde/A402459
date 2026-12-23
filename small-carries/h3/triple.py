"""Leading-digit exclusion for up to three nonzero ternary carry digits."""
from sparse import F,product,prefixes,lower,Q

def check():
    count=0
    for s,w in product([1,2],[1,2]):
        q=F(w,3**s)
        ranges=[(q,q+F(3,3**(s+16)))]
        for d,v in product(range(1,16),[1,2]):
            t=q+F(v,3**(d+s))
            if t!=F(4,9):
                ranges.append((t,t+F(2,3**(s+35))))
            for e,h in product(range(d+1,35),[1,2]):
                u=t+F(h,3**(e+s))
                if u==F(25,81) or (t==F(4,9) and e+s>=8):
                    continue
                ranges.append((u,u))
        for a,b in ranges:
            for k in range(2,36):
                err=F(1,3**35)
                low=lower(4*a)-(b+err)/3**k
                high=lower(4*(b+err))+F(1,Q)
                if k<35:
                    high-=a/3**k
                count+=1
                if prefixes(low,high):
                    raise ArithmeticError((s,w,a,b,k,low,high))
    print(count)
if __name__=="__main__":
    check()

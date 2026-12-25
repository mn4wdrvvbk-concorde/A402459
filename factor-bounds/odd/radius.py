"""Return the two smallest radius-denominator pairs in the allowed range."""
def denoms(n,i,m,K=1):
    h=(n+1)//2
    r=h+1-i-m
    b,bb,M,H=1,0,0,5
    scale=2**64
    den=[]
    while b<3**(i+m):
        if b%3 and b>3**r+1:
            den.append((scale*K*b//3**(m+i)+scale*3**r//b+20,b))
        M=(M+3)//H*H-M
        H=(10-M*M)//H
        d=(3+M)//H
        b,bb=d*b+bb,b
    return sorted(den)[:2]

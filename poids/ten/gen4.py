from p2 import *
def canonical(p):
    a,b=p
    if not(a or b):return (0,0)
    for n in (2,9):
        while a%n==0 and b%n==0:a//=n;b//=n
    return max((a,b),(-b,a),(-a,-b),(b,-a))
def phi(p):
    a,b=p
    if a==b==0:return 0
    g=gcd(a,b)
    n=(a*a+b*b)//g
    while n%2==0:n//=2
    return n
def emit4():
 H={};J=[]
 for l in open('fail2'):
    i,*w=map(int,l.split()[:11])
    t=T[i]
    for v in dirs(t,2,w):
        ab=[]
        for f in pair(t,v,4):
            k=canonical(f)
            if k not in H:H[k]=len(H)
            ab.append(H[k])
        J.append((i,*v,*ab))
 print(len(H),len(J))
 for p in H:print(*p,phi(p))
 for row in J:print(*row)
if __name__=='__main__':emit4()

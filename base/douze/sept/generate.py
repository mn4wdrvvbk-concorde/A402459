def modules(d):
    v=7
    while d%v==0:v*=7
    for q in range(1+2*v,100000000,2*v):
        if pow(3,d*7,q)==1 and pow(3,d,q)!=1:yield q
d=43545600
for j in range(3):
 print(d,7,*modules(d))
 d*=7

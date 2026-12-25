function fixed839(D=64,K=10n**36n,which=0){
const start=new Date(),T=3n**839n,U=(T-1n)/2n,V=(T+1n)/4n
let C=1n,P=0n
for(let i=0;i<262;i++) [C,P]=[C+2n*P,C+P]
if(C*C-2n*P*P!==1n||16n*C**4n<=T||C**4n>=T)throw Error('unit')
function ceilSqrt(x){let a=1n;while(a*a<x)a*=2n;for(;;){let b=(a+x/a)/2n;if(b>=a)return a*a<x?a+1n:a;a=b}}
const m=1678n,q=3n**BigInt(D-1),M=q*3n,L=2n*ceilSqrt(K),X=C%m,Y=-P%m
const abs=x=>x<0n?-x:x
const mod=(a,b)=>(a%b+b)%b
const floor=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b)
function inverse(a){
 let i=mod(a,3n)
 for(let t=0;t<7;t++)i=i*(2n-a*i)%q
 if((a*i-1n)%q)throw Error('inv')
 return i
}
const inv=inverse(m)
const count=[0,0,0,0,0,0]
function sieve(a,b,sgn){
 count[1]++
 const r=(a*C-2n*b*P)%q,s=(b*C-a*P)%q
 let u,v,w,z,x=X,y=Y
 if(r%3n){
   const h=s*inverse(r)%q
   u=1n;v=h;w=0n;z=q
   y+=m*((h*X-Y)*inv%q)
 }else{
   const h=r*inverse(s)%q
   u=h;v=1n;w=q;z=0n
   x+=m*((h*Y-X)*inv%q)
 }
 while(true){
   let A=u*u+v*v
   if(A>w*w+z*z){[u,v,w,z]=[w,z,u,v];A=u*u+v*v}
   let B=u*w+v*z
   if(2n*abs(B)<=A)break
   const c=(B+(B<0n?-A:A)/2n)/A
   w-=c*u;z-=c*v
 }
 u*=m;v*=m;w*=m;z*=m
 let det=u*z-v*w
 if(det<0n){w=-w;z=-z;det=-det}
 if(det!==q*m*m)throw Error('det')
 let e=(abs(w)+abs(z))*L,f=(abs(u)+abs(v))*L
 let h=y*w-x*z,l=x*v-y*u
 let il=-floor(e-h,det),ih=floor(e+h,det)
 if(il>ih)return
 let jl=-floor(f-l,det),jh=floor(f+l,det)
 for(let i=il;i<=ih;i++)for(let j=jl;j<=jh;j++){
  count[2]++
  const xx=x+i*u+j*w,yy=y+i*v+j*z
  if(xx<=0n||xx>L||abs(yy)>L)continue
  let k=xx*xx-2n*yy*yy
  if(k<=0n||k>K)continue
  count[3]++
  const A=xx*C+2n*yy*P
  if(A<=0n||U%A)continue
  count[4]++
  const B=A+sgn*(xx*P+yy*C)
  if(B<=0n||V%B)continue
  count[5]++
  throw Error('survivor '+[xx,yy,sgn,k])
 }
}
const mul=([a,b],[c,d])=>[(a*c+2n*b*d)%M,(a*d+b*c)%M]
const E=[[17n,12n]]
for(let i=1;i<D;i++)E.push(mul(mul(E[i-1],E[i-1]),E[i-1]))
function tree(k,z,t,o){
 if(k===D){
  count[0]++
  sieve(z[0],z[1],1n);sieve(z[0],-z[1],-1n)
  if(count[0]%500000===0)console.log([count.slice(),new Date()-start])
  return
 }
 for(let i=0;i<3;i++){
  if(i)z=mul(z,E[k-2])
  const [a,b]=z,B=a+b,e=4n*a*B,f=2n*B*B-a*a-e*t
  if(f%o)throw Error('tree')
  let u=t+o*mod(f/o*e,3n)
  if((2n*u-1n)/o%3n!==2n&&u*u/o%3n!==0n)tree(k+1,z,u,o*3n)
 }
}
if(which!==2)tree(2,[1n,0n],7n,9n)
if(which!==1)tree(2,[1n,1n],2n,9n)
return [D,String(K),which,count,new Date()-start]
}
const T=3n**839n
let C=1n,P=0n
for(let i=0;i<262;i++) [C,P]=[C+2n*P,C+P]
if(16n*(5n*C+7n*P)**4n<=81n*625n*T||(2n*C+3n*P)**4n>=256n*T)throw Error('bounds')
if(C%1678n!==1445n||(-P%1678n+1678n)%1678n!==184n)throw Error('residues')
const U=(T-1n)/2n,V=(T+1n)/4n
const a=333923n*9171895546319811169n,b=512582017n*71434402066861n*45698047925548726501n
if(U%a||V%b||T*10n**72n<=(3n*a*10n**93n)**4n||T*10n**72n<=(5n*b*10n**75n)**4n)throw Error('cofactors')
console.log(String(U/a).length,String(V/b).length)
for(let d=6;d<=10;d++) console.log(d,fixed839(d,10n**10n)[3])

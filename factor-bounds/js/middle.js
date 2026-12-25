function middle(K=1000,odd=0,R=30n,T=12n,U=52n,cap=5000000){
 const D=Number(R+T),H=7,N=3n**T,J=3n**R,B=3n**U,C=odd?3n:1n
const start=new Date(),stop=150,pow=Array.from({length:stop+1},(_,i)=>3n**BigInt(i))
const M=pow[D+2],W=pow[D],Z=pow[stop],L=Number(pow[H]),m=3*L,mm=BigInt(m)
if(H>10||D%H||2n*N>=W||N>1000000000000000000n||K>1e9)throw Error('settings')
const mod=(a,b)=>(a%b+b)%b
const mul=([a,b],[c,d],p)=>[(a*c+2n*b*d)%p,(a*d+b*c)%p]
const E=[[17n,12n]]
for(let i=1;i<=D;i++)E.push(mul(mul(E[i-1],E[i-1],M),E[i-1],M))
const inv=new Int32Array(m)
for(let i=1;i<m;i++)if(i%3){
 let t=i%3
 for(let k=0;k<5;k++)t=((t*(2-i*t))%m+m)%m
 if(t*i%m!==1)throw Error('inverse')
 inv[i]=t
}
const pos=[],pair=[]
function address([a,b],i){
 const aa=Number(mod(a,mm)),bb=Number(mod(b/pow[i],mm))
 const x=bb*inv[aa]%m
 if(!inv[aa]||x%3)throw Error('address')
 return x/3
}
for(let i=0;i<D;i+=H){
 const map=new Int32Array(L).fill(-1),list=[]
 let z=[1n,0n]
 for(let j=0;j<L;j++){
  const t=address(z,i)
  if(map[t]!==-1)throw Error('duplicate')
  map[t]=j;list.push([z[0],-z[1]])
  z=mul(z,E[i],M)
 }
 pos.push(map);pair.push(list)
}
function offset(a,b,c){
 let z=c?[a-2n*b,b-a]:[a,b],v=0n
 for(let i=0,k=0;i<D;i+=H,k++){
  const t=pos[k][address(z,i)]
  v+=BigInt(t)*pow[i]
  z=mul(z,pair[k][t],M)
 }
 if(z[1]%pow[D+1])throw Error('offset')
 return v
}
const lists=[[],[]]
function tree(c,k,j,z,u){
 if(k===D+2){lists[c].push(j);return}
 const q=pow[k]
 for(let t=0;t<3;t++){
  if(t)z=mul(z,E[k-2],M)
  const [a,b]=z,v=a+b,e=4n*a*v
  const f=a*a-2n*v*v-e*u
  if(f%q)throw Error('tree')
  const y=u+q*mod(f/q*e,3n)
  if((2n*y-1n)/q%3n!==2n&&y*y/q%3n!==0n)tree(c,k+1,j+BigInt(t)*pow[k-2],z,y)
 }
}
tree(0,2,0n,[1n,0n],2n)
tree(1,2,0n,[1n,1n],7n)
for(const l of lists)l.sort((a,b)=>a<b?-1:a>b?1:0)
console.log(["tree",lists.map(l=>l.length),new Date()-start])
const trans=[offset(2n,-1n,1),offset(4n,-3n,0)]
const stats=[0,0,0,0,0],max=[0,0],last=[null,null]
function exact(a,b,j,odd){
 stats[3+odd]++
 let z=[a,b],e=[17n,j<0n?-12n:12n]
 for(let t=j<0n?-j:j;t;t>>=1n){
  if(t%2n)z=mul(z,e,Z)
  e=mul(e,e,Z)
 }
 const [d,f]=z,v=d+f,g=4n*d*v%Z
 let t=mod(g,3n)
 for(let i=0;i<8;i++)t=mod(t*(2n-g*t),Z)
 let u=mod((odd?-1n:1n)*(d*d-2n*v*v)*t,Z)
 let x=mod(2n*u-1n,Z),y=u*u%Z,i=0
 while(i<stop&&x%3n!==2n&&y%3n!==0n){i++;x/=3n;y/=3n}
 if(i<D+2)throw Error('bad match '+[a,b,j,odd,i])
 if(i>max[odd]){max[odd]=i;last[odd]=[String(a),String(b),String(j)]}
 if(i===stop)throw Error('survivor '+[a,b,j,odd])
}

const S=3n**240n
let r=2n*S
while(true){let v=(r+2n*S*S/r)/2n;if(v>=r)break;r=v}
function log(a,b){
 let t=S*(a-b)/(a+b),z=t,p=t*t/S,L=0n,h=1n
 while(z){L+=z/h;z=z*p/S;h+=2n}
 return 2n*L
}
const log3=log(3n,1n),log2=log(2n,1n),logeps=log(S+r,S)
function cf(J,H){
 let a=8n*J*logeps%log3,b=log3,p=1n,q=0n,p0=0n,q0=1n
 while(q<H){
  let k=a/b
  ;[p0,p]=[p,p*k+p0];[q0,q]=[q,q*k+q0];[a,b]=[b,a%b]
 }
 const inv=p*q0-p0*q===1n?q0:q-q0
 if(inv*p%q!==1n)throw Error('cf')
 return [p,q,inv]
}
const [p,q,inverse]=cf(J,B/3n),den=2n*log3,delta=p*log3-q*(8n*J*logeps%log3)
if(q>B||2n*B*q*(delta<0n?-delta:delta)+q*S>=2n*B*log3)throw Error('cf bound')

const steps=531441,legalA=new Uint8Array(steps+2),legalB=new Uint8Array(steps+2)
for(let i=0;i<steps;i++){
 const s=i.toString(3).padStart(12,"0")
 for(let j=0;j<=2;j++){
  if(!s.includes("2"))legalA[i+j]=1
  if(!s.includes("0"))legalB[i+j]=1
 }
}

const nr=Number(N),nq=Number(q),nB=Number(B),qn=Number(q%N)
const ln=Number(log3)/Number(S),shift=Number(q*delta)/Number(log3)
const heads=new Uint32Array(nr),links=new Uint32Array(cap+1),limbs=new Uint32Array((cap+1)*3),data=new Float64Array((cap+1)*4)
const block=3n**(U-30n),cache=new Map()
let total=0,lows=0,hits=0,passed=0
function logPos(a,b){
 let h=0n
 while(a>=3n*b){b*=3n;h+=log3}
 while(a<b){a*=3n;h-=log3}
 return h+log(a,b)
}
function match(x,y){
 if(++total>cap)throw Error('space')
 const t=x-x%block
 let base=cache.get(t)
 if(base===undefined)cache.set(t,base=logPos(2n*B,t))
 const top=2n*q*(base-2n*S*(x-t)/(x+t)),b=(top-mod(top,den))/den
 const h=mod(b*inverse,q),key=Number(h%N)
 links[total]=heads[key];heads[key]=total
 limbs[total*3]=Number(h&4294967295n)
 limbs[total*3+1]=Number(h>>32n&4294967295n)
 limbs[total*3+2]=Number(h>>64n)
 data[4*total]=Number(mod(top,den))/Number(den)+Number(h*delta)/Number(log3)
 data[4*total+1]=-ln*Number(x)/nq
 data[4*total+2]=Number(x)/(2*Number(C)*nB)
 data[4*total+3]=Number(x*x-4n*C*B*y)/(4*Number(C)*nB)
}
if(q>=2n**96n)throw Error('limbs')
function high(P,x,y){
 if(P===B){match(x,y);return}
 P*=3n
 for(let a of [3n*x,3n*x+1n])for(let b of [3n*y+1n,3n*y+2n]){
  if(a*a<=4n*C*P*(b+1n)&&(2n*a+1n)**2n>=8n*C*P*(2n*b+1n))high(P,a,b)
 }
}

high(1n,C,0n)
console.log(["prefix",odd,total,String(q),String(64n*J*q/5n-6n),new Date()-start])
function look(key,f,z,s,sign,a,b,wrap){
 for(let i=heads[key];i;i=links[i]){
  hits++
  const dx=data[4*i+1]*(f-data[4*i])
  if(dx< -1e-6||dx>0.500001||!legalA[Math.floor(dx*steps)+1])continue
  const dy=data[4*i+3]+data[4*i+2]*dx
  if(dy<0.499999||dy>1.000001||!legalB[Math.floor(dy*steps)+1])continue
  passed++
  let h=BigInt(limbs[3*i])+(BigInt(limbs[3*i+1])<<32n)+(BigInt(limbs[3*i+2])<<64n)
  let k=h+z-(wrap?q:0n)
  if(k<0n||k>=q)continue
  let j=sign*(s+J*k)
  if(j>10n||j< -10n)exact(a,b,j,odd)
 }
}
function query(list,a,b,off){
 let seed=a*S+b*r
 const H0=logPos((S+r)*seed*seed,(a*a-2n*b*b)*S*S*S)
 for(let sign of [1n,-1n]){
  let factor=odd?-sign:sign
  const base=q*(2n*sign*H0-log2)
  for(let val of list){
   lows++
   let x=mod(factor*(val-off),W),s=x%J,t=Number(x/J)
   const top=base+q*16n*logeps*s,h=(top-mod(top,den))/den
   const frac=Number(mod(top,den))/Number(den)
   let z=mod((-1n-h)*inverse,q)
   for(let e=-1;e<=1;e++,z=(z+inverse)%q){
    const f=e+frac-Number(z*delta)/Number(log3)
    let key=t-Number(z%N)
    if(key<0)key+=nr
    look(key,f,z,s,sign,a,b,false)
    key+=qn;if(key>=nr)key-=nr
    look(key,f+shift,z,s,sign,a,b,true)
   }
  }
 }
}
function gcd(a,b){while(b){let r=a%b;a=b;b=r}return a}
for(let x=1;x*x<=2*K;x+=2){
 for(let y=-Math.floor(x/2);2*y<=x;y++){
  let k=x*x-2*y*y
  if(k>K||k%3===0||gcd(x,Math.abs(y))!==1)continue
  stats[0]++
  let a=BigInt(x),b=BigInt(y)
  if(a%3n===0n||(a+b)%3n===0n)[a,b]=[3n*a+4n*b,2n*a+3n*b]
  const c=k%3===1?0:1
  const o=offset(a,b,c)
  if(!odd)stats[1]++
  if(!odd)query(lists[c],a,b,o)
  if(odd&&y%2===0){
   stats[2]++
   const q=mod(trans[c]-o,W)
   query(lists[1-c],a,b,q)
  }
 }
 if(x%40===39)console.log(["seeds",x,lows,hits,passed,stats.slice(),max.slice(),new Date()-start])
}

return [K,odd,total,lows,hits,passed,stats,max,last,String(q),String(64n*J*q/5n-6n),new Date()-start]
}
console.log(middle(10000,0,30n,12n,52n,450000))
console.log(middle(10000,1))

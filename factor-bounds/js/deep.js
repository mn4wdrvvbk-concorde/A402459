function deep(N=10n**27n,P=72,binExp=13){
const K=1000000,H=8,D=80,d=42
const start=new Date(),stop=150,pow=Array.from({length:stop+1},(_,i)=>3n**BigInt(i))
const M=pow[D+2],W=pow[D],Z=pow[stop],L=Number(pow[H]),m=3*L,mm=BigInt(m)
if(H>10||D%H||2n*N>=W||N>10n**28n||K>1e9)throw Error('settings')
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
 if(b%pow[i])throw Error('class')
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

const q=pow[P-2],bins=Number(pow[binExp]),cell=q/BigInt(bins),chunk=Number(cell/pow[d-2]),depth=P-d
if(cell<=N||depth>30||depth<binExp||D+2>2*d-2)throw Error('range')
const seeds=[[],[]]
function query(c,a,b,o,p){seeds[c].push([a,b,o,p])}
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
  stats[1]++
  query(c,a,b,o,0)
  if(y%2===0){
   stats[2]++
   const q=mod(trans[c]-o,W)
   query(1-c,a,b,q,1)
  }
 }
 if(x%4000===3999)console.log(["seeds",x,stats.slice(),max.slice(),new Date()-start])
}

console.log(["seeds",stats.slice(),new Date()-start])
const counts=[0,0],hits=[0,0],cap=pow[P-d],mid=pow[d],base=pow[d-2]
const head=new Uint32Array(bins)
function value([a,b]){
 const v=a+b,g=4n*a*v%M
 let e=mod(g,3n)
 for(let i=0;i<7;i++)e=mod(e*(2n-g*e),M)
 return mod((a*a-2n*v*v)*e,M)
}
for(let c=0;c<2;c++){
 const list=seeds[c],idx=new Int32Array(list.length*3+1),link=new Int32Array(idx.length)
 head.fill(0)
 let n=0
 for(let i=0;i<list.length;i++){
  const h=list[i][2],stop=Number(mod(h+N,q)/cell)
  for(let l=Number(mod(h-N,q)/cell);;l=(l+1)%bins){
   if(++n>=link.length)throw Error('length')
   idx[n]=i;link[n]=head[l];head[l]=n
   if(l===stop)break
  }
 }
 let X,Y,U,V,first,ra,rb
 function match(k){
  counts[c]++
  let row=head[Math.floor(k/chunk)]
  if(!row)return
  const r=first+base*BigInt(k)
  for(;row;row=link[row]){
   let [a,b,h,p]=list[idx[row]],j=r-h%q
   if(j>N)j-=q
   if(j< -N)j+=q
   if(j>N||j< -N||j>=-10n&&j<=10n)continue
   hits[p]++
   const delta=mod(h+j,W)-first
   if(delta%base)throw Error('match')
   const t=delta/base
   let x=(X+t*U)/cap,y=(Y+t*V)/cap,i=P
   while(i<D+2&&x%3n!==2n&&y%3n!==0n){i++;x/=3n;y/=3n}
   if(i===D+2)exact(a,b,p?-j:j,p)
  }
 }
 function more(x,y,u,v,k,h,l){
   if(!l){match(k);return}
   const f=(2-x%3)*ra%3,g=(3-y%3)*rb%3
   let a=3-f-g
   if(f===g){
    const t=(f+1)%3
    more(Math.floor((x+u*t)/3),Math.floor((y+v*t)/3),u,v,k+t*h,h*3,l-1)
    a=3-f-t
   }
   more(Math.floor((x+u*a)/3),Math.floor((y+v*a)/3),u,v,k+a*h,h*3,l-1)
 }
 function tree(l,j,z,w){
   if(l===d){
    first=j
    const x=value(z),u=mod(value(mul(z,E[d-2],M))-x,M)
    if(x%mid!==w||u%mid)throw Error('lift')
    X=mod(2n*x-1n,M)/mid;Y=(x*x%M)/mid
    U=(2n*u%M)/mid;V=(2n*x*u%M)/mid
    ra=Number(U%3n);rb=Number(V%3n)
    if(!ra||!rb)throw Error('slope')
    more(Number(X%cap),Number(Y%cap),Number(U%cap),Number(V%cap),0,1,depth)
    return
   }
   const m=pow[l]
   for(let i=0;i<3;i++){
    if(i)z=mul(z,E[l-2],M)
    const [a,b]=z,v=a+b,e=4n*a*v
    const f=a*a-2n*v*v-e*w
    if(f%m)throw Error('digits')
    const y=w+m*mod(f/m*e,3n)
    if((2n*y-1n)/m%3n!==2n&&y*y/m%3n!==0n)tree(l+1,j+BigInt(i)*pow[l-2],z,y)
   }
 }
 tree(2,0n,[1n,BigInt(c)],c?7n:2n)
 console.log(["pass",c,counts.slice(),hits.slice(),stats.slice(),new Date()-start])
}
return [String(N),P,counts,hits,stats,max,last,new Date()-start]
}
console.log(deep(781250000000000000000001n,68,15))
console.log(deep())

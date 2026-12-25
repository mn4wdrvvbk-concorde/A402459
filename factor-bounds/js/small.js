const trace = console.log
function small(K=1000000000,N=10000000000000000n,H=10,D=50){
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
trace(["tree",lists.map(l=>l.length),new Date()-start])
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
function scan(list,a,b,off,odd,sign){
 const lo=off-N,hi=off+N
 let l=0,r=list.length
 while(l<r){let i=(l+r)>>1;if(list[i]<lo)l=i+1;else r=i}
 for(;l<list.length&&list[l]<=hi;l++){
  const j=sign*(list[l]-off)
  if(j>10n||j< -10n)exact(a,b,j,odd)
 }
}
function query(list,a,b,off,odd,sign){
 scan(list,a,b,off,odd,sign)
 if(off<N)scan(list,a,b,off+W,odd,sign)
 if(off+N>=W)scan(list,a,b,off-W,odd,sign)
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
  stats[1]++
  query(lists[c],a,b,o,0,1n)
  if(y%2===0){
   stats[2]++
   const q=mod(trans[c]-o,W)
   query(lists[1-c],a,b,q,1,-1n)
  }
 }
 if(x%4000===3999)trace(["seeds",x,stats.slice(),max.slice(),new Date()-start])
}
return [K,String(N),lists.map(l=>l.length),stats,max,last,new Date()-start]
}
console.log(small(1000000,1000000000000n,8,40))
console.log(small())

const trace = console.log
function paired(R=52n,T=13n,U=72n,cap=13200000){
const start=new Date(),J=3n**R,N=3n**T,B=3n**U,M=J*N,A=9n*M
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
 let a=2n*J*logeps%log3,b=log3,p=1n,q=0n,p0=0n,q0=1n
 while(q<H){
  let k=a/b
  ;[p0,p]=[p,p*k+p0];[q0,q]=[q,q*k+q0];[a,b]=[b,a%b]
 }
 const inv=p*q0-p0*q===1n?q0:q-q0
 if(inv*p%q!==1n)throw Error('cf')
 return [p,q,inv]
}
const [p,q,inv]=cf(J,B/3n),L=8n*log3,delta=p*log3-q*(2n*J*logeps%log3)
if(q>B||8n*B*q*(delta<0n?-delta:delta)+q*S>=8n*B*log3)throw Error('cf bound')
const mod=(a,n)=>(a%n+n)%n
const mul=([a,b],[c,d],m=A)=>[(a*c+2n*b*d)%m,(a*d+b*c)%m]
const powers=[[A-17n,A-12n]]
for(let i=1;i<=Number(R+T);i++){
 let g=powers[i-1]
 powers.push(mul(mul(g,g),g))
}
const heads=new Uint32Array(Number(N)),records=new Int32Array(4*cap+2)
const candidates=new Map(),cnt=Array(9).fill(0)
const shift=2**29,scale=3n**(U-30n),cache=new Map()
const steps=531441,legalA=new Uint8Array(steps+2),legalB=new Uint8Array(steps+2)
for(let i=0;i<steps;i++){
 const s=i.toString(3).padStart(12,"0")
 for(let j=0;j<=2;j++){
  if(!s.includes("2"))legalA[i+j]=1
  if(!s.includes("0"))legalB[i+j]=1
 }
}
const mod3=3n**135n,table=[]
let base=[mod3-17n,mod3-12n]
for(let i=0;i<21;i++){
 const row=[[1n,0n]]
 for(let k=1;k<1024;k++)row.push(mul(row[k-1],base,mod3))
 table.push(row);base=mul(row[1023],base,mod3)
}
function verify(j){
 cnt[7]++
 let z=[1n,0n],i=0
 for(let x=j<0n?-j:j;x;x>>=10n)z=mul(z,table[i++][Number(x&1023n)],mod3)
 let [d,b]=z,v=j>0n?d+b:d-b,F=mod(4n*d*v,mod3),e=1n
 for(let i=0;i<8;i++)e=mod(e*(2n-F*e),mod3)
 let u=mod(e*(d*d-2n*v*v),mod3),a0=mod(2n*u-1n,mod3),b0=u*u%mod3
 for(let i=0;i<135;i++){
  if(a0%3n===2n||b0%3n===0n)return
  a0/=3n;b0/=3n
 }
 cnt[8]++
 throw Error(String(j))
}
let id=0,walk2=false
function put(j){
 for(let sign=1n;sign>=-1n;sign-=2n){
  id++
  if(walk2&&!candidates.has(id))continue
  let x=mod(sign*j,M),s=x%J,t=x/J
  let top=q*(2n*(8n*s+sign)*logeps-log2),a=top/L
  let z=mod(-a*inv,q),key=Number(mod(t-z,N))
  if(walk2){
    for(let offset of candidates.get(id)){
      let k=z+offset
      if(k>=0n&&k<q)verify(sign*(s+J*k))
    }
    continue
  }
  if(id>2*cap)throw Error("capacity")
  let val=(top%L-8n*delta*z)*536870912n/L
  if(val<=-1073741824n||val>=1073741824n)throw Error("scale")
  records[2*id]=heads[key]
  records[2*id+1]=Number(val)
  heads[key]=id
 }
}
function low(index,m,j,[d,b],u){
 let v=d+b,g=d*d-2n*v*v,F=4n*d*v
 u+=m*mod((g-F*u)/m,3n)
 if((2n*u-1n)/m%3n===2n||u*u/m%3n===0n)return
 if(m===M){
  m*=3n
  u+=m*mod((g-F*u)/m,3n)
  if((2n*u-1n)/m%3n!==2n&&u*u/m%3n!==0n)put(j)
  return
 }
 const power=powers[index],z=mul([d,b],power)
 low(index+1,3n*m,j,[d,b],u)
 low(index+1,3n*m,j+m,z,u)
 low(index+1,3n*m,j+2n*m,mul(z,power),u)
}
function visitLow(){
 low(4,81n,9n,powers[2],20n)
 low(4,81n,80n,mul(powers[4],[A-17n,12n]),20n)
}
visitLow()
cnt[0]=id/2
trace(["low",cnt[0],String(q),String(64n*J*q/5n-6n),new Date()-start])
const ln=Number(log3)/Number(S),qnum=Number(q),Bnum=Number(B)
function lookup(t,e,frac,mulx,half,h0){
 const key=Number(mod(t,N)),f=e-frac-Number(delta*t)/Number(log3)
 for(let i=heads[key];i;i=records[2*i]){
  cnt[2]++
  const dx=mulx*(f+records[2*i+1]/shift)
  if(dx< -1e-6||dx>0.500001)continue
  cnt[3]++
  if(!legalA[Math.floor(dx*steps)+1])continue
  cnt[4]++
  const dy=h0+half*dx
  if(dy<0.499999||dy>1.000001||!legalB[Math.floor(dy*steps)+1])continue
  cnt[5]++
  let arr=candidates.get(i)
  if(!arr)candidates.set(i,arr=[])
  arr.push(t)
 }
}
function match(x,y){
 cnt[1]++
 const t=x-x%scale
 let a=cache.get(t)
 if(a===undefined)cache.set(t,a=log(2n*B,t))
 const top=q*2n*(a-2n*S*(x-t)/(x+t)),b=top/L
 const frac=Number(top%L)/Number(L)
 const mulx=-4*ln*Number(x)/qnum
 const half=Number(x)/(2*Bnum),h0=Number(x*x-4n*B*y)/(4*Bnum)
 let h=mod((b-1n)*inv,q)
 for(let e=-1;e<=1;e++,h=(h+inv)%q){
  lookup(h,e,frac,mulx,half,h0)
  lookup(h-q,e,frac,mulx,half,h0)
 }
 if(cnt[1]%5000000===0)trace(["high",cnt.slice(0,6),new Date()-start])
}
function high(P,x,y){
 if(P===B){match(x,y);return}
 P*=3n
 for(let a of [3n*x,3n*x+1n])for(let b of [3n*y+1n,3n*y+2n]){
  if(a*a<=4n*P*(b+1n)&&(2n*a+1n)**2n>=8n*P*(2n*b+1n))high(P,a,b)
 }
}
high(1n,1n,0n)
cnt[6]=candidates.size
trace(["replay",cnt,new Date()-start])
walk2=true;id=0;visitLow()
if(id!==2*cnt[0])throw Error("replay")
return [cnt,String(q),String(64n*J*q/5n-6n),new Date()-start]
}
console.log(paired(37n,11n,50n,110000))
console.log(paired(41n,12n,63n,420000))
console.log(paired(52n,13n,72n,13200000))

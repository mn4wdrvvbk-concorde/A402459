const A = [13,757,109,433,8209], B = [7,19,37,19441,19927];
function requireTrue(b) { if (!b) throw Error("check failed"); }
for (let p of A.concat(B))
  for (let j=2; j*j<=p; j++) requireTrue(p%j!==0);
const prod = a => a.reduce((x,y)=>x*y,1);
requireTrue(2*prod(A)+1===3**27 && 4*prod(B)-1===3**27);
function roots(u) {
  const out = new Set();
  for(let g=1;g<243;g+=3)
    if((8*g*(u+g)-1)%243===0) out.add(g%81);
  return [...out];
}
const gs=[20,142,412].map(roots);
function sq(r,p) {
  for(let x=1;x<p;x++) if((x*x-r)%p===0) return true;
  return false;
}
function opts(F,r) {
  let a=[1];
  for(let p of F) if(p>757 || sq(r,p))
    a=[...new Set(a.concat(a.map(x=>x*p%81)))];
  return a;
}
function admissible(k) {
  const ok = x => x%8===1 || x%8===7;
  for(let i=3;i*i<=k;i+=2)
    if(k%i===0 && (!ok(i)||!ok(k/i))) return false;
  return true;
}
let classes=new Set(), minima={};
for(let k=1;k<=30337;k+=8) {
  if(!admissible(k))continue;
  const X=opts(A,-2*k),Y=opts(B,-k);
  for(let g of gs.flat())for(let v of X)for(let d of Y)
    if((2*g*v+d)%81===0 && (2*d*d-(v-2*d)**2-k)%81===0)
      minima[g+"-"+k%81] ??= k;
}
for(let g of gs.flat())for(let v of opts(A,1))for(let d of opts(B,1))
  if((2*g*v+d)%81===0)
    classes.add(g+"-"+((2*d*d-(v-2*d)**2)%81+81)%81);
console.log(gs,[...classes].sort(),minima);
const N=5000000;
const good=new Uint8Array(N).fill(1);
for(let f=3;f<N;f+=2) if(f%8===3||f%8===5)
  for(let k=f;k<N;k+=f)good[k]=0;
const primes=A.concat(B);
let filters=primes.map(p=>{
  const z=new Uint8Array(p);
  for(let a=1;a<p;a++)z[a*a%p]=1;
  return z;
});
function minimum(mask,r,sign=1){ if(sign<0)r=729-r;
  for(let k=r;k<N;k+=729){
    if(k%8!==(sign===1?1:7)||!good[k])continue;
    if(primes.every((p,i)=>!(mask>>i&1)||
      filters[i][(p-sign*(i<5?2:1)*k%p)%p]))return k;
  }
  return N;
}
function pair(mask){
  let v=1,d=1;
  for(let i=0;i<10;i++)if(mask>>i&1){
    if(i<5)v=v*A[i]%81;
    else d=d*B[i-5]%81;
  }
  let g=0;
  while((2*g*v+d)%81)g++;
  let s=((2*d*d-(v-2*d)**2)%81+81)%81;
  return [g,s];
}
let rows=[];
for(let m=0;m<1024;m++){
  let [g,s]=pair(m), [h,r]=pair(1023-m);
  if(g!==34&&g!==79)continue;
  const u=g===34?142:412;
  if((u+g+h)%81!==0||(2*u*u-1-r*s)%81!==0)continue;
  for(let a=s;a<729;a+=81)for(let b=r;b<729;b+=81){
    if((a*b-2*u*u+1)%729)continue;
    let S=minimum(m,a), R=minimum(1023-m,b);
    let NS=minimum(m,a,-1), NR=minimum(1023-m,b,-1);
    rows.push([u,s,r,S,R,m,NS,NR]);
  }
}
for(let u of [142,412]){
 const rs=rows.filter(v=>v[0]===u);
 const best=f=>Math.min(...rs.map(f));
 console.log(u,rs.length,best(v=>v[3]*v[4]),best(v=>Math.min(v[3]*v[7],v[4]*v[6])),best(v=>Math.min(v[3],v[4],v[6],v[7])));
}

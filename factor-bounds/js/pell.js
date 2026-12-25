const F=[13,757,109,433,8209,7,19,37,19441,19927];
const mod=(a,p)=>(a%p+p)%p,gcd=(a,b)=>b?gcd(b,a%b):a;
function assert(ok){if(!ok)throw Error('check failed')}
const back=(x,y,p)=>[mod(3*x-4*y,p),mod(3*y-2*x,p)];
let unit=[1,0];
for(let j=1;j<=108;j++){
 unit=back(...unit,81);
 assert((unit[0]===1&&unit[1]===0)===(j===108));
}
const lines=[],T=F.map((p,i)=>{
 let inv=[0,1],tab=[];
 for(let a=2;a<p;a++)inv[a]=mod(-Math.floor(p/a)*inv[p%a],p);
 function key(x,y){return y?x*inv[y]%p:p}
 let x=i<5?p-2:1,y=i<5?1:0,L=0;
 while(tab[key(x,y)]===undefined){
  if(p===433)lines.push(key(x,y));
  tab[key(x,y)]=L++;
  [x,y]=back(x,y,p);
 }
 assert(tab[key(x,y)]===0);
 return {L,g:gcd(108,L),rank:(x,y)=>tab[key(mod(x,p),mod(y,p))]};
});
assert(lines.length===108&&162*286%433===1);
let W={};
for(let m=0;m<1024;m++){
 let a=1,v=1,d=1;
 for(let i=0;i<5;i++){
  if(m>>i&1)v=v*F[i]%81;else a=a*F[i]%81;
  if(m>>(i+5)&1)d=d*F[i+5]%81;
 }
 let g=a*d%81;if(![34,67,76,79].includes(g))continue;
 let N=m===990?31000000000:(m&8)?2000000000:72000000;
 let D=Math.floor(Math.sqrt(N)),X=Math.floor(Math.sqrt(2*N));
 assert((D+1)**2>N&&(X+1)**2>2*N);
 let x=mod(v-2*d,81),s=mod(2*d*d-x*x,81);
 let C=T.filter((_,i)=>m>>i&1).sort((a,b)=>b.g-a.g);
 let best=new Float64Array(1458).fill(N),e=[];
 W[m]={g,s,best};
 for(let j=0;j<108;j++){
  for(let y=-D+mod(d+81*(1-d%2)+D,162);y<=D;y+=162){
   let z0=-X+mod(x+81*(1-x%2)+X,162),step=162;
   if(m&8){
    if(lines[j]===433){if(y%433)continue}
    else{z0+=162*mod((lines[j]*y-z0)*286,433);step*=433}
   }
   run:for(let z=z0;z<=X;z+=step){
    if(Math.abs(z)>Math.abs(y)&&Math.abs(z)<2*Math.abs(y))continue;
    let k=2*y*y-z*z,b=mod(k,729)+(k<0?729:0);
    if(Math.abs(k)>=best[b])continue;
    for(let i=0;i<C.length;i++){
     let r=C[i].rank(z,y);if(r===undefined||(r-j)%C[i].g)continue run;
     for(let l=0;l<i;l++)if((r-e[l])%gcd(C[i].L,C[l].L))continue run;
     e[i]=r;
    }
    if(gcd(Math.abs(z),Math.abs(y))===1)best[b]=Math.abs(k);
   }
  }
  [x,d]=back(x,d,81);
 }
}
for(let u of [142,412]){
 let out=[10n**24n,10n**24n,10n**24n],count=0;
 for(let m=0;m<1024;m++)if(W[m]?.g===(u===142?34:79)){
  let l=W[m],r=W[1023-m];
  assert((l.g+r.g+u)%81===0);
  for(let i=l.s;i<729;i+=81)for(let j=r.s;j<729;j+=81)if((i*j-2*u*u+1)%729===0){
   count++;
   let mul=(a,b)=>BigInt(l.best[a])*BigInt(r.best[b]);
   let vals=[mul(i,j),mul(i,j+729),mul(i+729,j)];
   out=out.map((x,t)=>x<vals[t]?x:vals[t]);
  }
 }
 assert(count===(u===142?396:180)&&out.every(x=>x>3000000000000n));
 console.log(u,count,...out.map(String));
}

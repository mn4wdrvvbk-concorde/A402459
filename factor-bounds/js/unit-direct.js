function unitCheck(K=60,end=86){
 const pow=[1n], counts=Array(end+1).fill(0);
 for(let i=1;i<=end;i++)pow.push(pow[i-1]*3n);
 const M=pow[end];
 const mul=([a,b],[c,d])=>[(a*c+2n*b*d)%M,(a*d+b*c)%M];
 const E=[[17n,12n]];
 for(let i=1;i<K;i++) E.push(mul(mul(E[i-1],E[i-1]),E[i-1]));
 let best=2,last="";
 function lift(k,u,[d,b]){
   const v=d+b,q=pow[k],R=d*d-2n*v*v-4n*d*v*u;
   if(R%q!==0n)throw Error('precision');
   const U=u+q*((R/q%3n+3n)%3n);
   return (2n*U-1n)/q%3n===2n||U*U/q%3n===0n?null:U;
 }
 function finish(k,t,u,z){
   while(k<end){
     u=lift(k,u,z);
     if(u===null)return;
     counts[++k]++;
     if(k>best){best=k;last=String(t)}
   }
   throw Error('survivor '+t)
 }
 function visit(k,t,u,z){
   counts[k]++;
   if(k===K){
     finish(k,t,u,z);
     const [a,b]=E[k-2];
     finish(k,t-pow[k-2],u,mul(z,[a,-b]));
     return
   }
   for(let i=0;i<3;i++){
     if(i)z=mul(z,E[k-2]);
     const U=lift(k,u,z);
     if(U!==null)visit(k+1,t+BigInt(i)*pow[k-2],U,z);
   }
 }
 visit(2,0n,2n,[1n,0n]);
 return [counts.slice(K-5,K+1),best,counts[best],last,String(12n*pow[K-2]-6n)]
}
console.log(unitCheck());

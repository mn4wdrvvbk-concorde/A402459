function gap(d,t){
  const B=3n**BigInt(d);
  let count=0,parity=0,kept=0,maxDepth=0;
  const bad=[];
  for(let f=3;f<250;f+=2)if(f%8===3||f%8===5)bad.push(BigInt(f));
  function walk(j,z,u){
    if(j<d){
      for(const v of [u,u+z,u+2n*z])
        if((2n*v-1n)/z%3n!==2n && v*v/z%3n!==0n)walk(j+1,3n*z,v);
      return;
    }
    count++;
    const H=2n*z+1n-2n*(u*u%z);
    if(H>B||H%8n!==7n)return;
    parity++;
    if(bad.some(f=>H%f===0n))return;
    kept++;
    while(j<t){
      const lifts=[u,u+z,u+2n*z].filter(v=>(2n*v*v+H-1n)%(3n*z)===0n);
      if(lifts.length!==1)throw Error('root');
      u=lifts[0];
      if((2n*u-1n)/z%3n===2n)break;
      j++;z*=3n;
    }
    maxDepth=Math.max(maxDepth,j);
    if(j===t)throw Error('survivor '+H);
  }
  for(const u of [142n,412n])walk(6,729n,u);
  return [d,t,count,parity,kept,maxDepth];
}
for(const [d,t] of [[40,60],[55,89],[65,100]])console.log(gap(d,t));

function verify(weights,lambda=1414){
  let states=[1,2],sum=0n
  for(let r=1;r<weights.length;r++){
    const q=3**r
    let next=[],stats=[0,0,0,0],C=0
    const a=new Float64Array(q),b=new Float64Array(q)
    for(const z of states)for(let s=z;s<3*q;s+=q){
      const S=BigInt(s)
      if((2n*S-1n)/BigInt(q)%3n===2n||S*S/BigInt(q)%3n===0n)continue
      const k=weights[r]?.[s]
      stats[0]++
      if(!k){next.push(s);continue}
      a.fill(1)
      for(let t=1;t<=k;t++){
        for(let c=0;c<q;c++){
          let best=0
          for(let d=c;d<3*q;d+=q){
            let h=0
            if(d%3!==2)h+=a[Math.floor(d/3)]
            if((d+s)%3!==2)h+=a[Math.floor((d+s)/3)%q]
            if(h>best)best=h
          }
          b[c]=best
        }
        let M=0;if(k>53||r+1+k>63)throw Error("depth");if(t===k)for(let c=0;c<q;c++){
          if(1000*b[c]>lambda*a[c]||b[c]>6e12)throw Error([r,s,t,c])
          M=Math.max(M,b[c]);C=Math.max(C,M)
        }
        if(t===k)sum+=(BigInt(M)*1000n**BigInt(r+1+k)*1000000n/BigInt(lambda)**BigInt(r+1+k))+1n
        a.set(b)
      }
      stats[1]++
    }
    states=next
    stats[2]=next.length;stats[3]=C
    if(weights[r])console.log(r,stats)
  }
  if(states.length)throw Error('missing '+states)
  return String(sum)
}
const upper=verify([null,null,null,null,null,null,null,null,{"3445":30,"10006":27,"10978":31,"11075":36},{"412":32,"11464":34,"13262":27,"13534":53,"13651":29,"32945":29,"33334":40,"39506":28},{"3785":26,"3787":32,"33217":30,"121883":25},{"99893":37},{"808481":34,"1182458":39},{},{"9698636":37}])
if(upper!=='916748')throw Error(upper)
console.log('Upper bound in millionths:',upper)

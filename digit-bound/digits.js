function plain(d){
const cnt=Array(d+1).fill(0),win=[];
function loop(j,q,u){
 cnt[j]++;
 if(u>=q/3n&&!(u*u).toString(3).includes("0"))win.push([j,String(u),(u*u).toString(3).length])
 if(j===d)return
 for(let v=u;v<3n*q;v+=q)if((2n*v-1n)/q%3n!==2n&&v*v/q%3n!==0n)loop(j+1,3n*q,v);
}
loop(1,3n,1n);loop(1,3n,2n);
return [cnt.slice(1),[...new Set(win.map(a=>a.slice(1).join(',')))]]
}
const trace = ()=>{}
function ternary(seeds,h=30,d=50,first=64){
 if(h>30||d<h||first<d+12)throw Error('precision')
 const start=new Date(),limit=3**h,F=3**12,V=3n**BigInt(d),B=BigInt(limit)
 const good=new Uint8Array(F),cnt=Array(h+1).fill(0),win=[],passes=Array(h+1).fill(0)
 for(let r=F/3;r<F;r++){
   const l=Math.floor(r*r/(3*F)),u=Math.floor((r+1)*(r+1)/(3*F))
   for(let z=l;z<=u;z++){
    const t=z.toString(3)
    if(t.length>=10&&!t.includes("0"))good[r]=1
   }
 }
 let low
 function more(t,k,p,x,y,a,b){
   cnt[t]++
   if(t+d>=first&&good[Math.floor(k/(p/F))]){
    passes[t]++
    let u=low+V*BigInt(k)
    if(!(u*u).toString(3).includes("0"))win.push([t+d,String(u),(u*u).toString(3).length])
   }
   if(t===h){if(cnt[t]%250000000===0)trace(['leaves',cnt[t],new Date()-start]);return}
   const f=(2-x%3)*2%3,g=(3-y%3)*(b%3)%3
   let i=3-f-g
   if(f===g){
     let z=(f+1)%3
     more(t+1,k+p*z,3*p,Math.floor((x+a*z)/3),Math.floor((y+b*z)/3),a,b)
     i=3-f-z
   }
   more(t+1,k+p*i,3*p,Math.floor((x+a*i)/3),Math.floor((y+b*i)/3),a,b)
 }
 function walk(j,q,u){
   if(j===d){
    low=u
    more(0,0,1,Number((2n*u-1n)/q),Number(u*u/q%B),2,Number(2n*u%B))
    return
   }
   for(let v=u;v<3n*q;v+=q)if((2n*v-1n)/q%3n!==2n&&v*v/q%3n!==0n)walk(j+1,3n*q,v)
 }
 for(let r of seeds){walk(6,729n,r);trace([Number(r),cnt[h],win.slice(),new Date()-start])}
 return [cnt.slice(first-d),passes.slice(first-d),win,new Date()-start]
}

const [short,hits]=plain(44)
const values=hits.map(s=>Number(s.split(',')[0])).sort((a,b)=>a-b)
if(String(values)!=='1,2,5,7,20,43,140,412,3785,3787')throw Error(values)
const seeds=[]
for(let u=1n;u<729n;u++)if(!((2n*u-1n)%729n).toString(3).includes("2")&&!(u*u%729n).toString(3).padStart(6,'0').includes("0"))seeds.push(u)
const [long,passes,extra]=ternary(seeds,30,33,45)
if(extra.length||long.at(-1)!==51985586)throw Error("unexpected result")
const counts=short.concat(long)
for(let m=5;m<=62;m++)if(BigInt(counts[m-1])*500n**BigInt(m)>707n**BigInt(m))throw Error(m)
for(let v of values){
 const u=BigInt(v),n=(u*u).toString(3).length,T=3n**BigInt(n)
 const x2=(T-u)**2n-(T*T-1n)/2n
 let x=0n,y=T
 while(y-x>1n){let t=(x+y)/2n;if(t*t<=x2)x=t;else y=t}
 if(x*x===x2&&x>0n&&x2.toString(3).length===2*n)throw Error(v)
 console.log(v,n,String(x2),String(x))
}
console.log("N1..N63",counts.join(" "))

function tops(H){
 let v=[1n,3n,4n],D=3n
 for(let j=1;j<=H;j++,D*=3n){
 let w=[]
 for(let a of v){
   if(a+1n<=2n*D/3n||a>=2n*D)continue
   let lo=a*a/(4n*D),hi=(a+1n)**2n/(4n*D)
   let ok=false
   for(let z=lo;z<=hi;z++)if(!z.toString(3).includes("0")||!z){ok=true;break}
   if(ok){if(j===H)w.push(a);else w.push(3n*a,3n*a+1n)}
 }
 v=w
 }
 return [0n,1n].map(c=>v.filter(a=>a%2n===c).map(a=>Number(a/2n)))
}
function meet(m,seeds=null){
 const start=new Date(),L=m-26,d=Math.max(L-30,Math.ceil(L/2)),h=L-d
 if(L<26||h>30)throw Error('precision')
 const Q=3n**BigInt(L),V=3n**BigInt(d),H=3n**26n,B=3n**BigInt(h)
 const p=3**10,g=3**13,r=3**8,tops2=tops(26)
 const ok=new Uint8Array(r),good=[]
 for(let i=0;i<p;i++)if(!i.toString(3).includes('0')){
  if(i>=p/3)good.push(i)
  if(i>=r/3&&i<r)ok[i]=1
 }
 function prep(u,ks){
  const pos=new Uint32Array(p+1),ind=new Uint16Array(ks.length*good.length)
  const low=ks.map(k=>k%g),high=ks.map(k=>Math.floor(k/g))
  const shift=ks.map(k=>p-Number(2n*u*BigInt(k)%BigInt(p)))
  for(let a of shift)for(let y of good)pos[(a+y)%p]++
  for(let i=1;i<=p;i++)pos[i]+=pos[i-1]
  for(let j=0;j<ks.length;j++)for(let y of good)ind[--pos[(shift[j]+y)%p]]=j
  return {pos,ind,ks,low,high}
 }
 let cnt=[0,0,0],wins=[],tables,base
 function combine(k){
   cnt[0]++
   const v=base+V*BigInt(k),x=Number((2n*v-1n)/Q)
   const {pos,ind,ks,low,high}=tables[x]
   const c=Number(v*v/Q%H),s=Number(2n*v%H),a=s%g,b=Math.floor(s/g),e=c%p
   cnt[1]+=pos[e+1]-pos[e]
   for(let z=pos[e];z<pos[e+1];z++){
    const i=ind[z],l=low[i]
    const w=Math.floor((c+a*l+((a*high[i]+b*l)%g)*g)/p)
    if(!ok[w%r]||!ok[Math.floor(w/r)%r])continue
    cnt[2]++
    let u=v+Q*BigInt(ks[i])
    if(!(u*u).toString(3).includes('0'))wins.push(String(u))
   }
 }
 function more(t,k,P,x,y,b){
   if(t===h){combine(k);return}
   const f=(2-x%3)*2%3,g0=(3-y%3)*(b%3)%3
   for(let i=0;i<3;i++)if(i!==f&&i!==g0)
    more(t+1,k+P*i,3*P,Math.floor((x+2*i)/3),Math.floor((y+b*i)/3),b)
 }
 function walk(j,q,u){
   if(j===6&&seeds&&!seeds.includes(Number(u)))return
   if(j===10)tables=tops2.map(ks=>prep(u,ks))
   if(j===d){
    base=u
    more(0,0,1,Number((2n*u-1n)/q),Number(u*u/q%B),Number(2n*u%B))
    return
   }
   for(let v=u;v<3n*q;v+=q)if((2n*v-1n)/q%3n!==2n&&v*v/q%3n!==0n)walk(j+1,3n*q,v)
 }
 walk(1,3n,1n);walk(1,3n,2n)
 return [m,cnt,wins,new Date()-start]
}

const expected=[[63, 29327, 883251, 1364], [64, 39153, 1176239, 1746], [65, 52244, 1569505, 2441], [66, 69598, 2090450, 3206], [67, 92814, 2789065, 4284], [68, 123786, 3713641, 5669], [69, 165082, 4958824, 7642], [70, 219983, 6609269, 10041], [71, 293187, 8813560, 13366], [72, 391059, 11753070, 17830], [73, 521458, 15667878, 23805], [74, 695293, 20885758, 31810], [75, 926791, 27855287, 42554], [76, 1235559, 37132215, 56831], [77, 1647435, 49510937, 75490], [78, 2196163, 66014770, 100354], [79, 2928315, 88017741, 134417], [80, 3904201, 117338501, 179216], [81, 5205271, 156443827, 237341], [82, 6940414, 208566217, 317699], [83, 9254312, 278089260, 423264], [84, 12340364, 370841090, 565074], [85, 16453468, 494495028, 751208], [86, 21933980, 659264900, 1004638], [87, 29245779, 879049283, 1336583], [88, 38994666, 1171989866, 1783201], [89, 51985586, 1562679459, 2377389]]
for(const [m,...counts] of expected){
 if(process.argv.length>2&&!process.argv.slice(2).includes(String(m)))continue
 const [,actual,hits]=meet(m)
 if(String(counts)!==String(actual)||hits.length)throw Error([m,actual,hits])
 console.log(m,...actual,hits.length)
}

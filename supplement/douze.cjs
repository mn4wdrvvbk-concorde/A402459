// node douze.cjs [families720.txt]
"use strict"
const codes = [
  "BQDFBQjFBAtFBAjGBQLHBAzIBADLBAtNBg1FBQ1RLYjELQKGBI5UBAEWLYLJNAjKDRyEBgUUXCJH1ABOrE9F",
  "lYEABI0FBIMGBQaGBYAHBADJBAoJBYMKBYNKBQCLBQELLA5ETYyETQrFfYrGBA8ZRILITAYITARJLAzN1IwEVaJGBgQY",
  "BYlEBQoIBQ0JBA5JBItKBYqKBYBLpYJELAjOdYbIlB9GrRLGLAmKdAiOJJMILgDJXQaS",
  "BIkEBQ0EBANFBYJFBA0FBYsIBQxJBABKBIcRLQpFNQBGBYcUBIsVTAxETAzGXQ0ElQwFpAREBgURlIaIlYiOtKjF3TzG",
  "DBBABYaEBI1EBA5EBA6IBIhMBQ5OBQgRRI4FRQDGBY9aBoyENAMNlYMLBo6JNAzQnaIG",
  "BAJEBY9EBIaFBQ8FBQkJBIjNBQcOBQlOBIESBINSBQSSDRlGJJ1GBAQbBIRg",
  "1ICAtRBABIyEBY6EBY6FBQlGBQ6IBIpJBYbNBApNBYBSRAKGXIlFrAdFrIdGrYYGNQhMNYMPTIMMRI2FrQdJXYRSJCCK",
  "BAkEBIgEBQ1GBY0GBIzJBITMBgpKRYDG",
  "zCEABAbFBQxFBY4IBQCKBQcMBQ7MBAKNBQqNBIOKNALEBYFXRYAFPSdGDRTH",
  "BIVEBYtGBQ0IBIRKBYsOBQFTBAAXRYkJTYSHHZKFNYNQ5Z1GBAchdS8GdTkG",
  "BYoGBIhIBACLBgjGBYKQLIUENYjEdYrFlYTEPZdF5JSG",
  "nVFABYjEBYDFBIZFBYpFBYqFBIFGBYNGBQbGBQCHBIUIBYYIBYTKBArKBIRMBYZNBYDRXYbEXAtGBAQTdYIGrIMGXQbK",
  "BAFABIDABILEBIgFBIkFBYMGBY7GBYNJBYgJBQ6KBYCLBgZFLIIFBIAXLAlIdIpFRQxJfIqKJS6GTTiG",
  "BAMEBIDFBIwGBACJBIyJBYDKBQTKBgNEBIIRBQzRBQ-JLQNHBQSPBgjIBYgUBYJVTQYJJR5GTZJFvQsKlZyFdAUO9QNI",
  "BgFABQBFBAJGBIKGBAMSBYiSLYyGBIJWTADHBg8OfQbFHB4EhZEHrQOExZAK",
  "BY7EBQIFBAgFBYQGBYhGBIqKBQLMBI6OBYZQBAmKLQNGLQzGNYVGBgyIBghJRACHLQDKlQzFpAhFBobGfQqQNQON",
  "BYjEBYtEBQ9EBQTFBIZFBYiFBA6IBY5IBIMJBQCKBATMBYlMBY2ELIoELIVGBQqUBYhWRIxGXQMERYIIRA6JJR4JPB5I",
  "BQqEBINFBAbFBYdFBQhFBAiGBQlGBI7GBQLJBQcKBI6KBIbNNAtFdASGBAqYpIbG1YMEJBbEhZtFBLoG",
  "BIiFBAtFBI1FBQrGBI7GBYAHBYCHBQSJBYRHBAKMBAUMBYxNBQ9NBAiOBIIQTQiElAAGrQBFfQyITZjGBYJgVaEHdIRR",
  "BYIEBANFBQdFBYdFBY8FBQDLBYyQBQcWTY8EXYLFdYdFfY1FrAjEBosFBQuUpQbJZZgGBA-ZLYRVfYgQ",
  "BQdGBI8GBAJHBQlJBI6NLQaGdQ8GBgxSfIoJBImUrQLJlJNEDBDN",
  "BAcEBQVFBQbFBAiFBYrFBAKGBYCKBYTKBAyKBAFLBY6ORQyOhZqF_JDGJB7KPJoKTJJKBIYl",
  "BIQEBA9EBY5JBA0NBYZRlQpFvAUEBAodLILR1QNN",
  "BIKEBYtEBQtGBQ6GBYIHBAVJBIxJBIdNBYiNLAQO1QKMJR6N",
  "BQLEBAzEBQ7EBQLFBYQFBALHBIJHBYjIBYNKBYJLBQUMBIkNBQoSNQ5ERQUEXQgFNA4IBg4OBAaYTJjG1YUKTB7JxRLJ",
  "BQaEBAJFBQhFBY0FBI7IBISKBAYKBAILBISMBIjOLQLGBIaUBg8QfAEKBIgdJBhIja4G",
  "BQDFBQbGBYxGBY5GBYpJBAsMLAVGNYqFBQORXQNL1YhGRDjFTL8GrJ5K",
  "BILEBA0EBYbFBA4FBAEGBYDGBY4GBQUIBYbIBAxJBQ6KBQ7KBQbMBIMNBI6OBAbSNA6FBI1UNY6M1IiE7IMGpYBJTZcE",
  "BIUEBQrEBALGBIqGBAxGBYFJBAaNBQAPBQzQBYyRNA7ErIAHBQScLIISBIoi",
  "BAEABIAABIVGBYiGBA7GBY7GBY5KBAgQBQDXTI7FXQwEdYRERYcJrQTGvQRGlJUEnR9ExBrJ",
  "BYkEBIzEBAjFBQqJBQNKBA0OBgbFLQbFNIbFNI5FBIQURYiGfA9EBQTYrA5EfIqKhZSF5ZbEHMZG",
  "BQpEBIAGBAyJBYRNBglEBQrRBYESLIhGRIwERQqGTAKETYCGNY9KdIZJlYhITJ7FlIeF",
  "BYVEBIiEBQlEBQDFBITGBIjIBYJJBQZJBYFKBQrKBQBNBACOBAQOBIqOBAxRBQKWRAFFBgSNlYgFXKBGBcKFrEVE"] 
function moduli(i) {
  const s = codes[i-290], q = []
  const alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
  if (!s || s.length%4) throw Error("missing moduli")
  for (let j=0; j<s.length; j+=4) {
    let n=0
    for (let k=3; k>=0; --k) n=64*n+alphabet.indexOf(s[j+k])
    const v = BigInt(n&511), z=BigInt((n>>9)&7)
    const y = BigInt((n>>12)&7), x=BigInt((n>>15)&31)
    q.push(1n + 2n**BigInt(i+1+(n>>20))*3n**x*5n**y*7n**z*v)
  }
  return q
}

const rebuild = ()=>{
function divisors(x){
 let d=[1n]; for(let p=2n;p*p<=x;p+=(p===2n?1n:2n)) {
 if(x%p)continue;
 let a=d.slice(),v=1n;
 do{x/=p;v*=p;for(let t of a)d.push(t*v)}while(x%p===0n);
 }
 return x===1n?d:d.concat(d.map(t=>t*x))
}
let rows=[],stats={};for(let a=-24;a<=24;a+=2){
 let d=BigInt(a+24), A=3n**d, b=3n*A-3n**24n;
 let C=(b>0n?b:-b)/2n;
 let num=0;
 for(let u of divisors(C)){
 let v=C/u;if(u>v||(u+v)%2n)continue;
 let x=(v-(b>0n?u:-u))/2n,t=x*x-A;
 if(t<11n)continue;
 let z=t.toString(3);if(z.length>49)continue;
 let digits=Array.from(z,Number).reverse(),s=digits.reduce((r,j)=>r+j,0);
 if(s>11||s%2==0)continue;
 let seen=new Set();function go(c,s,h){
 if(s>11)return;
 let k=c.join(',');if(seen.has(k))return;seen.add(k);
 if(s===11){let r=[a];c.forEach((v,i)=>{for(let j=0;j<v;j++)r.push(i-24)}); if(r.slice(1).some(v=>v%2===0)){rows.push(r);num++}return;}
 for(let i=1;i<c.length;i++)if(c[i]){c[i]--;c[i-1]+=3;go(c,s+2);c[i-1]-=3;c[i]++}
 }
 go(digits,s);
 }
 stats[a]=num;
}
rows.sort((x,y)=>{for(let i=0;i<12;i++)if(x[i]!=y[i])return x[i]-y[i];return 0});
return {rows,stats}
}
const roots = rebuild().rows
if (roots.length !== 262) throw Error("wrong root count")
const raw = roots.map(r => r.join(" ")).join("\n")+"\n"
const hash = require("node:crypto").createHash("sha256").update(raw).digest("hex")
if (hash !== "d685947add884453d3fb4fbca92d84a3b44f5e3b07d8923881817e359ee148be")
  throw Error("table mismatch")
if (process.argv[2]) {
  const data = require("node:fs").readFileSync(process.argv[2],"utf8")
  const rows = data.trim().split(/\r?\n/).map(s => s.trim().split(/\s+/).map(Number))
  const key = r => r.map(a => a.join(" ")).sort().join("\n")
  if (key(rows) !== key(roots)) throw Error("different input rows")
}
const jac = (a,n)=>{
if(a<0n)a=-a;
if(a>n)a%=n;
if(!a)return 0;
let s=1;
while(a>9007199254740991n){
  let r=Number(a&255n);
  let u=r?31-Math.clz32(r&-r):8;
  if(u&1){let l=Number(n&7n);if(l===3||l===5)s=-s}
  if(u)a>>=BigInt(u);
  if(!r)continue;
  if((a&n&2n)!==0n)s=-s;
  [a,n]=[n%a,a];
}
if(!a)return 0;
while((a&1n)==0n){a>>=1n;let l=Number(n&7n);if(l===3||l===5)s=-s}
if((a&n&2n)!==0n)s=-s;
let x=Number(n%a),y=Number(a);
while(x){
  let k=(x|0)?31-Math.clz32(x&-x):32;
  if((k&1)&&((y&7)==3||(y&7)==5))s=-s;
  x/=2**k;
  if(k===32)continue;
  if(x&y&2)s=-s;
  [x,y]=[y%x,x];
}
return y===1?s:0;
}
const lift = (i,start,carry,activate,qs,roots,jac)=>{
const d=(1n<<BigInt(start))*908187478246715625n, step=2**(i-start)
if(!Number.isSafeInteger(step))throw Error("step");
function pow(a,e,q){let t=1n;for(let b of e.toString(2)){t=t*t%q;if(b==='1')t=t*a%q}return t}
let mm=qs.map(BigInt),aux=mm.map(q=>{let z=pow(3n,d,q);
 if(q%8n!==1n||pow(z,BigInt(step),q)!==q-1n)throw Error('wrong unit');
 return new Map([[0,1n],[1,z]]);
});
let tables=roots.map(r=>{let h=Math.max(0,Math.ceil(-Math.min(...r)/2)*2);return [r.map(e=>3n**BigInt(h+e)),3n**BigInt(h)]})
let out=[],count=0,passed=0,lookups=0;
let cache=mm.map(()=>new Map())
function evalLow(t,j){
 let a=t<0n?-t:t,N=Number(a);if(!Number.isSafeInteger(N))throw Error("range")
 let m=cache[j];
 if(m.has(N))return m.get(N);
 let s=jac(a,mm[j]);if(m.size<200000)m.set(N,s);return s;
}
let cached=mm.map(()=>new Map()),patterns=new Map()
function jsym(a,j,q) {
 if(j>4)return jac(a,q);
 a=a<0n?-a:a;
 let m=cached[j];
 let f=m.get(a);
 if(f!==undefined)return f;
 f=jac(a,q);
 if(m.size<50000)m.set(a,f);
 return f;
}
function visit(row,isroot){
 let id=row[0],r=roots[id],v=row.slice(1),[c,H]=tables[id]
 let mask=0;for(let j=2;j<12;j++)if(r[j]===r[j-1]&&v[j]===v[j-1])mask+=1<<j
 if(!patterns.has(mask)){let a=[];for(let bits=0;bits<4096;bits++)if(!(mask&(bits<<1)&~bits))a.push(bits);patterns.set(mask,a)}
 let operands=[],masks=patterns.get(mask);
 for(let bits of masks){
   if(isroot&&!bits){passed++;continue}
   count++;
   let ok=true
   for(let j=0;j<mm.length;j++){
     let q=mm[j]
     if(!operands[j]){
       let h=aux[j],b=isroot?c:v.map((k,x)=>{if(!h.has(k))h.set(k,pow(h.get(1),BigInt(k),q));return c[x]*h.get(k)%q});
       operands[j]=b;
     }
     let b=operands[j],a=(bits&1)?-b[0]:b[0],x=a;
     for(let l=1;l<12;l++)if(bits&(1<<l))x-=b[l];else x+=b[l];
     let y=2n*x+3n*a-H;
     lookups++;
     if(isroot?evalLow(x,j)===-1||evalLow(y,j)===-1:jsym(x,j,q)===-1||jsym(y,j,q)===-1){ok=false;break}
   }
   if(ok){
      let t=v.map((k,j)=>k+step*((bits>>j)&1));for(let j=1;j<12;){
       let l=j+1;while(l<12&&r[l]===r[j])l++;
       if(l-j>1)t.splice(j,l-j,...t.slice(j,l).sort((a,b)=>a-b));j=l;
      }
      out.push([id,...t]);
   }
 }
}
if(activate)for(let id=0;id<roots.length;id++)visit([id,...Array(12).fill(0)],true)
for(let row of carry)visit(row,false);
return {i,count,lookups,passed,out}
}

function verify(start,end) {
  let carry = []
  for (let i=start; i<=322; ++i) {
    const r=lift(i,start,carry,i<end,moduli(i),roots,jac)
    carry=r.out
    console.log(start,i,r.count,carry.length)
    if (i===start && r.count!==193866) throw Error("direction count")
    if (i+1>=end && !carry.length) return
  }
  throw Error("unresolved")
}
verify(290,295)
verify(295,304)
verify(304,312)
verify(312,320)

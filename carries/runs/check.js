"use strict";
// A402459, two nonempty runs of ones and odd length. No dependencies.
// Each test uses the odd-length conditions and the two square identities
// in README.md. All remainders in the tables have nonnegative arguments.
const cap = 2000000, M = 5040;
const powers = [], composite = new Uint8Array(cap + 1);
for (let p = 2; p <= cap; ++p) if (!composite[p]) {
  for (let i = p*p; i <= cap; i += p) composite[i] = 1;
  if (p === 3) continue;
  for (let q = p; q <= cap; q *= p) powers.push([p,q]);
}
function pow3(e,q) {
  let a = 1, b = 3;
  while (e) {
    if (e%2) a = a*b%q;
    b = b*b%q;
    e = Math.floor(e/2);
  }
  return a;
}
const cache = new Map();
function tests(N, old) {
  const best = new Map();
  const limit = N <= M*193 ? 500000 : cap;
  for (const [p,q] of powers) if (q<=limit && pow3(N,q)===1) best.set(p,q);
  const out = [];
  for (const q of best.values()) {
    if (old && pow3(old,q)===1) continue;
    if (!cache.has(q)) {
      let d = 1, z = 3%q;
      while (z!==1) { z = z*3%q; ++d; }
      const P = new Uint32Array(d), Q = new Uint8Array(q);
      P[0] = 1;
      for (let i = 1; i < d; ++i) P[i] = P[i-1]*3%q;
      for (let i = 0; i < q; ++i) Q[(2*i*i)%q] = 1;
      cache.set(q,{q,d,P,Q});
    }
    const test=cache.get(q);
    if (N%test.d!==0) throw Error("nonperiodic test");
    out.push(test);
  }
  return out.sort((x,y)=>x.d-y.d);
}
function first({q,d,P,Q},a,b,c) {
  return Q[(P[(a+b+c)%d]-P[(b+c)%d]+P[c%d]-1+2*q)%q];
}
function second({q,d,P,Q},a,b,c,L,N) {
  return Q[(2*P[L%d]-P[(L+N-a)%d]+P[(L+2*N-a-b)%d]-P[(L+3*N-a-b-c)%d]-1+3*q)%q];
}
function ok(a,b,c,L,N) {
  a%=N; b%=N; c%=N; L%=N;
  return (a===0 && c===0 && (L===1 || L===5)) ||
    (a===0 && c===2 && ((b===N-1 && (L===3 || L===N-1)) || (b===3 && L===3))) ||
    (a===2 && c===2 && b===N-1 && L===1);
}
function base() {
  let old=1, rows=[[0,0,0,0]];
  for (const [N,count] of [[4,4],[12,25],[24,94],[72,578],[360,562],[720,1110],[1440,4875],[10080,15152]]) {
    if (N%old!==0) throw Error("non-nested periods");
    const F=tests(N,old===1?0:old), next=[];
    for (const [u,v,w,h] of rows)
      for (let a=u;a<N;a+=old) for (let c=w;c<N;c+=old)
        B: for (let b=v;b<N;b+=old) {
          if ((a+b+c)%2===0) continue;
          for (const t of F) if (!first(t,a,b,c)) continue B;
          H: for (let L=h;L<N;L+=old) {
            if (L%2===0) continue;
            for (const t of F) if (!second(t,a,b,c,L,N)) continue H;
            next.push([a,b,c,L]);
          }
        }
    rows=next; old=N;
    console.log("base", N, rows.length);
    if (rows.length!==count) throw Error("unexpected base count "+N);
  }
  if (old%M!==0) throw Error("cannot project");
  for (const r of rows) if (!ok(...r,M)) throw Error("base "+r);
}
function gcd(a,b){while (b) [a,b]=[b,a%b]; return a;}
function lift(k) {
  cache.clear();
  const N=M*k, F=tests(N,M);
  let excess=0;
  function verify(a,b,c,h) {
    H: for (let L=h; L<N; L+=M) {
      if (ok(a,b,c,L,N)) continue;
      for (const t of F) if (!second(t,a,b,c,L,N)) continue H;
      excess++;
    }
  }
  // With a=c=0 modulo N both tests are independent of b.
  verify(0,1,0,1); verify(0,1,0,5);
  for (let a=0;a<N;a+=M) for (let c=0;c<N;c+=M) if (a||c) {
    let bs=[1], r=2;
    for (const t of F) {
      const nr=r/gcd(r,t.d)*t.d, ns=[];
      if (N%nr!==0) throw Error("bad period");
      for (const h of bs) for (let b=h;b<nr;b+=r)
        if (first(t,a,b,c)) ns.push(b);
      bs=ns; r=nr;
      if (!bs.length) break;
    }
    for (const h of bs) for (let b=h;b<N;b+=r) {
      verify(a,b,c,1); verify(a,b,c,5);
    }
  }
  for (const [u,v,hs] of [[0,M-1,[3,M-1]],[0,3,[3]],[2,M-1,[1]]])
    for (let a=u;a<N;a+=M) for (let c=2;c<N;c+=M)
      B: for (let b=v;b<N;b+=M) {
        for (const t of F) if (!first(t,a,b,c)) continue B;
        for (const h of hs) verify(a,b,c,h);
      }
  console.log("lift",k,F.length,excess);
  return excess===0;
}
base();
let D=BigInt(M);
for(const k of [9,25,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,
    101,103,107,109,113,121,127,131,137,139,149,151,157,163,167,169,173,179,181,191,193,
    211,223,229,233,239,241,251]) {
  if(!lift(k)) throw Error("failed lift "+k);
  // lcm(D,M*k) = D * (k / gcd(D/M,k)).
  const d=gcd(Number((D/BigInt(M))%BigInt(k)),k);
  D*=BigInt(k/d);
}
if (D!==39036078573019325140752850284429148148065149716277940782957096196082141740090055683351991076098682000n) throw Error("unexpected modulus");
console.log("D",String(D),"bound",String(2n*D+3n));

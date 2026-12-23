// node cyclotomie.cjs
"use strict"
const D = 2n**17n * 3n**11n * 5n**8n * 7n**4n
const primes = [2n,3n,5n,7n]
const divs = [1n]
for (const p of primes) {
  const base = divs.slice()
  for (let x = p; D % x === 0n; x *= p)
    for (const d of base) divs.push(x*d)
}
function pow(x, n, q) {
  let r = 1n
  while (n > 0n) {
    if (n % 2n) r = r*x % q
    x = x*x % q
    n /= 2n
  }
  return r
}
const factors = d => primes.filter(p => d % p === 0n)
function order(x, d, q) {
  return pow(x,d,q) === 1n &&
    factors(d).every(p => pow(x,d/p,q) !== 1n)
}
const F = new Map()
let P = 1n, count = 0
for (const v of divs) {
  const q = v+1n
  if (q < 5n || v%2n || pow(3n,v,q) !== 1n) continue
  let a = 2n
  while (a < 60n && a < q && !order(a,v,q)) ++a
  if (a >= q || a >= 60n || pow(3n,D,q*q) === 1n) continue
  let d = v
  for (const p of factors(v))
    while (d%p === 0n && pow(3n,d/p,q) === 1n) d /= p
  F.set(d,(F.get(d) || 1n)*q)
  P *= q
  ++count
}
const small = []
for (let l=2n; l<=139n; ++l)
  if (small.every(p => l%p)) small.push(l)
function oddFactor(d,f) {
  const exps = [d]
  for (const p of factors(d)) exps.push(...exps.map(e => e/p))
  for (const l of small) {
    if (l<11n || pow(3n,d,l) === 1n) continue
    let a = f%l
    for (const e of exps) a = a*(pow(3n,e,l)+l-1n)%l
    if (pow(a,(l-1n)/2n,l) === l-1n) return true
  }
  return false
}
function bad(d) {
  if (d === 1n) return true
  for (const [b,p] of [[1n,2n],[4n,5n],[6n,7n]]) {
    let v=d
    if (v%b) continue
    v /= b
    while (v%p === 0n) v /= p
    if (v === 1n) return true
  }
  return false
}
let B=1n, rows=0
for (const d of divs) {
  if (bad(d)) continue
  const f=F.get(d) || 1n
  if (!oddFactor(d,f)) continue
  let k=1n
  for (; k<=1024n; ++k) {
    const q=d*k+1n
    if (f%q === 0n) continue
    if (small.some(p => p<=113n && p!==q && q%p === 0n)) continue
    if (order(3n,d,q)) break
  }
  B *= d*k+1n
  ++rows
}
if (count!==1703 || rows!==9680 || D*P*B<=19683n*10n**137165n)
  throw Error("Contrôle non concluant")
console.log(count,rows,(D*P*B/19683n).toString().slice(0,20))

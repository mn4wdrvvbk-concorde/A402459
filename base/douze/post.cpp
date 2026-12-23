#include <algorithm>
#include <array>
#include <cassert>
#include <vector>
#include <iostream>
#include <fstream>
#include <set>
#include <sstream>
#include <gmpxx.h>
using namespace std;
using Z=int64_t;using U=uint64_t;
using R=array<int,12>;using H=array<int,6>;
struct Filter{
 int q=0;vector<int> power,rep;
 vector<unsigned char>good;
 mpz_class m;
 vector<mpz_class> P,T;
 Filter(mpz_class M,int n):m(M){
  assert(m>=5&&m%2==1);
  if(m<=20000000){
   q=m.get_si();power.resize(n);rep.resize(n);
   int t=1;
   for(int j=0;j<n;j++){
    power[j]=t;t=t*3%q;
    int h=t-1;rep[j]=(h+(h%2?q:0))/2;
   }
   assert(t==1);
   good.resize(q);
   for(Z i=0;i<q;i++)good[i*i%q]=1;
  }else{
   P.resize(n);T.resize(n);mpz_class t=1;
   for(int i=0;i<n;i++){
    P[i]=t;t=(3*t)%m;
    T[i]=t-1;if(T[i]%2!=0)T[i]+=m;
    T[i]/=2;
   }
   assert(t==1);
  }
 }
 bool pass(const H&a,const H&b)const{
  if(q){
   int u=sum(a)+sum(b);
   return good[u%q]&&good[(u+rep[a[0]])%q];
  }
  mpz_class x=0;
  for(int j:a)x+=P[j];
  for(int j:b)x+=P[j];
  if(mpz_jacobi(x.get_mpz_t(),m.get_mpz_t())<0)return false;
  x+=T[a[0]];
  return mpz_jacobi(x.get_mpz_t(),m.get_mpz_t())>=0;
 }
 int sum(const H&r)const{return power[r[0]]+power[r[1]]+power[r[2]]+power[r[3]]+power[r[4]]+power[r[5]];}
};
vector<H> halves(const R&r,int start,int d,int n){
 vector<H> a;
 H v;
 auto rec=[&](auto &self,int j)->void{
  if(j==6){a.push_back(v);return;}
  int k=start+j;
  int lo=(j>0&&k>1&&r[k]==r[k-1])?v[j-1]:r[k];
  for(int i=lo;i<n;i+=d){v[j]=i;self(self,j+1);}
 };
 rec(rec,0);return a;
}
set<R> run(const set<R>&in,int d,int n,vector<Filter>&f){
 set<R> out;Z pairs=0;
 int K=d==240&&n==720?3:0;
 using Mask=array<U,12>;
 vector<vector<Mask>> masks(K);
 for(int k=0;k<K;k++){
  assert(f[k].q&&f[k].q<=181);
  masks[k].resize(f[k].q);
 }
 for(auto &t:in){
  auto a=halves(t,0,d,n),b=halves(t,6,d,n);
  int w=(b.size()+63)/64;assert(!K||w<=12);
  for(int k=0;k<K;k++){
   auto &h=f[k];
   for(int i=0;i<h.q;i++)masks[k][i].fill(0);
   for(int i=0;i<(int)b.size();i++){
    int u=h.sum(b[i])%h.q;
    for(int j=0;j<h.q;j++){
     if(h.good[u])masks[k][j][i/64]|=U(1)<<(i%64);
     if(++u==h.q)u=0;
    }
   }
  }
  pairs+=a.size()*b.size();
  for(auto &x:a){
   auto visit=[&](const H&y){
    if(t[5]==t[6]&&x[5]>y[0])return;
    for(int k=K;k<(int)f.size();k++)if(!f[k].pass(x,y))return;
    R z;copy(x.begin(),x.end(),z.begin());copy(y.begin(),y.end(),z.begin()+6);
    sort(z.begin()+1,z.end());out.insert(z);
   };
   if(!K){for(auto &y:b)visit(y);continue;}
   const U *l[6];
   for(int k=0;k<3;k++){
    auto &h=f[k];int u=h.sum(x)%h.q;
    l[2*k]=masks[k][u].data();l[2*k+1]=masks[k][(u+h.rep[x[0]])%h.q].data();
   }
   for(int j=0;j<w;j++){
    U bits=~U(0);for(int k=0;k<6;k++)bits&=l[k][j];
    while(bits){visit(b[64*j+__builtin_ctzll(bits)]);bits&=bits-1;}
   }
  }
 }
 cout<<d<<" -> "<<n<<" tests="<<f.size()<<" pairs="<<pairs<<" survivors="<<out.size()<<endl;
 return out;
}
void save(const set<R>&s,int d){
 set<R> signedrows;
 for(auto r:s){
  for(auto &v:r)if(v>d/2)v-=d;
  sort(r.begin()+1,r.end());signedrows.insert(r);
 }
 ofstream o("t"+to_string(d)+".txt");
 for(auto &r:signedrows){for(int i=0;i<12;i++)o<<(i?" ":"")<<r[i];o<<'\n';}
 assert(o);
}
int main(int argc,char**argv){
 int d=atoi(argv[1]);set<R> cur;R t;
 for(int k=2;k<argc;k++){
  ifstream f(argv[k]);assert(f);
  while(f>>t[0]){
   for(int j=1;j<12;j++){f>>t[j];assert(f);}
   for(auto &u:t)u=(u+d)%d;
   sort(t.begin()+1,t.end());cur.insert(t);
  }
 }
 cout<<d<<" input="<<cur.size()<<endl;assert(!cur.empty());
 string line;
 while(getline(cin,line)){
  istringstream s(line);int a,n;mpz_class m;
  s>>a>>n;assert(s&&a==d&&n%d==0);
  vector<Filter> f;while(s>>m)f.emplace_back(m,n);
  cur=run(cur,d,n,f);save(cur,n);d=n;
 }
}

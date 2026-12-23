#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#include <map>
#include <cstdint>
using namespace std;
using Z=int64_t;
constexpr int N=H+2;
using R=array<Z,N>;
Z mpow(Z d,Z q){
 Z a=3,b=1;
 while(d){if(d&1)b=b*a%q;a=a*a%q;d/=2;}
 return b;
}
int jac(Z a,Z b){
 a%=b; if(a<0)a+=b;
 int s=1;
 while(a){
  int j=__builtin_ctzll(a);a>>=j;
  if((j&1)&&(b%8==3||b%8==5))s=-s;
  if(a%4==3&&b%4==3)s=-s;
  Z r=b%a;b=a;a=r;
 }
 return b==1?s:0;
}
struct F{
 int q;
 int tab[N][13],shift[13];
 vector<unsigned char> square;
 F(int v,Z d,int p):q(v){
  assert(5<=v&&v<=2000000000&&v%2&&mpow(d*p,v)==1);
  if(q<=25000000){square.resize(q);for(Z i=0;i<q;i++)square[i*i%q]=1;}
 }
 void prep(const R&t,Z d,int p){
  for(int j=0;j<N;j++)for(int k=0;k<p;k++){
   Z e=(t[j]+(k+p)*d)%(d*p);assert(e>=0);
   Z x=mpow(e,q);
   if(j==0)shift[k]=(x-1)*((q+1)/2)%q;
   tab[j][k]=j==0?x*((q+1)/2)%q:j==1?(q-x)*((q+1)/2)%q:q-x;
  }
 }
 bool pass(const R&k)const{
  Z x=0;for(int j=0;j<N;j++)x+=tab[j][k[j]];
  Z y=x+shift[k[0]];
  if(!square.empty())return square[x%q]&&square[y%q];
  return jac(x,q)>=0&&jac(y,q)>=0;
 }
};
map<pair<Z,int>,vector<int>> mods;
vector<R> roots;
bool attempt(Z d,int p,int depth){
 vector<R> prev=roots;
 for(int h=0;h<depth;h++){
  vector<F> tests;for(int q:mods[{d,p}])tests.emplace_back(q,d,p);
  if(tests.empty())return false;
  vector<R> extra;Z cnt=0,zero=0;
  for(auto&t:prev){
   for(auto&f:tests)f.prep(t,d,p);
   R k{};
   auto rec=[&](auto &self,int j)->void{
    if(j<N){
     int l=j>2&&t[j]==t[j-1]?k[j-1]:0;
     for(int i=l;i<p;i++){k[j]=i;self(self,j+1);}
     return;
    }
    ++cnt;
    for(auto&f:tests)if(!f.pass(k))return;
    if(h==0&&k==R{}){zero++;return;}
    R z=t;for(int i=0;i<N;i++)z[i]+=d*k[i];
    sort(z.begin()+2,z.end());extra.push_back(z);
   };
   rec(rec,0);
  }
  cout<<d<<' '<<p<<" depth "<<h+1<<" visited "<<cnt<<" unchanged "<<zero<<" extra "<<extra.size()<<endl;
  if(extra.empty())return true;
  if(extra.size()>20000)return false;
  if(extra.size()<6)for(auto &u:extra){for(auto x:u)cout<<x<<' ';cout<<endl;}
  prev.swap(extra);d*=p;
 }
 return false;
}
int main(int argc,char**argv){
 for(string fn:{"lift57.in","extra.in","other.in","wide.in"}){
  ifstream f(fn);string l;
  while(getline(f,l)){
   istringstream s(l);Z d;int p,q;
   if(s>>d>>p)while(s>>q)mods[{d,p}].push_back(q);
  }
 }
 ifstream f("h"+to_string(H)+".txt");
 R r;
 while(f>>r[0]){for(int j=1;j<N;++j){f>>r[j];assert(f&&abs(r[j])<=60);}assert(is_sorted(r.begin()+2,r.end()));roots.push_back(r);}
 assert(!roots.empty());
 if(argc>1)return !attempt(stoll(argv[1]),stoi(argv[2]),stoi(argv[3]));
 for(auto [d,p,depth] : vector<tuple<Z,int,int>>{{120,5,1},{600,7,1},{4200,3,3},{12600,3,3},{37800,3,3},{113400,3,3},{340200,3,3},{12600,2,3},{25200,2,3},{50400,2,3},{100800,2,3},{201600,2,3},{403200,2,3},{806400,2,3},{1612800,2,3}}){
   if(!attempt(d,p,depth)){cout<<"blocked "<<d<<' '<<p<<endl;return 1;}
 }
 cout<<"reached 261273600"<<endl;
 return 0;
}

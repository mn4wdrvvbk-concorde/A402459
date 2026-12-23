#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
#include <fstream>
#include <cstdint>
using namespace std;
using Z=int64_t;
using Row=array<int,8>;
using Rows=set<Row>;
Rows project(const Rows &r,int d){
 Rows out;
 for(auto a:r){for(auto &x:a)x=(x%d+d)%d;sort(a.begin()+1,a.end());out.insert(a);}
 return out;
}
Z pow3(Z e,Z q){
 Z x=1,b=3;
 while(e){if(e&1)x=x*b%q;b=b*b%q;e/=2;}
 return x;
}
int jac(int a,int b){
 int s=1;
 a%=b;
 while(a){
  while(!(a&1)){a/=2; if(b%8==3||b%8==5)s=-s;}
  if(a%4==3&&b%4==3)s=-s;
  int r=b%a; b=a; a=r;
 }
 return b==1?s:0;
}
struct Filter {
 int q;
 vector<int> power,rep;
 vector<uint8_t> good;
 Filter(int m,int d):q(m),power(d),rep(d),good(m<=1000000?m:0){
  assert(m>=5&&m%2==1&&pow3(d,m)==1);
  for(int j=0;j<d;j++){
   power[j]=pow3(j,m);
   int t=(3*power[j]-1)%q;
   if(t&1)t+=q;
   rep[j]=t/2;
  }
  if(!good.empty())for(Z i=0;i<q;i++)good[i*i%q]=1;
 }
 bool pass(const Row &b)const{
  int x=0;
  for(int j=0;j<8;j++)x+=power[b[j]];
  if(good.empty())return jac(x,q)>=0 && jac(x+rep[b[0]],q)>=0;
  return good[x%q]&&good[(x+rep[b[0]])%q];
 }
};
Rows run(const Rows&in,int d,int p,const vector<int>&mods){
 Rows out;
 Z tried=0;
 vector<Filter> checks;
 for(auto q:mods)checks.emplace_back(q,d*p);
 for(auto a:in){
  Row k{},b{};
  auto rec=[&](auto &self,int j)->void{
   if(j<8){
    int lo=(j>=2&&a[j]==a[j-1])?k[j-1]:0;
    for(int h=lo;h<p;h++){
      k[j]=h;b[j]=a[j]+d*h;
      if(j==0&&b[j]%2)continue;
      self(self,j+1);
    }
    return;
   }
   if(d==1){
    int even=0,x=0;
    for(auto e:b){even+=!(e%2);x+=pow3(e,8);}
    if(even<2||x%8!=2*b[0]) return;
   }
   tried++;
   for(auto &test:checks)if(!test.pass(b))return;
   Row tmp=b;sort(tmp.begin()+1,tmp.end());out.insert(tmp);
  };
  rec(rec,0);
 }
 cout<<d*p<<" filtered-input="<<tried<<" output="<<out.size()<<" moduli="<<mods.size()<<endl;
 return out;
}
void save(const Rows&r, int d){
 ofstream out("families"+to_string(d)+".txt");
 for(auto b:r){for(auto &i:b)if(i>d/2)i-=d;sort(b.begin()+1,b.end());for(int i=0;i<8;i++)out<<(i?" ":"")<<b[i];out<<endl;}
}
int main(){
 vector<bool> prime(1000001,true);
 for(int i=2;i<=1000;i++)if(prime[i])for(int j=i*i;j<=1000000;j+=i)prime[j]=false;
 Rows cur={Row{}};
 int d=1;
 for(int m:{4,12,24,48,240,720,1440,2880}){
  vector<int> mods;
  for(int i=5;i<=1000000;i+=2)if(prime[i]&&pow3(m,i)==1&&pow3(d,i)!=1)mods.push_back(i);
  if(m==1440){mods.push_back(8194721);mods.push_back(21523361);}
  if(m==2880)mods.push_back(96948097);
  cur=run(cur,d,m/d,mods);d=m;
 }
 d=120;cur=project(cur,d);
 cout<<"projected="<<cur.size()<<endl;
 save(cur,d);
 assert(cur.size()==18);
}

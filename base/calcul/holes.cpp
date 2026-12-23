#include <algorithm>
#include <cassert>
#include <array>
#include <fstream>
#include <iostream>
#include <vector>
#include <cstdint>
#include <set>
using namespace std;
using I=int64_t;
#ifndef H
#define H 5
#endif
constexpr int n=H+2;
using R=array<int,n>;
using Rows=vector<R>;
I pow3(I e,I q){
 I a=3,s=1;
 while(e){if(e&1)s=s*a%q;a=a*a%q;e/=2;}
 return s;
}
int jac(I a,I b){
 a%=b;if(a<0)a+=b;
 int s=1;
 while(a){
  int j=__builtin_ctzll(a);a>>=j;
  if((j&1)&&(b%8==3||b%8==5))s=-s;
  if(a%4==3&&b%4==3)s=-s;
  I r=b%a;b=a;a=r;
 }
 return b==1?s:0;
}
struct Filter{
 int q;
 vector<int> p;
 vector<bool> ok;
 Filter(int m,int d):q(m),p(d),ok(m<=1000000?m:0){
  assert(m>=5&&m%2==1&&pow3(d,m)==1);
  I z=1;for(int &x:p){x=z;z=z*3%m;}
  if(!ok.empty())for(I i=0;i<q;i++)ok[2*i*i%q]=true;
 }
 bool pass(const R&r)const{
  I x=p[r[0]]-p[r[1]];
  for(int j=2;j<n;j++)x-=2LL*p[r[j]];
  I y=x+p[r[0]]-1;
  if(ok.empty())return jac(2*x,q)>=0&&jac(2*y,q)>=0;
  x=(x%q+q)%q; y=(y%q+q)%q;
  return ok[x]&&ok[y];
 }
};
vector<bool> sq;
vector<int> pp;
int evenmod;
void setup(int d){
 evenmod=(d&(-d))*4;
 sq.assign(evenmod,false);
 for(I i=0;i<evenmod;i++)sq[2*i*i%evenmod]=true;
 pp.resize(d);I z=1;
 for(int &x:pp){x=z;z=z*3%evenmod;}assert(z==1);
}
bool small(const R &r){
 int x=pp[r[0]]-pp[r[1]];
 for(int j=2;j<n;j++)x-=2*pp[r[j]];
 return sq[x&(evenmod-1)]&&sq[(x+pp[r[0]]-1)&(evenmod-1)];
}
Rows lift(const Rows& prev,int d,int step,vector<int> mods){
 int D=d*step;
 setup(D);
 vector<Filter> f;for(int q:mods)f.emplace_back(q,D);
 Rows out;I tested=0;
 for(const auto&r:prev){
  R a{};
  auto rec=[&](auto &self,int j)->void{
   if(j<n){
    int lo=j>=3&&r[j-1]==r[j]?a[j-1]:r[j];
    for(int h=lo;h<D;h+=d){
     if((j==0&&h%2==0)||(j==1&&h%2!=0))continue;
     a[j]=h;self(self,j+1);
    }
    return;
   }
   tested++;
   if(!small(a))return;
   for(auto &test:f)if(!test.pass(a))return;
   R u=a;sort(u.begin()+2,u.end());out.push_back(u);
  };
  rec(rec,0);
 }
 sort(out.begin(),out.end());
 assert(adjacent_find(out.begin(),out.end())==out.end());
 cout<<D<<" checked "<<tested<<" modules "<<f.size()<<" left "<<out.size()<<endl;
 return out;
}
void save(const Rows&rows,int D){
 ofstream out("r"+to_string(H)+"_"+to_string(D)+".txt");
 for(auto r:rows){
  for(int &u:r)if(u>D/2)u-=D;
  sort(r.begin()+2,r.end());
  for(int i=0;i<n;++i)out<<(i?" ":"")<<r[i];out<<"\n";
 }
}
int main(int argc,char**argv){
 vector<bool> prime(1000001,true);
 for(int i=2;i<=1000;i++)if(prime[i])for(int j=i*i;j<=1000000;j+=i)prime[j]=false;
 int d=1;
 Rows rows={R{}};
 for(int h=1;h<argc;h++){
  int D=stoi(argv[h]);
  assert(D%d==0);
  vector<int> q;
  for(int p=5;p<=1000000;p+=2)if(prime[p]&&pow3(D,p)==1&&pow3(d,p)!=1)q.push_back(p);
  for(int p:{26050081,42521761,47763361,8194721,21523361,96948097})if(pow3(D,p)==1&&pow3(d,p)!=1)q.push_back(p);
  rows=lift(rows,d,D/d,q); d=D;
  save(rows,D);
 }
 return 0;
}

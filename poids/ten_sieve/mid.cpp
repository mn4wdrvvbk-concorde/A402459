#include <cassert>
#include <algorithm>
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <cstdint>
#include <set>
using namespace std;
using Z=int64_t;
using U=uint64_t;
using R=array<int,10>;
using Half=array<int,5>;
constexpr int M=240,base=48;
constexpr int qlist[]={11,31,61,241,271,1181,4561,4801,13921,14401,298801,26050081,42521761,47763361};
constexpr int F=5;
constexpr int Words=49;
int jac(int a,int b) {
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
 int power[M],shift[M];
 vector<uint8_t> good;
 vector<vector<int>> idx;
 vector<array<U,Words>> masks;
 Filter(int m):q(m){
  assert(m>=5&&m<=100000000&&m%2==1);
  int t=1;
  for(int j=0;j<M;j++){
   power[j]=t;
   t=3*t%q;
   int h=t-1;shift[j]=(h+(h%2?q:0))/2;
  }
  assert(t==1);
  if(q<=1000000){
   good.resize(q);
   for(Z i=0;i<q;i++)good[i*i%q]=1;
  }
  if(m<=qlist[F-1]){
   idx.resize(q);masks.resize(q);
   for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(good[(a+b)%q])idx[b].push_back(a);
  }
 }
 inline int total(const Half&r)const{
  return power[r[0]]+power[r[1]]+power[r[2]]+power[r[3]]+power[r[4]];
 }
 void store(const vector<Half>&back,const int nwords){
  for(auto &m:masks)fill_n(m.begin(),nwords,0ULL);
  for(unsigned i=0;i<back.size();i++){
   const U bit=U(1)<<(i%64);
   for(int k:idx[total(back[i])%q])masks[k][i/64]|=bit;
  }
 }
 inline bool pass(const Half&a,const Half&b)const{
  int x=total(a)+total(b),y=x+shift[a[0]];
  if(!good.empty())return good[x%q]&&good[y%q];
  return jac(x,q)>=0&&jac(y,q)>=0;
 }
};

vector<Half> halves(const R&r,int start){
 vector<Half> out;
 Half a{};
 auto rec=[&](auto &self,int j)->void{
  if(j==5){out.push_back(a);return;}
  int lo=r[start+j];
  if(j>0&&start+j>=2&&r[start+j-1]==lo)lo=a[j-1];
  for(int i=lo;i<M;i+=base){a[j]=i;self(self,j+1);}
 };
 rec(rec,0);
 return out;
}
int main(){
 vector<Filter> f;
 for(auto q:qlist)f.emplace_back(q);
 ifstream input("families48.txt");
 int count=0;Z pairs=0,passed=0;

 R r;
 set<R> result;
 while(input>>r[0]){
  for(int j=1;j<10;j++){input>>r[j];assert(input);}
  for(auto &j:r)j=(j+base)%base;
  sort(r.begin()+1,r.end());
  auto a=halves(r,0),b=halves(r,5);
  int w=(b.size()+63)/64;
  assert(w<=Words);
  pairs+=a.size()*b.size();
  for(int j=0;j<F;j++)f[j].store(b,w);
  bool joined=r[4]==r[5];
  for(const Half &x:a){
   const U *lookup[2*F];
   for(int k=0;k<F;k++){
    const auto &h=f[k];
    int s=h.total(x)%h.q;
    lookup[2*k]=h.masks[s].data();
    lookup[2*k+1]=h.masks[(s+h.shift[x[0]])%h.q].data();
   }
   for(int j=0;j<w;j++){
    U bits=~U(0);
    for(int k=0;k<2*F;k++)bits&=lookup[k][j];
    while(bits){
     int i=64*j+__builtin_ctzll(bits);bits&=bits-1;
     const Half &y=b[i];
     if(joined&&x[4]>y[0])continue;
     passed++;
     bool ok=true;
     for(unsigned k=F;k<f.size();k++)if(!f[k].pass(x,y)){ok=false;break;}
     if(!ok)continue;
     R z;
     copy(x.begin(),x.end(),z.begin());copy(y.begin(),y.end(),z.begin()+5);
     sort(z.begin()+1,z.end());
     result.insert(z);
    }
   }
  }
  count++;

 }
 cout<<"rows="<<count<<" pairs="<<pairs<<" passed="<<passed<<" output="<<result.size()<<endl;
 assert(count==31932 && result.size()==1535);
 {
  ofstream out("families240.txt");
  for(auto row:result){
   for(int i=0;i<10;i++)out<<(i?" ":"")<<row[i];
   out<<'\n';
  }
 }
}

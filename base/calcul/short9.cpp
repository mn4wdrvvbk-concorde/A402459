#include <algorithm>
#include <array>
#include <cassert>
#include <vector>
#include <iostream>
#include <fstream>
#include <set>
#include <chrono>
#include <gmpxx.h>
using namespace std;
using Z=int64_t;using U=uint64_t;
using R=array<int,11>;using H=array<int,6>;
constexpr int M=240,base=48;
constexpr int qlist[]={11,31,61,241,271,1181,4561,4801,13921,14401,298801,26050081,42521761,47763361};
constexpr int F=5,G=3;
constexpr int Words=248;
using Mask=array<U,Words>;
int jac(int a,int b){
 int s=1;a%=b;
 while(a){
  int t=__builtin_ctz(a);a>>=t;if((t&1)&&(b%8==3||b%8==5))s=-s;
  if((a&b&2)!=0)s=-s;
  int r=b%a;b=a;a=r;
 }
 return b==1?s:0;
}
struct Filter{
 int q,power[M],rep[M],inv[48];
 vector<unsigned char>good;
 vector<Mask> masks,paired;
 Filter(int m):q(m){
  int t=1;
  for(int j=0;j<M;j++){
   power[j]=q-t;t=t*3%q;
   int h=q-power[j]-1;rep[j]=(h+(h%2?q:0))/2;
  }
  assert(t==1);
  for(int i=0;i<48;i++)inv[i]=q-power[(240-i)%240];
  if(q<=1000000){
   good.resize(q*2+128);
   for(Z i=0;i<q;i++)good[i*i%q]=1;
   for(int i=q;i<int(good.size());i++)good[i]=good[i-q];
  }
  assert(q>2&&q<=50000000&&(q&1));if(m<=qlist[F-1])masks.resize(q);if(m<=qlist[G-1])paired.resize(q);
 }
 int sum(const H&r)const{return power[r[0]]+power[r[1]]+power[r[2]]+power[r[3]]+power[r[4]]+power[r[5]];}
 int first(const H&r)const{
   int u=rep[r[0]]-rep[r[1]]+q;
   return u+power[r[2]]+power[r[3]]+power[r[4]];
 }
 // The last three coordinates take at most 125 values. Tabulate
 // them once, then concatenate the permitted bits for each triple
 // of coordinates at positions 0,1,2. Equal-residue runs crossing
 // the boundary can shorten the list of suffixes.
 void build(const vector<H>&b,int w){
    for(auto &m:masks)fill_n(m.begin(),w,U(0));
    int group=0;
    using Bits=__uint128_t;
    vector<int> last;
    vector<Bits> small(q);
    while(group<(int)b.size()){
        int end=group+1;
        while(end<(int)b.size() && equal(b[group].begin(),b[group].begin()+3,b[end].begin()))end++;
        vector<int> diffs;
        int offset=power[b[group][0]]+power[b[group][1]]+power[b[group][2]];
        for(int j=group;j<end;j++)diffs.push_back((sum(b[j])-offset)%q);
        assert(diffs.size()<=125);
        if(diffs!=last){
            fill(small.begin(),small.end(),Bits(0));
            for(int j=0;j<(int)diffs.size();j++){
              Bits v=Bits(1)<<j;
              for(int i=0;i<q;i++)if(good[i+diffs[j]])small[i]|=v;
            }
            last=diffs;
        }
        offset%=q;
        int col=group/64,p=group%64;
        for(int i=0;i<q;i++){
          Bits v=small[i+offset<q?i+offset:i+offset-q];
          masks[i][col]|=U(v)<<p;
          if(col+1<w)masks[i][col+1]|=U(v>>(64-p));
          if(p && col+2<w)masks[i][col+2]|=U(v>>(128-p));
        }
        group=end;
    }
 }

};
struct Task{
 H back,front;int shift;
 bool operator<(const Task &o)const{return back<o.back;}
};
vector<H> halves(const H&r,int start){
 vector<H> a;
 H v{};
 auto rec=[&](auto &self,int j)->void{
  if(j==(start?5:6)){a.push_back(v);return;}
  int lo=(j>start&&r[j]==r[j-1])?v[j-1]:r[j];
  for(int i=lo;i<240;i+=48){v[j]=i;self(self,j+1);}
 };
 rec(rec,0);return a;
}
vector<Task> tasks(){
 ifstream input("r9_48.txt");vector<Task> tasks;
 R r;
 while(input>>r[0]){
  for(int j=1;j<11;j++){input>>r[j];assert(input);}
  for(auto &j:r)j=(j+48)%48;
  sort(r.begin()+2,r.end());
  int best=-100000,k=2;
  for(int j=2;j<=5;j++){
   int score=r[j]-r[j+5];
   if(j>2&&r[j-1]==r[j])score-=100;
   if(j<5&&r[j+5]==r[j+6])score-=100;
   for(int l=1;l<6;l++)if(r[j+l]==r[j+l-1])score+=10;
   if(score>best)best=score,k=j;
  }
  Task t{};t.shift=r[k]&~1;
  for(int i=0;i<6;i++)t.back[i]=r[k+i]-t.shift;
  for(int i=0;i<5;i++)t.front[i]=r[i<k?i:i+6];
  tasks.push_back(t);
 }
 sort(tasks.begin(),tasks.end());return tasks;
}
int main(int argc,char**argv){
 vector<Filter> f;for(int q:qlist)f.emplace_back(q);
 auto ts=tasks();assert(ts.size()==297497);
 vector<H> b; H last;int w=0;
 Z pairs=0,passed=0,shapes=0;
 set<R> result;
 int lo=0,hi=ts.size(),step=1; if(argc==3){lo=atoi(argv[1]);hi=atoi(argv[2]);}assert(0<=lo&&lo<hi&&hi<=297497);
 auto start=chrono::steady_clock::now();
 vector<array<int,3>> post;
 mpz_class pow3[240],m("51383579021948491809121"),n("128653413121");
 pow3[0]=1;for(int i=1;i<240;i++)pow3[i]=pow3[i-1]*3;
 assert((pow3[239]*3)%m==1&&(pow3[239]*3)%n==1);
 for(int id=lo;id<hi;id+=step){
  auto &t=ts[id];int d=t.shift;
  if(b.empty()||t.back!=last){
   b=halves(t.back,0);last=t.back;w=4*((b.size()+255)/256);assert(w<=Words);
   for(int k=0;k<F;k++)f[k].build(b,w);
   post.resize(b.size());
   for(int j=0;j<(int)b.size();j++)for(int k=0;k<3;k++)post[j][k]=f[F+k].sum(b[j])%f[F+k].q;
   shapes++;
  }
  auto a=halves(t.front,2);
  pairs+=a.size()*b.size();
  int top=-1;
  for(auto &x:a){
   if(top!=x[0]){
    top=x[0];
    for(int k=0;k<G;k++){
     auto &h=f[k];int q=h.q;int v=(Z)h.rep[top]*h.inv[d]%q;
     for(int i=0;i<q;i++){
      U* __restrict dst=h.paired[i].data();
      const U* __restrict x=h.masks[i].data();
      const U* __restrict y=h.masks[(i+v)%q].data();
      for(int j=0;j<w;j++)dst[j]=x[j]&y[j];
     }
    }
   }
   const U* l[2*F];int m1[3],m2[3];
   for(int k=0;k<F+3;k++){
    auto &h=f[k];int q=h.q;
    int u=(Z)h.first(x)*h.inv[d]%q,v=(u+(Z)h.rep[x[0]]*h.inv[d])%q;
    if(k<G)l[k]=h.paired[u].data();else if(k<F){l[2*k-G]=h.masks[u].data();l[2*k-G+1]=h.masks[v].data();}
    else{m1[k-F]=u;m2[k-F]=v;}
   }
   for(int j=0;j<w;j+=4){
    U r[4]={~U(0),~U(0),~U(0),~U(0)};
    for(int k=0;k<2*F-G;k++)for(int t=0;t<4;t++)r[t]&=l[k][j+t];
    if(!(r[0]|r[1]|r[2]|r[3]))continue;
    for(int jj=0;jj<4;jj++){
     U bits=r[jj];
     while(bits){
      int i=64*(j+jj)+__builtin_ctzll(bits);bits&=bits-1;
      bool ok=true;
      for(int k=0;k<3;k++){
       auto &g=f[F+k].good;int u=post[i][k];
       if(!(g[u+m1[k]]&g[u+m2[k]])){ok=false;break;}
      }
      if(!ok)continue;
      passed++;
      H y=b[i];for(auto&v:y)v+=d;
      for(int k=F+3;k<int(f.size());k++){
       auto &h=f[k];int u=h.first(x)+h.sum(y),v=u+h.rep[x[0]];
       if(h.good.empty()?jac(u,h.q)<0||jac(v,h.q)<0:!h.good[u%h.q]||!h.good[v%h.q]){ok=false;break;}
      }
      if(!ok)continue;
      R z;copy_n(x.begin(),5,z.begin());copy(y.begin(),y.end(),z.begin()+5);
      mpz_class X=(pow3[z[0]]-pow3[z[1]])/2;for(int i=2;i<11;i++)X-=pow3[z[i]];
      mpz_class Y=X+(pow3[z[0]]-1)/2;
      if(mpz_jacobi(X.get_mpz_t(),n.get_mpz_t())<0||mpz_jacobi(Y.get_mpz_t(),n.get_mpz_t())<0||mpz_jacobi(X.get_mpz_t(),m.get_mpz_t())<0||mpz_jacobi(Y.get_mpz_t(),m.get_mpz_t())<0)continue;
      sort(z.begin()+2,z.end());result.insert(z);
     }
    }
   }
  }
  if(((id-lo)/step+1)%2000==0||id+step>=hi)cerr<<id<<" shapes="<<shapes<<" pairs="<<pairs<<" passed="<<passed<<" distinct="<<result.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 for(auto &z:result){for(int i=0;i<11;i++)cout<<(i?" ":"")<<z[i];cout<<'\n';}
}

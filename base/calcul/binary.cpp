#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
#include <numeric>
#include <cassert>
#include <cstdint>
using namespace std;
using Z=unsigned long;
using W=__uint128_t;
static_assert(sizeof(Z)==8);
Z timesMod(Z a,Z b,Z n){return (W)a*b%n;}
Z step(Z a,Z n){return n<(1UL<<32)?a*a%n:timesMod(a,a,n);}
Z power(Z a,Z k,Z n){
 Z t=1%n;for(;k;k/=2,a=step(a,n))if(k&1)t=timesMod(t,a,n);
 return t;
}
int jac(Z a,Z b){
 assert((b&1)!=0);
 int s=1;a%=b;
 while(a){
  int i=__builtin_ctzl(a);a>>=i;
  if((i&1)&&(b%8==3||b%8==5))s=-s;
  if((a&b&2)!=0)s=-s;
  Z r=b%a;b=a;a=r;
 }
 return b==1?s:0;
}
Z odd(Z n){return n>>__builtin_ctzl(n);}
map<Z,Z> periods;
Z findperiod(Z m,Z cap){
 if(periods.count(m))return periods.at(m);
 Z a=3%m;
 for(int i=0;i<64;i++)a=step(a,m);
 Z z=a;
 for(Z i=1;i<=cap;i++){z=step(z,m);if(z==a)return periods[m]=i;}
 return periods[m]=0;
}
vector<Z> ks;
int order;
Z tests=0,worst=0;
struct Form{
 long A=0,B=0;
 Z m=0,g=0,n=0,period=0,miss=0;
 int status=0;
 int eps(long b)const{
   long t=A+b;int v=(t%8+8)%8;
   if(v%2)return v==1||v==7?1:-1;
   return n%8==5&&v%4==2?-1:1;
 }
 void read(Z cap){
    long a,b;cin>>a>>b;assert(cin&&abs(a)<1000000000&&abs(b)<1000000000);
    if(order==2)assert(b==0);
    if(a==0&&b==0)return;
    long d=gcd(a,b);A=a/d;B=b/d;
    g=odd(d);n=odd(A*A+B*B);
    assert((W)g*n<1000000000000000000UL);
    m=g*n;period=findperiod(m,cap);
 }
 bool pass(){
    if(status)return status==1;
    if(period==0){status=-2;return false;}
    Z z=3%m,tag=0;
    for(Z i=0;i<64+period;i++){
      if(i==64)tag=z;
      if(i>=11){
       tests++;bool ok=false;
       for(Z k:ks){
        Z y=k==1?z:power(z,k,m);
        int s=jac(2*((order==4?step(y,g):y%g)+1),g);
        if(n>1 || order==4){
            long b=k%4==1?B:-B;
            long a=(A+(__int128)b*y)%(__int128)n;
            if(a<0)a+=(long)n;
            s*=eps(b)*jac(a,n);
        }
        if(s<0){ok=true;worst=max(worst,k);break;}
       }
       if(!ok){status=-1;miss=i;return false;}
      }
      z=step(z,m);
    }
    assert(z==tag);status=1;return true;
 }
};
int main(int argc,char**argv){
 assert(argc>=3);
 Z D=stoul(argv[1]),cap=stoul(argv[2]);
 for(Z k=1;k<=30000;k+=2)if(D%k==0)ks.push_back(k);
 int p,q,r;cin>>p>>q>>r>>order;assert(cin&&(order==2||order==4));
 vector<Form> forms(p);for(auto&f:forms)f.read(cap);
 cerr<<"forms "<<p<<" directions "<<q<<" moduli "<<periods.size()<<endl;
 vector<int> row(r);int skipped=0,failed=0;
 for(int i=0;i<q;i++){
    for(int&j:row)cin>>j;
    int a,b;cin>>a>>b;assert(cin&&a>=0&&a<p&&b>=0&&b<p);
    if(!forms[a].period||(forms[b].period&&forms[b].period<forms[a].period))swap(a,b);
    if(forms[a].pass()||forms[b].pass())continue;
    for(int u:row)cout<<u<<' ';
    for(int k:{a,b}){auto&f=forms[k];cout<<k<<" "<<f.m<<" "<<f.status<<" "<<f.miss<<" ";}
    cout<<endl;
    if(forms[a].status==-2||forms[b].status==-2)skipped++;else failed++;
 }
 cerr<<"passed "<<q-failed-skipped<<" failed "<<failed<<" skipped "<<skipped<<" checked states "<<tests<<" max_k "<<worst<<endl;
}

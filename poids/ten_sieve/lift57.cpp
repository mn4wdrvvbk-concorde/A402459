#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <sstream>
#include <vector>
#include <cstdint>
using namespace std;
using Z=int64_t;
using Row=array<int,10>;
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
 int power[10][11],rep[11];
 vector<uint8_t> good;
 Filter(int m,Z d,int p):q(m){
  assert(m>=5&&m<=100000000&&m%2==1&&pow3(d*p,m)==1);
  if(m<=2000000){
   good.resize(m);
   for(Z i=0;i<q;i++)good[i*i%q]=1;
  }
 }
 void prepare(const Row&t,Z d,int p){
  for(int j=0;j<10;j++)for(int k=0;k<p;k++)power[j][k]=pow3((t[j]+(k+p)*d)%(d*p),q);
  for(int k=0;k<p;k++){int T=(3*power[0][k]-1)%q;rep[k]=(T+(T%2?q:0))/2;}
 }
 bool pass(const Row &r)const{
  int x=0;
  for(int j=0;j<10;j++)x+=power[j][r[j]];
  if(!good.empty())return good[x%q]&&good[(x+rep[r[0]])%q];
  return jac(x,q)>=0&&jac(x+rep[r[0]],q)>=0;
 }
};
vector<Row> readrows(){
 vector<Row> v;
 ifstream in("families.txt");
 Row t;
 while(in>>t[0]){for(int j=1;j<10;j++){in>>t[j];assert(in);}assert(is_sorted(t.begin()+1,t.end()));v.push_back(t);}
 assert(v.size()==70);
 return v;
}
int main(){
 vector<Row> roots=readrows();
 Z d=120;
 string line;
 int stage=0;
 while(getline(cin,line)){
  istringstream s(line);
  Z start;int p,q;
  s>>start>>p;
  assert(start==d && (p==2||p==5||p==7||p==11));
  vector<Filter> checks;
  while(s>>q)checks.emplace_back(q,d,p);
  size_t depth=0,zeros=0,extra=0,tried=0;
  for(auto t:roots){
   for(auto &test:checks)test.prepare(t,d,p);
   Row k{};
   auto rec=[&](auto &self,int j)->void{
    if(j<10){
     const int lo=(j>=2&&t[j]==t[j-1])?k[j-1]:0;
     for(int h=lo;h<p;h++){
      k[j]=h;
      self(self,j+1);
     }
     return;
    }
    tried++;
    size_t i=0;
    for(auto &test:checks){
     ++i;
     if(!test.pass(k)){depth=max(depth,i);return;}
    }
    if(k==Row{}){zeros++;return;}
    extra++;
    if(extra<=20){
     cout<<"survivor "<<d<<" t=";for(auto x:t)cout<<x<<' ';
     cout<<"k=";for(auto x:k)cout<<x<<' ';cout<<endl;
    }
   };
   rec(rec,0);
  }
  cout<<"d="<<d<<" p="<<p<<" max-tests="<<depth<<" tried="<<tried<<" zero="<<zeros<<" extra="<<extra<<endl;
  if(extra!=0||zeros!=70)return 1;
  d*=p;stage++;
  if(stage==2){assert(d==4200); d=261273600;}
 }
 
 assert(stage==8 && d==11202105600000LL);
 cout<<"end "<<d<<" "<<stage<<endl;
}

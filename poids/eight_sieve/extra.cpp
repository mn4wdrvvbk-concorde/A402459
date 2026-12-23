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
using Row=array<int,N>;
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
 int power[N][11],rep[11];
 vector<uint8_t> good;
 Filter(int m,Z d,int p):q(m){
  assert(m>=5&&m<=100000000&&m%2==1&&pow3(d*p,m)==1);
  if(m<=2000000){
   good.resize(m);
   for(Z i=0;i<q;i++)good[i*i%q]=1;
  }
 }
 void prepare(const Row&t,Z d,int p){
  for(int j=0;j<N;j++)for(int k=0;k<p;k++)power[j][k]=pow3((t[j]+(k+p)*d)%(d*p),q);
  for(int k=0;k<p;k++){int T=(3*power[0][k]-1)%q;rep[k]=(T+(T%2?q:0))/2;}
 }
 bool pass(const Row &r)const{
  int x=0;
  for(int j=0;j<N;j++)x+=power[j][r[j]];
  if(!good.empty())return good[x%q]&&good[(x+rep[r[0]])%q];
  return jac(x,q)>=0&&jac(x+rep[r[0]],q)>=0;
 }
};
vector<Row> readrows(){
 vector<Row> v;
 ifstream in("families.txt");
 Row t;
 while(in>>t[0]){for(int j=1;j<N;j++){in>>t[j];assert(in);}assert(is_sorted(t.begin()+1,t.end()));v.push_back(t);}
 assert(v.size()==FAMILIES);
 return v;
}
void verifyStage(Z d,int p, int depth, vector<string> &lines) {
 vector<Row> roots=readrows();

 int stage=0;
 for(auto &line:lines){
  istringstream s(line);
  Z start;int factor,q;
  s>>start>>factor;
  if(start!=d||factor!=p)continue;
  assert(start==d && (p==2||p==3));
  vector<Filter> checks;
  while(s>>q)checks.emplace_back(q,d,p);
  size_t depth=0,zeros=0,extra=0,tried=0;
  vector<Row> next;for(auto t:roots){
   for(auto &test:checks)test.prepare(t,d,p);
   Row k{};
   auto rec=[&](auto &self,int j)->void{
    if(j<N){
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
    if(stage==0 && k==Row{}){zeros++;return;}
    Row b{};
    for(int u=0;u<N;u++)b[u]=t[u]+d*k[u];
    sort(b.begin()+1,b.end());next.push_back(b);
   };
   rec(rec,0);
  }
  cout<<"d="<<d<<" p="<<p<<" max-tests="<<depth<<" tried="<<tried<<" zero="<<zeros<<" next="<<next.size()<<endl;
  if(stage==0)assert(zeros==FAMILIES);
  roots=next;
  d*=p;stage++;if(roots.empty()||roots.size()>3000)break;
 }

 assert(roots.empty()&&stage>=1&&stage<=depth);
}

int main(){
 vector<string> lines;
 string line;
 while(getline(cin,line))lines.push_back(line);
 Z s=4200;
 for(int k=0;k<5;k++,s*=3)verifyStage(s,3,3,lines);
 Z t=12600;
 for(int k=0;k<8;k++,t*=2)verifyStage(t,2,3,lines);
 cout<<"certified 3-adic modulus "<<s<<"; 2-adic modulus "<<t<<"; lcm "<<s*256<<endl;
}

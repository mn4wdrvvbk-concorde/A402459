// Independent checks for the ten-term computation, with assertions enabled.
// No bit masks, no Jacobi algorithm, and no reuse of the production filters.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Row=array<int,10>;
using I=int64_t;
using List=set<Row>;
int mpow(int a,int e,int p){
 I v=1;
 for(I u=a;e;e>>=1,u=u*u%p) if(e&1)v=v*u%p;
 return int(v);
}
struct Check {
 int q;
 array<int,240> powers,shift;
 vector<bool> ok;
 explicit Check(int p):q(p){
  assert(p>3 && p<100000000 && p%2==1);
  for(int j=3;j*j<=p;j+=2)assert(p%j!=0);
  assert(mpow(3,240,p)==1);
  int s=0;
  for(int j=0;j<240;j++){
   powers[j]=mpow(3,j,p);
   s=(3*s+1)%p; // 1+...+3^j
   shift[j]=s;
  }
  if(p<500000){
   ok.resize(p);
   for(int a=0;a<p;a++)ok[a]=a==0 || mpow(a,(p-1)/2,p)==1;
  }
 }
 bool square(int a) const {
  if(!ok.empty())return ok[a%q];
  return a%q==0 || mpow(a%q,(q-1)/2,q)==1;
 }
 bool pass(const Row&r)const{
  int s=0;
  for(int j:r)s+=powers[j];
  return square(s)&&square(s+shift[r[0]]);
 }
};
List load(int d){
 ifstream in("families"+to_string(d)+".txt");
 List s;
 Row r;
 while(in>>r[0]){
  for(int j=1;j<10;j++){in>>r[j];assert(in);}
  for(auto &x:r)x=(x%d+d)%d;
  sort(r.begin()+1,r.end());
  assert(s.insert(r).second);
 }
 return s;
}
I count_lifts(const Row&r,int p,int cut){
 I count=p;
 for(int i=1;i<10;){
  int j=i+1;
  while(j<10 && j!=cut && r[j]==r[i])j++;
  I ways=1;
  for(int a=0;a<j-i;a++)ways=ways*(p+a)/(a+1);
  count*=ways; i=j;
 }
 return count;
}
int main(){
 vector<Check> tests;
 for(int q: {11,31,61,241,271,1181,4561,4801,13921,14401,298801,26050081,42521761,47763361}) tests.emplace_back(q);
 const List input=load(48),output=load(240),signedRows=load(120);
 assert(input.size()==31932 && output.size()==1535 && signedRows.size()==70);
 map<Row,List> survivors;
 for(auto b:output){
  for(const Check&t:tests)assert(t.pass(b));
  auto r=b;
  for(auto &v:r)v%=48;
  sort(r.begin()+1,r.end());
  assert(input.count(r));
  survivors[r].insert(b);
 }
 I all=0,canonical=0;
 List sample;
 map<int,int> bins;
 int ix=0;
 for(auto &r:input){
  all+=count_lifts(r,5,5);canonical+=count_lifts(r,5,10);
  // Deterministic stratified sample across input, including a tie at the cut.
  int bin=4*(r[0]==r[1])+2*(r[4]==r[5])+int(survivors.count(r));
  if(bins[bin]++==0||ix%5000==0)sample.insert(r);
  ix++;
 }
 assert(all==189986976000LL && canonical==176444049375LL);
 cout<<"all_pairs="<<all<<" canonical_pairs="<<canonical<<" validated_output="<<output.size()<<endl;
 I examined=0;int accepted=0;
 for(auto &r:sample){
  List found;
  Row y;
  auto rec=[&](auto &self,int j)->void{
   if(j<10){
    for(int k=0;k<5;k++){
     y[j]=r[j]+48*k;
     if(j>=2 && r[j]==r[j-1] && y[j]<y[j-1])continue;
     self(self,j+1);
    }
    return;
   }
   examined++;
   for(auto &z:tests)if(!z.pass(y))return;
   auto root=y;sort(root.begin()+1,root.end());found.insert(root);
  };
  rec(rec,0);
  assert(found==survivors[r]); accepted+=int(found.size());
 }
 cout<<"sample_rows="<<sample.size()<<" canonical_lifts="<<examined<<" accepted="<<accepted<<endl;
 for(int p: {2,3,5,7}){
  I sum=0;
  for(auto &t:signedRows)sum+=count_lifts(t,p,10);
  cout<<"p="<<p<<" lifts="<<sum<<endl;
  assert(sum==(p==2?20644LL:p==3?788352LL:p==5?95158375LL:2420435066LL));
 }
}

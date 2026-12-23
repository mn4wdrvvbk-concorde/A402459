#include <gmpxx.h>
#include <vector>
#include <algorithm>
#include <array>
#include <iostream>
#include <fstream>
#include <sstream>
#include <cassert>
#include <string>
using namespace std;
using Z=mpz_class;
const int n=12;
using R=array<Z,n>;
Z power(long p,int e){Z t;mpz_ui_pow_ui(t.get_mpz_t(),p,e);return t;}
Z exp3(const Z&e,const Z&m){
 Z z,t=3;
 mpz_powm(z.get_mpz_t(),t.get_mpz_t(),e.get_mpz_t(),m.get_mpz_t());
 return z;
}
vector<Z> generate(Z d,int p,int i,int lim,int width){
 // d=p^i*m, p does not divide m
 Z r=power(p,i+1),M=p*d;
 vector<Z> result;
 // Include a few q=2 (mod 3). They distinguish sign changes
 // leaving a rational square times 3, invisible at q=1 (mod 3).
 for (int pass=0;pass<2;pass++){
  int stop=(pass==0?3:lim);
  for(int k=pass==0?1:2;k<=width && (int)result.size()<stop;k+=2){
    for(int a=0;a<=(pass==0?0:25);a++){
      for(int b=0;b<=5;b++)for(int c=0;c<=3;c++){
        Z e=r*power(5,b)*power(7,c)*power(3,a);
        if(M%e!=0)continue;
        Z q=e*k+1;
        if(q%3!=(pass==0?2:1))continue;
        if(mpz_probab_prime_p(q.get_mpz_t(),1)==0)continue;
        if(exp3(e,q)!=1||exp3(d,q)==1)continue;
        if(find(result.begin(),result.end(),q)==result.end())result.push_back(q);
        if((int)result.size()>=stop)break;
      }
      if((int)result.size()>=stop)break;
    }
  }
 }
 return result;
}
struct Filter{
 Z q,z,u[n][3],v[3];
 int p;
 Filter(Z m,const Z&d,int p):q(m),p(p){
  assert(m>=5&&m%2==1&&exp3(d*p,m)==1);
  z=exp3(d,q);
 }
 void prepare(const R&t){
  for(int j=0;j<n;j++){

   // no Fermat reduction if representatives are negative
   Z x;
   if(t[j]>=0)x=exp3(t[j],q);
   else{x=exp3(-t[j],q);int ok=mpz_invert(x.get_mpz_t(),x.get_mpz_t(),q.get_mpz_t());assert(ok);}
   for(int k=0;k<p;k++){
     if(!j)v[k]=3*x-1;
     u[j][k]=2*x;
     x=(x*z)%q;
   }
  }
 }
 bool pass(const array<int,n>&k)const{
  Z x=u[0][k[0]];
  for(int j=1;j<n;j++)x+=u[j][k[j]];
  x*=2;
  if(mpz_jacobi(x.get_mpz_t(),q.get_mpz_t())<0)return false;
  x+=2*v[k[0]];
  return mpz_jacobi(x.get_mpz_t(),q.get_mpz_t())>=0;
 }
};
int main(int argc,char**argv){
 assert(argc==6);
 int p=stoi(argv[1]),start=stoi(argv[2]),target=stoi(argv[3]),other=stoi(argv[4]);
 assert(p==2);assert((p==2&&other>=5&&start>=10)||(p==3&&other>=10&&start>=5));
 Z d=power(5,5)*power(7,3)*power(p,start)*power(5-p,other);
 vector<R> roots;
 ifstream in("families.txt");R r;
 while(in>>r[0]){for(int j=1;j<n;j++){in>>r[j];assert(in);}assert(is_sorted(r.begin()+1,r.end()));roots.push_back(r);}
 assert(roots.size()==262);
 bool gen=string(argv[5])=="generate";
 string name="q"+to_string(p)+".txt";
 ifstream source;
 ofstream out;
 if(gen)out.open(name);else source.open(name);
 vector<R> carry;
 for(int i=start;i<target+10;i++){
  vector<Z> qs;
  if(gen){
    qs=generate(d,p,i,30,3000);
    out<<i;for(auto q:qs)out<<" "<<q;out<<endl;
  }else{
    string l;getline(source,l);istringstream s(l);
    int h;s>>h;assert(s&&h==i);Z q;while(s>>q)qs.push_back(q);
  }
  vector<Filter> tests;
  for(auto q:qs)tests.emplace_back(q,d,p);
  vector<R> next;
  long long tried=0; long unchanged=0;
  auto visit=[&](const R&t,bool isroot){
    for(auto&f:tests)f.prepare(t);
    array<int,n> k{};
    auto go=[&](auto &self,int j)->void{
      if(j<n){
        int l=j>1&&t[j]==t[j-1]?k[j-1]:0;
        for(int v=l;v<p;v++){k[j]=v;self(self,j+1);}
        return;
      }
      tried++;
      for(auto&f:tests)if(!f.pass(k))return;
      if(isroot&&k==array<int,n>{}){unchanged++;return;}
      R s=t;
      for(int j=0;j<n;j++)s[j]+=k[j]*d;
      sort(s.begin()+1,s.end());next.push_back(s);
    };
    go(go,0);
  };
  if(i<target)for(auto&t:roots)visit(t,true);
  for(auto&t:carry)visit(t,false);
  cout<<p<<" ^ "<<i+1<<" q "<<qs.size()<<" checked "<<tried<<" unchanged "<<unchanged<<" extra "<<next.size()<<endl;
  assert(unchanged==(i<target?262:0));
  if(next.empty()&&i+1>=target){cout<<"proved through "<<p<<" ^ "<<target<<endl;return 0;}
  if(next.size()>35000)return 5;
  d*=p;carry.swap(next);
 }
 return 1;
}

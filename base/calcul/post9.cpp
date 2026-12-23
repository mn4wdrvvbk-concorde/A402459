#define main initial_stages
#include "holes.cpp"
#undef main
#include <gmpxx.h>
#include <sstream>
int main(int argc,char**argv){
 static_assert(H==9);
 assert(argc==3);
 Rows rows;
 ifstream in(argv[1]);
 R r;
 while(in>>r[0]){
   for(int j=1;j<n;j++){in>>r[j];assert(in);}
   for(int j:r)assert(0<=j&&j<240);
   assert(is_sorted(r.begin()+2,r.end()));
   rows.push_back(r);
 }
 sort(rows.begin(),rows.end());
 assert(!rows.empty()&&adjacent_find(rows.begin(),rows.end())==rows.end());
 ifstream mods("mods9.txt");string line;
 int d=240,end=stoi(argv[2]);
 while(d<end && getline(mods,line)){
    int from,D;
    istringstream s(line);s>>from>>D;
    assert(s&&from==d&&D%d==0);
    vector<int> smallq;vector<mpz_class> other;
    mpz_class q;
    while(s>>q){
      assert(q>=5&&q%2==1);
      if(q<=1000000)smallq.push_back(q.get_si());
      else other.push_back(q);
    }
    rows=lift(rows,d,D/d,smallq);
    for(const auto&m:other){
      vector<mpz_class> p(D);mpz_class t=1;
      for(auto&x:p){x=t;t=(t*3)%m;}
      assert(t==1);
      Rows next;
      for(const auto&a:rows){
         mpz_class u=p[a[0]]-p[a[1]];
         for(int j=2;j<n;j++)u-=2*p[a[j]];
         mpz_class x=2*u,y=2*(u+p[a[0]]-1);
         if(mpz_jacobi(x.get_mpz_t(),m.get_mpz_t())>=0&&mpz_jacobi(y.get_mpz_t(),m.get_mpz_t())>=0)next.push_back(a);
      }
      rows.swap(next);
    }
    set<R> projected;
    for(auto a:rows){
      for(int&j:a)j=(j+60)%120-60;
      sort(a.begin()+2,a.end());
      projected.insert(a);
    }
    cout<<D<<" after remaining modules "<<rows.size()<<" distinct modulo 120 "<<projected.size()<<endl;
    d=D;
    if(projected.size()==114)break;
 }
 assert(d>240);
 save(rows,d);
 cout<<"final "<<d<<endl;
}

// Second pass restricted to a previously logged list of ternary directions.
#define main unused_cubic_main
#include "cubic9.cpp"
#undef main
#include <map>
#include <set>
#include <sstream>
Z radical(Z m){
 Z r=1;
 parts(m,[&](Z p){r*=p;});
 // Verify that the retained modulus divides m and has exactly its prime divisors.
 assert(r>=1&&m%r==0);
 for(Z s=m;s>1;){
    Z g=gcd(s,r);assert(g>1);s/=g;
 }
 return r;
}
struct Info{
 Z m=0,period=0;Status s{};
};
unordered_map<Poly,Info,Key> info;
Info& prepare(Poly p){
 auto [it,ins]=info.try_emplace(p);
 auto&r=it->second;
 if(ins){
    Formula f;
    if(f.prepare(p)){
       r.m=radical(f.m);
       r.period=getperiod(r.m);
    }
    if(!r.m||!r.period)r.s={-2,0};
 }
 return r;
}
Status run(Poly p){
 auto&r=info.at(p);
 if(!r.s.state){
    Formula f;
    bool ok=f.prepare(p);assert(ok);
    f.period=r.period;
    // The Jacobi factors still use their full denominators. Only the orbit
    // of the argument is reduced, as each Jacobi symbol sees prime residues.
    f.m=r.m;
    r.s=f.test();
 }
 return r.s;
}
struct Row{
 R u;
 Poly p,q;
};
Z estimate(Poly p){
 auto&r=info.at(p);return r.period?r.period:1000000000000UL;
}
int main(int argc,char**argv){
 assert(argc>=3);
 cap=stoul(argv[1]);cross=stoi(argv[2]);
 bool preview=argc>3;
 base2=17;base3=11;base5=8;base7=4;
 assert(cap<=10000000000UL);
 for(Z a=1,i=0;i<=base2;i++,a*=2)
    for(Z b=1,j=0;j<=base5;j++,b*=5)
       for(Z c=1,k=0;k<=base7;k++,c*=7)ks.push_back(a*b*c);
 sort(ks.begin(),ks.end());assert(!ks.empty()&&ks.front()==1);
 ifstream f("families.txt");
 R t;vector<R> rows;
 while(f>>t[0]){for(int j=1;j<N;j++){f>>t[j];assert(f&&t[j]>=-24&&t[j]<=24);}assert(abs(t[0])<=24&&is_sorted(t.begin()+2,t.end()));rows.push_back(t);}
 assert(rows.size()==114);
 setup();
 map<int,vector<Row>> work;
 int id;
 while(cin>>id){
   assert(id>=0&&id<114);
   t=rows[id];
   R u;for(int &v:u){cin>>v;assert(cin&&v>=0&&v<3);}
   assert(u!=R{});
   for(int j=3;j<N;j++)if(t[j]==t[j-1])assert(u[j]>=u[j-1]);
   I s1,s2,b1,b2;Poly p,q;
   cin>>s1>>s2>>b1>>b2>>p.first>>p.second>>q.first>>q.second;
   assert(cin&&s1<0&&s2<0);
   int h=max(0,-*min_element(t.begin(),t.end()));h+=h%2;
   Coeff P{},Q;
   for(int j=0;j<N;j++)P[u[j]]+=(j==0?2:j==1?-2:-4)*I(ipow(h+t[j]));
   Q=P;Q[u[0]]+=2*ipow(h+t[0]);Q[0]-=2*ipow(h);
   assert(p==normalize(P)&&q==normalize(Q));
   prepare(p);prepare(q);work[id].push_back({u,p,q});
 }
 vector<pair<Z,int>> order;
 for(auto&kv:work){
    Z cost=0,maximum=0;
    set<Poly> used;
    for(auto&r:kv.second){
       auto p=estimate(r.p)<=estimate(r.q)?r.p:r.q;
       if(used.insert(p).second){cost+=estimate(p);maximum=max(maximum,estimate(p));}
    }
    order.emplace_back(cost,kv.first);
    if(preview)cout<<kv.first<<" "<<kv.second.size()<<" "<<cost<<" "<<maximum<<" "<<used.size()<<endl;
 }
 if(preview)return 0;
 sort(order.begin(),order.end());
 auto start=chrono::steady_clock::now();
 for(auto [cost,i]:order){
   auto&v=work.at(i);
   Z remains=0,fail=0;
   for(auto&r:v){
      auto p=r.p,q=r.q;
      if(info.at(p).s.state==1||info.at(q).s.state==1)continue;
      if(estimate(q)<estimate(p))swap(p,q);
      if(run(p).state==1||run(q).state==1)continue;
      Status a=info.at(r.p).s,b=info.at(r.q).s;
      ++remains;fail+=a.state==-1&&b.state==-1;
      cout<<i;
      for(int j:r.u)cout<<" "<<j;
      cout<<" "<<a.state<<" "<<b.state<<" "<<a.miss<<" "<<b.miss;
      cout<<" "<<r.p.first<<" "<<r.p.second<<" "<<r.q.first<<" "<<r.q.second<<"\n";
   }
   cout.flush();
   cerr<<i<<" total "<<v.size()<<" left "<<remains<<" failed "<<fail<<" estimate "<<cost<<" states "<<states<<" maxk "<<worst_k<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 return 0;
}

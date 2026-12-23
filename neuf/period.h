#include <numeric>
// Speed hint only. Successful orbits must still close in the exact recurrence.
vector<int> primes;
void init(){
 vector<bool> ok(1000011,true);
 for(int i=2;i<(int)ok.size();i++)if(ok[i]){
  primes.push_back(i);for(long t=1L*i*i;t<(long)ok.size();t+=i)ok[t]=false;
 }
}
template<class F> void factors(Z v,F f){
 for(Z p:primes){
    if(p*p>v)break;
    if(v%p==0){do v/=p;while(v%p==0);f(p);}
 }
 if(v>1)f(v);
}
Z phi(Z v){Z u=v;factors(v,[&](Z p){u-=u/p;});return u;}
Z ord(Z a,Z m){
 if(m==1)return 1;
 Z z=phi(m);
 factors(z,[&](Z p){while(z%p==0 && power(a,z/p,m)==1)z/=p;});
 return z;
}
Z hint(Z m){
 if(primes.empty())init();
 while(m%3==0)m/=3;
 return ord(2,odd(ord(3,m)));
}

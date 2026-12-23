// Verify a Jacobi obstruction for every state of the cubic recurrence.
// The period search selects an order of testing only. No proposed period is trusted.
#include <cstdint>
#include <cassert>
#include <string>
#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
#include <array>
#include <gmpxx.h>
using namespace std;
using Z=unsigned long;
using W=__uint128_t;
static_assert(sizeof(Z)>=8);
vector<Z> ks;
Z cap=1000000,tests=0,worst_k=0,large=0;
Z mult(Z x,Z y,Z m){return (Z)((W)x*y%m);}
Z pw(Z x,Z k,Z m){Z a=1;for(;k>0;k/=2,x=mult(x,x,m))if(k%2)a=mult(a,x,m);return a;}
Z step(Z z,Z m){return mult(3*z,mult(z,z,m),m);}
map<Z,Z> periods;
Z findperiod(Z m){
    if(m==0)return 0;
    if(periods.count(m))return periods.at(m);
    Z z=1;
    for(int i=0;i<64;i++)z=step(z,m);
    Z mark=z;
    for(Z i=1;i<=cap;i++){
        z=step(z,m);
        if(z==mark)return periods[m]=i;
    }
    return periods[m]=0;
}
struct Poly{
    int n;Z m,period;
    long f[9];
    int status=0;
    Z missing=0;
    bool test(){
        if(status!=0)return status==1;
        if(!period){status=-2;return false;}
        Z z=1,mark=0;
        mpz_class a,b,c,t;
        for(Z i=0;i<period+64;i++){
            if(i==64)mark=z;
            if(i>=6){
                ++tests;
                bool ok=false;
                for(Z k:ks){
                    Z w=mult(3*z,z,m), y=pw(w,k,m);
                    a=0;
                    for(int j=n-1;j>=0;j--){a*=y;a+=f[(k*j)%n];}
                    mpz_ui_pow_ui(b.get_mpz_t(),y,n/3);
                    c=b*b+b+1;
                    if(mpz_jacobi(a.get_mpz_t(),c.get_mpz_t())<0){ok=true;worst_k=max(worst_k,k);break;}
                    if(k%2){
                        Z x=mult(z,pw(w,k/2,m),m);
                        t=x;t*=x;t*=3;
                        a=0;
                        for(int j=n-1;j>=0;j--){a*=-t;a+=f[(k*j)%n];}
                        if(n==3){b=t+1;c=3*x;}
                        else {b=t*t*t+1;c=t*x*3;}
                        t=b+c;
                        if(mpz_jacobi(a.get_mpz_t(),t.get_mpz_t())<0){ok=true;worst_k=max(worst_k,k);break;}
                        t=b-c;
                        if(mpz_jacobi(a.get_mpz_t(),t.get_mpz_t())<0){ok=true;worst_k=max(worst_k,k);break;}
                    }
                }
                if(!ok){status=-1;missing=i;return false;}
            }
            z=step(z,m);
        }
        if(z!=mark)throw runtime_error("invalid return");
        status=1;
        return true;
    }
};
int main(int argc,char**argv){
    if(argc>1)cap=stoul(argv[1]);
    for(Z k=1;k<8000;++k)if((2048UL*3125*2401)%k==0)ks.push_back(k);
    int P,Q;cin>>P>>Q;
    vector<Poly> polys(P);
    for(int i=0;i<P;i++){
        auto &a=polys[i];
        int id;string mod;cin>>id>>a.n>>mod;
        if(id!=i||(a.n!=3&&a.n!=9))return 3;
        for(int j=0;j<a.n;j++)cin>>a.f[j];
        a.m=mod.size()<19?stoul(mod):0;
        a.period=findperiod(a.m);
    }
    cerr<<"polynomials "<<P<<" directions "<<Q<<" distinct moduli tested "<<periods.size()<<endl;
    Z passed=0,failed=0,skipped=0;
    for(int i=0;i<Q;i++){
        array<int,11> row;
        for(auto& u:row)cin>>u;
        int a,b;cin>>a>>b;
        if(!cin||a<0||b<0||a>=P||b>=P)return 4;
        if(polys[a].period==0||(polys[b].period&&polys[a].period>polys[b].period))swap(a,b);
        if(!polys[a].test()&&!polys[b].test()){
            for(auto u:row)cout<<u<<" ";
            for(auto h:{a,b})cout<<h<<" "<<polys[h].m<<" "<<polys[h].status<<" "<<polys[h].missing<<" ";
            cout<<endl;
            if(polys[a].status==-2||polys[b].status==-2)skipped++;
            else failed++;
        }else passed++;
        if((i+1)%5000==0)cerr<<"progress "<<i+1<<" checked states "<<tests<<" open "<<(failed+skipped)<<endl;
    }
    cerr<<"passed "<<passed<<" failed "<<failed<<" skipped "<<skipped<<" checked states "<<tests<<" max_k "<<worst_k<<"\n";
}

#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
#include <array>
#include <cassert>
#include <set>
using namespace std;
using Z=unsigned long;
using W=__uint128_t;
inline Z mul(Z a,Z b,Z m){return (W)a*b%m;}
inline Z pw(Z a,Z e,Z m){Z z=1;for(;e;e>>=1,a=mul(a,a,m))if(e&1)z=mul(z,a,m);return z;}
inline Z step(Z a,Z m){return m<(1UL<<32)?a*a%m:mul(a,a,m);}
int jac(Z a,Z b){
    int s=1;
    a%=b;
    while(a){
        int n=__builtin_ctzl(a);a>>=n;
        if((n&1)&&((b&7)==3||(b&7)==5))s=-s;
        if((a&b&2)!=0)s=-s;
        Z r=b%a;b=a;a=r;
    }
    return b==1?s:0;
}
vector<Z> ks;
Z tested=0,km=0;
int start=11;
struct Term{
    Z m,period;
    int sign,status=0;
    Z first=0;
    bool test(){
        if(status!=0)return status==1;
        if(m==0||period==0){status=-2;return false;}
        Z z=3%m,mark=0;
        for(Z i=0;i<64+period;i++){
            if(i==64)mark=z;
            if(i>=start){
                ++tested;
                bool ok=false;
                for(Z k:ks){
                    Z y=k==1?z:pw(z,k,m);
                    if(sign*jac(2*(y+1),m)<0){ok=true;km=max(km,k);break;}
                }
                if(!ok){status=-1;first=i;return false;}
            }
            z=step(z,m);
        }
        if(mark!=z)throw runtime_error("invalid return");
        status=1;
        return true;
    }
};
int main(int argc,char**argv){
    if(argc<2)return 4;
    Z D=stoul(argv[1]);
    if(argc>2)start=stoi(argv[2]);
    for(Z k=1;k<=30000;k+=2)if(D%k==0)ks.push_back(k);
    int P,Q;cin>>P>>Q;
    vector<Term> polys(P);
    for(int i=0;i<P;i++){
        auto &a=polys[i];
        cin>>a.m>>a.sign>>a.period;
        assert(cin&&a.m<1000000000000000000UL);
    }
    Z failed=0,skipped=0;
    for(int i=0;i<Q;i++){
        array<int,11> row;for(auto& u:row)cin>>u;
        int a,b;cin>>a>>b;assert(cin&&a<P&&b<P);
        if(!polys[a].period||(polys[b].period&&polys[a].period>polys[b].period))swap(a,b);
        if(!polys[a].test()&&!polys[b].test()){
            for(auto u:row)cout<<u<<" ";
            for(auto h:{a,b})cout<<h<<" "<<polys[h].m<<" "<<polys[h].status<<" "<<polys[h].first<<" ";
            cout<<endl;
            if(polys[a].status==-2||polys[b].status==-2)skipped++;
            else failed++;
        }
    }
    cerr<<"directions "<<Q<<" failed "<<failed<<" skipped "<<skipped<<" checked states "<<tested<<" max_k "<<km<<"\n";
}

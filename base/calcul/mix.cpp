#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <unordered_set>
#include <gmpxx.h>
using namespace std;
using Z=unsigned long;
using W=__uint128_t;
inline Z mul(Z a,Z b,Z m){return (W)a*b%m;}
inline Z pw(Z a,Z e,Z m){Z z=1;for(;e;e>>=1,a=mul(a,a,m))if(e&1)z=mul(z,a,m);return z;}
Z tested=0,cap=300000,km=0;
vector<Z> ks;
struct Poly{
    int n,status=0;
    Z m;
    long c[12][4]{};
    void read(){
        string mod;cin>>n>>mod; m=mod.size()<19?stoul(mod):0;
        if(!cin||(n!=3&&n!=4)||m>=1000000000000000000UL)throw runtime_error("invalid input");
        long a[4]{};
        for(int i=0;i<n;++i)cin>>a[i];
        for(int k:{1,5,7,11}){
            if(n==3){
                int u=k%3;
                c[k][0]=a[0]-a[3-u];
                c[k][1]=a[3-u]-a[u];
            }else{
                long tmp[12]{};
                for(int j=0;j<4;j++)tmp[(k*j)%12]=a[j];
                for(int j=11;j>=4;j--){tmp[j-2]+=tmp[j];tmp[j-4]-=tmp[j];}
                for(int j=0;j<4;j++)c[k][j]=tmp[j];
            }
        }
    }
    bool test(Z limit){
        if(status!=0)return status==1;
        if(!m){status=-1;return false;}
        unordered_set<Z> seen;
        vector<Z> todo{pw(3,2048*729,m)+1};
        mpz_class a,b,d;
        while(!todo.empty()){
            Z w=todo.back();todo.pop_back();
            if(!seen.insert(w).second)continue;
            if(seen.size()>limit)return false;
            Z z=w&~7UL;
            z+=1;
            // z=1 mod 8. Tag stored by addition, not by replacing the low bits.
            int tag=(int)(w-z),s=tag&1?-1:1,t=tag&2?-1:1;
            if(tag<0||tag>3)throw runtime_error("bad state");
            ++tested;
            bool ok=false;
            for(Z k:ks){
                Z y=pw(z,k,m);
                auto f=c[k*((9*t+4*s+24)%12)%12];
                if(n==3){
                    a=f[1];a*=y;a+=f[0];b=y;
                }else{
                    a=f[3];a*=y;a+=f[2];a*=y;a+=f[1];a*=y;a+=f[0];
                    b=y;b*=y;
                }
                d=b*b-b+1;
                if(mpz_jacobi(a.get_mpz_t(),d.get_mpz_t())<0){km=max(km,k);ok=true;break;}
            }
            if(!ok){status=-1;return false;}
            Z u=mul(z,z,m);
            todo.push_back(u+(tag^1));
            todo.push_back(mul(u,z,m)+(tag^2));
        }
        status=1;return true;
    }
};
int main(int argc,char**argv){
    if(argc>1)cap=stoul(argv[1]);
    for(Z a=1;a<=3125;a*=5)for(Z b=1;b<=2401;b*=7)ks.push_back(a*b);
    sort(ks.begin(),ks.end());
    int p,q,len;cin>>p>>q>>len;
    vector<Poly> polys(p);
    for(auto &x:polys)x.read();
    int rejected=0,omitted=0;
    for(int j=0;j<q;j++){
        vector<int> r(len);for(auto& u:r)cin>>u;
        array<int,4> ind;for(auto& u:ind){cin>>u;if(!cin||u<0||u>=p)return 4;}
        sort(ind.begin(),ind.end(),[&](int a,int b){return polys[a].m<polys[b].m;});
        bool ok=false;
        for(auto limit:{1000UL,cap}){
            for(int i:ind)if(polys[i].test(limit)){ok=true;break;}
            if(ok)break;
        }
        if(ok)rejected++;
        else{
            for(auto u:r)cout<<u<<" ";
            for(int i:ind)cout<<i<<" "<<polys[i].m<<" "<<polys[i].status<<" ";
            cout<<endl;omitted++;
        }
    }
    cerr<<"pairs "<<q<<" passed "<<rejected<<" open "<<omitted<<" tested "<<tested<<" largest k "<<km<<"\n";
    return 0;
}

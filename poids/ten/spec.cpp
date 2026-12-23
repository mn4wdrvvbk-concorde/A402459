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

#include <unordered_set>
int main(){
    for(Z k=1;k<=30000;k+=2)if((729UL*3125*2401)%k==0)ks.push_back(k);
    unordered_set<Z> S;
    assert(36767UL*2314199==85086154633UL);
    for(Z m:{36767UL,2314199UL}){
        Z z=3;
        for(int i=0;i<11;i++)z=step(z,m);
        Z anchor=z,l=0;
        vector<int> ch(m);for(Z i=1;i<m;i++)ch[i]=jac(2*(i+1),m);
        do{
            Z word=0;
            for(Z h=0;h<64;h++){
                auto u=pw(z,ks.at(h),m);int c=ch[u];if(c==0)return 5;
                word=word*2+(c==-1);
            }
            if(m==36767UL)S.insert(word);
            else if(S.count(word))return 1;
            z=step(z,m);l++;
        }while(z!=anchor&&l<=m);
        if(z!=anchor)return 2;
        cout<<"signature cycle "<<m<<" length "<<l<<endl;
    }
    for(int i=0;i<5;i++){
        Term t;cin>>t.m>>t.sign>>t.period;
        if(!cin||!t.test())return 3;
        cout<<"passed "<<t.m<<" "<<t.sign<<" "<<t.period<<endl;
    }
    cout<<"All six passed."<<endl;
}

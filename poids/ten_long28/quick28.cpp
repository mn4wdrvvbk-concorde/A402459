// Second contrôle des longues orbites pour A402459.
// Compilateur C++17 avec __uint128_t. Aucun apport de bibliothèque externe.
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
using Z = std::uint64_t;
using W = __uint128_t;
inline int symbol(Z a,Z b){
    unsigned v=0;
    while(a){
        unsigned k=__builtin_ctzll(a);
        a>>=k;
        v^=(k&1u)&((b+2)>>2);
        if(a<b){
            v^=(a&b)>>1;
            std::swap(a,b);
        }
        a-=b;
    }
    return b==1?1-2*(int)(v&1u):0;
}
inline Z mult(Z x,Z y,Z m){
    if(m<(Z(1)<<32))return (x*y)%m;
    return (Z)((W)x*y%m);
}
inline Z pw(Z x,int e,Z m){
    Z a=1;
    while(e){
        if(e&1)a=mult(a,x,m);
        e>>=1;
        if(e)x=mult(x,x,m);
    }
    return a;
}
int main(){
    std::vector<int> K;
    for(int k=1;k<8000;++k)if((2048ULL*3125*2401)%k==0)K.push_back(k);
    std::size_t n;
    if(!(std::cin>>n)||n<1||n>10000)return 1;
    Z total=0, exceptions=0;
    for(std::size_t i=0;i<n;++i){
        Z id,m,period,inverse;
        std::array<int,18> sign;
        if(!(std::cin>>id>>m>>period>>inverse))return 2;
        if(m<=1||m>=(Z(1)<<60)||m%2==0||m%3==0||!period||period>=1000000000||!inverse||inverse>=m)return 3;
        for(auto& c:sign)if(!(std::cin>>c)||c < -1||c>1)return 4;
        Z z=3%m,first=0;
        int worst=0;
        for(Z j=0;j<period+61;++j){
            if(j==61)first=z;
            Z w=mult(z,inverse,m);
            bool killed=false;
            if(j>=6)for(int k:K){
                Z a=(k==1?w:(k==2?mult(w,w,m):pw(w,k,m)));
                if(symbol(m+1-a,m)*sign[k%18]==-1){
                    worst=std::max(worst,k);killed=true;break;
                }
            }
            if(j>=6&&!killed){
                std::cerr<<"No witness for "<<id<<" at m="<<j<<" state "<<z<<std::endl;
                ++exceptions; if (exceptions>10000) return 5;
            }
            z=mult(mult(z,z,m),z,m);
        }
        if(first!=z)return 6;
        total+=period+55;
        std::cout<<id<<" "<<m<<" "<<period<<" "<<worst<<" checked"<<std::endl;
    }
    std::string extra;
    if(std::cin>>extra)return 7;
    std::cout<<n<<" checked polynomials and "<<total<<" states, "<<exceptions<<" exceptions"<<std::endl;
    return 0;
}

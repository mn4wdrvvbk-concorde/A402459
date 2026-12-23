#include <cstdio>
using Z=unsigned long long;
Z cube(Z z,Z q){
    if(q<4294967296ULL)return ((z*z)%q*z)%q;
    return (__uint128_t(z)*z%q*z)%q;
}
int main(){
    Z q;
    while(scanf("%llu",&q)==1){
        if(q<2||q%2==0||q%3==0)return 1;
        Z z=3%q;
        for(int i=0;i<61;++i)z=cube(z,q);
        Z a=z,n=0;
        do{z=cube(z,q);++n;}while(z!=a && n<q);
        if(z!=a)return 2;
        printf("%llu %llu\n",q,n);
        fflush(stdout);
    }
}

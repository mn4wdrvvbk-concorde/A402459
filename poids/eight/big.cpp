// Direct full cyclotomic Jacobi checks, using GMP. No primality assumptions.
#include <gmp.h>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <cassert>
using I=unsigned long long;
inline I mul(I a,I b,I m){return (__uint128_t)a*b%m;}
inline I power(I b,I e,I m){I a=1;while(e){if(e&1)a=mul(a,b,m);b=mul(b,b,m);e/=2;}return a;}
int main(){
  std::vector<int> ks;
  for(int k=1;k<8000;++k) if((8LL*3125*2401*1331)%k==0)ks.push_back(k);
  I id,m,period;
  mpz_t num,den,p;
  mpz_inits(num,den,p,nullptr);
  long f[9];
  while(scanf("%llu%llu%llu",&id,&m,&period)==3){
    for(auto &b:f)if(scanf("%ld",&b)!=1)return 2;
    if(m<2 || m>1000000000000000000ULL || period==0)return 3;
    long c[9][6];
    for(int k:ks){
      for(int i=0;i<6;i++)c[k%9][i]=f[(k*i)%9]-f[(k*(6+i%3))%9];
    }
    I z=3,anchor=0,worst=0,fails=0;
    for(I i=0;i<period+60;i++){
      if(i<6){z=mul(mul(z,z,m),z,m);continue;}
      if (i==60)anchor=z;
      bool hit=false;
      for(int k:ks){
        I Y=power(z,k,m);
        const long* a=c[k%9];
        mpz_set_si(num,a[5]);
        for(int j=4;j>=0;j--){
          mpz_mul_ui(num,num,Y);
          if(a[j]>=0)mpz_add_ui(num,num,a[j]);else mpz_sub_ui(num,num,-a[j]);
        }
        mpz_ui_pow_ui(p,Y,3);mpz_add_ui(den,p,1);mpz_mul(den,den,p);mpz_add_ui(den,den,1);
        if(mpz_jacobi(num,den)==-1){hit=true;worst=std::max(worst,(I)k);break;}
      }
      if(!hit){if(++fails<6){printf("miss %llu %llu %llu\n",id,i,z);fflush(stdout);}}
      z=mul(mul(z,z,m),z,m);
    }
    if(z!=anchor)return 4;
    printf("%llu %llu %llu max_k %llu failures %llu\n",id,m,period,worst,fails);fflush(stdout);
  }
  mpz_clears(num,den,p,nullptr);
}

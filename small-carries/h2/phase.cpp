#include <gmpxx.h>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using U=__uint128_t;
using I=__int128_t;
using W=uint64_t;
using Z=mpz_class;
const int B=512,K=20;
const Z MOD=Z(1)<<B;
const Z beta=sqrt(Z(1)<<(2*B-1));
const Z linear=(2*beta)%MOD;
I pw[74];
int i,m_min,m_max;
long long counts[2][74], matches[2][74];
std::vector<W> low_phases[2];
int indices[2][(1<<K)+1];
Z z(U x) {
  Z a=(unsigned long)(x>>64);
  a<<=64;
  a+=(unsigned long)x;
  return a;
}
W phase(const Z &x){
  Z a=x>>(B-64);
  return a.get_ui();
}
template<int residue> void low(int j,U v,U q,int r) {
  if(j==i){
    low_phases[r].push_back(phase(linear*z(v)));
    return;
  }
  U d=pw[j];
  unsigned s=q%3;
  if(s!=0) low<residue>(j+1,v,q/3,0);
  if(r==1 && s!=residue) low<residue>(j+1,v+d,(q+2*v+d)/3,1);
  if(r==0 && s!=3-residue) low<residue>(j+1,v+2*d,(q+4*v+4*d)/3,1);
}
struct Coeff {Z a,b,c;W tolerance;};
Coeff coeff[2][74];
void prepare(){
  low<1>(6,142,142*142/729,0);low<1>(6,412,412*412/729,1);low<2>(6,20,20*20/729,0);
  for(int r:{0,1}){
    auto &v=low_phases[r];std::sort(v.begin(),v.end());
    printf("low %d parity %d count %zu\n",i,r,v.size());fflush(stdout);
    int at=0;
    for(int j=0;j<(1<<K);j++){
      indices[r][j]=at;
      while(at<(int)v.size() && (v[at]>>(64-K))==(W)j)at++;
    }
    indices[r][1<<K]=at;
    assert(at==(int)v.size());
  }
  for(int e:{0,1})for(int m=m_min;m<=m_max;m++){
    const int n=2*(m+i-1)-e;
    assert(n-m>=12);
    Z d=z(pw[i]), T;
    mpz_ui_pow_ui(T.get_mpz_t(),3,n);
    auto &s=coeff[e][m];
    s.a=beta*T%MOD;
    s.b=(MOD-(linear*d)%MOD);
    s.c=beta*d*d/T%MOD;
    s.tolerance=5+W((U(108)<<64)/U(pw[m]));
  }
}
bool close(int r,W val,W tol){
  auto &v=low_phases[r];
  W x=val-tol;
  int j=x>>(64-K);
  auto a=v.begin()+indices[r][j],b=v.begin()+indices[r][j+1];
  auto it=std::lower_bound(a,b,x);
  return (it==v.end()?v.front():*it)-x<=tol+tol;
}
void high(int e,int m,I P,I E){
  const I d=pw[m],H=e?27:9;
  if(E<=-4*d || E>H*(P+1)-2*d+d/1000)return;
  counts[e][m]++;
  if(m>=m_min){
    int r=P%2;
    Z t=z(P/2);
    auto &s=coeff[e][m];
    W val=phase(s.a+t*(s.b+(MOD-s.c)*t));
    if(close(r,val,s.tolerance))matches[e][m]++;
  }
  if(m==m_max)return;
  for(int a:{0,1})for(int b:{1,2})high(e,m+1,3*P+a,9*E+12*d*b-H*a*(6*P+a));
}
int main(int argc,char**argv){
  static_assert(sizeof(unsigned long)==8);
  assert(argc==4);
  i=atoi(argv[1]);m_min=atoi(argv[2]);m_max=atoi(argv[3]);
  assert(12<=i && i<=70 && 12<=m_min && m_min<=m_max && m_max<=73);
  pw[0]=1;for(int j=1;j<=73;j++)pw[j]=3*pw[j-1];
  prepare();
  bool clean=true;
  for(int e:{0,1}){
    for(int Q:{1,2})high(e,1,1,12*Q-(e?27:9));
    for(int m=1;m<=m_max;m++){
      printf("prefix %d parity %d count %lld",m,e,counts[e][m]);
      if(m>=m_min){
        printf(" n %d hits %lld",2*(i+m-1)-e,matches[e][m]);
        if(matches[e][m])clean=false;
      }
      putchar('\n');
    }
    fflush(stdout);
  }
  return !clean;
}

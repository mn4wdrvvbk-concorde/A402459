#include <gmpxx.h>
#include <vector>
#include <algorithm>
#include <cstdio>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
using namespace std;
using Z=mpz_class;
using I=__int128_t;
using U=unsigned long;
Z big(I x){
 assert(x>=0);
 return (Z(U(x>>64))<<64)+U(x);
}
Z pow3(int n){assert(n>=0); Z a;mpz_ui_pow_ui(a.get_mpz_t(),3,n);return a;}
Z root(Z x){Z u;mpz_sqrt(u.get_mpz_t(),x.get_mpz_t());return u;}
Z mod(Z x,Z y){Z u;mpz_mod(u.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());return u;}
struct Leaf{U key,key2; I v,x;};
vector<Leaf> pool;
int n,h,i,m,r,prec,c;
Z T,p,q,inv,scale,rt,step,divisor,V;
U rad,rad2;Z q2;
long long tops,pairs,mid,legal,solutions;
Z phase(Z z,Z a){
 // floor of 2^64 * q * (z/(T sqrt(2)) - a)/3^(i-1), with sqrt(2) approximated from below.
 Z f=q*(rt*z-((a*T)<<(prec+1)));
 Z res;
 mpz_fdiv_q(res.get_mpz_t(),f.get_mpz_t(),divisor.get_mpz_t());return res;
}
U lo(Z a){return mod(a,scale).get_ui();}
// Key approximations in units of 2^-64. All terms reduced modulo 2^320.
struct Fixed {
 U a[5]={};
 void set(Z z,Z x){
  Z f=q*(rt*z-((x*T)<<(prec+1)));
  f<<=256;
  mpz_fdiv_q(f.get_mpz_t(),f.get_mpz_t(),divisor.get_mpz_t());
  f=mod(f,Z(1)<<320);
  for(int j=0;j<5;j++){ a[j]=f.get_ui(); f>>=64; }
 }
 Fixed mul(I x)const{
  assert(x>=0);
  Fixed c;
  U y[2]={U(x),U(x>>64)};
  for(int j=0;j<2;j++){
   __uint128_t carry=0;
   for(int k=0;k<5-j;k++){
    __uint128_t t=__uint128_t(a[k])*y[j]+carry+c.a[k+j];
    c.a[k+j]=U(t);carry=t>>64;
   }
  }
  return c;
 }
};
Fixed cv,cx,c0,c1,c2,bv,bx,b0,b1,b2;
void low(int j,I D,I v,I x,I f,I s,int carry){
 if(j==i){
  U key=cv.mul(v).a[4]+cx.mul(x).a[4];
  pool.push_back({key,bv.mul(v).a[4]+bx.mul(x).a[4],v,x});return;
 }
 for(int a=0;a<3;a++){
  if(((carry+2*a)%3+3)%3==2 || (s+2*v*a)%3==0)continue;
  I F=f-4*v*a-2*a*a*D;
  int b=int((-F%3)*(x/3%3)%3+3)%3;
  F+=4*(x/3)*b+2*b*b*(D/9);
  assert(F%3==0);
  low(j+1,D*3,v+D*a,x+(D/3)*b,F/3,(s+2*v*a+a*a*D)/3,(carry+2*a<0?-1:(carry+2*a)/3));
 }
}
bool legal3(Z a,int banned){
 while(a>0){
  if(mpz_tdiv_q_ui(a.get_mpz_t(),a.get_mpz_t(),3)==(unsigned)banned)return false;
 }
 return true;
}
void check(const Leaf &l,const Z &A,const Z &hi){
 pairs++;
 Z v=big(l.v),x=big(l.x),k=(hi+phase(-2*T*v,x)+(scale>>1))>>64;
 Z w=mod(k*inv,q);
 if(w>=V)return;
 mid++;
 Z u=A+w*step+v;
 if(u*u/T!=c||10*u>=T||!legal3(2*u-c-1,2)||!legal3((c+1)*T-1-u*u,2))return;
 legal++;
 Z xx=(T*T+1)/2-2*u*T+u*u;
 Z X=root(xx);
 if(X*X==xx){
  solutions++; cout<<"WITNESS n="<<n<<" u="<<u<<" x="<<X<<endl;
 }
}
constexpr U bits=20; unsigned int bins[(1UL<<bits)+1];
void top(I P,I E,I B,int j){
 // A=2u-c-1 prefix P, u^2 prefix cB+Q
 if(j==m){
  tops++;
  I H=P/2; U z=c0.a[4]+c1.mul(H).a[4]+c2.mul(H).mul(H).a[4];
  Z A,hi;bool built=false,got=false;U z2=0;
  auto range=[&](U a,U b){
   auto it=pool.begin()+bins[a>>(64-bits)]; while(it!=pool.end() && it->key<a) ++it;
   for(;it!=pool.end() && it->key<=b;it++){
    if(!got){z2=b0.a[4]+b1.mul(H).a[4]+b2.mul(H).mul(H).a[4];got=true;}
    if((z2-it->key2)>rad2 && (it->key2-z2)>rad2)continue;
    if(!built){ A=big(H)*step*V;hi=phase((T-2*A)*T-A*A,0);built=true;}
    check(*it,A,hi);
   }
  };
  if(z-rad>z+rad){range(0,z+rad);range(z-rad,UINT64_MAX);}
  else range(z-rad,z+rad);
  return;
 }
 I N=3*B, fac=(n%2?27:9);
 for(int a=0;a<=1;a++){
  I R=P*3+a;
  I right=fac*(501*R+126)-998*N;
  for(int b:{1,2}){
   I D=9*E+12*B*b-fac*(6*P*a+a*a);
   if(D<=-4*N||500*D>=right)continue;
   top(R,D,N,j+1);
  }
 }
}
int main(int argc,char**argv){
 assert(argc==5 && sizeof(unsigned long)==8);
 c=atoi(argv[4]);assert(c==8 || c==12);n=atoi(argv[1]);i=atoi(argv[2]);m=atoi(argv[3]);h=(n+1)/2;r=h+1-m-i;
 assert(i>=6 && i<=60 && m<=66 && r>=0 && n-m>=7 && m<=h-2 && h+1-m>=10);
 T=pow3(n);V=pow3(r);step=pow3(i);scale=Z(1)<<64;
 prec=4*n+256;rt=root(Z(2)<<(2*prec));divisor=((step/3)*T)<<(prec+1-64);
 Z best=scale,nextBest=scale;Z a=1,b=1;
 while(b<step*pow3(m)){
  if(b%3!=0 && b>V){
   Z delta=scale*192*b/pow3(m+i)+scale*3*V/b+20;
   if(delta<best){nextBest=best;q2=q;best=delta;p=a;q=b;}
   else if(delta<nextBest && b!=q){nextBest=delta;q2=b;}
  }
  Z next=a+2*b;b+=a;a=next;
 }
 assert(best<scale/2 && nextBest<scale/2);rad2=nextBest.get_ui();rad=best.get_ui(); Z t=3*p;
 int ok=mpz_invert(inv.get_mpz_t(),t.get_mpz_t(),q.get_mpz_t());assert(ok);
 cv.set(2*T,0);cx.set(0,-1);c0.set(T*T,0);c1.set(-2*T*step*V,0);c2.set(-step*step*V*V,0);
 swap(q,q2); bv.set(2*T,0);bx.set(0,-1);b0.set(T*T,0);b1.set(-2*T*step*V,0);b2.set(-step*step*V*V,0);swap(q,q2);
 if(i>=36)pool.reserve(11000000);
 for(I v=1;v<729;v++)if(legal3(big((2*v-c-1+729)%729),2)&&legal3(big(v*v%729+729),0)){
  for(I x=0;x<243;x++)if((2*x*x-2*v*v-1)%729==0){
   assert(x%3==0 && x%9!=0);
   low(6,729,v,x,(2*x*x-2*v*v-1)/729,v*v/729,(2*v-c-1<0?-1:(2*v-c-1)/729));
  }
 }
 assert(!pool.empty());
 sort(pool.begin(),pool.end(),[](const Leaf&a,const Leaf&b){return a.key<b.key;});
 size_t at=0;assert(pool.size()<20000000);
 for(U j=0;j<(1UL<<bits);j++){while(at<pool.size() && (pool[at].key>>(64-bits))<j)at++;bins[j]=at;}
 for(int head=0;head<=1;head++)top(head,4*c-(n%2?27:9)*head,1,0);
 cout<<c<<" "<<n<<" "<<i<<" "<<m<<" "<<r<<" "<<q<<" "<<rad<<" "<<q2<<" "<<rad2<<" "<<pool.size()<<" "<<tops<<" "<<pairs<<" "<<mid<<" "<<legal<<" "<<solutions<<endl;
}

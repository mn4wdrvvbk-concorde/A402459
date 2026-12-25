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
Z J,LX=3596,Sinv,ix,p2,J0,W,X0,Y0;
Z T,R5,p,q,inv,scale,rt,step,divisor,V;
U rad,rad2;Z q2;
long long tops,pairs,mid,legal,solutions;
Z phase(Z z,Z a,Z b){
 // Scaled phase for x = X0 modulo LX and y = W*x+Y0 modulo J.
 Z f=q*(rt*z-((a*R5)<<(prec+1)))-((p*step*ix*b*R5*J0)<<prec);
 Z res;
 mpz_fdiv_q(res.get_mpz_t(),f.get_mpz_t(),divisor.get_mpz_t());return res;
}
U lo(Z a){return mod(a,scale).get_ui();}
// Key approximations in units of 2^-64. All terms reduced modulo 2^320.
struct Fixed {
 U a[5]={};
 void set(Z z,Z x,Z b){
  Z f=q*(rt*z-((x*R5)<<(prec+1)))-((p*step*ix*b*R5*J0)<<prec);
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
Fixed cv,cx,c0[2],c1[2],c2,bv,bx,b0[2],b1[2],b2;
void low(int j,I D,I v,I x,I f,I s,int carry){
 if(s%3==2)return;
 if(j==i){
  U key=cv.mul(v).a[4]+cx.mul(x).a[4];
  pool.push_back({key,bv.mul(v).a[4]+bx.mul(x).a[4],v,x});return;
 }
 for(int a=0;a<3;a++){
  if((carry+2*a)%3==2)continue;
  I F=f-4*v*a-2*a*a*D;
  int b=int((-F%3)*(x%3)%3+3)%3;
  F+=4*x*b+2*b*b*D;
  assert(F%3==0);
  low(j+1,D*3,v+D*a,x+D*b,F/3,(s+2*v*a+a*a*D)/3,(carry+2*a)/3);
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
 Z v=big(l.v),x=big(l.x),k=(hi+phase(2*R5*v,x+step*Sinv*(W*v-x),v)+(scale>>1))>>64;
 Z w=mod(LX*k*inv-ix*(T+A+v-X0),LX*q);
 if(w==LX*q-1)w=-1;
 if(w>=V)return;
 mid++;
 Z u=A+w*step+v;
 if(u<=0||u*u/T!=c||4*u>=T||!legal3(2*u+c,2)||!legal3(u*u-c*T,2))return;
 legal++;
 Z xx=(5*T*T-1)/2+2*u*T+u*u;
 Z X=root(xx);
 if(X*X==xx){
  solutions++; cout<<"WITNESS n="<<n<<" u="<<u<<" x="<<X<<endl;
 }
}
constexpr U bits=GRID, side=1UL<<bits;
unsigned int bins[side*side+1];
U cell(U a,U b){ return (a<<(bits))|b; }
U chunk(U x){ return x>>(64-bits); }
U idx(const Leaf &a){ return cell(chunk(a.key),chunk(a.key2)); }
void top(I P,I Q,I E,I B,int j){
 if(j==m){
  tops++;
  I H=P/2;
  int e=int(P%2);
  U z=c0[e].a[4]+c1[e].mul(H).a[4]+c2.mul(Q).a[4];
  U z2=b0[e].a[4]+b1[e].mul(H).a[4]+b2.mul(Q).a[4];
  Z A,hi;bool built=false;
  auto visit=[&](U x,U y){
   U k=cell(x,y);
   for(unsigned int t=bins[k];t<bins[k+1];++t){
    const Leaf &it=pool[t];
    if((z-it.key)>rad && (it.key-z)>rad)continue;
    if((z2-it.key2)>rad2 && (it.key2-z2)>rad2)continue;
    if(!built){
     A=big(H)*step*V;
     Z WQ=4*big(Q)+1;
     hi=phase((5*T+2*A)*R5+3*WQ,step*Sinv*(W*(T+A)+Y0),T+A-X0);
     built=true;
    }
    check(it,A,hi);
   }
  };
  U x=chunk(z-rad),X=chunk(z+rad),y=chunk(z2-rad2),Y=chunk(z2+rad2);
  visit(x,y);
  if(x!=X)visit(X,y);
  if(y!=Y)visit(x,Y);
  if(x!=X && y!=Y)visit(X,Y);
  return;
 }
 I N=3*B, fac=(n%2?27:9);
 for(int a=0;a<=1;a++){
  I R=P*3+a;
  I right=fac*(4*R+1);
  for(int b:{0,1}){
   I D=9*E+12*B*b-fac*(6*P*a+a*a);
   if(500*D< -1000*N-fac*R||4*D>=right)continue;
   top(R,3*Q+b,D,N,j+1);
  }
 }
}
int main(int argc,char**argv){
 assert(argc==9 && sizeof(unsigned long)==8);
 c=atoi(argv[4]);assert(c==7 || c==9 || c==12 || c==13 || c==15);n=atoi(argv[1]);i=atoi(argv[2]);m=atoi(argv[3]);h=(n+1)/2;r=h+1-m-i;
 assert(n==449 && m>=30 && h+1-m>=80);assert(i>=20 && i<=40 && m<=66 && r>=0 && n-m>=7 && m<=h-2 && h+1-m>=10);
 T=pow3(n);R5=20*pow3(m);V=pow3(r);step=pow3(i);scale=Z(1)<<64;
 int okx=mpz_invert(ix.get_mpz_t(),step.get_mpz_t(),LX.get_mpz_t());assert(okx);
 J0=Z(argv[5]);W=Z(argv[6]);X0=Z(argv[7]);Y0=Z(argv[8]);
 J=1798*J0;
 assert(J0>1 && (3*T*T-1)%(2*J0)==0 && W>=0 && W<J && (W*W-1)%J0==0 && W%1798==0);
 int oky=mpz_invert(Sinv.get_mpz_t(),step.get_mpz_t(),J.get_mpz_t());assert(oky);
 prec=4*n+256;rt=root((Z(2)<<(2*prec))/5);divisor=(step*R5*J)<<(prec+1-64);
 Z best=scale,nextBest=scale;
 Z den=J0<<prec, an=2*(rt+((J-W)<<prec));
 Z A=an,C=den,aa=0,bb=1,a=1,b=0;
 while(C!=0 && b<step*pow3(m)*J){
  Z digit=A/C,t=A%C;A=C;C=t;
  Z na=digit*a+aa,nb=digit*b+bb;aa=a;bb=b;a=na;b=nb;
  if(b*LX>V+1 && b<step*pow3(m)*J){
   Z delta=scale*b/(20*pow3(m+i)*J)+scale*V*(abs(b*an-a*den)+2*b)/(den*LX)+20;
   if(delta<best){nextBest=best;q2=q;p2=p;best=delta;p=a;q=b;}
   else if(delta<nextBest && b!=q){nextBest=delta;q2=b;p2=a;}
  }
 }
 if(nextBest>=(scale>>(1+bits)))return 42;
 rad2=nextBest.get_ui();rad=best.get_ui();Z t=-p;
 int ok=mpz_invert(inv.get_mpz_t(),t.get_mpz_t(),q.get_mpz_t());assert(ok);
 assert(rad<(1UL<<(63-bits)) && rad2<(1UL<<(63-bits)));
 auto init=[&](Fixed &fv,Fixed &fx,Fixed *f0,Fixed *f1,Fixed &f2){
  Z D=step*V;
  fv.set(-2*R5,-step*Sinv*W,-1);
  fx.set(0,step*Sinv-1,0);
  f2.set(12,0,0);
  for(int e=0;e<2;++e){
   f0[e].set(5*T*R5+3,step*Sinv*(W*T+Y0),T-X0);
   f1[e].set(2*R5*D,step*Sinv*W*D,D);
  }
 };
 init(cv,cx,c0,c1,c2);
 swap(q,q2);swap(p,p2);init(bv,bx,b0,b1,b2);swap(p,p2);swap(q,q2);
 pool.reserve(1500000);
 for(I v=3;v<729;v+=3)if(v%(c<9?9:27) && legal3(big((2*v+c)%729),2)&&legal3(big(v*v%729),2)){
  for(I x=0;x<729;x++)if((2*x*x-2*v*v+1)%729==0){
   assert(x%3!=0);
   low(6,729,v,x,(2*x*x-2*v*v+1)/729,v*v/729,(2*v+c)/729);
  }
 }
 assert(!pool.empty());
 sort(pool.begin(),pool.end(),[](const Leaf&a,const Leaf&b){return idx(a)<idx(b);});
 size_t at=0;assert(pool.size()<20000000);
 for(U j=0;j<=side*side;j++){while(at<pool.size() && idx(pool[at])<j)at++;bins[j]=at;}
 assert(at==pool.size());
 for(int head=0;head<=1;head++)top(head,c,4*c-(n%2?27:9)*head,1,0);
 cout<<c<<" "<<n<<" "<<i<<" "<<m<<" "<<r<<" "<<q<<" "<<rad<<" "<<q2<<" "<<rad2<<" "<<pool.size()<<" "<<tops<<" "<<pairs<<" "<<mid<<" "<<legal<<" "<<solutions<<endl;
}

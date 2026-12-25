#include <thread>
#include <mutex>
#include <atomic>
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
using UI=__uint128_t;
struct Wide {
 UI l; U h;
 Wide(I x=0):l(x),h(x<0?~0UL:0){}
 Wide(UI l,U h):l(l),h(h){}
 friend Wide operator+(Wide a,Wide b){UI c=a.l+b.l;return {c,a.h+b.h+(c<a.l)};}
 friend Wide operator-(Wide a,Wide b){return {a.l-b.l,a.h-b.h-(a.l<b.l)};}
 friend Wide operator*(Wide a,int k){
   if(k<0)return Wide(0)-a*(-k);
   UI x=UI(U(a.l))*k,y=(a.l>>64)*k+(x>>64);
   return {(y<<64)|U(x),a.h*k+U(y>>64)};
 }
 friend Wide operator*(int k,Wide a){return a*k;}
 friend bool operator<=(Wide a,Wide b){return a.h==b.h?a.l<=b.l:(a.h^(1UL<<63))<(b.h^(1UL<<63));}
 friend bool operator>(Wide a,Wide b){return !(a<=b);}
};
Z big(Wide x){
 assert(0<=x);
 return (Z(x.h)<<128)+(Z(U(x.l>>64))<<64)+U(x.l);
}
Z pow3(int n){assert(n>=0); Z a;mpz_ui_pow_ui(a.get_mpz_t(),3,n);return a;}
Z root(Z x){Z u;mpz_sqrt(u.get_mpz_t(),x.get_mpz_t());return u;}
Z mod(Z x,Z y){Z u;mpz_mod(u.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());return u;}
constexpr int bits=GRID, width=1<<bits,mask=width-1;
constexpr U unit=1UL<<40, modK=2*59049, base=modK*unit;
struct Key{
 U a,b;
 Key operator+(Key y)const{return {a+y.a,b+y.b};}
};
struct Low{I v,x;};
struct Entry{U a,b;unsigned int id,s;};
vector<Low> lows;
vector<Entry> tmp,grid;
unsigned int bins[width*width+1];
int n,h,i,m,r,prec;
Z J,w,lam,inv,an,den,G,c0,invG;
long g0,g1,g2;
Z T,S,V,B,D,R,M,q[2],p[2],alphaNum;
long det;
U rad[2];long a0,a1;
thread_local long long tops,pairs,mid,late,legal,solutions;
Key lk[80][3][3],hk[90][2][2];
Z floorZ(Z a,Z b){Z v;mpz_fdiv_q(v.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return v;}
// x = (T-2u-u^2/T)/sqrt(2) + error; alpha=3/sqrt(2)
// Modified phases include the two affine parts of beta, denominator J.
Z hi(int j,Z P,Z Q){return G*q[j]*alphaNum*(4*B*(T-P*D)-4*Q-3)-(q[j]*an-p[j]*den)*V*B*S-4*B*S*R*G*q[j]*(inv*3*w*T-lam*P*V)-4*B*S*den*p[j]*(2*invG*c0-P*V);}
Z lo(int j,Z v,Z x){return 4*B*G*q[j]*(2*alphaNum*v+3*R*x-S*R*inv*3*(w*v+x))-4*B*S*den*p[j]*2*invG*v;}
Key keys(Z a,Z b){return {mod(floorZ(a*unit,M),base).get_ui(),mod(floorZ(b*unit,M),base).get_ui()};}
unsigned int indexOf(U a,U b){return (((a>>(40-bits))&mask)<<bits)|((b>>(40-bits))&mask);}
void low(int j,I d,I v,I x,I f,I s,int carry,Key z){
 if(j==i){
  tmp.push_back({z.a,z.b,(unsigned)lows.size(),(unsigned)(s%59049)});
  lows.push_back({v,x});return;
 }
 for(int a=0;a<3;a++){
  if((carry+2*a)%3==2 || (s+2*v*a)%3==0)continue;
  I F=f-4*v*a-2*a*a*d;
  int b=int((-F%3)*(x/3%3)%3+3)%3;
  F+=4*(x/3)*b+2*b*b*(d/9);
  assert(F%3==0);
  low(j+1,d*3,v+d*a,x+(d/3)*b,F/3,(s+2*v*a+a*a*d)/3,(carry+2*a)/3,z+lk[j][a][b]);
 }
}
bool digits(Z a,int banned){
 while(a>0)if(mpz_tdiv_q_ui(a.get_mpz_t(),a.get_mpz_t(),3)==(unsigned)banned)return false;
 return true;
}
I smallS=1;bool evenOK[59049],nzOK[59049];
void check(const Entry &e,Wide P,Wide Q,U a,U b){
 pairs++;
 long t0=(long(a%base)-long(e.a%base)+long(unit)/2L);
 long t1=(long(b%base)-long(e.b%base)+long(unit)/2L);
 t0=(t0+long(base))>>40;t1=(t1+long(base))>>40;
 long k=((a0*t0+a1*t1)%long(modK)+long(modK))%long(modK);
 auto &l=lows[e.id];
 k=(k+g0+g1*long(l.v%modK)+g2*long(P.l%modK))%long(modK);
 if((k+P.l)%2)return;
 if(!evenOK[(k+(2*l.v-1)/smallS)%59049])return;
 if(!nzOK[(e.s+(l.v%59049)*k)%59049])return;
 mid++;
 Z v=big(l.v),x=big(l.x),H=big(P),W=big(Q);
 Z k0=floorZ(hi(0,H,W)-lo(0,v,x)+M/2,M);
 Z k1=floorZ(hi(1,H,W)-lo(1,v,x)+M/2,M);
 Z K=2*invG*(c0-v)-H*V+G*(q[1]*k0-q[0]*k1)*det;
 assert(mod(K,modK)==k);
 if(K< -2||K>V/2+1)return;
 late++;
 Z u=v+S*((H*V+K)/2);
 if(u*u>=T||10*u>=T||!digits(2*u-1,2)||!digits(T-1-u*u,2))return;
 legal++;
 Z xx=(T*T+1)/2-2*u*T+u*u;
 Z X=root(xx);
 if(X*X==xx){solutions++; cout<<"WITNESS n="<<n<<" u="<<u<<" x="<<X<<endl;}
}

const thread::id mainID=this_thread::get_id();
struct Task{Wide P,Q,E,d; int j; Key z;};
vector<Task> tasks;
void top(Wide P,Wide Q,Wide E,Wide d,int j,Key z){
 if(j==min(32,m-1) && this_thread::get_id()==mainID){tasks.push_back({P,Q,E,d,j,z});return;}
 if(j==m){
  tops++;
  U a=z.a,b=z.b;
  unsigned x1=((a-rad[0])>>(40-bits))&mask,x2=((a+rad[0])>>(40-bits))&mask;
  unsigned y1=((b-rad[1])>>(40-bits))&mask,y2=((b+rad[1])>>(40-bits))&mask;
  for(unsigned x=x1;;x=(x+1)&mask){
   for(unsigned y=y1;;y=(y+1)&mask){
    unsigned id=(x<<bits)|y;
    for(unsigned t=bins[id];t<bins[id+1];t++){
     Entry &e=grid[t];
     if(((a-e.a+rad[0])&(unit-1))>2*rad[0]||((b-e.b+rad[1])&(unit-1))>2*rad[1])continue;
     check(e,P,Q,a,b);
    }
    if(y==y2)break;
   }
   if(x==x2)break;
  }
  return;
 }
 Wide N=3*d; int fac=(n%2?27:9);
 for(int a=0;a<=1;a++){
  Wide W=P*3+a, right=fac*(4*W+1)-8*N;
  for(int b:{1,2}){
   Wide F=9*E+12*d*b-fac*(6*P*a+a*a);
   if(F<=-4*N||4*F>right)continue;
   top(W,3*Q+b,F,N,j+1,z+hk[j][a][b-1]);
  }
 }
}
int main(int argc,char**argv){
 assert(argc==6&&sizeof(unsigned long)==8);
 n=atoi(argv[1]);i=atoi(argv[2]);m=atoi(argv[3]);h=(n+1)/2;r=h+1-m-i;
 assert(i>=10&&i<=65&&m>=10&&m<=88&&h+1-2*m>=10&&r>=10&&n/2-m>=15);
 T=pow3(n);S=pow3(i);V=pow3(r);B=pow3(m);D=S*V;prec=4*n+256;
 for(int l=0;l<i;l++)smallS*=3;
 R=Z(1)<<prec;alphaNum=root(18*R*R)/2;J=Z(argv[4]);w=Z(argv[5]);
 assert(J>0 && (T*T-1)%(2*J)==0 && (w*w-1)%J==0 && J%2==1);
 assert(n>=5 && n%2==1 && n%3 && m<=80);
 for(int z=2;z*z<=n;z++)assert(n%z);
 assert(w%(4*n)==0);
 J*=2*n;
 G=4*n*n;c0=(T+1)/4;
 int okG=mpz_invert(invG.get_mpz_t(),S.get_mpz_t(),G.get_mpz_t());assert(okG);
 g0=mod(2*invG*c0,modK).get_si();g1=mod(-2*invG,modK).get_si();g2=mod(-V,modK).get_si();
 inv=0;
 if(J>1){int ok=mpz_invert(inv.get_mpz_t(),S.get_mpz_t(),J.get_mpz_t());assert(ok);}
 lam=mod(3*w/2,J)-J;
 den=R*J;an=G*(alphaNum-lam*R);M=4*B*S*den*G;
 Z a=0,b=1,aa=1,bb=0,best=Z(unit)*unit,prev=unit;
 Z A=an,C=den;
 while(b<2*S*B*J){
  Z digit=A/C;Z t=A%C;A=C;C=t;
  Z na=digit*aa+a,nb=digit*bb+b;
  Z err=abs(na*den-nb*an)+nb*G;
  Z radius=54*unit*nb/(100*S*B*J)+unit*err*(V+8)/(4*den*G)+500;
  if(bb>0&&radius*prev<best){
   q[0]=bb;q[1]=nb;p[0]=aa;p[1]=na;best=radius*prev;
   rad[0]=prev.get_ui();rad[1]=radius.get_ui();
  }
  prev=radius;a=aa;b=bb;aa=na;bb=nb;
 }
 if(best>=Z(unit)*unit||rad[0]>=unit/4||rad[1]>=unit/4)return 42;
 Z del=p[0]*q[1]-p[1]*q[0];det=del.get_si();assert(abs(del)==1);
 a0=mod(G*q[1]*det,modK).get_si();a1=mod(-G*q[0]*det,modK).get_si();
 for(int x=0;x<59049;x++){
  int v=x;evenOK[x]=nzOK[x]=true;
  for(int j=0;j<10;j++){if(v%3==2)evenOK[x]=false;if(! (v%3))nzOK[x]=false;v/=3;}
 }
 for(int j=6;j<i;j++){
  Z d=pow3(j);
  for(int a=0;a<3;a++)for(int b=0;b<3;b++)
   lk[j][a][b]=keys(lo(0,d*a,d/3*b),lo(1,d*a,d/3*b));
 }
 for(int j=0;j<m;j++){
  Z d=pow3(m-1-j);
  for(int a=0;a<2;a++)for(int b=1;b<=2;b++)
   hk[j][a][b-1]=keys(hi(0,d*a,d*b)-hi(0,0,0),hi(1,d*a,d*b)-hi(1,0,0));
 }
 size_t cap=9500000;
 if(i>60)for(int j=60;j<i;j++)cap=cap*135/100;
 if(i>=55){lows.reserve(cap);tmp.reserve(cap);}
 {
  for(I v:{20,142,412})for(I x=0;x<243;x++)if((2*x*x-2*v*v-1)%729==0)
   low(6,729,v,x,(2*x*x-2*v*v-1)/729,v*v/729,(2*v-1)/729,keys(lo(0,big(v),big(x)),lo(1,big(v),big(x))));

 }
 assert(tmp.size()<100000000);
 for(auto &l:tmp)bins[indexOf(l.a,l.b)+1]++;
 for(int j=1;j<=width*width;j++)bins[j]+=bins[j-1];
 grid.resize(tmp.size());
 for(auto &l:tmp)grid[--bins[indexOf(l.a,l.b)+1]]=l;
 for(int j=0;j<width*width;j++)bins[j]=bins[j+1];
 bins[width*width]=tmp.size();
 vector<Entry>().swap(tmp);
 top(0,0,0,1,0,keys(hi(0,0,0),hi(1,0,0)));
 constexpr size_t groups=256;
 bool done[groups]={};
 if(argc==6 && getenv("RESUME")) {
   size_t g; long long a[6];
   while(cin>>g){
    assert(g<groups && !done[g]);
    for(auto &v:a) {cin>>v; assert(cin && v>=0);}
    done[g]=true;
    tops+=a[0];pairs+=a[1];mid+=a[2];late+=a[3];legal+=a[4];solutions+=a[5];
   }
 }
 atomic<size_t> cursor{0};
 long long sums[6]={tops,pairs,mid,late,legal,solutions};
 mutex lock;
 vector<thread> workers;
 for(int k=0;k<WORKERS;k++)workers.emplace_back([&]{
  for(;;){
   size_t g=cursor.fetch_add(1);
   if(g>=groups)break;
   if(done[g])continue;
   tops=pairs=mid=late=legal=solutions=0;
   for(size_t t=g;t<tasks.size();t+=groups){
    auto w=tasks[t];top(w.P,w.Q,w.E,w.d,w.j,w.z);
   }
   lock_guard<mutex> guard(lock);
   sums[0]+=tops;sums[1]+=pairs;sums[2]+=mid;sums[3]+=late;sums[4]+=legal;sums[5]+=solutions;
   if(getenv("RESUME"))fprintf(stderr,"%zu %lld %lld %lld %lld %lld %lld\n",g,tops,pairs,mid,late,legal,solutions);
  }
 });
 for(auto &t:workers)t.join();
 tops=sums[0];pairs=sums[1];mid=sums[2];late=sums[3];legal=sums[4];solutions=sums[5];
 cout<<n<<" "<<i<<" "<<m<<" "<<r<<" "<<p[0]<<" "<<q[0]<<" "<<p[1]<<" "<<q[1]<<" "<<rad[0]<<" "<<rad[1]<<" "<<lows.size()<<" "<<tops<<" "<<pairs<<" "<<mid<<" "<<late<<" "<<legal<<" "<<solutions<<endl;
}

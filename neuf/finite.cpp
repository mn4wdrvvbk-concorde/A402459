// Verify order-3 directions for nine interior zeros, with exact elementary reciprocity.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <string>
#include <vector>
#include <unordered_map>
#include <numeric>
#include <tuple>
#include <limits>
#include <gmpxx.h>
using namespace std;
using Z=unsigned long;
using I=long;
using W=__uint128_t;
using B=__int128_t;
static_assert(sizeof(Z)==8);
constexpr int N=11;
constexpr Z LIMIT=1UL<<62;
using R=array<int,N>;
using Poly=pair<I,I>;
using Coeff=array<I,3>;
struct Key{
 size_t operator()(Poly x) const{
   return Z(x.first)*0x54100725113637a9UL+Z(x.second)*0x79c701322721fa0bUL;
 }
};
struct Status{
 I state;     // 1 passed, 0 untested, -1 no witness found at m=miss, -2 large period or coefficients
 Z miss;
};
unordered_map<Poly,Status,Key> cache;
unordered_map<Z,Z> periods;
Z cap=1000, base2=10, base3=5,base5=2, base7=1;
Z worst_k=0,steps=0,states=0,misses=0,large=0;
bool cross=false;
vector<Z> ks;

I positive(B a,Z n){
 I r=a%B(n);
 return r<0?r+I(n):r;
}
Z product(Z a,Z b,Z n){return n<(1UL<<32)?a*b%n:W(a)*b%n;}
Z power(Z a,Z k,Z n){
 Z t=1%n;
 while(k){
    if(k&1)t=product(t,a,n);
    k>>=1;
    if(k)a=product(a,a,n);
 }
 return t;
}
// z = 3^((3^j-1)/2), so w = 3 z^2 and the next z is zw.
Z step(Z z,Z m){
  Z w=(3*product(z,z,m))%m;
  return product(z,w,m);
}
// Guess a short period only to prioritize tests. The orbit return is independently checked.
vector<unsigned> small_primes;
void setup(){
 vector<bool> ok(60001,true);
 for(size_t p=2;p<ok.size();p++)if(ok[p]){
    small_primes.push_back(p);
    for(size_t j=p*p;j<ok.size();j+=p)ok[j]=false;
 }
}
template<class F> void parts(Z x,F f){
 for(Z r:small_primes){
    if(r*r>x)break;
    if(x%r==0){
      do x/=r;while(x%r==0);
      f(r);
    }
 }
 if(x>1)f(x);
}
Z ord3(Z x){
 if(x==1)return 1;
 Z z=x;
 parts(x,[&](Z p){z-=z/p;});
 parts(z,[&](Z p){while(z%p==0&&power(3,z/p,x)==1)z/=p;});
 return z;
}
Z getperiod(Z m){
 auto it=periods.find(m);if(it!=periods.end())return it->second;
 Z r=2*ord3(m);
 while(r%3==0)r/=3;
 Z h=ord3(r);
 steps++;
 return periods[m]=h>cap?0:h+(h&1?h:0);
}
// Binary Jacobi by removing even factors then subtracting the smaller odd operand.
int jac(Z v,Z q){
 assert(q%2==1);
 if(q==1)return 1;
 unsigned s=0;
 while(v){
   int r=__builtin_ctzl(v);
   v>>=r;
   s ^= r & ((q>>1)^(q>>2));
   s ^= v<q ? unsigned((q&v)>>1) : 0;
   Z x=min(v,q);v=max(v,q)-x;q=x;
 }
 return q==1?1-2*int(s&1):0;
}
int J2(Z v){return v%8==1||v%8==7?1:-1;}
// corr = J(t,M)/J(t,N) when M,N are odd and B^2 M=N mod t, gcd(B,t)=1.
// Valid as multiplication, including zero cases. Only M,N,t mod 8 matter.
int corr(I t,Z M,Z Q){
 int s=1;
 if(t%4==0)return 1;
 if(t%2==0){
   t/=2;s=J2(M)*J2(Q);
 }
 return ((M^Q)&2) && (t&2)?-s:s;
}

Z inverse(Z a,Z m){
 Z v=a,u=m;B r=0,s=1;
 while(v){
   Z t=u/v;
   B z=r-t*s;r=s;s=z;
   Z w=u-t*v;u=v;v=w;
 }
 assert(u==1);return positive(r,m);
}
struct Formula{
 I a,b;Z g,n,gp,np,m,period;
 unsigned v2=0,v3=0;
 // [k%3==2] [ordinary odd, ordinary even, X=9 plus, X=9 minus, X=3 plus, X=3 minus]
 int sign[2][6]{}; Z offset[2][6]{};
 bool prepare(Poly f){
    g=gcd(f.first,f.second);
    if(!g)return false;
    a=f.first/I(g);b=f.second/I(g);
    gp=g;
    while(gp%2==0){++v2;gp/=2;}
    while(gp%3==0){++v3;gp/=3;}
    B Q=B(a)*a-B(a)*b+B(b)*b;
    assert(Q>0 && Q%2==1);
    if(Q>=LIMIT)return false;
    n=Z(Q);np=n%3?n:n/3;
    assert(np%3&&np%2&&gp%3&&gp%2);
    if(W(np)*gp>=LIMIT)return false;
    m=gp*np;
    return true;
 }
 // M and T are small representatives with the right residues for all sign corrections.
 int factor(Z M,I T,Z Q,bool times3)const{
   int c=corr(T,M,Q);
   if(v2%2)c*=J2(M);
   if(((v3+times3)&1) && (M&2))c=-c;  // M=1 mod 3
   if((gp&M&2)!=0)c=-c;
   if(Q%3==0)c*=jac(positive(T,3),3);
   assert(c==1||c==-1);
   return c;
 }
 void signs(){
    for(int r=0;r<2;r++){
       I A=r?a-b:a, D=r?-b:b;
       for(int i=0;i<2;++i){
          I y=i?9:3;
          sign[r][i]=factor(y*y+y+1,A+D*y,n,false);
       }
       for(int i=2;i<6;i++){
          I x=i<4?9:3,s=i%2?-1:1;
          I T=A+D+s*3*D*x;
          Z M=1+3*x*x+s*3*x;
          if(n%3==0){
             assert(T%3==0);
             sign[r][i]=factor(M,T/3,n/3,true);
          }else{
             assert(T%3!=0);
             sign[r][i]=factor(M,T,3*n,false);
          }
       }
       // Write the primitive factor T=C+DV as D*(V+C/D) modulo np.
       if(np!=1)for(int typ=0;typ<6;typ++){
          I C=A,G=D;
          if(typ>=2){
            I side=typ%2?-1:1;
            C=A+D;G=3*D*side;
            if(n%3==0){C/=3;G/=3;}
          }
          Z d=positive(G,np);
          offset[r][typ]=product(positive(C,np),inverse(d,np),np);
          sign[r][typ]*=jac(d,np);
          assert(sign[r][typ]!=0);
       }
    }
 }
 // Reconstruct parameter modulo 24*m by CRT and compare with GMP.
 int direct(I A,I D,Z residue,int typ)const{
   int want=typ==0||typ>=4?3:9;
   mpz_class v=residue;
   while(v%24!=want)v+=m;
   mpz_class M,H;
   if(typ<=1){
      M=v*v+v+1;
      H=g*(A+D*v);
   }else{
      M=1+3*v*v+(typ%2?-3:3)*v;
      H=g*(A-3*D*v*v);
   }
   return mpz_jacobi(H.get_mpz_t(),M.get_mpz_t());
 }
 int eval(int r,Z y,Z x,int typ)const{
   I A=r?a-b:a,D=r?-b:b;
   int t=sign[r][typ];
   if(gp!=1){
      if(typ<2){
         Z yy=y%gp;
         t*=jac(product(yy,yy,gp)+yy+1,gp);
      }else t*=jac(positive(1+B(y)+(typ%2?-3:3)*B(x),gp),gp);
   }
   if(np!=1)t*=jac((typ<2?y:x)+offset[r][typ],np);
   if(cross){
      int d=direct(A,D,typ<2?y:x,typ);
      if(t!=d){cerr<<"cross failed: "<<a<<' '<<b<<" g="<<g<<" n="<<n<<" r="<<r<<" y="<<y<<" x="<<x<<" typ="<<typ<<" calc="<<t<<" direct="<<d<<endl;abort();}
   }
   return t;
 }
 Status test(){
    signs();
    Z z=1%m,last=0;
    // For periods < 32200 require a closed orbit including parity.
    // Otherwise verify the complete interval through j=32263.
    for(Z j=0;j<64+period;++j){
       if(j==64)last=z;
       Z w=3*product(z,z,m)%m;
       if(j>=base3){
          states++;
          bool ok=false;
          for(Z k:ks){
             int r=k%3==2;
             Z u=k==1?1:k==2?w:power(w,k/2,m);
             Z y=k==1?w:product(u,u,m);
             if(k%2&&k>1)y=product(y,w,m);
             bool good=eval(r,y,0,k%2?0:1)<0;
             if(k%2&&(!good||cross)){
                // 3^j*k=1 mod 4 means X=9 mod 24.
                Z x=k==1?z:product(u,z,m);
                int typ=(k%4==1)==(j%2==0)?2:4;
                bool first=eval(r,y,x,typ)<0;
                bool second=(!first||cross)&&eval(r,y,x,typ+1)<0;
                good=good||first||second;
             }
             if(good){ok=true;worst_k=max(worst_k,k);break;}
          }
          if(!ok){++misses;return {-1,j};}
       }
       z=product(z,w,m);
    }
    if(period<32200 && (z!=last || period%2))return {-2,0};
    return {1,0};
 }
};
Poly normalize(Coeff a){
 I u=a[0]-a[2],v=a[1]-a[2];
 if(!u&&!v)return {0,0};
 for(int q:{4,9})while(u%q==0&&v%q==0){u/=q;v/=q;}
 return min({Poly{u,v},Poly{-v,u-v},Poly{v-u,-u}});
}
Status check(Poly h,Formula &f){
 auto it=cache.find(h);if(it!=cache.end())return it->second;
 if(!f.prepare(h)){++large;return cache[h]={-2,0};}
 f.period=getperiod(f.m); if(!f.period||f.period>32200)f.period=32200;
 if(!f.period)return cache[h]={-2,0};
 return {0,0};
}
Z ipow(int e){
 assert(e>=0&&e<=35);
 Z x=1;while(e--)x*=3;
 return x;
}
void solve(int id,const R&t){
 int h=max(0,-*min_element(t.begin(),t.end()));h+=h%2;
 array<I,N> val;
 for(int j=0;j<N;j++)val[j]=(j==0?2:j==1?-2:-4)*I(ipow(h+t[j]));
 I lead=2*ipow(h+t[0]),shift=2*ipow(h);
 R u{};
 Z checked=0,unhandled=0,exactfails=0;
 auto rec=[&](auto &self,int j)->void{
    if(j<N){
        for(int e=(j>=3&&t[j]==t[j-1])?u[j-1]:0;e<3;e++){
            u[j]=e;self(self,j+1);
        }
        return;
    }
    if(u==R{})return;
    checked++;
    Coeff P{},Q;
    for(int i=0;i<N;i++)P[u[i]]+=val[i];
    Q=P;Q[u[0]]+=lead;Q[0]-=shift;
    Poly p=normalize(P),q=normalize(Q);
    Formula f1,f2;
    Status s=check(p,f1);
    if(s.state==1)return;
    Status v=check(q,f2);
    if(v.state==1)return;
    if(!s.state&&!v.state){
        if(f1.period<=f2.period)s=cache[p]=f1.test();
        else v=cache[q]=f2.test();
    }
    if(s.state==1||v.state==1)return;
    if(!s.state)s=cache[p]=f1.test();
    if(s.state==1)return;
    if(!v.state)v=cache[q]=f2.test();
    if(v.state==1)return;
    unhandled++;
    if(s.state==-1&&v.state==-1)exactfails++;
    cout<<id;
    for(int x:u)cout<<" "<<x;
    cout<<" "<<s.state<<" "<<v.state<<" "<<s.miss<<" "<<v.miss<<" "<<p.first<<" "<<p.second<<" "<<q.first<<" "<<q.second<<'\n';
 };
 rec(rec,0);
 cout.flush();
 cerr<<id<<" total "<<checked<<" left "<<unhandled<<" failed "<<exactfails<<" cache "<<cache.size()<<" forms "<<periods.size()<<" period_hints "<<steps<<" states "<<states<<" maxk "<<worst_k<<" no_k "<<misses<<" huge "<<large<<endl;
 if(cache.size()>600000 || periods.size()>500000){cache.clear();periods.clear();}
}
int main(int argc,char**argv){
 assert(argc>=7);
 cap=stoul(argv[1]);base2=stoul(argv[2]);base3=stoul(argv[3]);base5=stoul(argv[4]);base7=stoul(argv[5]);cross=stoi(argv[6]);
 assert(base3>0&&base3<=64&&base2<=32&&base5<=8&&base7<=4&&cap<=1000000000);
 for(Z a=1,i=0;i<=base2;i++,a*=2)
    for(Z b=1,j=0;j<=base5;j++,b*=5)
       for(Z c=1,k=0;k<=base7;k++,c*=7)if(a*b*c<8000)ks.push_back(a*b*c);
 sort(ks.begin(),ks.end());assert(!ks.empty()&&ks.front()==1);
 ifstream f("families.txt");
 R t;vector<R> rows;
 while(f>>t[0]){for(int j=1;j<N;j++){f>>t[j];assert(f&&t[j]>=-24&&t[j]<=24);}assert(abs(t[0])<=24&&is_sorted(t.begin()+2,t.end()));rows.push_back(t);}
 assert(rows.size()==114);
 setup();
 int id;
 while(cin>>id){assert(id>=0&&id<114);solve(id,rows[id]);}
 return 0;
}

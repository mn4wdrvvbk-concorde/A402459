#include <cassert>
#include <cstdio>
#include <initializer_list>
#include <algorithm>
using namespace std;
using I=__int128_t;
struct Bound {
 long long size=0;
 int a=999,b=999,aa=999,bb=999,w=999,z=999,t=999,ta=999,tb=999;
 void add(int j,int k,int x,int y,int u,int v){
  size++; a=min(a,x);b=min(b,y);aa=min(aa,j-x);bb=min(bb,k-y);
  w=min(w,x+y);z=min(z,j+k-x-y);ta=min(ta,u);tb=min(tb,v);t=min(t,u+v);
 }
 void show(){
  printf(" %lld %d %d %d %d %d %d %d %d %d",size,a,b,aa,bb,w,z,ta,tb,t);
 }
};
int c,e,odd,L,M;
Bound bottom,upper;
void low(int j,I D,I v,I S,int carry,int x,int y,int a,int b,int u,int w){
 if(j==L){
  if(odd&&S%3==2)return;
  bottom.add(j,j,x,y,u,w);return;
 }
 for(int z=0;z<3;z++){
  int f=carry+2*z;
  int p=(f%3+3)%3,q=(S+2*v*z)%3;
  if(p==2||q==(odd?2:0))continue;
  if(!odd)q=2-q;
  low(j+1,D*3,v+D*z,(S+2*v*z+D*z*z)/3,f<0?-1:f/3,x+p,y+q,p,q,u+(a!=p),w+(b!=q));
 }
}
void high(int j,I B,I P,I E,int x,int y,int a,int b,int u,int w){
 if(j==M){
  upper.add(j+1,j,x,y,u,w);return;
 }
 I N=3*B,F=e?27:9;
 for(int p=0;p<=1;p++){
  I R=3*P+p;
  for(int q=0;q<2;q++){
   I D=9*E+12*B*(odd?q:2-q)-F*(6*P*p+p*p);
   if(odd?(500*D< -1000*N-F*R||4*D>=F*(4*R+1)):(D<=-4*N||500*D>=F*(501*R+126)-998*N))continue;
   high(j+1,N,R,D,x+p,y+q,p,q,u+(p!=a),w+(j&&q!=b));
  }
 }
}
bool seed(int a,int b,int v){
 for(int i=0;i<6;i++){
  if(a%3==2||b%3==(odd?2:0))return false;
  a/=3;b/=3;
 }
 for(int j=0;j<729;j++)if((2*j*j-2*v*v+(odd?1:-1))%729==0)return true;
 return false;
}
int main(){
 printf("odd c parity depthLow depthHigh [count minA minB minA0 minB0 minAB minAB0 changesA changesB changesAB]x2\n");
 for(odd=0;odd<=1;odd++)for(c=odd?3:0;c<20;c++){
  L=odd?43:60;M=60;bottom={};
  for(int v=0;v<729;v++){
   if(odd && (v%3||v%(c<9?9:27)==0))continue;
   int A=2*v+(odd?c:-c-1),a=(A+729)%729,b=v*v%729;
   if(!seed(a,b,v))continue;
   int x=0,y=0,u=0,w=0,p=-1,q=-1;
   for(int j=0;j<6;j++){
    int t=a%3,h=odd?b%3:2-b%3;
    x+=t;y+=h;u+=(j&&p!=t);w+=(j&&q!=h);
    a/=3;b/=3;p=t;q=h;
   }
   low(6,729,v,v*v/729,A<0?-1:A/729,x,y,p,q,u,w);
  }
  if(!bottom.size)continue;
  for(e=0;e<=1;e++){
   upper={};
   for(int head:{0,1})high(0,1,head,4*c-(e?27:9)*head,head,0,head,0,0,0);
   if(!upper.size)continue;
   printf("%d %d %d %d %d",odd,c,e,L,M);
   bottom.show();upper.show();puts("");fflush(stdout);
  }
 }
}

#include <cassert>
#include <cstdio>
#include <algorithm>
using I=__int128_t;
constexpr int limit=4782969; // 3^14
bool odd;
int F;
bool legal(int x){
 while(x){if(x%3==2)return false;x/=3;}
 return true;
}
bool high(int j,I P,I B,I E){
 if(odd ? (500*E < -1000*B-F*P || 4*E>=F*(4*P+1)) :
    (E<=-4*B || 500*E>=F*(501*P+126)-998*B))return false;
 if(j==17)return true;
 for(int a=0;a<2;a++)for(int b=odd?0:1;b<=(odd?1:2);b++)
  if(high(j+1,3*P+a,3*B,9*E+12*B*b-F*(6*P*a+a*a)))return true;
 return false;
}
bool good[729],squares[729];
bool tail(int x){
 for(int i=0;i<6;i++,x/=3)if(x%3==0)return false;
 return true;
}
bool found[limit];
int main(){
 for(int x=0;x<729;x++)squares[2*x*x%729]=true;
 for(int c=0;c<729;c++)for(int v=0;v<729;v++)
  if(legal((2*v+728-c)%729)&&tail(v*v)&&squares[(2*v*v+1)%729])good[c]=true;
 for(int o=0;o<=1;o++)for(int e=0;e<=1;e++){
  F=e?27:9;odd=o;std::fill(found,found+limit,false);
  for(int p=0;p<=1500;p++)if(legal(p)){
   int l=std::max(o?3:0,F*p*p/4-F*p-1);
   int u=std::min(limit-1,F*(p+1)*(p+1)/4);
   for(int c=l;c<=u;c++){
    if(o?c%3==2:!good[c%729])continue;
    if(high(0,p,1,4*c-F*p*p))found[c]=true;
   }
  }
  for(int c=0;c<limit;c++)if(found[c])printf("%d %d %d\n",o,e,c);
 }
}

#include <initializer_list>
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
using U = __uint128_t;
U p[81];
long long visited[81]={};
int depth;
bool test(U q) {
  while (q) {
    if(q%3==0) return false;
    q/=3;
  }
  return true;
}
void printu(U u) {
  if (u>=10) printu(u/10);
  putchar('0'+u%10);
}
template<int residue> void search(int i,U u,U q,int r) {
  visited[i]++;
  if (r==0 && test(q)) {
    printf("candidate level %d u ",i); printu(u); printf("\n"); fflush(stdout);
  }
  if(i==depth)return;
  U d=p[i];
  unsigned s=q%3;
  // For u=residue mod 3 the next digits are r+2t and s+2t*residue mod 3.
  if (s!=0) search<residue>(i+1,u,q/3,0);
  if (r==1 && s!=residue) search<residue>(i+1,u+d,(q+2*u+d)/3,1);
  if (r==0 && s!=3-residue) search<residue>(i+1,u+2*d,(q+4*u+4*d)/3,1);
}
int main(int argc,char**argv){
  assert(argc==2);
  depth=atoi(argv[1]);assert(depth>=4 && depth<=79);
  p[0]=1;
  for(int j=1;j<=79;j++)p[j]=p[j-1]*3;
  search<1>(1,1,0,0); search<2>(1,2,1,1);
  for(int i=1;i<=depth;i++)printf("level %d count %lld\n",i,visited[i]);
}

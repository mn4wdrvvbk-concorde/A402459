// Independent sums followed by a direct GMP comparison for each distinct form.
#define main initial_scan
#include "cubic9.cpp"
#undef main
#include <set>
int main(int argc,char**argv){
 assert(argc==2);
 ifstream f(argv[1]);
 set<Poly> forms;
 R t; long rows=0,trials=0,probes=0;
 while(f>>t[0]){
    for(int j=1;j<N;++j){f>>t[j];assert(f);}
    rows++;
    int h=max(0,-*min_element(t.begin(),t.end()));h+=h%2;
    R w{};
    auto collect=[&](auto &self,int j)->void{
       if(j<N){
          for(int k=0;k<3;++k){
            if(j>2 && t[j]==t[j-1] && k<w[j-1])continue;
            w[j]=k;self(self,j+1);
          }
          return;
       }
       if(w==R{})return;
       ++trials;
       Coeff a{};
       a[w[0]]=I(2*ipow(h+t[0]));
       a[w[1]]-=I(2*ipow(h+t[1]));
       for(int i=2;i<N;i++)a[w[i]]-=I(4*ipow(h+t[i]));
       forms.insert(normalize(a));
       a[w[0]]+=I(2*ipow(h+t[0]));a[0]-=I(2*ipow(h));
       forms.insert(normalize(a));
    };
    collect(collect,0);
 }
 assert(rows==42 && trials==1085529);
 cross=1;
 Z z=123;
 for(auto p:forms){
    Formula h;
    if(!h.prepare(p))continue;
    h.signs();
    for(int r:{0,1})for(int kind=0;kind<6;++kind){
       z=z*6364136223846793005UL+1;
       Z x=z%h.m;
       Z y=kind<2?x:product(3,product(x,x,h.m),h.m);
       h.eval(r,y,x,kind);
       probes++;
    }
 }
 cout<<trials<<" directions, "<<forms.size()<<" forms, "<<probes<<" Jacobi comparisons passed."<<endl;
}

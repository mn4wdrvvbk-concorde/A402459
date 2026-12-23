#define main simple_main
#include "lift.cpp"
#undef main
#include <chrono>
#include <gmpxx.h>
// Meet two lists of sorted lifts. A block crossing the cut is allowed to be
// sorted separately. This can only add tests. At the end we require the
// zero lift alone, allowing a separate check at 3000 for survivors from 600.
using U=uint64_t;
struct Part {
 R k;
 array<int,5> res;
};
struct Mask {
 int q;
 vector<unsigned char> square;
 vector<U> data;
 void init(const F&test,const vector<Part>&back,int f,int width){
    q=test.q;assert(!test.square.empty());
    square.resize(q*2);
    for(int j=0;j<2*q;j++)square[j]=test.square[j%q];
    data.assign(q*width,0);
    for(int r=0;r<q;r++){
        for(int word=0;word<width;word++){
            U bits=0;auto s=square.data()+r;
            for(int j=word*64;j<min((int)back.size(),(word+1)*64);j++)
                bits|=U(s[back[j].res[f]])<<(j%64);
            data[r*width+word]=bits;
        }
    }
 }
};
bool verify(Z d,int p){
 long long other=0;
 vector<mpz_class> qs;
 ifstream table("five.in");string line;
 while(getline(table,line)){
    istringstream row(line);Z a,b;row>>a>>b;assert(row);
    if(a!=d||b!=d*p)continue;
    mpz_class q;
    while(row>>q){
      assert(q>=5&&q%2==1);
      if(q>100000000){
        mpz_class z;mpz_ui_pow_ui(z.get_mpz_t(),3,b);assert(z%q==1);qs.push_back(q);
      }
    }
 }
 assert(qs.empty() || d*p<=4200);
 vector<mpz_class> pm(qs.empty()?1:d*p);pm[0]=1;
 for(size_t i=1;i<pm.size();i++)pm[i]=pm[i-1]*3;
 auto start=chrono::steady_clock::now();
 vector<F> checks;
 for(int q:mods[{d,p}])checks.emplace_back(q,d,p);
 assert(checks.size()>=5 && p<=7);
 Z tested=0,pairs=0,zeros=0;
 int split=checks[2].q>3000?8:7;
 int m=0;
 for(;m<5 && checks[m].q<=30000;m++);
 m=max(m,3);
 int counter=0; for(auto &t:roots){if((counter++)%20==0)cerr<<"row "<<counter<<" pairs "<<pairs<<" filtered "<<tested<<endl;
  for(auto&f:checks)f.prep(t,d,p);
  auto pieces=[&](int a,int b,auto take){
    Part now{};
    auto rec=[&](auto &self,int j)->void{
        if(j<b){
            int lo=j>a&&j>=2&&t[j]==t[j-1]?now.k[j-1]:0;
            for(int i=lo;i<p;i++){now.k[j]=i;self(self,j+1);}
            return;
        }
        for(int h=0;h<m;h++){
            Z s=0;for(int u=a;u<b;u++)s+=checks[h].tab[u][now.k[u]];
            now.res[h]=s%checks[h].q;
        }
        take(now);
    };
    rec(rec,a);
  };
  vector<Part> back;pieces(split,N,[&](const Part&v){back.push_back(v);});
  int width=(back.size()+63)/64;
  Mask masks[5];
  for(int h=0;h<m;h++)masks[h].init(checks[h],back,h,width);
  pieces(0,split,[&](const Part&a){
    pairs+=back.size();
    const U* cols[10];
    for(int h=0;h<m;h++){
      auto&f=checks[h];
      cols[2*h]=masks[h].data.data()+a.res[h]*width;
      cols[2*h+1]=masks[h].data.data()+((a.res[h]+f.shift[a.k[0]])%f.q)*width;
    }
    for(int j=0;j<width;j++){
        U bits=cols[0][j]&cols[1][j]&cols[2][j]&cols[3][j]&cols[4][j]&cols[5][j];
        if(m>3)bits&=cols[6][j]&cols[7][j];
        if(m>4)bits&=cols[8][j]&cols[9][j];
        while(bits){
            int idx=64*j+__builtin_ctzll(bits);bits&=bits-1;
            R k=a.k;for(int u=split;u<N;u++)k[u]=back.at(idx).k[u];
            tested++;
            bool ok=true;
            for(int h=m;h<int(checks.size());h++)if(!checks[h].pass(k)){ok=false;break;}
            if(!ok)continue;
            if(k==R{} && !(d==600 && p==5)){zeros++;continue;}
            if(!qs.empty()){
            mpz_class x=0;
            for(int j=0;j<N;j++)x+=pm[(t[j]+(p+k[j])*d)%(d*p)];
            mpz_class y=x+(3*pm[(t[0]+(p+k[0])*d)%(d*p)]-1)/2;
            for(const auto&m:qs)if(mpz_jacobi(x.get_mpz_t(),m.get_mpz_t())<0||mpz_jacobi(y.get_mpz_t(),m.get_mpz_t())<0){ok=false;break;}
            if(!ok)continue;
            }
            R r=t;for(int j=0;j<N;j++)r[j]+=k[j]*d;
            sort(r.begin()+1,r.end());for(Z v:r)cout<<v<<" ";cout<<endl;other++;continue;
        }
    }
  });
 }
 cerr<<"other="<<other<<" zero="<<zeros<<" roots="<<roots.size()<<endl;
 cerr<<d<<' '<<p<<" pairs "<<pairs<<" after masks "<<tested<<" unchanged "<<zeros<<endl;
 cerr<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 return d==600 && p==5 ? other==0 : zeros==Z(roots.size()) && (d==120 || other==0);
}
int main(int argc,char**argv){
 ifstream f(argv[3]);R r;
 while(f>>r[0]){for(int j=1;j<N;j++) {f>>r[j];assert(f);}roots.push_back(r);}
 assert(!roots.empty());
 ifstream file("small.in");string l;
 while(getline(file,l)){
    istringstream s(l);Z d;int p,q;
    s>>d>>p;while(s>>q)mods[{d,p}].push_back(q);
 }
 return !verify(stoll(argv[1]),stoi(argv[2]));
}

// All carries. Generate standard input with python3 windows.py.
#include <gmpxx.h>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
static_assert(sizeof(unsigned long)>=8, "LP64 build required");
constexpr uint32_t base=59049, mod=base*base; // 3^10 and 3^20
struct Factor { mpz_class p; uint32_t w,e; };
struct Entry { uint32_t weight, rank, g, h; };
using Factors = vector<Factor>;
bool good[base];
static inline uint32_t mul(uint32_t a, uint32_t b){
    return uint64_t(a)*b%mod;
}
vector<Entry> half(const Factors &f){
    size_t total=1;
    for(auto &d:f)total*=d.e+1;
    assert(total<=1u<<26);
    vector<Entry> v(total);
    v[0]={0,0,1,1};
    uint32_t k=1;
    for(auto &d:f){
        uint32_t p=mpz_fdiv_ui(d.p.get_mpz_t(),mod);
        vector<uint32_t> pw(d.e+1,1);
        for(uint32_t i=1;i<=d.e;i++)pw[i]=mul(pw[i-1],p);
        for(uint32_t j=0;j<k;j++){
            Entry e=v[j];
            assert(UINT32_MAX-e.weight>=uint64_t(d.w)*d.e);
            for(uint32_t i=0;i<=d.e;i++){
                v[j+k*i]={e.weight+d.w*i,j+k*i,mul(e.g,pw[i]),mul(e.h,pw[d.e-i])};
            }
        }
        k*=d.e+1;
    }
    sort(v.begin(),v.end(),[](Entry a,Entry b){return a.weight<b.weight;});
    return v;
}
mpz_class reconstruct(const Factors &f,uint32_t rank){
    mpz_class g=1;
    for(auto &d:f){
        for(uint32_t i=0;i<rank%(d.e+1);i++)g*=d.p;
        rank/=d.e+1;
    }
    assert(!rank);
    return g;
}
bool full(mpz_class g,const mpz_class &power,const mpz_class &N,int scale){
    mpz_class h=N/g;
    if(h<=g)return false;
    mpz_class x=(h-g)*scale/2;
    mpz_class s=x*x;
    if(3*s<power || s>=power)return false;
    while(s>0){
        if(!good[mpz_tdiv_q_ui(s.get_mpz_t(),s.get_mpz_t(),base)])return false;
    }
    cout<<"candidate x = "<<x<<" y = "<<(g+h)*scale/2<<"\n";
    return true;
}
constexpr uint64_t mod2=uint64_t(mod)*mod; // 3^40
struct Pair {uint64_t g,h;};
static inline uint64_t mul2(uint64_t a,uint64_t b){
    return __uint128_t(a)*b%mod2;
}
struct Second {
    uint32_t radix;
    vector<Pair> first,last;
    static vector<Pair> list(const Factors &f){
        vector<Pair> r(1,{1,1});
        for(auto &d:f){
            uint64_t p=mpz_fdiv_ui(d.p.get_mpz_t(),mod2);
            vector<uint64_t> pw(d.e+1,1);
            for(uint32_t i=1;i<=d.e;i++)pw[i]=mul2(pw[i-1],p);
            size_t k=r.size();
            r.resize(k*(d.e+1));
            for(size_t j=0;j<k;j++){
                Pair z=r[j];
                for(uint32_t i=0;i<=d.e;i++)r[j+k*i]={mul2(z.g,pw[i]),mul2(z.h,pw[d.e-i])};
            }
        }
        return r;
    }
    explicit Second(const Factors &f){
        auto it=f.begin()+f.size()/2;
        first=list(Factors(f.begin(),it));
        last=list(Factors(it,f.end()));
        radix=first.size();
    }
    Pair get(uint32_t rank) const {
        Pair a=first[rank%radix],b=last[rank/radix];
        return {mul2(a.g,b.g),mul2(a.h,b.h)};
    }
};
static bool next20(Pair a,Pair b,Pair o){
    auto g=mul2(mul2(a.g,b.g),o.g), h=mul2(mul2(a.h,b.h),o.h);
    uint64_t x=h>=g?h-g:(mod2-g)+h;
    uint32_t upper=mul2(x,x)/mod;
    return good[upper%base]&&good[upper/base];
}

int main(){
    for(uint32_t i=0;i<base;i++)good[i]=(i==0)||(i%3!=2&&good[i/3]);
    uint32_t length,m,n,num;
    while(cin>>length>>m>>n>>num){
        int scale=length%2?1:2;
        mpz_class power,product=1;
        mpz_ui_pow_ui(power.get_mpz_t(),3,length);
        mpz_class N=(power-1)/(2*scale*scale);
        Factors lf(m),rf(n);
        for(auto f:{&lf,&rf})for(auto &d:*f){
            if(!(cin>>d.p>>d.w>>d.e))return 2;
            for(uint32_t j=0;j<d.e;j++)product*=d.p;
        }
        assert(product==N);
        Factors outer;
        if(length==720){
            swap(lf,rf);
            auto it=find_if(lf.begin(),lf.end(),[](auto &d){return d.p==7 && d.e==1;});
            assert(it!=lf.end());
            outer.push_back(*it);
            lf.erase(it);
        }
        if(length==900){
            auto a=find_if(lf.begin(),lf.end(),[](auto &d){return d.p==5 && d.e==3;});
            auto b=find_if(rf.begin(),rf.end(),[](auto &d){return d.p==11 && d.e==2;});
            assert(a!=lf.end() && b!=rf.end());
            outer.push_back(*a);
            outer.push_back(*b);
            lf.erase(a);
            rf.erase(b);
        }
        auto L=half(lf), R=half(rf), O=half(outer);
        assert(L.size()+R.size()<=72000000);
        assert(uint64_t(L.back().weight)+O.back().weight<=UINT32_MAX);
        Second sl(lf),sr(rf),so(outer);
        bool filter=scale==2 && length>=40 && L.size()*R.size()>=1ull<<35;
        uint64_t visits=0,suffix=0,hits=0;
        for(uint32_t i=0;i<num;i++){
            if(length==900 && i%8==0)cerr<<"900 intervals "<<i<<" visits "<<visits<<endl;
            uint32_t lo,hi;
            if(!(cin>>lo>>hi))return 2;
            for(auto o:O){
                Pair o2=so.get(o.rank);
                size_t a=R.size(),b=a;
                for(auto l:L){
                    l.weight+=o.weight;
                    if(O.size()!=1){
                        l.g=mul(l.g,o.g);
                        l.h=mul(l.h,o.h);
                    }
                    while(a && uint64_t(l.weight)+R[a-1].weight>=lo)--a;
                    while(b && uint64_t(l.weight)+R[b-1].weight>hi)--b;
                    visits+=b-a;
                    for(size_t j=a;j<b;j++){
                        auto r=R[j];
                        uint32_t g=mul(l.g,r.g), h=mul(l.h,r.h);
                        uint32_t x=h>=g?h-g:(mod-g)+h;
                        if(scale==1)x=(uint64_t(x)+(x&1?mod:0))/2;
                        uint32_t s=mul(x,x);
                        if(good[s%base]&&good[s/base]){
                            ++suffix;
                            if(filter && !next20(sl.get(l.rank),sr.get(r.rank),o2))continue;
                            hits+=full(reconstruct(lf,l.rank)*reconstruct(rf,r.rank)*reconstruct(outer,o.rank),power,N,scale);
                        }
                    }
                }
            }
        }
        cout<<length<<" "<<L.size()*R.size()*O.size()<<" "<<num<<" "<<visits<<" "<<suffix<<" "<<hits<<endl;
    }
}

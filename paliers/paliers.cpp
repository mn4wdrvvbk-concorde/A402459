// Check individual placements for fixed powers of two. No symbolic length.
#ifdef NDEBUG
#error Enable assertions
#endif
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdlib>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Z=mpz_class;
using U=uint64_t;
constexpr int K=8, MAXQ=512, OFFSET=60, STRIDE=121;
static_assert(K==8);
using Row=vector<int>;
using Options=vector<Row>;
using Group=vector<Options>;
int kind,top;
Z D;
vector<int> qs;
vector<vector<int>> p3;
vector<vector<unsigned char>> square;
int encode(int k,int r){ assert(0<=k && k<=top+1 && abs(r)<OFFSET);return k*STRIDE+r+OFFSET; }
Z exponent(int id){return (id/STRIDE)*D+id%STRIDE-OFFSET;}
Z pw(int p,int n){ Z v;mpz_ui_pow_ui(v.get_mpz_t(),p,n);return v; }
int pow3(const Z&e,int q){
    Z z,a=3,m=q;
    assert(e>=0);
    mpz_powm(z.get_mpz_t(),a.get_mpz_t(),e.get_mpz_t(),m.get_mpz_t());
    return z.get_si();
}
void prepare(){
    for(int q=5;q<=MAXQ;q+=2){
        bool prime=true;
        for(int p=2;p*p<=q;p++)if(q%p==0)prime=false;
        if(!prime || pow3(D,q)==1)continue;
        qs.push_back(q);
        square.emplace_back(q,0);
        for(int a=0;a<q;a++)square.back()[a*a%q]=1;
    }
    assert(qs.size()>K && qs[0]==23);
    p3.resize((top+2)*STRIDE);
    for(int id=0;id<(int)p3.size();id++){
        Z e=exponent(id);
        if(e<0)continue;
        for(int q:qs)p3[id].push_back(pow3(e,q));
    }
}
U choose(int n,int m){
    if(m>n)return 0;
    U a=1;for(int i=1;i<=m;i++)a=a*(n+1-i)/i;return a;
}
Options subsets(const Row&v,int m){
    Options res;Row cur;
    auto rec=[&](auto &self,int i,int left)->void{
        if(!left){res.push_back(cur);return;}
        for(int j=i;j+left<=(int)v.size();j++){
            cur.push_back(v[j]);self(self,j+1,left-1);cur.pop_back();
        }
    };
    rec(rec,0,m);assert(res.size()==choose((int)v.size(),m));return res;
}
// Each option is an increasing tuple for one signed residue.
// The two groups are always disjoint unions of entire residue classes.
struct Half{
    array<int,K> r{};
    array<int,11> id{};
    int n=0;
};
template<class Op> U enumerate(const Group&g,Op call){
    Half h;U count=0;
    auto rec=[&](auto &self,int i)->void{
        if(i==(int)g.size()){
            h.r.fill(0);
            for(int j=0;j<h.n;j++){
                const auto &w=p3[h.id[j]];
                for(int f=0;f<K;f++)h.r[f]+=w[f];
            }
            for(int f=0;f<K;f++){
                int a=h.r[f]%qs[f];
                h.r[f]=(kind==12 || a==0) ? a:qs[f]-a;
            }
            count++;call(h);return;
        }
        for(const auto&v:g[i]){
            int k=h.n;
            assert(h.n+v.size()<=h.id.size());
            for(int z:v)h.id[h.n++]=z;
            self(self,i+1);h.n=k;
        }
    };
    rec(rec,0);return count;
}
struct Shift{
    vector<int> constant,inc;
    array<vector<vector<int>>,K> allow;
    array<vector<unsigned char>,K> both;
    Shift(int high,int low){
        for(int f=0;f<(int)qs.size();f++){
            int q=qs[f],inv=(q+1)/2;
            int a=p3[high][f],b=kind==9?p3[low][f]:0;
            int u=kind==9?(a+q-b)*inv%q:a;
            int v=((kind==9?a:3*a)-1)*inv%q;
            constant.push_back(u);inc.push_back(v);
            if(f>=K)continue;
            // both[t] tests t plus the constant contribution, with or without the repunit.
            both[f].resize(2*q);
            for(int t=0;t<2*q;t++)both[f][t]=square[f][(t+u)%q] && square[f][(t+u+v)%q];
            allow[f].resize(q);
            for(int a=0;a<q;a++)for(int b=0;b<q;b++)if(both[f][a+b])allow[f][a].push_back(b);
        }
    }
    void check(const Half&a,const Half&b)const{
        for(int f=K;f<(int)qs.size();f++){
            int q=qs[f],w=0;
            for(int j=0;j<a.n;j++)w+=p3[a.id[j]][f];
            for(int j=0;j<b.n;j++)w+=p3[b.id[j]][f];
            int x=(constant[f]+(kind==9? -w:w))%q;
            if(x<0)x+=q;
            if(!square[f][x]||!square[f][(x+inc[f])%q])return;
        }
        cerr<<"Unresolved placement, indices (k,r) = ";
        for(auto h:{a,b})for(int j=0;j<h.n;j++)cerr<<'('<<h.id[j]/STRIDE<<','<<h.id[j]%STRIDE-OFFSET<<") ";
        cerr<<endl;exit(4);
    }
};
struct Totals{U rows=0,pairs=0,after1=0,residual=0;};
void test(const Group&g,int high,int low,Totals&out){
    U total=1;
    for(const auto&v:g){assert(!v.empty());total*=v.size();}
    out.rows++;out.pairs+=total;
    // Keep the side represented by bitsets in a manageable memory range.
    double goal=min(50000.,max(1.,sqrt(double(total))));
    int sel=0;double best=1e40;
    U nb=1;
    for(int mask=0;mask<(1<<g.size());mask++){
        U z=1;for(int i=0;i<(int)g.size();i++)if(mask&(1<<i))z*=g[i].size();
        double score=max(z/goal,goal/z);
        if(score<best){best=score;sel=mask;nb=z;}
    }
    Group ga,gb;
    for(int i=0;i<(int)g.size();i++)((sel>>i)&1?gb:ga).push_back(g[i]);
    Shift f(high,low);
    int q0=qs[0];
    vector<vector<Half>> back(q0);
    U nB=enumerate(gb,[&](const Half&x){back[x.r[0]].push_back(x);});
    assert(nB==nb && nB<=3000000);
    vector<int> offset(q0+1,0);
    for(int b=0;b<q0;b++)offset[b+1]=offset[b]+(back[b].size()+63)/64;
    int width=offset[q0];
    array<vector<U>,K> mask;
    for(int k=1;k<K;k++){
        mask[k].assign(size_t(qs[k])*width,0);
        for(int b=0;b<q0;b++)for(int i=0;i<(int)back[b].size();i++){
            int col=offset[b]+i/64;U bit=U(1)<<(i%64);
            for(auto r:f.allow[k][back[b][i].r[k]])mask[k][size_t(r)*width+col]|=bit;
        }
    }
    U nA=enumerate(ga,[&](const Half&a){
        const U* c[K];
        for(int k=1;k<K;k++)c[k]=mask[k].data()+size_t(a.r[k])*width;
        for(int b:f.allow[0][a.r[0]]){
            out.after1+=back[b].size();
            int end=offset[b+1];
            for(int w=offset[b];w<end;w++){
                U bits=c[1][w]&c[2][w]&c[3][w]&c[4][w]&c[5][w]&c[6][w]&c[7][w];
                while(bits){
                    int j=(w-offset[b])*64+__builtin_ctzll(bits);bits&=bits-1;
                    const Half&y=back[b].at(j);
                    for(int k=0;k<K;k++)assert(f.both[k][a.r[k]+y.r[k]]);
                    out.residual++;f.check(a,y);
                }
            }
        }
    });
    assert(nA*nB==total);
}
int main(int argc,char**argv){
    assert(argc==4);
    kind=stoi(argv[1]);int e=stoi(argv[2]);top=stoi(argv[3]);
    assert((kind==9||kind==12)&&e>=32&&e<=20000&&top>=2&&top<=12);
    D=pw(2,e)*pw(3,kind==9?210:25)*pw(5,kind==9?8:5)*pw(7,kind==9?4:3);
    assert(D>120);prepare();
    cout<<"case "<<kind<<" exponent "<<e<<" maximum "<<top<<" moduli";
    for(int q:qs)cout<<" "<<q;
    cout<<endl;
    ifstream input(kind==9?"roots.txt":"families720.txt");
    assert(input);
    set<Row> rows;
    Row r(kind==9?11:12);
    while(input>>r[0]){
        for(int j=1;j<(int)r.size();j++){input>>r[j];assert(input);}
        for(int v:r)assert(abs(v)<60);
        assert(kind==9 ? (r[0]>0 && r[0]<=15 && r[0]%2 && r[1]%2==0) : (r[0]%2==0));
        assert(rows.insert(r).second);
    }
    assert(input.eof() && rows.size()==(kind==9?42:262));
    auto started=chrono::steady_clock::now();
    // For positions congruent to r, k<0 gives a negative exponent and k>j
    // exceeds the leading exponent, as |r|<60 and the exact D is >120.
    for(int j=0;j<=top;j++){
        Totals stat;
        for(const Row&t:rows){
            int high=encode(j,t[0]);Z L=exponent(high)+(kind==12?1:0);
            if(L<17 && kind==9)continue;
            if(L<1)continue;
            map<int,int> counts;
            for(int i=kind==9?2:1;i<(int)t.size();i++)counts[t[i]]++;
            for(int s=0;s<=(kind==9?j:0);s++){
                int low=kind==9?encode(s,t[1]):encode(0,1);
                Z S=exponent(low);
                if(kind==9 && (S<2 || S>=L-1))continue;
                Group g;
                for(auto [v,n]:counts){
                    Row a;
                    for(int k=0;k<=j;k++){
                        int id=encode(k,v);Z pos=exponent(id);
                        if(S<pos && pos<L-1)a.push_back(id);
                    }
                    g.push_back(subsets(a,n));
                    if(g.back().empty())break;
                }
                if(!g.back().empty())test(g,high,low,stat);
            }
        }
        cout<<"j "<<j<<" feasible "<<stat.rows<<" placements "<<stat.pairs<<" after1 "<<stat.after1<<" after8 "<<stat.residual<<" remaining 0"<<endl;
        cerr<<"case "<<kind<<" j "<<j<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-started).count()<<" s"<<endl;
    }
    Z lower=(top+1)*D+rows.begin()->front()+(kind==12?1:0);
    if(kind==9)assert(lower<=pw(10,15334));
    cout<<"L >= "<<lower<<endl;
}


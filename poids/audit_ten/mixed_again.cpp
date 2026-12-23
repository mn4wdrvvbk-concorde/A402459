// Second check of orders 6 and 12. Reads the audited canonical polynomials,
// evaluates them by direct substitution, and closes orbits row by row.
#include <gmpxx.h>
#include <array>
#include <algorithm>
#include <vector>
#include <fstream>
#include <iostream>
#include <unordered_set>
#include <stdexcept>
using namespace std;
using U = unsigned long;
static_assert(sizeof(U)==8);
void require(bool ok) { if(!ok) throw runtime_error("invalid input or incomplete check"); }
U mul(U a,U b,U n){return (__uint128_t)a*b%n;}
U power(U a,U b,U n){
    U r=1;
    for(;b;b/=2,a=mul(a,a,n)) if(b&1) r=mul(r,a,n);
    return r;
}
struct Factor { U k; int e[2][2]; };
vector<Factor> factors;
void prepare(){
    for(U k=1;k<=3125UL*2401;k++) if((3125UL*2401)%k==0){
        Factor f{}; f.k=k;
        // Solve the two projection equations separately for the twist.
        for(int p=0;p<2;p++)for(int q=0;q<2;q++){
            for(int i=1;i<12;i++)
                if((i*k*(q?3:1))%4==1 && (i*k*(p?2:1))%3==1) f.e[p][q]=i;
            require(f.e[p][q]!=0);
        }
        factors.push_back(f);
    }
    require(factors.size()==30);
}
U cases=0;
struct Polynomial {
    U n;
    int len,status=0;
    array<long,4> a{};
    U start() const { return power(3,(1UL<<11)*729,n); }
    bool check(U z,int p,int q) const {
        ++cases;
        mpz_class y,t,v,d,s;
        for(const auto& f:factors){
            y=power(z,f.k,n);
            const int e=f.e[p][q];
            if(len==3){
                // F(-Y^e) with Y^2 - Y + 1 = 0.
                t=-y;
                if(e%6==5)t=y-1;
                d=y*y-y+1;
                v=(a[2]*t+a[1])*t+a[0];
            }else{
                // F(Y^e) with Y^4 - Y^2 + 1 = 0.
                s=y*y;
                d=s*(s-1)+1;
                if(e%6==1)t=y;else t=y*(s-1);
                if(e>=6)t=-t;
                v=((a[3]*t+a[2])*t+a[1])*t+a[0];
            }
            if(mpz_jacobi(v.get_mpz_t(),d.get_mpz_t())==-1) return true;
        }
        return false;
    }
    bool walk(U cap) {
        if(status!=0)return status>0;
        unordered_set<U> seen;
        U origin=start();
        for(int j=0;;j^=1){
            U z=origin;
            for(int i=1;;i^=1){
                if(!seen.insert(4*z+2*i+j).second){
                    break;
                }
                if(seen.size()>cap)return false;
                if(!check(z,i,j)){status=-1;return false;}
                z=mul(z,z,n);
            }
            origin=mul(mul(origin,origin,n),origin,n);
            // The new origin is a horizontal translate of an earlier row.
            if(seen.count(4*origin+2+(j^1))){status=1;return true;}
        }
    }
};
int main(int argc,char** argv){
    require(argc==3);
    int index=stoi(argv[1]),segments=stoi(argv[2]);
    prepare();
    ifstream in("mix.in");
    int count,rows;
    in>>count>>rows;
    require(count==8788 && rows==5125);
    vector<Polynomial> data(count);
    for(auto& f:data){
        in>>f.len>>f.n;
        require(in && (f.len==3||f.len==4) && f.n>0 && f.n%24==0 && f.n<1000000000000000000UL);
        for(int i=0;i<f.len;i++)in>>f.a[i];
    }
    ifstream rect("rect.in");
    int id,kind,number=0;
    U C,B,W,N;
    unordered_set<int> large;
    while(rect>>id>>C>>B>>W>>kind>>N){
        auto& f=data.at(id);
        require(kind==4 && f.len==kind && f.n==N && C>0 && B>0 && !(C%2||W%2||B%2) && W<C);
        for(auto a:f.a){long h;rect>>h;require(rect && h==a);}
        require(large.insert(id).second);
        if(number++%segments!=index)continue;
        U z0=f.start(),shift=z0;
        for(U i=0;i<W;i++)shift=mul(shift,shift,N);
        for(U j=0;j<B;j++){
            U z=z0;
            for(U i=0;i<C;i++){
                require(f.check(z,1-i%2,j%2));
                z=mul(z,z,N);
            }
            require(z==z0);
            z0=mul(mul(z0,z0,N),z0,N);
        }
        require(z0==shift);
        cout<<"checked "<<id<<" "<<C*B<<endl;
    }
    require(large.size()==24);
    if(index>=0){cout<<"rectangle segment "<<index<<" states "<<cases<<endl;return 0;}
    int direct=0,via_rect=0;
    for(int r=0;r<rows;r++){
        int skip;
        for(int i=0;i<21;i++)in>>skip;
        array<int,4> chosen;
        bool covered=false;
        for(int& i:chosen){in>>i;require(in && i>=0 && i<count);covered|=large.count(i)>0;}
        if(covered){via_rect++;continue;}
        sort(chosen.begin(),chosen.end(),[&](int a,int b){return data[a].n<data[b].n;});
        for(U cap:{1000UL,300000UL}){
            for(int i:chosen)if(data[i].walk(cap)){covered=true;break;}
            if(covered)break;
        }
        require(covered);
        direct++;
    }
    cout<<"row traversal "<<direct<<" rectangle links "<<via_rect<<" states "<<cases<<endl;
    require(direct+via_rect==5125);
}

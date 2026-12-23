#define main verify_limited
#include "mixed.cpp"
#undef main
int main(){
    for(Z a=1;a<=3125;a*=5)for(Z b=1;b<=2401;b*=7)ks.push_back(a*b);
    sort(ks.begin(),ks.end());
    Z id,C,B,W0,count=0;
    while(cin>>id>>C>>B>>W0){
        Poly p;p.read();
        if(!cin||p.n!=4||C%2||B%2||W0%2||W0>=C||B==0||C==0)return 5;
        auto m=p.m;
        Z z=pw(3,2048*729,m),start=z,target=z;
        for(Z i=0;i<W0;i++)target=mul(target,target,m);
        mpz_class a,b,d;
        for(Z j=0;j<B;j++){
            Z origin=z;
            for(Z i=0;i<C;i++){
                const int s=i%2?1:-1,t=j%2?-1:1;
                bool ok=false;
                for(Z k:ks){
                    Z y=pw(z,k,m);auto f=p.c[k*((9*t+4*s+24)%12)%12];
                    a=f[3];a*=y;a+=f[2];a*=y;a+=f[1];a*=y;a+=f[0];
                    b=y;b*=y;d=b*b-b+1;
                    if(mpz_jacobi(a.get_mpz_t(),d.get_mpz_t())<0){ok=true;km=max(km,k);break;}
                }
                if(!ok){cerr<<"unresolved "<<id<<" "<<i+11<<" "<<j+6<<endl;return 3;}
                z=mul(z,z,m);
            }
            if(z!=origin)return 4;
            z=mul(mul(z,z,m),z,m);
        }
        if(z!=target)return 6;
        cout<<"checked "<<id<<" "<<C*B<<endl;
        count++;tested+=C*B;
    }
    cout<<"rectangles "<<count<<" states "<<tested<<" largest_k "<<km<<endl;
}

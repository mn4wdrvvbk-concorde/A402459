struct Scale{
    Z m,inv,unit;
    explicit Scale(Z m):m(m){
        assert(m>1 && (m&1) && m<1UL<<50);
        inv=m;
        for(int i=0;i<6;i++)inv*=2-m*inv;
        assert(inv*m==1);
        unit=((W)1<<64)%m;
    }
    inline Z mul(Z a,Z b) const{
        W u=(W)a*b;
        Z t=(Z)u*inv;
        // The low limbs of u and t*m agree. Divide their difference by 2^64.
        return (Z)(u>>64)+m-(Z)(((W)t*m)>>64);
    }
    inline Z pow(Z a,Z e) const{
        Z x=unit;
        for(;e;e>>=1,a=mul(a,a))if(e&1)x=mul(x,a);
        return x;
    }
};
inline int fastJac(Z a,Z b){
    unsigned v=__builtin_ctzll(a);a>>=v;
    unsigned s=(v&1)&((b>>1)^(b>>2));
    while(a!=b){
        Z x=a-b;
        unsigned l=__builtin_ctzll(x);
        s^=unsigned(a<b)&(a&b)>>1;
        b=a<b?a:b;
        Z u=(int64_t)x<0?-x:x;
        a=u>>l;
        s^=l&((b>>1)^(b>>2));
    }
    return b==1?1-2*(int)(s&1):0;
}

// Fast independent implementation of the shape search in check.py.
// Run python3 check.py 26 --fast. The Python driver compiles this file.
// No arbitrary precision headers. The bound D <= 26 is significant.
#include <cstdint>
#include <cstdlib>
#include <iostream>

using U = unsigned __int128;
U p[81];
constexpr int block = 59049; // 3^10
bool valid[block];
int limit;
std::uint64_t cap;

bool clean(U x) {
    while (x >= block) {
        if (!valid[x % block]) return false;
        x /= block;
    }
    return valid[x];
}

void visit(int e, int sig, int r, std::uint64_t q, U u, U v) {
    // At level r, u=q*3^e+sig, q>0 has at most r digits and
    // v=floor((u^2-1)/3^(e+r)). Extend by one digit, including zero.
    U offset = p[e+r];
    for (unsigned b=0;b<=2;++b) {
        auto a = q + b * std::uint64_t(p[r]);
        if (a>cap) break;
        U w=v+b*(2*u+b*offset);
        if (w%3==2) continue;
        U x=u+b*offset;
        if (r+1<limit) visit(e,sig,r+1,a,x,w/3);
        if (!b || (a&1)) continue;
        int j = e > r+1 ? e : r+1;
        while (e+j<=80 && 4*x>=p[e+j]) ++j;
        U y = (w/3);
        U denom=p[j-r-1];
        if (!clean(y%denom)) continue;
        for (y/=denom;y;++j,y/=3) {
            U high=2*x+y;
            if (high<p[e+limit+1] && (e+j>80 || high<p[e+j]) && clean(high))
                std::cout << e << ' ' << j-e << ' ' << a << ' ' << sig << '\n';
            if (y%3==2) break;
        }
    }
}

int main(int argc, char **argv) {
    if (argc!=2) return 1;
    limit=std::atoi(argv[1]);
    if (limit<5 || limit>26) return 2;
    p[0]=1;
    for (int j=1;j<=80;++j) p[j]=3*p[j-1];
    valid[0]=true;
    for (int h=1;h<block;++h) valid[h]=h%3!=2 && valid[h/3];
    cap=std::uint64_t((p[limit+1]+1)/4);
    for (int e=1;e<=2*limit+1;++e) {
        // The units digit of q is nonzero and 2*sig*q must be 1 mod 3.
        // q is even, so the one-digit possibility q=2 is considered separately.
        for (int sig : {1,-1}) {
            unsigned q = sig==1?2:1;
            U u = sig==1?q*p[e]+1:q*p[e]-1;
            U v = (sig==1?q*u+q:q*u-q)/3;
            visit(e,sig,1,q,u,v);
            if (q==1) continue;
            int j=e;
            while (e+j<=80 && 4*u>=p[e+j]) ++j;
            U denom=p[j-1];
            if (!clean(v%denom)) continue;
            for (v/=denom;v;++j,v/=3) {
                U high=2*u+v;
                if (high<p[e+limit+1] && (e+j>80 || high<p[e+j]) && clean(high))
                    std::cout << e << ' ' << j-e << ' ' << q << ' ' << sig << '\n';
                if (v%3==2) break;
            }
        }
    }
}

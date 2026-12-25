"""Generate centered replays with the original 1D sorted range queries."""
from pathlib import Path
src=Path('fast.cpp').read_text()
orig=Path('small_odd.cpp').read_text()
a=src.index('constexpr U bits=')
b=src.index(' I N=3*B',a)
original=orig[orig.index('constexpr U bits='):orig.index(' I N=3*B')]
original=original.replace('I H=P/2;','I H=P/2; int e=int(P%2);')
for coeff in ('c0','c1','b0','b1'):
    original=original.replace(coeff+'.',coeff+'[e].')
original=original.replace('hi=phase((5*T+2*A)*R5+3*A*A,0);','Z W=8*A+(1+4*e)*step*V;hi=phase((5*T+2*A)*R5+3*W*W,0);')
src=src[:a]+original+src[b:]
src=src.replace('63-bits','63-11')
src=src[:src.index(' sort(pool')]+orig[orig.index(' sort(pool'):]
Path('reference.cpp').write_text(src)
# Check both high and low keys on samples by direct irrational flooring.
src=src.replace('void low(int j,',r'''
U exactkey(const Z &den,const Z &z,const Z &a){
 Z num=den*scale*z;
 Z irr=root((num*num)/10);
 if(num<0)irr=-irr-1;
 Z left=irr-den*scale*a*R5, right=step*R5;
 Z k;
 mpz_fdiv_q(k.get_mpz_t(),left.get_mpz_t(),right.get_mpz_t());
 return lo(k);
}
void compare(U got,U expected){
 assert(got-expected<8 || expected-got<8);
}
void low(int j,''')
src=src.replace('v,x});return;',r'''v,x});
  if(pool.size()%127==1){
   compare(pool.back().key,exactkey(q,-2*R5*big(v),-big(x)));
   compare(pool.back().key2,exactkey(q2,-2*R5*big(v),-big(x)));
  }
  return;''')
src=src.replace('auto range=',r'''if(tops%2003==1){
   Z D=pow3(h+1-m);
   Z W=(4*big(P)+1)*D;
   Z num=(5*T+2*big(P/2)*D)*320*T+3*W*W;
   compare(z,exactkey(q,num,0));
   U other=b0[e].a[4]+b1[e].mul(H).a[4]+b2.mul(H).mul(H).a[4];
   compare(other,exactkey(q2,num,0));
  }
  auto range=''')
Path('reference.cpp').write_text(src)

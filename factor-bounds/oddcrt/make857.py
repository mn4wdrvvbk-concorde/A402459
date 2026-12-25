from pathlib import Path
src=Path('oddcrt.cpp').read_text()
def repl(a,b):
 global src
 assert a in src,a
 src=src.replace(a,b)
repl('Z J,W,Sinv;', 'Z J=1714,LX=3428,Sinv,ix,p2;')
repl('Z phase(Z z,Z a){','Z phase(Z z,Z a,Z b){')
repl(' // floor of 2^64 * q * (z/(320T sqrt(10)) - a)/(J*3^i), with sqrt(2/5) approximated from below.',' // Scaled phase for x divisible by 3428 and y congruent to 1 modulo 1714.')
repl('void set(Z z,Z x){','void set(Z z,Z x,Z b){')
repl('<<(prec+1)));','<<(prec+1)))-((p*step*ix*b*R5)<<prec);')
repl('phase(2*R5*v,x+step*Sinv*(W*v-x))','phase(2*R5*v,x-step*Sinv*x,v)')
repl('Z w=mod(k*inv,q);','Z w=mod(LX*k*inv-ix*(T+A+v),LX*q);')
repl('if(w==q-1)','if(w==LX*q-1)')
repl('void top(I P,I E,I B,int j)','void top(I P,I Q,I E,I B,int j)')
repl('c2.mul(H).mul(H)','c2.mul(Q)')
repl('b2.mul(H).mul(H)','b2.mul(Q)')
repl('Z W=8*A+(1+4*e)*step*V;','Z W=4*big(Q)+1;')
repl('hi=phase((5*T+2*A)*R5+3*W*W,step*Sinv*::W*(T+A));','hi=phase((5*T+2*A)*R5+3*W,step*Sinv,T+A);')
repl('top(R,D,N,j+1);','top(R,3*Q+b,D,N,j+1);')
repl('top(head,4*c','top(head,c,4*c')
repl('argc==7','argc==5')
repl('assert(c==3 || c==4 || c==7 || c==9 || c==12 || c==13 || c==15)','assert(c==3 || c==4)')
repl('assert(n>=300 && n<=500 && m>=10 && h+1-m>=80);assert(i>=6 && i<=60 && m<=66','assert(n==428 && m>=60 && h+1-m>=80);assert(i>=36 && i<=42 && m<=68')
repl('R5=320*T','R5=20*pow3(m)')
a=src.index(' J=Z(argv[5]);')
b=src.index(' prec=4*n',a)
src=src[:a]+''' int okx=mpz_invert(ix.get_mpz_t(),step.get_mpz_t(),LX.get_mpz_t());assert(okx);
 Sinv=mod(ix,J);
''' +src[b:]
repl('Z den=J<<prec, an=rt+((J-W)<<prec);','Z den=Z(1)<<prec, an=2*rt;')
repl('if(b>V+1','if(b*LX>V+1')
repl('scale*b/(pow3(m+i)*J)+scale*V*(abs(b*an-a*den)+b)/den+20','scale*b/(20*pow3(m+i)*J)+scale*V*(abs(b*an-a*den)+2*b)/(den*LX)+20')
repl('nextBest=best;q2=q;','nextBest=best;q2=q;p2=p;')
repl('nextBest=delta;q2=b;','nextBest=delta;q2=b;p2=a;')
a=src.index('  fv.set(')
b=src.index(' if(i>=36)',a)
src=src[:a]+'''  fv.set(-2*R5,0,-1);
  fx.set(0,step*Sinv-1,0);
  f2.set(12,0,0);
  for(int e=0;e<2;++e){
   f0[e].set(5*T*R5+3,step*Sinv,T);
   f1[e].set(2*R5*D,0,D);
  }
 };
 init(cv,cx,c0,c1,c2);
 swap(q,q2);swap(p,p2);init(bv,bx,b0,b1,b2);swap(p,p2);swap(q,q2);
''' +src[b:]
repl('pool.reserve(7500000)','pool.reserve(12000000)')
Path('prime857.cpp').write_text(src)

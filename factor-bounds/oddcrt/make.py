from pathlib import Path
src=Path('../odd/fast.cpp').read_text()
def repl(a,b):
 global src
 assert a in src,a
 src=src.replace(a,b)
repl('Z T,R5','Z J,W,Sinv;\nZ T,R5')
repl('constexpr U bits=11','constexpr U bits=GRID')
repl('phase(2*R5*v,x)','phase(2*R5*v,x+step*Sinv*(W*v-x))')
repl('hi=phase((5*T+2*A)*R5+3*W*W,0);','hi=phase((5*T+2*A)*R5+3*W*W,step*Sinv*::W*(T+A));')
repl('argc==5','argc==7')
repl('n<=400 && m>=64','n<=500 && m>=10')
repl('prec=4*n+256;', '''J=Z(argv[5]);W=Z(argv[6]);
 assert(J>0 && J%2==1 && (3*T*T-1)%(2*J)==0 && W>=0 && W<J && (W*W-1)%J==0);
 Sinv=0;
 if(J>1){int ok=mpz_invert(Sinv.get_mpz_t(),step.get_mpz_t(),J.get_mpz_t());assert(ok);}
 prec=4*n+256;''')
repl('divisor=(step*R5)','divisor=(step*R5*J)')
a=src.index(' Z best=')
b=src.index(' int ok=mpz_invert(inv.',a)
src=src[:a]+''' Z best=scale,nextBest=scale;
 Z den=J<<prec, an=rt+((J-W)<<prec);
 Z A=an,C=den,aa=0,bb=1,a=1,b=0;
 while(C!=0 && b<step*pow3(m)*J){
  Z digit=A/C,t=A%C;A=C;C=t;
  Z na=digit*a+aa,nb=digit*b+bb;aa=a;bb=b;a=na;b=nb;
  if(b>V+1 && b<step*pow3(m)*J){
   Z delta=scale*b/(pow3(m+i)*J)+scale*V*(abs(b*an-a*den)+b)/den+20;
   if(delta<best){nextBest=best;q2=q;best=delta;p=a;q=b;}
   else if(delta<nextBest && b!=q){nextBest=delta;q2=b;}
  }
 }
 if(nextBest>=(scale>>(1+bits)))return 42;
 rad2=nextBest.get_ui();rad=best.get_ui();Z t=-p;
''' + src[b:]
repl('fv.set(-2*R5,0);','fv.set(-2*R5,-step*Sinv*W);')
repl('fx.set(0,-1);','fx.set(0,step*Sinv-1);')
repl('f0[e].set(5*T*R5+3*t*t*D*D,0);','f0[e].set(5*T*R5+3*t*t*D*D,step*Sinv*W*T);')
repl('f1[e].set(2*R5*D+48*t*D*D,0);','f1[e].set(2*R5*D+48*t*D*D,step*Sinv*W*D);')
repl(' // floor of 2^64 * q * (z/(320T sqrt(10)) - a)/3^i,',' // floor of 2^64 * q * (z/(320T sqrt(10)) - a)/(J*3^i),')
repl('if(i>=36)pool.reserve(11000000);','if(i>=36)pool.reserve(7500000);')
Path('oddcrt.cpp').write_text(src)

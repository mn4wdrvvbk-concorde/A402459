from pathlib import Path
src=Path('prime857.cpp').read_text()
def repl(a,b):
 global src
 assert a in src,a
 src=src.replace(a,b)
repl('Z J=1714,LX=3428,Sinv,ix,p2;', 'Z J,LX=3596,Sinv,ix,p2,J0,W,X0,Y0;')
repl(' // Scaled phase for x divisible by 3428 and y congruent to 1 modulo 1714.', ' // Scaled phase for x = X0 modulo LX and y = W*x+Y0 modulo J.')
repl('p*step*ix*b*R5','p*step*ix*b*R5*J0')
repl('x-step*Sinv*x,v','x+step*Sinv*(W*v-x),v')
repl('ix*(T+A+v)','ix*(T+A+v-X0)')
repl('Z W=4*big(Q)+1;', 'Z WQ=4*big(Q)+1;')
repl('+3*W,step*Sinv,T+A);','+3*WQ,step*Sinv*(W*(T+A)+Y0),T+A-X0);')
repl('argc==5','argc==9')
repl('assert(c==3 || c==4)','assert(c==7 || c==9 || c==12 || c==13 || c==15)')
repl('assert(n==428 && m>=60 && h+1-m>=80);assert(i>=36 && i<=42 && m<=68','assert(n==449 && m>=30 && h+1-m>=80);assert(i>=20 && i<=40 && m<=66')
repl(' Sinv=mod(ix,J);',''' J0=Z(argv[5]);W=Z(argv[6]);X0=Z(argv[7]);Y0=Z(argv[8]);
 J=1798*J0;
 assert(J0>1 && (3*T*T-1)%(2*J0)==0 && W>=0 && W<J && (W*W-1)%J0==0 && W%1798==0);
 int oky=mpz_invert(Sinv.get_mpz_t(),step.get_mpz_t(),J.get_mpz_t());assert(oky);''')
repl('Z den=Z(1)<<prec, an=2*rt;', 'Z den=J0<<prec, an=2*(rt+((J-W)<<prec));')
repl('fv.set(-2*R5,0,-1);','fv.set(-2*R5,-step*Sinv*W,-1);')
repl('f0[e].set(5*T*R5+3,step*Sinv,T);', 'f0[e].set(5*T*R5+3,step*Sinv*(W*T+Y0),T-X0);')
repl('f1[e].set(2*R5*D,0,D);', 'f1[e].set(2*R5*D,step*Sinv*W*D,D);')
repl('if(i>=36)pool.reserve(12000000);','pool.reserve(1500000);')
Path('case899.cpp').write_text(src)

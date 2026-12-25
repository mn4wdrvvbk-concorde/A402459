"""Generate the centered odd-length search from the session 8 source."""
from pathlib import Path
src=Path('small_odd.cpp').read_text()
def repl(a,b):
    global src
    assert a in src,a
    src=src.replace(a,b)
repl('z/(5T sqrt(10))','z/(320T sqrt(10))')
repl('Fixed cv,cx,c0,c1,c2,bv,bx,b0,b1,b2;', 'Fixed cv,cx,c0[2],c1[2],c2,bv,bx,b0[2],b1[2],b2;')
a=src.index('constexpr U bits=')
b=src.index(' I N=3*B',a)
src=src[:a]+'''constexpr U bits=11, side=1UL<<bits;
unsigned int bins[side*side+1];
U cell(U a,U b){ return (a<<(bits))|b; }
U chunk(U x){ return x>>(64-bits); }
U idx(const Leaf &a){ return cell(chunk(a.key),chunk(a.key2)); }
void top(I P,I E,I B,int j){
 if(j==m){
  tops++;
  I H=P/2;
  int e=int(P%2);
  U z=c0[e].a[4]+c1[e].mul(H).a[4]+c2.mul(H).mul(H).a[4];
  U z2=b0[e].a[4]+b1[e].mul(H).a[4]+b2.mul(H).mul(H).a[4];
  Z A,hi;bool built=false;
  auto visit=[&](U x,U y){
   U k=cell(x,y);
   for(unsigned int t=bins[k];t<bins[k+1];++t){
    const Leaf &it=pool[t];
    if((z-it.key)>rad && (it.key-z)>rad)continue;
    if((z2-it.key2)>rad2 && (it.key2-z2)>rad2)continue;
    if(!built){
     A=big(H)*step*V;
     Z W=8*A+(1+4*e)*step*V;
     hi=phase((5*T+2*A)*R5+3*W*W,0);
     built=true;
    }
    check(it,A,hi);
   }
  };
  U x=chunk(z-rad),X=chunk(z+rad),y=chunk(z2-rad2),Y=chunk(z2+rad2);
  visit(x,y);
  if(x!=X)visit(X,y);
  if(y!=Y)visit(x,Y);
  if(x!=X && y!=Y)visit(X,Y);
  return;
 }
''' +src[b:]
repl('assert(c==7','assert(c==3 || c==4 || c==7')
repl('assert(i>=6','assert(n>=300 && n<=400 && m>=64 && h+1-m>=80);assert(i>=6')
repl('R5=5*T','R5=320*T')
repl('scale*48*b','scale*b')
a=src.index(' cv.set(')
b=src.index(' if(i>=36)',a)
src=src[:a]+''' assert(rad<(1UL<<(63-bits)) && rad2<(1UL<<(63-bits)));
 auto init=[&](Fixed &fv,Fixed &fx,Fixed *f0,Fixed *f1,Fixed &f2){
  Z D=step*V;
  fv.set(-2*R5,0);
  fx.set(0,-1);
  f2.set(192*D*D,0);
  for(int e=0;e<2;++e){
   int t=1+4*e;
   f0[e].set(5*T*R5+3*t*t*D*D,0);
   f1[e].set(2*R5*D+48*t*D*D,0);
  }
 };
 init(cv,cx,c0,c1,c2);
 swap(q,q2);init(bv,bx,b0,b1,b2);swap(q,q2);
''' +src[b:]
a=src.index(' sort(pool')
b=src.index(' for(int head=',a)
src=src[:a]+''' sort(pool.begin(),pool.end(),[](const Leaf&a,const Leaf&b){return idx(a)<idx(b);});
 size_t at=0;assert(pool.size()<20000000);
 for(U j=0;j<=side*side;j++){while(at<pool.size() && idx(pool[at])<j)at++;bins[j]=at;}
 assert(at==pool.size());
''' +src[b:]
Path('fast.cpp').write_text(src)

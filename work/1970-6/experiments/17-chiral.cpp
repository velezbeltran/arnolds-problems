// 1970-6. See attempts/17-chiral.md. C++20, signed __int128.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
using namespace std;
using Z=long long;
using W=__int128;
constexpr int bits=40;
constexpr Z S=Z(1)<<bits;
struct Split{};
Z fit(W n){
 if(n<-(W(1)<<60)||n>(W(1)<<60)) throw Split();
 return Z(n);
}
struct I {
 Z a,b;
 I(Z x=0):a(fit(W(x)*S)),b(a){}
 I(Z x,Z y):a(fit(x)),b(fit(y)){}
};
I operator-(I x){return {-x.b,-x.a};}
I operator+(I x,I y){return {x.a+y.a,x.b+y.b};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 auto [a,b]=minmax({W(x.a)*y.a,W(x.b)*y.a,W(x.a)*y.b,W(x.b)*y.b});
 return {fit(a>>bits),fit((b>>bits)+1)};
}
I operator/(I x,I y){
 if(y.a<=0)throw Split();
 return {fit(W(x.a)*S/(x.a<0?y.a:y.b)-1),
         fit(W(x.b)*S/(x.b<0?y.b:y.a)+1)};
}
Z rt(Z n){
 W z=W(n)*S;
 Z r=Z(sqrt(double(z)));
 while(W(r)*r>z)--r;
 while(W(r+1)*(r+1)<=z)++r;
 return r;
}
I root(I x){
 if(x.a<0)throw Split();
 return {rt(x.a),rt(x.b)+1};
}
I sq(I x){return x*x;}
I cube(I x){return x*x*x;}
// Decimal fractions below are exact with the indicated denominator.
I pt(Z n){return I(n)/1000;}

I lo(I x){return {x.a,x.a};}
I hi(I x){return {x.b,x.b};}
I range(I x,I y){return {x.a,y.b};}
I combine(I x,I y){return {min(x.a,y.a),max(x.b,y.b)};}
I positive(I x){return {max(x.a,Z(0)),max(x.b,Z(0))};}
I p(Z n){return I(n/1000000)+I(n%1000000)/1000000;}
struct Poly {
 I v,u;
 Poly(I t, Z a,Z b,Z c,Z d,Z e,Z f) {
  v=p(f);u=0;
  for(Z i:{e,d,c,b,a}){u=v+t*u;v=p(i)+t*v;}
 }
 I deriv(Poly den){return (u-(v/den.v)*den.u)/den.v;}
};
struct Speed{
 I m,M,q,d;
 Speed(I u,I c){
  I v=pt(950)-u;
  Poly f(v,831130,19601563,125277372,240171236,120676342,9354270);
  Poly g(v,1000000,24423898,165457838,351809623,211889789,23516132);
  Poly h(v,828714,19339105,123673698,241812111,123690831,9702881);
  Poly k(v,1000000,24340217,166683520,362487004,222445611,25041081);
  q=(1-c)*(f.v/g.v)+c*(h.v/k.v);
  m=1-u*(q+p(1200));M=1-u*(q-p(1200));
  d=q-p(1200)-u*((1-c)*f.deriv(g)+c*h.deriv(k));
 }
};

I secant(I x,I y,I c,Speed b) {
 Speed a(x,c);
 if(y.a-x.b<S/100000)return a.d;
 return (a.M-b.M)/(y-x);
}
I branch(I y,I d,I s){
 Z zm=0,zp=0;
 for(int side=0;side<2;++side){
  Z l=0,h=4*S/5;
  for(int i=0;i<22;++i){
   Z n=(l+h)/2;
   I z(n,n);
   I Y=4*sq(z)*(d*(3-2*sq(z))+2*s*z*root(1-sq(z)));
   if(!side ? Y.b<=y.a:Y.a<=y.b)l=n;else h=n;
  }
  if(side)zp=h;else zm=l;
 }
 return {zm,zp};
}
void test(I s,I r,I t){
 I c=positive(sq(s)/pt(36)),d=root(1-sq(s)),q0=4*cube(d);
 I R=q0*r,y=R*t;
 I K=I(3)/(8*sq(d));
 I x=r*t;
 Speed bm(lo(r),hi(c)),bp(hi(r),lo(c));
 Speed a(lo(x),hi(c)),b(hi(x),lo(c));
 I Y=range(bp.m,bm.M),X=range(b.m,a.M);
 I w=Y*3*d/2,O=X*3*d/2;
 if(w.b<pt(350).a)return;
 I ll=Y/X;ll.b=min(ll.b,S);
 I e=4*K*range(bm.q-p(1200),bp.q+p(1200))-1;
 I M=combine(secant(lo(x),lo(r),lo(c),Speed(lo(r),lo(c))),
             secant(lo(x),lo(r),hi(c),bm));
 I L=K*(1-p(2400)*r/bp.M)*M;

 I J=1+e*(1-t*(5-3*t)),cost=0;
 if(J.a<=0||L.a<=0)throw Split();
 I m=10,H=0;
 for(int dir:{1,-1}){
  I z=dir*branch(y,d,dir*s);
  I u=root(1-sq(z)),D=d*(3-2*sq(z))+2*s*z*u;
  I v=sq((3-4*sq(z))*(d*u+s*z))/D;
  m=I(min(m.a,v.a),min(m.b,v.b));H=I(max(H.a,v.a),max(H.b,v.b));
  if(dir==-1){
   I f=-2*z*u/(d*D*(12*sq(d)-y/d));
   if(s.a<=(y*f).b){
    I a2=y*sq(f);a2.a=0;
    if(y.a>0)a2.b=min(a2.b,(sq(s)/y).b);
    I V=3*(q0-y)*(1-12*d*a2)/4;
    m=I(min(m.a,V.a),min(m.b,V.b));
   }
  }
 }
 I ae(0,max(-e.a,e.b));
 cost=2*ae*t*(1-t)*H/(O*J);
 I c1=1+ll-cost*(1-ll)-O*J/(2*m*L);
 I c2=(1+ll/2)*(1-ll/2-cost*(1+ll/2))-R*(1-t)*J/(2*m);
 if(c1.a<=0||c2.a<=0)throw Split();
}
Z boxes;
void check(I s,I r,I t,int depth=0){
 try{test(s,r,t);++boxes;return;}catch(Split){}
 if(depth>=60){
  printf("failed %g %g %g after %lld\n",double(s.a)/S,double(r.a)/S,double(t.a)/S,boxes);exit(1);
 }
 I *x=&r;
 if(t.b-t.a>r.b-r.a)x=&t;
 if(s.b-s.a>x->b-x->a)x=&s;
 Z b=x->b,m=(x->a+b)/2;
 x->b=m;check(s,r,t,depth+1);
 x->a=m;x->b=b;check(s,r,t,depth+1);
}
int main(){
 check({0,pt(188).b},{0,pt(940).b},{0,S});
 printf("passed %lld\n",boxes);
}


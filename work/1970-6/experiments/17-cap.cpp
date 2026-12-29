// 1970-6. See attempts/17-cap.md. C++20, signed __int128.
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



I wid(I x,Z n){return x+I(-n,n);}
I wroot(I y,I d,I h){
 Z a=0,b=0;
 for(int j=0;j<2;++j){
  Z l=S/4,r=S/3;
  for(int k=0;k<28;++k){
   Z n=(l+r)/2;I w(n,n);
   I t=4*sq(w)*(d*(3-2*y*sq(w))+2*h*w*root(1-y*sq(w)));
   if(!j?t.b<=S:t.a<=S)l=n;else r=n;
  }
  if(!j)a=l;else b=r;
 }
 return I(a,b);
}
I asinc(I t){
 if(t.b>S/4)throw Split();
 I y=1,r=1;
 for(int k=1;k<=20;++k){
  r=r*t*(2*k-1)/(2*k);y=y+r/(2*k+1);
 }
 return wid(y,1);
}
void ratios(I y,I d,I s,I &f4,I &f7){
 I a=wroot(y,d,s*root(y)),b=wroot(y,d,-s*root(y));
 I wp=y*sq(a),wm=y*sq(b);
 I mean=(a*asinc(wp)+b*asinc(wm))/root(3);
 I dif=2*s*(cube(a)*root(1-wp)+cube(b)*root(1-wm))/
       (d*(a+b)*(3-2*(wp+wm))*root(3)*root(1-combine(wp,wm)));
 I P=pt(590),Q=P;
 for(int j=0;j<4;++j){
  I e=sq(y)*sq(sq(P))*P/5;
  P=hi((mean+e)*(1+y*sq(P)/4));
 }

 Q=P;
 for(int j=0;j<6;++j){
  I x=(P+Q)/2;
  I e=2*sq(y)*sq(sq(x))*x/5;
  I t=y*sq(P);
  Q=hi(2*dif/(mean*(1-t/2/(1-t))));
  P=hi((mean+e)*(1+y*sq(P)/4));
 }
 I x=(P+Q)/2;
 if(x.b>S/4)throw Split();
 f4=(sq(P)+sq(Q))/4;
 I q=y*sq(x);
 f7=5*sq(x)*(1+cube(q)*sq(q))/7;
}
Z boxes;
Z best[2]={S,S};
void test(I s,I Y){
 I c=positive(sq(s)/pt(36)),d=root(1-sq(s)),q=4*cube(d);
 I u=positive(Y/q),K=3/(8*sq(d));
 I k=K*range(Speed(lo(u),hi(c)).q-p(1200),Speed(hi(u),lo(c)).q+p(1200));
 I Oc=3*d/2,w=Oc-k*Y;
 if(w.b<S)return;
 w.a=max(w.a,S);
 I R=0;
 for(int j=0;j<=8;++j)R=R+I((j==0||j==8)?1:2)/(Oc-Y*k*j/8);
 R=R/8;
 if((R*Y).b>pt(3150).a || u.b>pt(504).a)throw Split();
 I f4,f7;
 ratios(Y,d,s,f4,f7);
 I delta=(1-2*k)/w;
 for(int m:{2,5}){
  I vmax=m*Oc/(m*Oc+w);
  I star=m==2?I(2)/3+2*Y*(k-pt(249)*3/4)/(9*w):vmax;
  I l=R*star/(2*m*(m+1))+sq(R*vmax)*Y/(8*m*(m+1)*(m+1)*(m+2)*pt(340));

  l=l+R*m/(m+1)*(sq(pt(42))*3/(4*pt(210))+
                 (m==5?sq(pt(450)*s)/pt(434):I(0)));
  I g=delta/(m+1),x=m==2?pt(450):I(0);
  I gain=(g-l)*(1-g*Y-x)/(1-l*Y-x);
  I b=1+g*Y;
  I cost=Y*((b+sq(b)/pt(465))*(m+2)/m*sq(m==2?f4:f7)
                   +p(m==2?145:9));
  I E=gain-cost;
  if(E.a<=0||(1-g*Y-x).a<=0)throw Split();
  int j=m==5?1:0;
  best[j]=min(best[j],E.a);
 }
}
void check(I s,I y,int depth=0){
 try{test(s,y);++boxes;return;}catch(Split){}
 if(depth>=44){
  printf("failed %g %g after %lld\n",double(s.a)/S,double(y.a)/S,boxes);exit(1);
 }
 I *x=&y;
 if(3*(s.b-s.a)>y.b-y.a)x=&s;
 Z b=x->b,m=(x->a+b)/2;
 x->b=m;check(s,y,depth+1);
 x->a=m;x->b=b;check(s,y,depth+1);
}
int main(){
 check({0,pt(188).b},{0,pt(1900).b});
 printf("passed %lld %lld %lld\n",boxes,best[0],best[1]);
}


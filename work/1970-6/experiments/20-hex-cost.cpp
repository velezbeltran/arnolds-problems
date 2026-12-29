// Translation costs. See attempts/20-position.md.
#define ANGULAR_WIDE
#include "20-grid.h"
struct Orbit{I freq,tau,dt2R,T;};
I expneg(I x){return sq(sq(exponential(-x/4)));}
struct Mean{I g,p;};
Mean ag(I y){
 I x=1,p=0,q=1;
 for(int j=0;j<8;j++){
  I a=(x+y)/2,b=root(x*y),c=(x*p+y*q)/(x+y);
  x=a;y=b;q=(p+q)/2;p=c;
 }
 return {hull(x,y),hull(p,q)};
}
Orbit orbit(I r,bool tri){
 I a=(3-r)*(3-r)*(3-r)*(1+r)/4;
 I b=(3+r)*(3+r)*(3+r)*(tri?1-r:r-1)/4;
 I v=4*r*r*r;
 int s=tri?3:6;
 I m=tri?v/a:a/v, U=tri?b/a:b/v;
 I alpha=root(3*(tri?a:v))/4;
 I B=r*r*(3-r)*(1+r)/4;
 I d=tri?(1-r)*(3+r)/((1+r)*(3-r)):3*(r-1)*(r+3)/(4*r*r);
 I delta=tri?4*r/((1+r)*(3-r)):sq((3-r)/(2*r));
 I Z=tri?(3/r-3/(r+3)+1/(1-r))/r:(3/(3-r)-1/(1+r)+3/(3+r)+1/(r-1))/r;
 auto [g,p]=ag(root(U));
 I EK=U+m*p;
 I tau=2*k0*g/(s*ag(root(m)).g),O=2*alpha*g/s;
 I Rdt=(!tri&&r.b>D(29)/10)?B*sq(Z*sq(g)/s):B*delta*sq(sq(g)/s)/(delta*sq(1/Z)+sq(B*(EK-d)/(2*alpha)));
 return {O,tau,Rdt,sq(O)/B};
}
I cost(Orbit o,bool tri,bool neg){
 I q=expneg(2*o.tau),stride=q*q*q;
 if(!tri)stride=sq(stride);
 I y=1;
 for(int j=0;j<(tri?(neg?2:4):(neg?7:5));j++)y=y*q;
 I ans=0;
 for(int j=0;y.b>unit(3000);j++){
   assert(j<200);
   ans=ans+4*y/sq(1+y)*(o.T+o.dt2R*sq((1-y)/(1+y)));
   y=y*stride;
 }
 return (tri?3:12)*(ans+4*y/(1-stride)*(o.T+o.dt2R));
}
void verify(bool tri){
 D R=tri?1:3,lo=tri?D(1)/256:1+D(1)/4194304,hi=tri?1-D(1)/4194304:3-D(1)/4096;
 I c1=0,c2=0;
 D mintau=20,lowtau=20;
 while(lo<hi){
   D step=min(tri?lo:lo-1,R-lo)/256;
   D h=min(hi,lo+step); assert(h>lo);
   I r(lo,h);
   auto a=orbit(r,tri);
   I mass=r*(h-lo)/a.freq;
   c1=c1+mass*cost(a,tri,false);
   c2=c2+mass*cost(a,tri,true);
   if(tri){
     if(a.freq.b>=D(49)/100)lowtau=min(lowtau,a.tau.a);
     if(a.freq.b>=D(14)/25)mintau=min(mintau,a.tau.a);
   }
   lo=h;
 }
 for(D x:{c1.b,c2.b,mintau})printf("%lld ",(long long)(x.n*1000000/S));
 puts("");
 if(tri){
  assert(c1.b<D(75)/10000&&c2.b<D(1347)/10000);
  assert(mintau>up(D(114)/100));
  assert(lowtau>up(D(945)/1000));
  I y=expneg(I(189)/100);
  assert((6*sq(y)/sq(1+sq(y))+3*sq(sq(y))/(1-y)).b<D(134)/1000);
  I q=expneg(I(228)/100);
  assert((6*sq(q)+3*sq(sq(q))/(1-q)).b<D(64)/1000);
 }else assert(c1.b+c2.b<D(192)/1000);
}
int main(){verify(false);verify(true);}

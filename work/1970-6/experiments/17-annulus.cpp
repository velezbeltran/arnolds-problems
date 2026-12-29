// 1970-6, see attempts/17-annulus.md. C++20 with signed __int128.
// Affine arithmetic with three shared parameters and one panel variable.
#include <cstdlib>
#include <cassert>
#include <cstdio>
#include <algorithm>
#include <cstdint>
#include <cmath>
using namespace std;
using Z=int64_t;
using W=__int128;
constexpr int bits=36;
constexpr Z S=Z(1)<<bits;
struct Oversize{};
Z fit(W z){if(z<-(W(1)<<59)||z>(W(1)<<59))throw Oversize();return Z(z);}
Z up(W z){return fit(-((-z)>>bits));}
struct I{
 Z c,a[4]{},e{};
 I(Z x=0):c(fit(W(x)*S)){}
 static I raw(Z n,Z r=0){I y;y.c=fit(n);y.e=fit(r);return y;}
 Z lin()const{return abs(a[0])+abs(a[1])+abs(a[2])+abs(a[3]);}
 Z rad()const{return lin()+e;}
 Z lo()const{return c-rad();}
 Z hi()const{return c+rad();}
 static I var(int j,Z lo,Z hi){I r=raw((lo+hi)>>1);r.a[j]=fit(hi-r.c);return r;}
 I mean()const{I b=*this;b.a[3]=0;return b;}
};
I operator-(I x){x.c=-x.c;for(Z &n:x.a)n=-n;return x;}
I operator+(I x,I y){x.c=fit(x.c+y.c);for(int i=0;i<4;i++)x.a[i]=fit(x.a[i]+y.a[i]);x.e=fit(x.e+y.e);return x;}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 I t=I::raw(fit(W(x.c)*y.c>>bits));
 for(int i=0;i<4;i++)t.a[i]=fit((W(x.a[i])*y.c+W(x.c)*y.a[i])>>bits);
 t.e=fit(up(W(abs(x.c))*y.e+W(abs(y.c))*x.e+W(x.rad())*y.rad())+5);return t;
}
I sq(I x){return x*x;}
I operator/(I x,I y){
 Z l=y.lo();if(l<=0)throw Oversize();
 I t=I::raw(fit(W(x.c)*S/y.c));
 for(int i=0;i<4;i++)t.a[i]=fit((W(x.a[i])*S-W(t.c)*y.a[i])/y.c);
 W loss=W(5)*y.c+W(x.e)*S+W(abs(t.c))*y.e+W(t.lin())*y.rad();
 t.e=fit(loss/l+1);return t;
}
I reciprocal(I x){return I(1)/x;}
Z rt0(Z x){
 if(x<=0)throw Oversize();
 W y=W(x)*S;
 Z r=Z(sqrt(double(y)));
 while(W(r)*r>y)--r;
 while(W(r+1)*(r+1)<=y)++r;
 return r;
}
I rt(I x){
 if(x.lo()<=0)throw Oversize();
 I u=I::raw(rt0(x.c));
 for(int i=0;i<4;i++)u.a[i]=fit(W(x.a[i])*S/(2*u.c));
 Z q=rt0(x.lo())+u.c-u.lin();
 if(q<=0)throw Oversize();
 u.e=fit((W(11)*u.c+W(x.e)*S+W(u.lin())*u.lin())/q+1);
 return u;
}
I hull(I a,I b){a.e=fit(max(a.e,b.e+(b-a).lin()+abs((b-a).c)));return a;}
// Period, period slope, curvature at zero slope, geometry.
struct Params {
 I a,g,d,R,sr,y,z,B,w,h,q,k,L,u,F,v,p;
 I V,D,Q,eta,eta1,ell,l1,d1,A1,DD,RA,Aux,curv;
 void init(I aa,I gg,I dd){
  a=aa;g=gg;d=dd;
  R=1-sq(d);sr=rt(R);
  u=(1-a)*g;y=sr*u;z=sr*a;L=1-2*a*u;
  B=R*L;w=R*y;h=sr*(a+sq(d)*u);
  I qu=1-R*u*(2*a+sq(d)*u);
  q=rt(qu);k=d*q;
  I ll=rt(L);
  I vy=(2-g)*(4-(2-g)*(1-a))/(4*ll*(2*ll+1+L-sq(u)));
  // v=(1-m)=u^2*(1-a)*vy
  v=sq(u)*(1-a)*vy;
  I x=1,j=0,f=rt(v),i=1;
  for(int n=0;n<5;n++){
   I b=(x+f)/2,m=rt(x*f);
   I c=(x*j+f*i)/(x+f),e=(j+i)/2;
   x=b;f=m;j=c;i=e;
  }
  p=hull(i,j);
  if(p.lo()<=0)throw Oversize();
  I m=1+2*v*(1-p)/p;
  I Z=2*a/(1+ll)+2*u*(1-a)*vy*(1-p)/p;
  I H=2*R*L*(a*Z-ll)+sq(d)*(6*a*Z-(4*sq(a)+2)*m);
  F=H;

 }
 void more(){
  I t=z/B,Y=1+sq(d)/B;
  I b=2*sq(d)*y/B-2*z-4*sq(d)*t;
  I t1=(-sq(d)/B-t*b)/B;
  d1=d*t;
  I q1=-q*t;
  I Y2=sq(d)*(2*t-b/B)/B;
  I Q1=-2*sq(d)*t,Q2=-2*sq(d)*(2*sq(t)+t1);
  I Z1=-sq(d)/B,Z2=-Y2;
  I B2=Q2-2*(Z2*y+2*Z1*Y+z*Y2);
  I DD=R*B,DP=Q1*B+R*b,DP2=Q2*B+2*Q1*b+R*B2;
  I AP=2*(z+y)+6*sq(d)*t;
  I AP2=2+6*sq(d)*(2*sq(t)+t1);
  I m=1+2*v*(1-p)/p;
  I U=2*v/p;
  I Mprime=3-2*(U/4+1-2*v)/(p*(1-v));
  curv=-(m*DP2+AP2*rt(DD)+AP*DP/(2*rt(DD))+Mprime*U*sq(DP)/(4*DD))/(4*DD*U);
  I n=(2*a+sq(d)*u)/(1+q);
  I M=R*u;n=n*M;
  V=sq(M)-sq(n);
  if(V.lo()<=0||curv.lo()<=0)throw Oversize();
  I vp=2*y*(R*Y-sq(d)*t*y);
  A1=vp+2*n*q1;
  D=rt(sq(1+q)-sq(M));
  Q=((1+q)*q1-vp/2)/D;
  eta=2*d/D;
  eta1=eta*(t-Q/D);
  ell=D*(1-sq(eta));
  l1=Q*(1-sq(eta))-2*D*eta*eta1;
  RA=rt(1-sq(eta));
  Aux=-eta*eta1/(1-sq(eta));
 }
};
// On the increasing-v arc. Q is the accumulated time derivative.
struct Acc{
 I P,P1,G;
};
Acc test(Params m,I x,I sin,I Q){
 I d=m.d,q=m.q,k=m.k,h=m.h,w=m.w;
 I z=1+m.eta*x,Z=reciprocal(z),z1=m.eta1*x;
 I v=d*(q-1)-m.ell*x*Z;
 I vp=-m.d1-m.l1*x*Z+m.ell*x*Z*Z*z1;
 I U=sq(m.ell*x)+m.V*sq(z);
 I A=(m.l1*m.ell*sq(x)+z*(m.A1*z/2+m.V*z1))*reciprocal(U);
 I p=4*m.RA/rt(3*U);
 I p1=(m.Aux-A)*p;
 I L=sq(v)+sq(w);I J=L+2*h*w-2*k*v;
 I dx=2*(w*vp-v)*reciprocal(L);
 I y=m.D*sin*m.RA*rt(U)*sq(Z)*reciprocal(L);
 I dy=y/rt(12)*(2*w+2*(v-k)*vp+2*h-J*(m.Q/m.D+m.Aux+A-2*z1*Z));
 I X=rt(3)*w*y/2;
 I T=v/2-(h*v+k*w)*w*reciprocal(L);
 I g=reciprocal(sq(X)+sq(T));
 I e=sq(dx-Q*X)+sq(dy-Q*T);
 return {p,p1,p*(g+e)/2};
}
void pr(I y){printf(" [%.6g %.6g]",double(y.lo())/S,double(y.hi())/S);}
I halfpi=I::raw(107944301636LL,1);
I sine(I x,I step){
 I p=1;
 for(int i=23;i>=3;i-=2)p=1-sq(x)*p/I(i*(i-1));
 I y=x*p;
 y.e=fit(y.e+1);
 I a=1;
 for(int i=22;i>=2;i-=2)a=1-sq(x)*a/I(i*(i-1));
 a.e=fit(a.e+1);
 I t=a*step;
 y.a[3]=t.c;
 y.e=fit(y.e+t.e+(sq(step)/2).hi());
 return y;
}
I calc(Params m,int N){
 I P=0,P1=0,G=0;
 I dt=halfpi/N,step=dt/2;
 for(int sign:{1,-1}){
  I q=0;
  for(int i=0;i<N;i++){
   I x=(2*i+1)*step;
   I c=sine(halfpi-x,step)*sign,s=sine(x,-step);
   Acc z=test(m,c,s,q);
   I w=z.P1*sign*step;
   I qm=q+w.mean();
   qm.a[3]=fit(-w.c);
   qm.e=fit(qm.e+w.lin()+2*w.e);
   z=test(m,c,s,qm);
   G=G+dt*z.G.mean();P=P+dt*z.P.mean();P1=P1+dt*z.P1.mean();
   q=q+2*w.mean();
  }
 }
 return G/(m.curv*P);
}
int accepted=0,ncall=0,skip=0;
Z maxratio=0;
void check(I a,I g,I d,int end,int depth=0){
 if(depth>47){
   pr(a);pr(g);pr(d);puts(" UNDECIDED");exit(1);
 }
 try {
  Params m;m.init(a,g,d);
  if((m.h*10-6).hi()<0 || (125*sq(m.h)+258*sq(m.k)-100).lo()>0){skip++;return;}
  I r=4*sq(m.h)+4*sq(m.k)-1;
  if((sq(r)*r-27*sq(m.k)).hi()<0){skip++;return;}
  if(end){
   if((end==1?m.F:-m.F).hi()<0){skip++;return;}
  }else{
   if(m.F.lo()>0 || m.F.hi()<0){skip++;return;}
   if(a.rad()<=S/100 && g.rad()<=S/90 && d.rad()<=S/65){
    m.more();
    int n=a.c>S*84/100?192:a.c>S*76/100?112:64;
    ncall++;
    I q=calc(m,n);
    if(q.hi()<99*S/100){accepted++;maxratio=max(maxratio,q.hi());return;}
   }
  }
 }catch(Oversize){}
 I v[]={a,g,d};
 int j=a.rad()*5>g.rad()*4 ? 0:1;
 if(d.rad()*3>v[j].rad()*(j==0?5:4))j=2;
 Z l=v[j].lo(),h=v[j].hi(),m=(h+l)>>1;
 assert(l<m&&m<h);
 v[j]=I::var(j,l,m);check(v[0],v[1],v[2],end,depth+1);
 v[j]=I::var(j,m,h);check(v[0],v[1],v[2],end,depth+1);
}
int main(){
 setbuf(stdout,nullptr);
 for(int end:{1,2,0}){
  for(int i=50;i<90;i++){
   I g=end==1?I(1):end==2?I(27)/20:I::var(1,S,27*S/20+1);
   check(I::var(0,i*S/100,(i+1)*S/100+1),g,I::var(2,0,7*S/10+1),end);

  }
  printf("end %d accepted %d calls %d skipped %d maximum %lld\n",end,accepted,ncall,skip,(long long)maxratio);
 }
}

#include "17-affine.h"
#include "17-fit.h"
constexpr int M=31;
struct Pos{
 I s,u,y,d,w[2],diff,D[2],S0,T,P,Q;
 I X[2*M+1]{},Zp[2*M+1]{},velocity;
 Pos(I ss,I uu):s(ss),u(uu),y(sq(u)),d(rt(1-sq(s))){
  I c[2];
  for(int i=0;i<2;++i){
   I l=i?-s:s;
   I v=I::raw(3*S/10,S/20+1);
   for(int j=0;j<17;++j)v=I(1)/(2*rt(d*(3-2*y*sq(v))+2*l*u*v*rt(1-y*sq(v))));
   w[i]=v;c[i]=rt(1-y*sq(v));D[i]=v*(3-4*y*sq(v))*(d*c[i]+l*u*v);
   if(mag(u*v).hi()>pt17(525).lo())throw Oversize();
  }
  I a=w[0],b=w[1],t=u*a,z=u*b;
  diff=2*s*(cube(a)*c[0]+cube(b)*c[1])/
      (d*(a+b)*(3-2*(sq(t)+sq(z))));
  I sum=a+b,der=1,cf=1,t0=a,z0=b,zz=1;
  for(int k=1;k<=23;++k){
   cf=cf*(2*k-1)/(2*k);
   t0=t0*sq(t);z0=z0*sq(z);
   der=sq(t)*der+zz*z*(t+z);zz=zz*sq(z);
   sum=sum+cf*(t0+z0)/(2*k+1);
   T=T+cf*der/(2*k+1);
  }
  S0=widen(sum,16)/rt(3);
  T=diff*widen(1+T,16)/rt(3);
 }

 void map(){
  I A=(P+Q)/2,B=(P-Q)/2;
  I a=u*A,b=u*B,q=a*b;
  if(max(mag(a).hi(),mag(b).hi())>pt17(436).lo()||
     max(mag(A).hi(),mag(B).hi())>pt17(291).lo()) throw Oversize();
  I r=A*a,t=B*b,x=sq(A)*sq(a),z=sq(B)*sq(b);
  I U=0,V=0,qk=sq(q);
  for(int m=3;m<=20;++m){
   qk=qk*q;
   if(m%2){
    r=r*a;t=t*b;
    if(m%3)U=U+I(m%3==1?1:-1)*(r+t)/(m*(1+qk));
   }else{
    if(m%3)V=V+I(m%3==1?1:-1)*(x-z)/(m*(1-qk));
    x=x*sq(a);z=z*sq(b);
    r=r*a;t=t*b;
   }
  }
  I Pn=(S0-widen(U,200000))*(1+q);
  I Qn=2*(T+widen(V,200000))*(1-sq(q))/Pn;
  P=Pn;Q=Qn;
 }
 void solve(){
  P=I::raw(39*S/100,8*S/100+1);Q=I::raw(0,11*S/100+1);
  for(int i=0;i<16;++i){
   map();
   if(!i && (P.lo()<=pt17(310).hi()||P.hi()>=pt17(470).lo()||mag(Q).hi()>=pt17(110).lo())){
    if(u.rad()<S/50000)printf("P=%g..%g Q=%g\n",double(P.lo())/S,double(P.hi())/S,double(mag(Q).hi())/S);
    throw Oversize();
   }
  }
 }

 void positions(){
  I A=(P+Q)/2,B=(P-Q)/2;
  I a=u*A,b=u*B,q=a*b;
  if(max(mag(a).hi(),mag(b).hi())>pt17(370).lo()||
     max(mag(A).hi(),mag(B).hi())>pt17(247).lo())throw Oversize();
  I oddA=0,oddB=0,evenA=0,evenB=0;
  I da[2*M+1]{},db[2*M+1]{};
  I pa=1,pb=1,qk=1;
  for(int m=1;m<=M;++m){
   qk=qk*q;
   if(m%3){
    int e=(m%2)?1:-1,j=m%3==1?1:-1,h=M+j*m;
    I C=2*j*rt(3),den=1+e*qk;
    I v=C/(den*den);
    I ra=pa*(m%2?I(1):A),rb=pb*(m%2?I(1):B);
    X[h]=C*(A*ra+e*B*rb)*(m%2?I(1):u)/(m*den);
    I aa=v*ra*(1-sq(pb*(m%2?b:sq(b))));
    I bb=v*rb*e*(1-sq(pa*(m%2?a:sq(a))));
    da[h]=aa*(m%2?I(1):u);
    db[h]=bb*(m%2?I(1):u);
    if(m%2){oddA=oddA+aa;oddB=oddB+bb;}
    else {evenA=evenA+aa;evenB=evenB+bb;}
   }
   if(!(m%2)){pa=pa*sq(a);pb=pb*sq(b);}
  }

  oddA=widen(oddA,18000);oddB=widen(oddB,18000);
  evenA=widen(evenA,18000);evenB=widen(evenB,18000);
  I r=w[0],t=w[1],cr=rt(1-y*sq(r)),ct=rt(1-y*sq(t));
  I Ddiff=diff*((3-4*y*(sq(r)+r*t+sq(t)))*d*ct-
      d*r*(3-4*y*sq(r))*y*(r+t)/(ct+cr))-
      s*(sq(t)*(3-4*y*sq(t))+sq(r)*(3-4*y*sq(r)));
  I det=2*D[0]*D[1]*(oddA*evenB-evenA*oddB);
  I aa=((D[0]+D[1])*evenB-Ddiff*oddB)/det;
  I bb=(Ddiff*oddA-(D[0]+D[1])*evenA)/det;
  if(max(mag(aa).hi(),mag(bb).hi())>S)throw Oversize();
  I area=0;
  Z sx=0,sz=0;
  for(int j=2;j<=2*M;j+=3){
   X[j]=X[j]*(j-M);
   Zp[j]=da[j]*aa+db[j]*bb;
   sx+=mag(X[j]).hi();sz+=mag(Zp[j]).hi();
   area=area+X[j]*Zp[j];
  }
  if(max(sx,sz)>10*S)throw Oversize();
  velocity=1/widen(area,180000);
 }

 void check(){
  I r=u*2/3,t=s*1000/188,x=sq(r),b=sq(t),rr=1;
  Z err=0,tr=0;
  for(int j=0;j<=20;++j){
   I g=0,h=0,k=0;
   for(int i=2;i<=2*M-j*3;i+=3){
    int l=i+3*j;
    g=g+X[i]*X[l];k=k+Zp[i]*Zp[l];
    h=h+Zp[i]*X[l]-Zp[l]*X[i];
   }
   g=g*velocity;k=k*velocity;h=h*velocity/2;
   int mult=j?2:1;
   tr+=mult*mag(g+k).hi();
   if(j<=4){
    I f[3]{};
    for(int a=0;a<3;++a){
     for(int i=6;i>=0;--i){
      I q=0;
      for(int l=2;l>=0;--l)q=q*b+pt17(geom17[j][i][l][a],100000000);
      f[a]=f[a]*x+q;
     }
     f[a]=f[a]*(j?rr:x)*(j%2?t:I(1));
    }
    g=g-f[0]-(j==0);k=k-f[2]-(j==0);h=h-f[1];
    rr=rr*r;
   }
   err+=mult*(max(mag(g).hi(),mag(k).hi())+mag(h).hi());
  }
  if(err>=1499*S/1000000||tr>2303*S/1000){
   if(u.rad()<S/50000)printf("err=%g tr=%g\n",double(err)/S,double(tr)/S);
   throw Oversize();
  }
 }

};
#ifndef CAP17
int boxes=0;
void run(I s,I u,int n=0){
 try{
  Pos t(s,u);
  t.solve(); t.positions(); t.check();
  if((++boxes)%100000==0)printf("%d\n",boxes);
  return;
 }catch(Oversize){}
 if(n>32){printf("failed %g %g after %d\n",double(s.c)/S,double(u.c)/S,boxes);exit(1);}
 int j=(2*s.rad()>u.rad())?0:1;
 I *x=j?&u:&s;
 Z a=x->lo(),m=x->c,b=x->hi();
 *x=I::var(j,a,m); run(s,u,n+1);
 *x=I::var(j,m,b); run(s,u,n+1);
}
int main(){run(I::var(0,0,pt17(188).hi()),I::var(1,0,3*S/2));printf("pass %d\n",boxes);}

#endif


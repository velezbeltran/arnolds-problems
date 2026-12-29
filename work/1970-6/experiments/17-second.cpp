// 1970-6. See attempts/17-second.md. Requires C++20, signed __int128.
#include "17-affine.h"

constexpr int M=40;
struct Pos{
 I s,u,y,d,w[2],diff,D[2],S0,T,P,Q;
 I X[2*M+1]{},Zp[2*M+1]{},velocity;
 Pos(I ss,I uu):s(ss),u(uu),y(sq(u)),d(rt(1-sq(s))){
  I c[2];
  for(int i=0;i<2;++i){
   I l=i?-s:s;
   I v=I::raw(31*S/100,6*S/100+2);
   for(int j=0;j<34;++j)v=I(1)/(2*rt(d*(3-2*y*sq(v))+2*l*u*v*rt(1-y*sq(v))));
   w[i]=v;c[i]=rt(1-y*sq(v));D[i]=v*(3-4*y*sq(v))*(d*c[i]+l*u*v);
   if(mag(u*v).hi()>pt17(655).lo())throw Oversize();
  }
  I a=w[0],b=w[1],t=u*a,z=u*b;
  diff=2*s*(cube(a)*c[0]+cube(b)*c[1])/
      (d*(a+b)*(3-2*(sq(t)+sq(z))));
  I sum=a+b,der=1,cf=1,t0=a,z0=b,zz=1;
  for(int k=1;k<=38;++k){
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
  if(max(mag(a).hi(),mag(b).hi())>pt17(535).lo()||
     max(mag(A).hi(),mag(B).hi())>pt17(303).lo()) throw Oversize();
  I r=A*a,t=B*b,x=sq(A)*sq(a),z=sq(B)*sq(b);
  I U=0,V=0,qk=sq(q);
  for(int m=3;m<=36;++m){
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
  I Pn=(S0-widen(U,20000))*(1+q);
  I Qn=2*(T+widen(V,20000))*(1-sq(q))/Pn;
  P=Pn;Q=Qn;
 }

 void solve(I t){
  I x=sq(t),z=sq(s);
  I p=pt17(334)+pt17(90)*z+x*(pt17(66)-pt17(30)*z+x*(pt17(74)+x*(pt17(-86)+x*(pt17(89)-pt17(120)*z))));
  I q=s*(pt17(193)+pt17(140)*z+x*(pt17(69)+x*(pt17(82)+x*(pt17(-82)+x*pt17(100)))));
  P=widen(p,3*S/1000+1);Q=widen(q,3*S/1000+1);
  for(int i=0;i<22;++i){
   map();
   if(i==0 && max(mag(P-p).hi(),mag(Q-q).hi())>=pt17(3).lo()){
    if(t.rad()<S/5000)printf("P=%g Q=%g\n",double(mag(P-p).hi())/S,double(mag(Q-q).hi())/S);
    throw Oversize();
   }
  }
 }
 void positions(){
  I A=(P+Q)/2,B=(P-Q)/2;
  I a=u*A,b=u*B,q=a*b;
  if(max(mag(a).hi(),mag(b).hi())>pt17(475).lo()||
     max(mag(A).hi(),mag(B).hi())>pt17(275).lo())throw Oversize();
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


};
constexpr int H=6,N=3,L=2*N+1,T=192;
using R=double;
R val(I q){return double(q.c)/S;}
I exact(R x){if(!isfinite(x)||abs(x)>100.)throw Oversize();return I::raw(Z(round(x*S)));}
Z endt(int i){return S-Z(W(T-i)*(T-i)*S/(T*T));}
I vx(){return I::var(1,-S,S);}
I vbar(I x){x.a[1]=0;return x;}
struct Panel{
 I t,Y,O,g[H+1][3]{};
 I h,w;
 Panel(){}
 void build(I s,int i){
  h=I::raw(endt(i+1)-endt(i));
  t=I::raw(endt(i))+h*(1+vx())/2;
  I d=rt(1-sq(s));
  Y=4*cube(d)*I::raw(Z(W(77686983985157LL)*S/100000000000000LL),2);
  Pos p(s,t*rt(Y));p.solve(t);p.positions();
  O=2*p.velocity;
  if(O.lo()<pt17(600).hi())throw Oversize();
  I tr[3]{};Z err=0,rem=0;
  for(int j=0;j<=26;++j){
   I x=0,y=0,z=0;
   for(int k=2;k<=2*M-3*j;k+=3){
    int r=k+3*j;
    x=x+p.X[k]*p.X[r];
    y=y+p.Zp[k]*p.X[r]-p.X[k]*p.Zp[r];
    z=z+p.Zp[k]*p.Zp[r];
   }
   x=x*p.velocity;y=y*p.velocity/2;z=z*p.velocity;
   if(j<=2)tr[j]=x+z;
   else rem+=2*mag(x+z).hi();

   if(j<=H){g[j][0]=x;g[j][1]=y;g[j][2]=z;}
   else err+=2*(max(mag(x).hi(),mag(z).hi())+mag(y).hi());
  }
  if(err>=pt17(49,100000).lo())throw Oversize();
  g[0][0]=g[0][0]-pt17(5,10000);
  g[0][2]=g[0][2]-pt17(5,10000);
  I x=sq(t),a=pt17(392)+pt17(280)*(1-x),c=a+pt17(31);
  if(c.hi()>=S)throw Oversize();
  if(tr[2].hi()>=0){
   if((tr[0]+2*mag(tr[1])+2*mag(tr[2])+I::raw(rem)+pt17(1,100000)).hi() >=(c+1/c).lo())throw Oversize();
  }else{
   I mx=tr[0]-2*tr[2]+sq(tr[1])/(-4*tr[2])+I::raw(rem)+pt17(1,100000);
   if(mx.hi()>=(c+1/c).lo() &&
      (tr[0]+2*mag(tr[1])+2*mag(tr[2])+I::raw(rem)+pt17(1,100000)).hi()>=(c+1/c).lo())throw Oversize();
  }
  for(int n:{-1,2,-4,5}){
   I w=pt17(n<0?800:900);
   I V=2*Y*(1+pt17(1255)*w*(n<0?-1:1)/((n*O-w)*(n<0?-1:1)))/O;
   int m=abs(n);
   I margin;
   if(m<=2)margin=a*4*(m+1)+pt17(560)*(m*(1-x)-2*x)-(1-x)*V;

   else{
    I F=(1-x)*(1+pt17(600)*x);
    margin=a*(m*m*(1+F)*(pt17(400)+pt17(600)*x)+2*m*(pt17(400)+pt17(1200)*x))+pt17(560)*m*F;
    margin=margin-V;
   }
   if(margin.lo()<=0)throw Oversize();
  }
 }
 I potential(int n){
  int e=n<0?-1:1;
  return 2*Y*sq(t)*(1+pt17(1255)*w*e/((n*O-w)*e))/O;
 }
};
Panel panels[T];

constexpr int norder(int i){return 3*(i-N)-1;}
struct Vec{R x[L]{};};
struct Mat{
 R a[L][L]{};
 R* operator[](int k){return a[k];}
 Mat operator*(Mat b){
  Mat c{};
  for(int i=0;i<L;++i)for(int j=0;j<L;++j)for(int k=0;k<L;++k)c[i][j]+=a[i][k]*b[k][j];
  return c;
 }
 Mat operator+(Mat b){
  Mat c{};
  for(int i=0;i<L;++i)for(int j=0;j<L;++j)c[i][j]=a[i][j]+b[i][j];
  return c;
 }
 Mat operator*(R r){
  Mat c{};
  for(int i=0;i<L;++i)for(int j=0;j<L;++j)c[i][j]=a[i][j]*r;
  return c;
 }
 Mat inv(){
  Mat b{},x=*this;
  for(int i=0;i<L;++i)b[i][i]=1;
  for(int k=0;k<L;++k){
   R y=x[k][k];if(!(abs(y)>1e-10))throw Oversize();
   for(int l=0;l<L;++l){x[k][l]/=y;b[k][l]/=y;}
   for(int i=0;i<L;++i)if(i!=k){
    R z=x[i][k];
    for(int j=0;j<L;++j){x[i][j]-=z*x[k][j];b[i][j]-=z*b[k][j];}
   }
  }
  return b;
 }

 Vec operator*(Vec x){
  Vec b;
  for(int i=0;i<L;++i)for(int j=0;j<L;++j)b.x[i]+=a[i][j]*x.x[j];
  return b;
 }
 Mat transpose(){
  Mat b;
  for(int i=0;i<L;++i)for(int j=0;j<L;++j)b[j][i]=a[i][j];
  return b;
 }
};
Mat transfer[T],flux[T+1];
Vec basis[2][2][T+1];
void choose(I w){
 for(int i=0;i<L;++i)flux[1][i][i]=abs(norder(i));
 for(int p=0;p<T;++p){
  Panel& g=panels[p];g.w=w;
  if(!p)continue;
  R v=val(g.t)/val(g.h);
  Mat a,b,c;
  for(int i=0;i<L;++i)for(int j=0;j<L;++j){
   int n=norder(i),k=norder(j);
   int l=i-j;if(abs(l)>H)continue;
   I *q=g.g[abs(l)];
   a[i][j]=v*val(q[0]);
   b[i][j]=val(q[1])*(l<0?-1:1)*k*.5;
   c[i][j]=(val(q[2])*n*k-(i==j?val(g.potential(n)):0))/(4*v);
  }
  Mat left=a+(b+b.transpose())*(-1)+c,right=a+b+b.transpose()+c;
  Mat bridge=a+b+(b.transpose()+c)*(-1);
  transfer[p]=(left+flux[p]).inv()*bridge;
  flux[p+1]=right+(bridge.transpose()*transfer[p])*(-1);
 }
 Mat z=flux[T];
 for(int i:{N,N+1})for(int j=0;j<L;++j)z[i][j]=(i==j);
 z=z.inv();

 for(int c=0;c<2;++c){
  Vec *u=basis[c][0],*v=basis[c][1];
  for(int i=0;i<L;++i)u[T].x[i]=z[i][N+c];
  for(int p=T;p>=1;--p){
   v[p]=flux[p]*u[p];
   if(p>1)u[p-1]=transfer[p-1]*u[p];
  }
  for(int j=0;j<2;++j){
   u[T].x[N+j]=(j==c);
   for(int i=0;i<L;++i)if(i!=N&&i!=N+1)v[T].x[i]=0;
  }
 }
}
struct Pair{I h,d;};
Pair at(Vec *v,int j,int p){
 I f=exact(v[p].x[j]),r=exact(v[p+1].x[j]);
 I x=vx(), h=panels[p].h;
 I delta=0;
 if(p>0&&p+1<T){
  R a=(v[p].x[j]-v[p-1].x[j])/val(panels[p-1].h);
  R b=(v[p+2].x[j]-v[p+1].x[j])/val(panels[p+1].h);
  delta=exact((b-a)*val(h)*val(h)/(4*(val(panels[p-1].h)+2*val(h)+val(panels[p+1].h))));
 }
 I m=(r-f)/h;
 if(!p)return {m,m};
 return {m+(f-m*I::raw(endt(p))+delta*(sq(x)-1))/panels[p].t,m+4*x*delta/h};
}

int dbg=0;
void assess(int om,int lo,int hi){
 choose(pt17(om));
 I J[2][2]{},E[2][2]{};
 for(int p=0;p<T;++p){
  auto& g=panels[p];
  Pair u[2][L]{},z[2][L]{};
  for(int i=0;i<L;++i)for(int c=0;c<2;++c){
   u[c][i]=at(basis[c][0],i,p);z[c][i]=at(basis[c][1],i,p);
  }
  for(int i=-H;i<L+H;++i){
   int n=norder(i);
   I a[2]{},b[2]{};
   for(int j=max(i-H,0);j<=min(i+H,L-1);++j){
    I *m=g.g[abs(i-j)];
    I q=m[1]*(i<j?-1:1);
    int k=norder(j);
    for(int c=0;c<2;++c){
     a[c]=a[c]+m[0]*u[c][j].d+q*k*u[c][j].h;
     b[c]=b[c]+(m[2]*k*u[c][j].h-q*u[c][j].d)*n;
    }
   }
   if(i>=0&&i<L){
    I W0=g.potential(n);
    for(int c=0;c<2;++c)b[c]=b[c]-W0*u[c][i].h;
    for(int c=0;c<2;++c)for(int l=c;l<2;++l)
     J[c][l]=J[c][l]+vbar(g.h*g.t*(a[c]*u[l][i].d+b[c]*u[l][i].h));

    for(int c=0;c<2;++c){a[c]=a[c]-z[c][i].h;b[c]=b[c]-z[c][i].d;}
   }
   for(int c=0;c<2;++c)for(int l=c;l<2;++l)
    E[c][l]=E[c][l]+vbar(g.h*g.t*(a[c]*a[l]+b[c]*b[l]/(n*n)));
  }
 }
 I a=J[0][0]-E[0][0]/pt17(30)-pt17(lo);
 I b=J[0][1]-E[0][1]/pt17(30);
 I c=J[1][1]-E[1][1]/pt17(30)-pt17(hi);
 if(a.lo()<=0||(a*c-sq(b)).lo()<=0){
  if(dbg)printf("w%d J=%g,%g,%g E=%g,%g,%g D=%g±%g,%g±%g,%g±%g\n",om,val(J[0][0]),val(J[0][1]),val(J[1][1]),val(E[0][0]),val(E[0][1]),val(E[1][1]),val(a),double(a.rad())/S,val(b),double(b.rad())/S,val(c),double(c.rad())/S);
  throw Oversize();
 }
}

int count17=0,step=0;
void run(I s,int depth=0){
 try{
  for(step=0;step<T;++step)panels[step].build(s,step);
  dbg=depth>=10;
  assess(800,235,-1805);assess(850,197,-2390);assess(900,163,-3065);
  ++count17;return;
 }catch(Oversize){}
 if(depth>=10){printf("fail %g t=%d leaves %d\n",val(s),step,count17);exit(1);}
 run(I::var(0,s.lo(),s.c),depth+1);run(I::var(0,s.c,s.hi()),depth+1);
}
int main(){run(I::var(0,0,pt17(188).hi()));printf("pass %d\n",count17);}


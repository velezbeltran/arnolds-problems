// Coupled hexagonal radial comparison. Compile with C++20, assertions,
// -fsanitize=undefined -fno-sanitize-recover=all.
#include "20-grid.h"
#ifndef HEX_ORDER
#define HEX_ORDER 1
#endif
static_assert(1<=HEX_ORDER && HEX_ORDER<=3);
constexpr int reserveD=(12-HEX_ORDER)*(12-HEX_ORDER);
#include <cmath>
#include <array>
double dbl(D a){ return double(a.n)/double(S); }
D mag(I a){ return max(-a.a,a.b); }
I both(D v){ return {-v,v}; }
struct Jet {
 I v,d,h;
 Jet(int n=0):v(n){}
 Jet(I v,I d=0,I h=0):v(v),d(d),h(h){}
};
Jet operator+(Jet x,Jet y){return {x.v+y.v,x.d+y.d,x.h+y.h};}
Jet operator-(Jet x,Jet y){return {x.v-y.v,x.d-y.d,x.h-y.h};}
Jet operator*(Jet x,Jet y){return {x.v*y.v,x.d*y.v+x.v*y.d,x.h*y.v+2*x.d*y.d+x.v*y.h};}
Jet operator/(Jet x,Jet y){
 I v=x.v/y.v,d=(x.d-v*y.d)/y.v;
 return {v,d,(x.h-2*d*y.d-v*y.h)/y.v};
}
Jet rt(Jet x){
 I v=root(x.v),d=x.d/(2*v);
 return {v,d,(x.h-2*sq(d))/(2*v)};
}
Jet pos(Jet t){return {mag(t.v),mag(t.d),mag(t.h)};}
I expI(I x){
 if(x.b<=0)return exponential(x);
 if(x.a>=0)return 1/exponential(-x);
 return hull(exponential(x.a),1/exponential(-x.b));
}
struct AGM{I g,p;};
AGM calc(I y){
 I x=1,p=0,q=1;
 for(int i=0;i<8;i++){
  I xx=(x+y)/2,pp=(x*p+y*q)/(x+y);
  y=root(x*y);q=(p+q)/2;
  x=xx;p=pp;
 }
 return {hull(x,y),hull(p,q)};
}
struct Geo {
 Jet r,l,O,M,a,q;
 Geo(I x){
  I e=expI(x);
  Jet h=Jet(e,e,e)/(1+Jet(e,e,e)),z=2*h,y=2/(1+Jet(e,e,e));
  r=1+y;
  l=r*z*y/2;
  Jet J=(3*y-z*y/(1+r)+3*z*y/(3+r)+z)/2;
  I m=z.v*z.v*z.v*(1+r.v)/(16*r.v*r.v*r.v);
  I t=3+r.v;
  I mc=t*t*t*y.v/(16*r.v*r.v*r.v);
  auto [g,p]=calc(root(mc));
  I pp=J.v*(mc*(I(1)/2-p)-m*sq(p)/2);
  I L=-m*p*J.v/2;
  I Lp=-(m*mc*sq(J.v)*p+m*pp*J.v+m*p*J.d)/2;
  Jet v(g,g*L,g*(sq(L)+Lp));
  O=v*r*rt(r/3)/2;
  M=l/O;
  a=v*v*J/6;
  I gc=calc(z.v*root(z.v*(1+r.v)/(16*r.v*r.v*r.v))).g;
  I f=exponential(-k0*g/(3*gc));
  q={f,f*a.v,f*(sq(a.v)+a.d)};
 }
};
constexpr int K=20;
struct Angular {
 I P[3][3];
};
Angular fourier(const Geo &g) {
 I q=g.q.v, q2=sq(q), q4=sq(q2), q6=q4*q2;
 assert(q.b<D(77)/100&&g.a.v.b<1&&g.a.v.a>0);
 I f[2*K+1], u[2*K+1];
 I v=q, w=q4*q;
 int L=K;
 for(int i=0;i<=K;i++) {
  f[K+i]=v/(1+sq(v));u[K+i]=f[K+i]*(1-sq(v))/(1+sq(v));
  v=v*q6;
  if(i==0)continue;
  f[K-i]=w/(1+sq(w));u[K-i]=-f[K-i]*(1-sq(w))/(1+sq(w));
  w=w*q6;
  if(w.b<=unit(300)){L=i;break;}
 }

 I tail=(w+v)/(1-q6), norm=0;
 for(int i=-L;i<=L;i++)norm=norm+f[K+i];
 I delta=both((tail*(2*norm+tail)).b);
 I R[3][2*K+1],T[2*K+1],scale=48/g.M.v;
 for(int j=0;j<=2*L;j++){
  I pp=0,uu=0,up=0;
  for(int i=K-L;i<=K+L-j;i++){
   pp=pp+f[i]*f[i+j]; uu=uu+u[i]*u[i+j];
   up=up+u[i]*f[i+j]-f[i]*u[i+j];
  }
  R[0][j]=scale*sq(g.a.v)*(uu+delta)-(j==0 ? g.M.v/reserveD:I(0));
  R[1][j]=-scale*g.a.v*(up/2+delta);
  R[2][j]=scale*(pp+delta);
  T[j]=48*pp/reserveD;
 }
 I rho=48*sq(norm+tail)/reserveD;
 assert(rho.b<1);
 // approximate inverse coefficients, even
 int N=2*L;
 D v0[2*K+1]{},v1[2*K+1]{},t[2*K+1];
 for(int j=0;j<=N;j++)t[j]=T[j].mid();
 v0[0]=1;
 for(int k=0;k<23;k++){
  for(int j=0;j<=N;j++){
   D r=(j==0);
   for(int i=j-N;i<=N;i++)r+=t[abs(j-i)]*v0[abs(i)];
   v1[j]=r;
  }
  for(int j=0;j<=N;j++)v0[j]=v1[j];
 }

 D res=0,peak=0;
 for(int j=0;j<=2*N;j++){
  I z=(j==0);
  if(j<=N){z=z-v0[j];peak=max(peak,abs(v0[j]));}
  for(int i=j-N;i<=N;i++)z=z+T[abs(i-j)]*v0[abs(i)];
  res=max(res,mag(z));
 }
 I err=(res+I(peak)*48*delta.b/reserveD)/(1-rho);
 I normR[3]={scale*sq(g.a.v)*sq(norm+tail)+g.M.v/reserveD,scale*g.a.v*sq(norm+tail),scale*sq(norm+tail)};
 Angular F;
 for(int m=0;m<3;m++)for(int k=0;k<3;k++){
  I z=0;
  for(int i=-N;i<=N;i++){
   int j=k-i;
   I r=abs(j)<=N ? R[m][abs(j)] : both((scale*mag(delta)).b);
   if(m==1&&j<0)r=-r;
   z=z+r*v0[abs(i)];
  }
  F.P[m][k]=z+both((normR[m]*err).b);
 }
 return F;
}

struct Bound {
 Jet O,l,M;
 D err[3];
 Bound(const Geo& g):O(g.O),l(g.l),M(g.M){
  Jet q=g.q,q2=q*q,q4=q2*q2,q6=q4*q2;
  Jet p=0,u=0,v=q,w=q4*q;
  for(int i=0;i<=K;i++){
   for(int j=0;j<2;j++){
    if(!j&&!i)continue;
    Jet f=j?v:w, t=f/(1+f*f);
    p=p+pos(t/rt(M));
    u=u+pos(t*(1-f*f)/(1+f*f)*g.a/rt(M));
   }
   v=v*q6;if(i)w=w*q6;
  }
  assert(q6.v.b<D(22)/100);
  I b=127*g.a.v,d=127*mag(g.a.d);
  Jet tail=Jet(2*(v.v+w.v))*Jet(1,b,5*sq(b)+d);
  p=p+tail*pos(1/rt(M));
  u=u+tail*pos(g.a/rt(M));
  Jet t=48*pos(M)*p*p/reserveD;
  Jet denom=1/(1-t);
  err[0]=((48*u*u+pos(M)/reserveD)*denom).h.b;
  err[1]=(48*p*u*denom).h.b;
  err[2]=(48*p*p*denom).h.b;
 }
};

constexpr int Y=65536, H=128, X0=-6*Y, X1=11*Y/2;
constexpr int n[3]={HEX_ORDER-6,HEX_ORDER,HEX_ORDER+6};
struct Agl { D z[3][3]; };
struct Node { Agl U; I l,O,M; };
struct Patch {
 Bound B;
 D pad[2];
 Patch(const Geo& g):B(g){
  I a=B.err[0],b=B.err[1],c=B.err[2];
  I h=I(H)/Y,r=root(a/c);
  pad[0]=(3*sq(h)/8*(a+b*r)).b;
  pad[1]=(3*sq(h)/8*(c+b/r)).b;
 }
};
vector<Node> nodes;
vector<Patch> patches;
void prepare(){
 for(int j=X0;j<=X1;j+=H){
  D x=D(j)/Y;
  Geo g(x);
  Angular F=fourier(g);
  Agl u;
  D er[2]{};
  for(int k=0;k<3;k++)for(int t=0;t<3;t++){
   I a=F.P[k][t]; D mid=a.mid();
   if(k==1&&t==0){assert(a.a<=0&&a.b>=0);mid=0;}
   u.z[k][t]=mid;
   D e=mag(a-mid);
   if(k<=1)er[0]+=e*2;
   if(k>=1)er[1]+=e*2;
  }
  u.z[0][0]+=er[0];
  u.z[2][0]+=er[1];
  nodes.push_back({u,g.l.v,g.O.v,g.M.v});
  if(j<X1) patches.emplace_back(Geo({x,x+D(H)/Y}));
 }
}

Node node(int j){
 int i=(j-X0)/H;
 if(j%H==0)return nodes[i];
 D x=D(j)/Y;
 Geo g(x);
 Node z{{},g.l.v,g.O.v,g.M.v};
 D a=D((j-X0)%H)/H;
 for(int k=0;k<3;k++)for(int t=0;t<3;t++){
  D y=nodes[i].U.z[k][t];
  z.U.z[k][t]=y+a*(nodes[i+1].U.z[k][t]-y);
 }
 z.U.z[0][0]+=unit(6);z.U.z[2][0]+=unit(6);
 return z;
}
struct End {
 D M[6][6],V[3];
 void set(Node &p,Patch &c,int dir){
  for(int i=0;i<6;i++)for(int j=0;j<6;j++){
   D r=p.U.z[i/3+j/3][abs(i%3-j%3)];
   if(i/3!=j/3)r*=dir*((i%3<j%3)==(i<j)?-1:1);
   M[i][j]=r;
   if(i==j)M[i][j]+=c.pad[i/3];
  }
 }
};
struct Panel {
 End a,b;
 D h;
 Panel(int x,int y,Node &p,Node &q,D wl,D wr){
  int dir=x<y?1:-1;
  h=D(abs(x-y))/Y;
  int j=(min(x,y)-X0)/H;
  assert(max(x,y)<=X0+(j+1)*H);
  auto &c=patches[j];
  a.set(p,c,dir); b.set(q,c,dir);

  for(int i=0;i<3;i++){
   int m=n[i],s=i==1?dir:1;
   I z=m<0?-I(wl)/(-m):I(wr)/m;
   I d0=s*(p.O-z),d1=s*(q.O-z);
   I d=hull(d0,d1),t=h/d;
   auto &g=c.B;
   I e=(t*(I(h)*mag(g.l.h)+2*t*mag(g.l.d)*mag(g.O.d))
       +sq(t)*mag(g.l.v)*(mag(g.O.h)+2*sq(g.O.d)/d)
       +sq(h)*(m*m)*mag(g.M.h)/reserveD)/8;
   a.V[i]=(s*p.l/d0-p.M*(m*m)/reserveD+e).b;
   b.V[i]=(s*q.l/d1-q.M*(m*m)/reserveD+e).b;
  }
 }
};

using Vec=array<D,3>;
using Mat=array<Vec,3>;
using Pair=array<Vec,6>;
D bound(const Mat& m){
 D b=0;
 for(int i=0;i<3;i++){
  D r=0,c=0;
  for(int j=0;j<3;j++){r+=abs(m[i][j]);c+=abs(m[j][i]);}
  b=max({b,r,c});
 }
 return b;
}
struct Norm {
 D b,d;
 template<class U> Norm(U& x,U& y,int i=0,int j=0) {
  Mat m,e;
  for(int k=0;k<3;k++)for(int l=0;l<3;l++){
   D a=x[i+k][j+l],v=y[i+k][j+l];
   m[k][l]=max(abs(a),abs(v));e[k][l]=v-a;
  }
  b=bound(m);d=bound(e);
 }
};
struct Control {
 Pair q;
 Mat F;
 void set(const End& g,const Mat& s){
  Mat a;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++){
   a[i][j]=g.M[i+3][j+3];q[i][j]=s[i][j];
   D r=(i==j?n[i]:0);
   for(int k=0;k<3;k++)r-=g.M[i+3][k]*s[k][j];
   q[i+3][j]=r;
  }
  for(int l=0;l<3;l++){
   D p=a[l][l];assert(p>0);
   for(int j=0;j<3;j++){
    if(j>l)a[l][j]=a[l][j]/p;
    q[l+3][j]=q[l+3][j]/p;
   }
   for(int i=0;i<3;i++)if(i!=l){
    D d=a[i][l];
    for(int j=0;j<3;j++){
     if(j>l)a[i][j]-=d*a[l][j];
     q[i+3][j]-=d*q[l+3][j];
    }
   }
  }

  Pair y;
  for(int i=0;i<6;i++)for(int j=0;j<3;j++){
   D r=0;for(int k=0;k<6;k++)r+=g.M[i][k]*q[k][j];
   y[i][j]=r;
  }
  for(int i=0;i<3;i++)for(int j=i;j<3;j++){
   D r=n[i]*q[i+3][j]+n[j]*q[j+3][i];
   if(i==j)r-=g.V[i];
   for(int k=0;k<6;k++)r-=q[k][i]*y[k][j];
   F[i][j]=F[j][i]=r;
  }
 }
};
D step(Mat &s,const Panel& p){
 Control a,b;
 D h=p.h;
 a.set(p.a,s);
 b=a;
 Mat t,w,der;
 for(int it=0;it<4;it++){
  for(int i=0;i<3;i++)for(int j=i;j<3;j++)
    t[i][j]=t[j][i]=s[i][j]+h*(a.F[i][j]+b.F[i][j])/2;
  b.set(p.b,t);
 }
 for(int i=0;i<3;i++)for(int j=i;j<3;j++){
  D z=t[i][j]-s[i][j],r=h*(a.F[i][j]-b.F[i][j])/2;
  w[i][j]=w[j][i]=r;
  D e=max(mag(I(z+r)/h-a.F[i][j]),mag(I(z-r)/h-b.F[i][j]));
  der[i][j]=der[j][i]=e;
 }
 Norm A(p.a.M,p.b.M),B(p.a.M,p.b.M,0,3),C(p.a.M,p.b.M,3,3);
 Norm x(a.q,b.q),y(a.q,b.q,3);

 I u=x.b,v=y.b,r=bound(w);
 I m=u*A.b+v*B.b;
 I e=bound(der)+18*(1+u+v)*unit(1)
    +((u*A.d+v*B.d)*x.d+(u*B.d+v*C.d)*y.d)/2
    +r*(m+r*A.b/8)/2;
 D cost=(e*h*I(13)/10).b+unit(4);
 I total=h*(e+cost*(2*m+(r/2+cost)*A.b));
 if(cost<total.b){fprintf(stderr,"cost=%g total=%g m=%g h=%g\n",dbl(cost),dbl(total.b),dbl(m.b),dbl(h));abort();}
 s=t;
 for(int i=0;i<3;i++)s[i][i]-=cost;
 return cost;
}
Mat march(int start,int end,int pole,D wl,D wr,int div){
 int dir=start<end?1:-1,x=start;
 Node p=node(x);
 Mat s{};
 if(dir==1){
  for(int i=0;i<3;i++)s[i][i]=D(95*abs(n[i]))/100;
 }else {
  s[0][0]=-(D(8)/100+unit(1));
  s[2][2]=-(D(20+HEX_ORDER)/100+unit(1));
 }
 while(x!=end){
  int b=H-((dir*(x-X0))%H+H)%H;
  int k=min({b,abs(end-x),max(1,abs(x-pole)/div)});
  int y=x+dir*k;
  Node q=node(y);
  Panel panel(x,y,p,q,wl,wr);
  step(s,panel);
  x=y;p=q;
 }
 return s;
}

#if HEX_ORDER<=2

D proof(int x,int width,int gap,int div){
 int y=x+width;
 D wl=HEX_ORDER*node(y).O.a,wr=HEX_ORDER*node(x).O.b;
 Mat a=march(X0,x-gap,x,wl,wr,div),b=march(X1,y+gap,x,wl,wr,div);
 Geo g({D(x-gap)/Y,D(y+gap)/Y});
 I r=g.r.v,o=g.O.v,l=g.l.v;
 I B=sq(r)*(3-r)*(1+r)/4, p=g.O.d/(o*l);
 I R=B/(1+r*sq(2+r*(1+r)*p)/3), T=sq(o)/B;
 if(HEX_ORDER==1)assert(25*T.a>1 && (49*T-o/(o-I(wr)/7)).a>0);
 else assert(100*T.a>1 && (196*T-o/(o-I(wr)/14)).a>0 && (o-I(wr)/4).a>0);
 I h=I(width+2*gap)/Y;
 D L=(R/(o*l*h)).a;
 D L1=(L-l/(-g.O.d)).a;
 I cost=HEX_ORDER==1 ? I(0) : 2*l*h/o;
 L=(L-cost).a;
 assert(L1>0&&L>0);
 I Q[6][6];
 for(int i=0;i<3;i++)for(int j=0;j<3;j++){
  Q[i][j]=a[i][j];Q[i+3][j+3]=b[i][j];
  if(i==j){
   D c=(i==1?L1:L);
   Q[i][i]=Q[i][i]+c;
   Q[i+3][i+3]=Q[i+3][i+3]+c;
   if(i!=1){Q[i][i+3]=Q[i+3][i]=-L;Q[i][i]=Q[i][i]-2*cost;}
  }
 }
 D ans=100;
 for(int i=0;i<6;i++){
  ans=min(ans,Q[i][i].a);
  if(ans<=0)return ans;
  for(int j=i+1;j<6;j++){
   I m=Q[j][i]/Q[i][i];
   for(int k=i+1;k<6;k++)Q[j][k]=Q[j][k]-m*Q[i][k];
  }
 }
 return ans;
}

int main(){
 prepare();
 Geo c(D(X0)/Y),e(D(X1)/Y);
 assert(c.r.v.a>D(2995)/1000+unit(1));
 assert(e.r.v.b<D(100815)/100000);
 I u=I(3)/(2*e.O.v),m=(sq(e.r.v)-1)/(2*e.O.v);
 assert(u.a>D(1021)/100+unit(1)&&u.b<D(1022)/100);
 assert(m.b<D(5565)/100000);
 assert(e.O.v.a>D(146)/1000+unit(1));
 constexpr bool first=HEX_ORDER==1;
 int count=0,x=first?77000:200000;
 assert(HEX_ORDER*node(x).O.a>=D(49)/100+unit(1));
 D lower=100;
 while(x<(first?147850:352000)){
  int width=first?(x<130000?128:x<140000?80:x<145000?48:12):2048;
  D p=proof(x,width,first?4:32,first?16:12);
  if(p<=0){
   fprintf(stderr,"failure x=%d width=%d\n",x,width);
   abort();
  }
  lower=min(p,lower);count++;x+=width;
 }
 assert(HEX_ORDER*node(x).O.b<=D(first?32:30)/100);
 printf("%d bands, minimum pivot %g.\n",count,dbl(lower));
}

#else

int main(){
 prepare();
 constexpr int x=35*Y/8;
 Geo c(D(X0)/Y),e(D(x)/Y);
 assert(c.r.v.a>D(2995)/1000+unit(1));
 assert(e.r.v.b<D(102487)/100000);
 I u=I(3)/(2*e.O.v),m=(sq(e.r.v)-1)/(2*e.O.v);
 assert(u.a>D(831)/100+unit(1)&&u.b<D(832)/100);
 assert(e.O.v.a>D(18)/100+unit(1));
 I w=u-I(831)/100, C=I(58)/10+85*w/100+sq(w)/10;
 I z=sq(6/u), B=(u-1)*(65-30/(1+z*z*z))/100;
 assert((m*C).b<=D(82)/100);
 assert((m*3/2).b<=D(21)/100);
 D lower=100;
 for(int k=1;k<=49;k++){
  D low=D(k-1)/100,high=up(D(k)/100);
  Mat a=march(X0,x,x,low,high,16);
  I fee=m*(C-B*low/(3*e.O.v-low));
  I q[3][3];
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)q[i][j]=a[i][j];
  q[0][0]=q[0][0]-I(21)/100;
  q[1][1]=q[1][1]-fee;
  q[2][2]=q[2][2]-I(82)/100;
  for(int i=0;i<3;i++){
   lower=min(lower,q[i][i].a);
   if(lower<=0){fprintf(stderr,"failure k=%d\n",k);abort();}
   for(int j=i+1;j<3;j++)for(int l=i+1;l<3;l++)
    q[j][l]=q[j][l]-q[j][i]*q[i][l]/q[i][i];
  }
 }
 printf("49 bands, minimum pivot %g.\n",dbl(lower));
}

#endif


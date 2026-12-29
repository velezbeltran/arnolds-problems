// 1970-6. Mixed triangular phases at high frequency.
// C++20, IEEE binary64, -ffp-contract=off, assertions required.
#ifdef NDEBUG
#error assertions required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <vector>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
struct I{
 double a,b;
 I(double c=0):a(c),b(c){}
 I(double l,double u):a(l),b(u){}
 double mid()const{return (a+b)/2;}
 double mag()const{return max(-a,b);}
 double width()const{return b-a;}
};
inline I inflate(double a,double b){
 double e=max(abs(a),abs(b))*0x1p-49+0x1p-400;
 assert(e<0x1p400 && a<=b);
 return {a-e,b+e};
}
inline I operator+(I a,I b){return inflate(a.a+b.a,a.b+b.b);}
inline I operator-(I a){return {-a.b,-a.a};}
inline I operator-(I a,I b){return a+-b;}
inline I operator*(I a,I b){
 double x=a.a*b.a,y=a.b*b.b,z=a.a*b.b,t=a.b*b.a;
 return inflate(min(min(x,y),min(z,t)),max(max(x,y),max(z,t)));
}
inline I inv(I a){assert(a.a>0||a.b<0);return inflate(1/a.b,1/a.a);}
inline I operator/(I a,I b){return a*inv(b);}
inline I sq(I a){return inflate(max({0.,a.a,-a.b})*max({0.,a.a,-a.b}),a.mag()*a.mag());}
inline I rt(I a){assert(a.b>=0);I y=inflate(sqrt(max(0.,a.a)),sqrt(a.b));y.a=max(0.,y.a);return y;}
inline I hull(I a,I b){return {min(a.a,b.a),max(a.b,b.b)};}
inline I meet(I a,I b){I c(max(a.a,b.a),min(a.b,b.b));assert(c.a<=c.b);return c;}
inline I pm(double m){return {-m,m};}
inline I expon(I x){
 assert(x.mag()<=12);
 I a=x/16,v=1;
 for(int i=22;i>0;--i)v=1+a*v/i;
 v=v+pm(0x1p-70);
 for(int i=0;i<4;++i)v=sq(v);
 return v;
}
const I d=rt(3)/2;
struct Period{
 static constexpr int N=94;
 double u;
 I rho;
 array<I,N+1> a;
 Period(double U,double r,I f,I g):u(U),rho(r){
  I t=U,D=1-t*sq(t);
  a[0]=f;
  a[1]=g;
  if(U==1){assert((rho+sq(rho)/3).b<1);}
  else assert(((3*sq(t)*rho+3*I(abs(U))*sq(rho)+rho*sq(rho))/max(D.a,-D.b)).b<1);
  for(int i=0;i<N;++i){
   I m=i?a[i-1]:I(0);
   if(U==1)a[i+1]=-((3*i*i+3*i+1)*a[i]+i*i*m)/(3*(i+1)*(i+1));
   else if(i+2<=N)a[i+2]=(3*(i+1)*(i+1)*sq(t)*a[i+1]+(3*i*i+3*i+1)*t*a[i]+i*i*m)/(D*(i+1)*(i+2));
  }
  assert(f.mag()<8&&(a[1]*rho).mag()<8);
 }
 pair<I,I> value(I t)const{
  I z=t-u;
  assert((z/rho).mag()<.61);
  I f=a[N],g=0;
  for(int i=N-1;i>=0;i--){g=f+z*g;f=a[i]+z*f;}
  return {f+pm(0x1p-60),g+pm(0x1p-52)/rho};
 }
};
vector<Period> periods;
void init(){
 periods.emplace_back(1,.75,1,0);
 for(int s:{-1,1}){
  Period q=periods[0];
  while(abs(q.u)<34){
   double x=q.u+s*.5*q.rho.a;
   auto [f,g]=q.value(x);
   double r=.24;
   while((3*x*x*r+3*abs(x)*r*r+r*r*r)>.96*abs(1-x*x*x))r*=.875;
   while((3*x*x*r+3*abs(x)*r*r+r*r*r)<.81*abs(1-x*x*x))r*=1.125;
   q=Period(x,r,f,g);
   periods.push_back(q);
  }
 }
}
bool speed(I X,I c,I& omega,I& w){
 I a=4/(3*(1+sq(c))),u=expon(X/3),b=expon((-2*X)/3);
 I t=u+a*(b-u),dt=t/3-a*b;
 t=meet(t,(1-a)*u+a*b);
 int at=-1;
 double best=.60;
 for(int i=0;i<(int)periods.size();++i){
  double e=(t-periods[i].u).mag()/periods[i].rho.a;
  if(e<best){best=e;at=i;}
 }
 if(at<0)return false;
 auto [f,g]=periods[at].value(t);
 if(f.a<=0)return false;
 omega=1.5/(u*rt(1+sq(c))*f);
 w=I(1)/3+dt*g/f;
 return w.a>0;
}

struct Cell{
 I X,c,m,v,c2,A,Q,L,K,Xv,F,O,w,Y[2];
 bool center,hex;
 explicit Cell(I XX,I cc):X(XX),c(cc){
  c2=sq(c);A=1+c2;Q=A*rt(A);L=1-3*c2;K=c*(3-c2);
  hex=c.b<1;center=X.a<(hex?.6:.62);
  m=I(expon(-X.b).a,expon(-X.a).b);
  v=rt(1-m);
  Xv=I(1+X.a*.5,1+.5*X.b+X.b*X.b/12)+pm(0x1p-39);
  if(1-m.b>1.e-6){
   auto V=[](double x){return x/(1-expon(-x));};
   Xv=meet(Xv,{V(X.a).a,V(X.b).b});
  }
 }
 I rootfn(I y)const{
  if(center){
   I z=y;
   return sq(A)+4*c*A*v*z+((sq(v)*(2+6*c2)-3*A)-m*v*z*(4*c+v*z))*sq(z);
  }
  I t=hex?y+K/L:y;
  return L*(1-sq(t))+2*K*t-m*sq(1+sq(t));
 }
 bool endpoints(){
  for(int i:{0,1}){
   double t0=center?0:(hex?(c-K/L).mid():c.mid());
   double h=1;
   for(int j=0;j<16;++j){
    double t=t0+(2*i-1)*h;
    if(!center&&!hex&&t<0){h=t0*.95;t=t0-h;}
    if(rootfn(t).b<0)break;
    h*=2;
    if(j==15)return false;
   }
   double left=0,right=h;
   for(int j=0;j<17;++j){
    double u=(left+right)*.5;
    if(rootfn(t0+(2*i-1)*u).a>0)left=u;
    else right=u;
   }
   if(left==0)return false;
   double lower=t0+(2*i-1)*left;
   right=h;
   for(int j=0;j<17;++j){
    double u=(left+right)*.5;
    if(rootfn(t0+(2*i-1)*u).b<0)right=u;
    else left=u;
   }
   double upper=t0+(2*i-1)*right;
   if(rootfn(lower).a<=0||rootfn(upper).b>=0)return false;
   Y[i]=hull(lower,upper);
   I z=center?Y[i]:(hex?Y[i]+K/L-c:Y[i]-c);
   if(i?z.a<=0:z.b>=0)return false;
   if(!hex&&(center?c+v*Y[i]:Y[i]).a<=0)return false;
  }
  return true;
 }
 bool geom(I y,I& speed2,I& normal,I& integrand)const{
  I z=y,t=center?c+v*z:(hex?y+K/L:y);
  I J=1+sq(t),g,U,M;
  if(center){
   I t0=sq(A)+c*A*v*z, delta=sq(z)-J;
   g=sq(A)*sq(z)-4*(t0+sq(v)*delta)*delta;
   U=3*A*z+6*c*v*sq(z)+2*sq(v)*z*sq(z)-2*v*t*J;
   M=3*c*A*z-(L+2)*v*sq(z)+2*v*J;
  }else{
   I R=hex?L*y:L*t-K;
   g=(sq(R)+4*m*J*(L+K*t-m*J))/sq(v);
   U=(R+2*m*J*t)/v;
   M=(L*(2-sq(t))+3*K*t-2*m*J)/v;
  }
  if(g.a<=0)return false;
  I N=sq(U)+3*g;
  speed2=N/sq(Q*J);
  normal=16*sq(m*J)/N;
  I D=4*m*J*(M*(sq(U)-3*g)-6*t*U*g)/sq(N);
  integrand=(v*w+D)*Q/(d*rt(g));
  if(!center)integrand=integrand/v;
  return true;
 }
 bool frame(int n,I& rho,I& B){
  if(!speed(X,c,O,w)||!endpoints())return false;
  B=0;
  for(I y:Y){
   I s,N,r;
   if(!geom(y,s,N,r))return false;
   B=max(B.b,s.b);
  }
  double f=X.a<=1?.06:X.a<=3?.06+.085*(X.a-1):min(.5,.23+.0675*(X.a-3));
  B=I((B*(1+f)).b);
  B=I(min(B.b,(4/sq(I(v.b))).a));
  rho=0;
  for(int i:{0,1}){
   I yy=Y[i],eta=0;
   for(int k=0;k<n;++k){
    double a=1.-double(k)/n,b=1.-double(k+1)/n;
    if(!center&&hex){a*=a;b*=b;}
    I p,q;
    if(center){
     p=Y[i]*a;q=Y[i]*b;
    }else if(hex){
     if(i?yy.a<0:yy.b>0)return false;
     p=yy*a;q=yy*b;
    }else{
     if(i==1)break;

     a=double(k)/n;b=double(k+1)/n;
     a*=a;a*=a;b*=b;b*=b;
     p=Y[0]*(I(1)-a)+Y[1]*a;q=Y[0]*(I(1)-b)+Y[1]*b;
    }
    assert(0<=a&&a<=1&&0<=b&&b<=1);
    I s,N,r;
    if(!geom(hull(p,q),s,N,r)||s.b>=B.a)return false;
    I next=eta+(center||hex?yy:Y[1]-Y[0])*(I(b)-a)*r;
    I cost=Xv*(N+sq(v)*s*sq(hull(eta,next))/(1-s/B));
    if(cost.b>rho.b)rho=cost.b;
    eta=next;
   }
  }
  return true;
 }
};

const int coeff[5][16]={
 {966032,1066619,-6804,-156751,93433,89718,15087,445,49611,-18299,-15652,12081,150,-2239,2796,1108},
 {1117795,1423262,276798,-220654,-243397,-199169,-93288,-12486,53858,-6440,-12640,-1011,-6246,377,2155,-1028},
 {1633601,1949114,308794,-342151,-359697,-249039,-97422,-16320,55786,-5074,-13506,-464,-203,-2021,29,-1080},
 {2093625,2359211,65520,-680674,-489824,-267620,-110258,-24053,54487,-10359,-19840,1171,4833,1081,1136,-1416},
 {3644754,4138732,472075,-327071,-327710,-570993,-544900,-255981,56091,-14578,-20389,17657,4282,-9688,-2115,3992},
};

pair<I,I> poly(I X,const int* c){
 I y=X.mid()/I(5)-1;
 I a[10]={},b[10]={},p[10]={};
 a[0]=1;
 for(int i=0;i<8;++i){
  for(int k=i;k>=0;--k){
   p[k]=p[k]+a[k]*c[i];
   b[k]=2*y*a[k]+(k?2*a[k-1]:I(0))-b[k];
  }
  b[i+1]=2*a[i];
  if(!i){b[0]=y;b[1]=1;}
  for(int k=0;k<=i+1;++k)swap(a[k],b[k]);
 }
 I f=0,g=0,h=(X-X.mid())/5;
 for(int k=7;k>=0;--k){
  g=f+h*g;
  f=p[k]+h*f;
 }
 return {f/100000,g/500000};
}
bool polytest(double D,double G,double J,double M,double K,double X){
 if(J<=0)return false;
 auto ok=[](I d,I g,I j){
  return d.a>0&&(g.a>=0||(4*d*j-sq(g)).a>0);
 };
 if(ok(I(D)+M,G,J))return true;
 double a=0,b=10000;
 for(int i=0;i<47;i++){
  double z=(a+b)*.5,y=X/z;
  if(G+2*J*z>(M<K*(1+y)*(1+y)?2*K*y*(1+y)/z:0.))b=z;
  else a=z;
 }
 double z=(a+b)*.5;
 I y=I(X)/z,k=K*sq(1+y),p=2*K*y*(1+y)/z;
 if(p.a<=0)return false;
 if(ok(D+k+z*p,G-p,J))return true;
 double r=clamp((G+2*J*z)/p.mid(),0.,1.);
 return ok(I(D)+(I(1)-r)*M+r*(k+z*p),G-r*p,J);
}
bool pass(Cell& g,I r,I B,int j){
 I X=g.X,w=g.w,Omega=g.O;
 auto [C,dC]=poly(X,coeff[j]);
 auto [b,db]=poly(X,coeff[j]+8);
 I D=X*((1-w)*C-dC-1)-r*sq(C);
 I G=((2*w-1)*X+1)*b+X*db+2*r*C*b-I(13)/10;
 I J=b*(w-r*b);
 I K=g.Xv/B;
 return polytest(D.a,G.a,J.a,(4*sq(Omega)*K).a,(2.25*K).a,X.a);
}
long long tries=0,boxes=0;
long double minarea=1e6;
bool prove(I X,I c,int j,int depth=0){
 Cell g(X,c);I r,B;
 ++tries;
 if(g.frame((j<2?192:320)+(X.a>=5?320:0),r,B)&&pass(g,r,B,j)){
  boxes++;
  minarea=min<long double>(minarea,X.width()*c.width());
  return true;
 }
 if(depth>=32){
  printf("FAIL X %.12g c %.12g r %.12g B %.12g\n",X.a,c.a,r.a,B.a);return false;
 }
 if(X.width()/(.4+X.a)>(g.hex?3.:1.)*c.width())
  return prove({X.a,X.mid()},c,j,depth+1)&&prove({X.mid(),X.b},c,j,depth+1);
 else
  return prove(X,{c.a,c.mid()},j,depth+1)&&prove(X,{c.mid(),c.b},j,depth+1);
}
const double limits[]={0,.12,.192,1.15,1.375,1.7321,2.9};
#ifndef INTERMEDIATE18
int main(){
 init();
 for(int j=0;j<5;++j)for(int i=0;i<10;++i){
  tries=boxes=0;minarea=1.e9;
  int k=j+(j>=2);
  double a=limits[k],b=limits[k+1];
  I c(a,b);
  assert(c.a<c.b);
  bool ok=prove(I(i,i+1),c,j);
  printf("j %d X %d tries %lld boxes %lld min %.4Lg\n",j,i,tries,boxes,minarea);
  fflush(stdout);
  if(!ok)return 1;
 }
}
#endif

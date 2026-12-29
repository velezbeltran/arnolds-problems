// Numerical search for ovals of real Hessians of quintic graphs, even in y.
// c++ -std=c++17 -O3 08-even.cpp -o even
// ./even [seed] [steps] [sign]     (writes record-breakers to stdout)
// Optional fourth argument mode 0..4 (see 08-even.md). For inspection use
// ./even s d z1 z2 z3 b k [mode].
// No interval certification. Near-multiple events can be misclassified.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
using R=long double;
struct Poly {
  int n=0;
  R c[13]={};
  Poly(){}
  Poly(initializer_list<R> xs){n=xs.size()-1; copy(xs.begin(),xs.end(),c);}
  R operator()(R x)const {R v=c[n];for(int k=n;k--;)v=v*x+c[k];return v;}
  R scale(R x)const {R v=abs(c[n]);for(int k=n;k--;)v=v*abs(x)+abs(c[k]);return v;}
};
Poly operator+(Poly a,const Poly& b){a.n=max(a.n,b.n); for(int i=0;i<=b.n;++i)a.c[i]+=b.c[i]; return a;}
Poly operator*(Poly a,const Poly& b){Poly m; m.n=a.n+b.n;assert(m.n<=12);
  for(int i=0;i<=a.n;++i)for(int j=0;j<=b.n;++j)m.c[i+j]+=a.c[i]*b.c[j];return m;}
Poly operator*(R t, Poly a){for(int i=0;i<=a.n;i++)a.c[i]*=t;return a;}
R binom[13][13];
// Descartes on x=u/(1-u) for 0<u<1, then solve in the original x coordinate.
int variations(R *c,int n){int k=0,s=0;for(int i=0;i<=n;i++)if(c[i]!=0){
 int d=c[i]>0?1:-1; if(s*d<0)k++;s=d;}return k;}
struct Roots{
  R a[13];int n=0;bool fail=false;
  const Poly &p;
  Roots(const Poly &q):p(q){for(int s:{-1,1}){
    R v[13];for(int i=0;i<=p.n;i++)v[i]=p.c[i]*((s==-1&&(i%2))?-1:1)/binom[p.n][i];
    split(v,0,1,s,0);
  }sort(a,a+n);}
  void split(R *v,R l,R r,int s,int lev){
    int m=variations(v,p.n);if(!m||fail)return;
    if(lev>42 || n>=p.n){fail=true;return;}
    if(m==1){
      R lo=l/(1-l),hi=r==1?max(lo*2,R(1)):r/(1-r);
      R dl=p(s*lo);
      if(r==1)while(dl*p(s*hi)>0 && hi<1e7)hi*=2;
      if(dl*p(s*hi)>=0 || dl==0){fail=true;return;}
      for(int i=0;i<43;++i){R x=(lo+hi)/2;if(p(s*x)*dl>0)lo=x;else hi=x;}
      a[n++]=s*(lo+hi)/2;return;
    }
    R w[13];w[0]=v[0];
    for(int i=p.n;i>0;i--){
       for(int j=0;j<i;j++)v[j]=(v[j]+v[j+1])/2;
       w[p.n+1-i]=v[0];
    }
    // de Casteljau left coefficients must be saved before being overwritten
    // (v currently contains the right edge in reverse iteration order).
    R h=(l+r)/2;
    split(w,l,h,s,lev+1);split(v,h,r,s,lev+1);
  }
};
int mode=0;
struct Params{double d,z[3],b,logk;int s;};
struct Event{R x; int kind;};
struct Result{int loops=-1,folds=0,real=0,axis=0;double fitness=-1e9;};
Result score(Params m,bool verbose=false){
  int s=m.s;R k=exp(m.logk),d=m.d,b=m.b;
  R L=mode==3?1:-1;
  Poly Q={d,L,0,1};Poly P={-s*k};
  if(mode==1){
    P=P*Poly{-m.z[0],1}*Poly{m.z[1]*m.z[1]+m.z[2]*m.z[2],-2*m.z[1],1};
  }else for(auto z:m.z)P=P*Poly{-z,1};
  Poly A=s*Q*P,B=P*Poly{b,3}+Poly{-1,3*d,-3*L,0,-6},C=R(s)*Poly{-2*L,3*b,3};
  // At infinity H=-t^3+Ct^2+Bt+A with t now y²/x² and leading coefficients.
  R disc=C.c[2]*C.c[2]+3*B.c[4];
  if(disc>0){
    R t=(C.c[2]+sqrt(disc))/3;
    if(t>0&&((-t+C.c[2])*t+B.c[4])*t+A.c[6]>=0)return {};
  }
  Poly D=C*C*B*B+4*(B*B*B)+(-4)*(C*C*C*A)+(-27)*(A*A)+(-18)*(A*B*C);
  Roots rd(D),rq(Q);
  if(rd.fail||rq.fail||rd.n%2||rq.n!=((mode==2||mode==3)?1:3))return {};
  Event e[20];int ne=0;
  Result out;out.loops=0;out.real=rd.n;int np=(mode==1?1:3);out.axis=rq.n+np;
  for(int i=0;i<np;i++)e[ne++]={m.z[i],0};
  for(int i=0;i<rq.n;i++)e[ne++]={rq.a[i],0};
  for(int i=0;i<rd.n;i++){
    R x=rd.a[i],c=C(x),a=A(x),v=B(x),u=c*c+3*v;
    if(u<=0)return {};
    R r=(-9*a-c*v)/(2*u);
    if(r>0){out.folds++;e[ne++]={x,(a<0||3*r<c)?1:2};}
  }
  sort(e,e+ne,[](Event a,Event b){return a.x<b.x;});
  // At any regular fibre, endpoints either come from an axis end (-1)
  // or are paired to a second endpoint, encoded by a common label.
  int labels[5],n=0;
  double gap=9.;
  for(int i=0;i<ne;i++){
    R x=e[i].x;
    if(i>0)gap=min(gap,double((x-e[i-1].x)/(1+abs(x))));
    if(gap<1e-7)return {};
    R xr=i+1==ne?x+10+abs(x):(x+e[i+1].x)/2;
    R a=A(xr),c=C(xr),v=B(xr);
    int nr=a>0?1:0;
    if(D(xr)>0){
      // Three real roots, counting positives via sign variations.
      R coeff[]={a,v,c,-1};
      nr=variations(coeff,3);
    }
    int j=max(0,e[i].kind-1),size=e[i].kind?2:1;
    if(verbose)printf("  x=%+.12Lf event %d  %d -> %d\n",x,e[i].kind,n,nr);
    if(abs(nr-n)!=size||j>min(nr,n))return {};
    if(nr>n){
      for(int h=n-1;h>=j;--h)labels[h+size]=labels[h];
      labels[j]=size==1?-1:i;if(size==2)labels[j+1]=i;
    }else{
      int p=labels[j],q=size==1?-1:labels[j+1];
      if(p==q&&p>=0)out.loops++;
      if(q<p)swap(p,q);
      if(q>=0)for(int h=0;h<n;h++)if(labels[h]==q)labels[h]=p;
      for(int h=j;h<nr;h++)labels[h]=labels[h+size];
    }
    n=nr;
  }
  if(n)return {};
  out.fitness=out.loops*100+out.folds*2+out.real*0.5+min(0.,log10(gap))/4;
  return out;
}
void display(Params p,Result a,int it){
 printf("n=%d loops=%d folds=%d real=%d margin=%.6f s=%d d=%.17g P roots=%.17g %.17g %.17g b=%.17g logk=%.17g\n",it,a.loops,a.folds,a.real,a.fitness,p.s,p.d,p.z[0],p.z[1],p.z[2],p.b,p.logk);fflush(stdout);
}
int main(int argc,char **argv){
 for(int i=0;i<=12;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;++j)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];}
 if(argc>=8){
  mode=argc>8?atoi(argv[8]):0;
  Params p={atof(argv[2]),{atof(argv[3]),atof(argv[4]),atof(argv[5])},atof(argv[6]),log(atof(argv[7])),atoi(argv[1])};
  display(p,score(p,true),0);return 0;
 }
 mt19937_64 rng(argc>1?atoi(argv[1]):31415);
 auto u=[&](){return generate_canonical<double,53>(rng);};
 auto z=[&](){return u()*2-1;};
 int count=argc>2?atoi(argv[2]):50000,sign=argc>3?atoi(argv[3]):0;
 mode=argc>4?atoi(argv[4]):0;
 Result best;Params bp={};
 struct Pair{Params p;Result r;};
 vector<Pair> pop;
 int hist[10]={};
 for(int i=0;i<count;i++){
   Params m={.38489*z(),{1.6*z(),1.6*z(),1.6*z()},4*z(),4*z(),sign?sign:(z()>0?1:-1)};
   if(mode==2||mode==3)m.d=2*z();
   if(mode==4){
       m.logk=log(5-pow(10,-1-4*u()));
       m.b=5*(m.z[0]+m.z[1]+m.z[2])+z()*sqrt(5-exp(m.logk))*5;
   }
   if(!pop.empty() && u()<.82){
      m=pop[int(u()*pop.size())].p;
      double scale=pow(10,-3*u()),prob=.15+.8*u();
      double oldsum=m.z[0]+m.z[1]+m.z[2];
      {
        if(u()<prob)m.d+=.4*scale*z();
        if(u()<prob)m.b+=4*scale*z();
        if(u()<prob)m.logk+=4*scale*z();
        for(double &x:m.z)if(u()<prob)x+=scale*z();
      }
      if(mode==4){
        if(u()<.7)m.logk=log(5-pow(10,-1-4*u()));
        if(u()<.9)m.b+=5*(m.z[0]+m.z[1]+m.z[2]-oldsum);
      }
      if((mode!=2&&mode!=3&&abs(m.d)>=.38490017) || abs(m.logk)>10)continue;
   }
   Result a=score(m);
   if(a.loops<0)continue;
   hist[a.loops]++;
   if(a.fitness>best.fitness){best=a;bp=m;display(bp,best,i);}
   if(pop.size()<128)pop.push_back({m,a});
   else {
      int j=rng()%128;
      if(a.fitness>pop[j].r.fitness||u()<.02)pop[j]={m,a};
   }
   if(i%15000==14999)pop.clear();
 }
 display(bp,best,count);score(bp,true);
 for(int i=0;i<8;i++)printf("%d %d\n",i,hist[i]);
 return 0;
}

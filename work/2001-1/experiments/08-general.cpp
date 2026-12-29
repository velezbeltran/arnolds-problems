// Approximate affine Hessian contour sweep. Numerical search only.
// c++ -std=c++17 -O3 08-general.cpp -o hsearch
// ./hsearch seed iterations [initial mutation scale] [weight per unbounded component] [angles] [weight per direction] < seed.txt
// Each seed is one row of 18 coefficients: y², xy, x²; y³, xy²,...,x^5.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <random>
#include <vector>
using namespace std;
using Quad=array<double,18>;
struct P {double c[7][7]={};};
struct Transform{int i,j;double x;};
vector<Transform> mapping[5];
int binom[7][7];
void init(){
 for(int i=0;i<7;++i){binom[i][i]=binom[i][0]=1;for(int j=1;j<i;++j)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];}
 // For u in [-1,1], compute degree-6 Bernstein coefficients of u^j.
 double shift[7][7]={}, unit[7][7]={};
 for(int j=0;j<=6;++j)for(int i=0;i<=6;++i){
  unit[j][i]=double(binom[i][j])/binom[6][j];
  int a=0;
  for(int k=0;k<=j;++k)a+=(k%2?-1:1)*binom[6-i][k]*binom[i][j-k];
  shift[j][i]=double(a)/binom[6][j];
 }
 for(int w=0;w<5;++w)for(int i=0;i<=6;++i)for(int j=0;j+i<=6;++j){
   double sign=(w==2&&i%2)||(w==4&&j%2)?-1:1;
   for(int r=0;r<7;r++)for(int s=0;s<7;s++){
     double b=sign*(w?unit[6-i-j][r]:shift[i][r])*shift[w>=3?i:j][s];
     if(b)mapping[w].push_back({i*7+j,r*7+s,b});
   }
 }
}
P hessian(const Quad &a){
 P p,xx,yy,xy;int m=0;
 for(int d=2;d<=5;++d)for(int i=0;i<=d;++i){
  int j=d-i;double r=a[m++];
  if(i>=2)xx.c[i-2][j]=r*i*(i-1);
  if(j>=2)yy.c[i][j-2]=r*j*(j-1);
  if(i*j)xy.c[i-1][j-1]=r*i*j;
 }
 for(int i=0;i<=3;++i)for(int j=0;j+i<=3;++j)
 for(int k=0;k<=3;++k)for(int l=0;l+k<=3;++l)
   p.c[i+k][j+l]+=xx.c[i][j]*yy.c[k][l]-xy.c[i][j]*xy.c[k][l];
 return p;
}
P chart(const P &h,int w){
 P r;
 for(auto a:mapping[w])r.c[a.j/7][a.j%7]+=h.c[a.i/7][a.i%7]*a.x;
 return r;
}
bool onesign(const P &p){
 double a=0,b=0;
 for(auto &r:p.c)for(double t:r){a=min(a,t);b=max(b,t);}
 return !a||!b;
}
bool monotone(const P &p){
 double a=0,b=0,c=0,d=0;
 for(int i=0;i<6;i++)for(int j=0;j<7;j++){
  double u=p.c[i+1][j]-p.c[i][j],v=p.c[j][i+1]-p.c[j][i];
  a=min(a,u);b=max(b,u);c=min(c,v);d=max(d,v);
 }
 return !a||!b||!c||!d;
}
int crossings(const P &p,int edge){
 int k=edge%2?6:0,m=0;bool s=(edge<2?p.c[k][0]:p.c[0][k])>0;
 for(int i=1;i<7;i++){
   bool t=(edge<2?p.c[k][i]:p.c[i][k])>0;m+=t!=s;s=t;
 }
 return m;
}
template<int axis> void split(const P &p,P &a,P &b){
 // de Casteljau subdivision at the midpoint, in the chosen axis.
 for(int j=0;j<7;j++){
   double v[7];for(int i=0;i<7;i++)v[i]=axis?p.c[j][i]:p.c[i][j];
   for(int i=6;i>=0;i--){
     if(axis){a.c[j][6-i]=v[0];b.c[j][i]=v[i];}
     else {a.c[6-i][j]=v[0];b.c[i][j]=v[i];}
     for(int k=0;k<i;k++)v[k]=(v[k]+v[k+1])*.5;
   }
 }
}
// Discriminant of a ternary cubic. Quadratic basis x²,y²,z²,xy,xz,yz.
// See review 10's note. All signs here are floating-point estimates only.
struct Cubic{double a,b,c,d,e,f,g,h,i,j;};
struct Direction{double u,v,w;};
vector<Direction> dir;
double dirWeight=0;
void cubicmatrix(const Cubic &c,double m[6][6],double T[3][6]){
 double raw[][6]={{6*c.a,2*c.c,2*c.h,2*c.b,2*c.e,c.f},
                {2*c.b,6*c.d,2*c.i,2*c.c,c.f,2*c.g},
                {2*c.e,2*c.g,6*c.j,c.f,2*c.h,2*c.i}};
 for(int i=0;i<3;i++)for(int j=0;j<6;j++){T[i][j]=raw[i][j];m[i][j]=T[i][j]*(j<3?.5:1);}
 for(int j=0;j<6;j++){
   int u[]={0,1,2,0,0,1},v[]={0,1,2,1,2,2};
   double b[6];for(int i=0;i<6;i++)b[i]=T[u[j]][i]+(j>=3?T[v[j]][i]:0);
   // Evaluate derivative of the determinant via cofactors.
   auto [x,y,z,r,s,t]=b;
   double p[]={y*z-t*t,x*z-s*s,x*y-r*r,2*(s*t-z*r),2*(r*t-y*s),2*(r*s-x*t)};
   for(int i=0;i<3;i++){
     double val=0;for(int k=0;k<6;k++)val+=T[i][k]*p[k];
     if(j>=3)val-=m[3+i][u[j]]+m[3+i][v[j]];
     m[3+i][j]=val;
   }
 }
}
double cubicdet(const Cubic &c){
 double m[6][6],T[3][6];
 cubicmatrix(c,m,T);
 double value=1;
 for(int j=0;j<6;j++){
   int u=j;for(int i=j+1;i<6;i++)if(abs(m[i][j])>abs(m[u][j]))u=i;
   if(m[u][j]==0)return 0;
   if(u!=j){swap(m[u],m[j]);value=-value;}
   value*=m[j][j];double inv=1/m[j][j];
   for(int i=j+1;i<6;i++){
      double h=m[i][j]*inv;
      for(int k=j+1;k<6;k++)m[i][k]-=h*m[j][k];
   }
 }
 return value;
}
Cubic directional(const Quad &a,double u,double v,double w){
   return {20*a[17]*u+4*a[16]*v+2*a[15]*w,12*a[16]*u+6*a[15]*v+6*a[14]*w,
            6*a[15]*u+6*a[14]*v+12*a[13]*w,2*a[14]*u+4*a[13]*v+20*a[12]*w,
            12*a[11]*u+3*a[10]*v+2*a[9]*w,6*a[10]*u+4*a[9]*v+6*a[8]*w,
            2*a[9]*u+3*a[8]*v+12*a[7]*w,6*a[6]*u+2*a[5]*v+2*a[4]*w,
            2*a[5]*u+2*a[4]*v+6*a[3]*w,2*a[2]*u+a[1]*v+2*a[0]*w};
}
int changes(const Quad &a){
 int first=0,prev=0,n=0;
 for(auto [u,v,w]:dir){
   Cubic c=directional(a,u,v,w);
   double x=cubicdet(c);int s=(x>0)-(x<0);
   if(!s)continue;
   if(!first)first=s;
   if(prev&&prev!=s)n++;
   prev=s;
 }
 return n+(prev!=first);
}
struct Result{int signs=0,euler=0,loops=0,rays=0,leaves=0,depth=0;double fit=-1e50;};
struct List{int head=0,tail=0;};
struct Boundary{List e[4];};
double unboundedWeight=-.01;
struct Trace{
 int parent[4096],next[8192];
 Result result;bool bad=false;
 int root(int i){while(parent[i]!=i){parent[i]=parent[parent[i]];i=parent[i];}return i;}
 void glue(List a,List b,bool positive){
   // Euler characteristic of {H>=0} under gluing: subtract positive intervals.
   int cuts=0;
   int i=a.head,j=b.head;
   for(;i&&j;i=next[i],j=next[j]){
     ++cuts;
     int p=root(i/2),q=root(j/2);
     if(p==q)++result.loops;else parent[p]=q;
   }
   result.euler-=(cuts+1+int(positive))/2;
   if(i||j)bad=true;
 }
 List append(List a,List b){
   if(!a.head)return b;if(!b.head)return a;next[a.tail]=b.head;
   return {a.head,b.tail};
 }
 Boundary walk(const P &p,int level){
   Boundary bd{};
   if(bad)return bd;
   if(onesign(p)){result.euler+=p.c[0][0]>0;return bd;}
   if(level>40||result.leaves>=4000){bad=true;return bd;}
   auto &v=p.c;
   int n=(v[0][0]>0)+(v[6][0]>0)+(v[0][6]>0)+(v[6][6]>0);
   if(n&&n<4&&monotone(p)){
     int e1=-1,e2=-1,total=0;
     for(int e=0;e<4;e++){
       int cr=crossings(p,e);
       if(cr){if(e1<0)e1=e;else e2=e;total+=cr;}
     }
     if(total==2&&e2>=0){
       result.euler++;
       int i=++result.leaves;parent[i]=i;
       next[2*i]=next[2*i+1]=0;
       result.depth=max(result.depth,level);
       bd.e[e1]={2*i,2*i};bd.e[e2]={2*i+1,2*i+1};return bd;
     }
   }
   P a,b;
   int ax=level&1;if(ax)split<1>(p,a,b);else split<0>(p,a,b);
   Boundary l=walk(a,level+1),r=walk(b,level+1);
   if(bad)return bd;
   glue(l.e[2*ax+1],r.e[2*ax],(ax?a.c[0][6]:a.c[6][0])>0);
   bd.e[2*ax]=l.e[2*ax];bd.e[2*ax+1]=r.e[2*ax+1];
   for(int j=0;j<2;j++){int e=2-2*ax+j;bd.e[e]=append(l.e[e],r.e[e]);}
   return bd;
 }
 Result count(const Quad &f){
   P h=hessian(f);
   Boundary bt[5];bool base[5],outer[5][2];
   for(int w=0;w<5;w++){
     P p=chart(h,w);
     base[w]=p.c[6][0]>0;outer[w][0]=p.c[0][6]>0;outer[w][1]=p.c[0][0]>0;
     // Three charts meet at each central corner.
     if(!w)for(int i:{0,6})for(int j:{0,6})result.euler+=p.c[i][j]>0;
     bt[w]=walk(p,0);if(bad)return {};
   }
   for(int w=1;w<5;w++){
     glue(bt[w].e[1],bt[0].e[(w-1)^1],base[w]);
     for(int z=bt[w].e[0].head;z;z=next[z])result.rays++;
   }
   for(int i=0;i<2;i++)for(int j=0;j<2;j++)glue(bt[1+i].e[3-j],bt[3+j].e[3-i],outer[1+i][j]);
   if(bad || result.rays%2 || result.loops>11 || result.rays>12){bad=true;return {};}
   result.fit=100*result.loops+50*unboundedWeight*result.rays-.02*result.depth;
   if(dir.size()){
     result.signs=changes(f);
     result.fit+=dirWeight*result.signs;
   }
   return result;
 }
};
void show(const Quad&a,Result r,int step){
 printf("step %d loops %d ends %d leaves %d depth %d signs %d euler %d\n",step,r.loops,r.rays,r.leaves,r.depth,r.signs,r.euler);
 for(double x:a)printf("%.17g ",x);
 printf("\n");fflush(stdout);
}
#ifndef HESSIAN_NO_MAIN
int main(int argc,char **argv){
 init();mt19937_64 g(argc>1?atoi(argv[1]):37);
 int n=argc>2?atoi(argv[2]):0;
 double scale=argc>3?atof(argv[3]):0.1;
 if(argc>4)unboundedWeight=atof(argv[4]);
 if(argc>5){
   int angles=atoi(argv[5]);
   for(int i=0;i<angles;i++){
     double t=acos(-1.)*(i+.243)/angles,x=cos(t),y=sin(t);
     dir.push_back({x*x,2*x*y,y*y});
   }
   dirWeight=argc>6?atof(argv[6]):10.;
 }
 auto uniform=[&](){return generate_canonical<double,53>(g);};
 auto noise=[&](){return uniform()*2-1;};
 struct Trial{Quad a;Result r;};vector<Trial> seeds;
 for(;;){
   Quad a;
   if(scanf("%lf",&a[0])!=1)break;
   for(int i=1;i<18;i++)if(scanf("%lf",&a[i])!=1)return 1;
   Trace t;auto r=t.count(a);if(t.bad)puts("failed");else{show(a,r,-1);seeds.push_back({a,r});}
 }
 if(seeds.empty())return 2;
 auto pop=seeds;auto best=seeds[0];int hist[13]={};
 for(int k=0;k<n;++k){
   const auto &pool=(uniform()<.04?seeds:pop);
   Quad a=pool[g()%pool.size()].a;
   double h=scale*pow(10,-3*uniform());
   double prob=.10+.9*uniform();
   int forced=g()%18;
   for(int i=0;i<18;i++)if(i==forced||uniform()<prob)a[i]+=noise()*h;
   Trace t;auto r=t.count(a);
   if(t.bad){hist[12]++;continue;}
   hist[r.loops]++;
   if(r.fit>best.r.fit){show(a,r,k);best={a,r};}
   if(pop.size()<150)pop.push_back({a,r});
   else{
      int j=g()%pop.size();
      if(r.fit>=pop[j].r.fit||uniform()<.018)pop[j]={a,r};
   }
 }
 if(n){show(best.a,best.r,n);for(int i=0;i<13;i++)printf("hist %d %d\n",i,hist[i]);}
}
#endif

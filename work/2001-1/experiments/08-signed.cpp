// Search for quintics whose real singular directional cubics have signed excess >=18.
// Numerical heuristics only. See ../attempts/08-signed.md.
#define HESSIAN_NO_MAIN
#include "08-general.cpp"
#include <ctime>
using Vec=array<double,3>;
const double pi=acos(-1.);
double dot(Vec a,Vec b){return a[0]*b[0]+a[1]*b[1]+a[2]*b[2];}
struct Sym{
 double x,y,z,r,s,t;
 Vec operator*(Vec a)const{
   return {x*a[0]+r*a[1]+s*a[2],r*a[0]+y*a[1]+t*a[2],s*a[0]+t*a[1]+z*a[2]};
 }
 Sym adj()const{return {y*z-t*t,x*z-s*s,x*y-r*r,s*t-r*z,r*t-y*s,r*s-x*t};}
 double det()const{return x*(y*z-t*t)+r*(s*t-r*z)+s*(r*t-y*s);}
};
struct Node{
 Vec p;
 double signature;
 bool valid=false;
};
Node node(const Cubic &c){
 // Right null vector at a simple discriminant zero, or a rough predictor nearby.
 double m[6][6],T[3][6];cubicmatrix(c,m,T);
 int col[]={0,1,2,3,4,5};
 for(auto &row:m){
   double mag=0;for(double x:row)mag=max(mag,abs(x));
   if(!mag)return {};
   for(double &x:row)x/=mag;
 }
 for(int k=0;k<5;k++){
   int i=k,j=k;
   for(int u=k;u<6;u++)for(int v=k;v<6;v++)if(abs(m[u][v])>abs(m[i][j]))i=u,j=v;
   if(abs(m[i][j])<1e-12)return {};
   if(i!=k)swap(m[i],m[k]);
   if(j!=k){for(auto &row:m)swap(row[j],row[k]);swap(col[j],col[k]);}
   for(int u=k+1;u<6;u++){
     double q=m[u][k]/m[k][k];
     for(int v=k+1;v<6;v++)m[u][v]-=q*m[k][v];
   }
 }
 double a[6];a[col[5]]=1;
 for(int i=4;i>=0;i--){
   double s=0;for(int j=i+1;j<6;j++)s-=m[i][j]*a[col[j]];
   a[col[i]]=s/m[i][i];
 }
 Vec p={a[0],a[3],a[4]};
 if(abs(a[1])>abs(a[0]))p={a[3],a[1],a[5]};
 if(abs(a[2])>max(abs(a[0]),abs(a[1])))p={a[4],a[5],a[2]};
 double h[6];
 for(int i=0;i<6;i++)h[i]=p[0]*T[0][i]+p[1]*T[1][i]+p[2]*T[2][i];
 Sym H{h[0],h[1],h[2],h[3],h[4],h[5]};
 auto A=H.adj();
 return {p,A.x+A.y+A.z,true};
}
struct Jet{double val,x,y,xx,xy,yy;};
Jet jet(Cubic c,double x,double y){
 return {x*(x*(x*c.a+y*c.b+c.e)+y*(y*c.c+c.f)+c.h)+y*(y*(y*c.d+c.g)+c.i)+c.j,
  x*(3*x*c.a+2*y*c.b+2*c.e)+y*(y*c.c+c.f)+c.h,
  y*(3*y*c.d+2*x*c.c+2*c.g)+x*(x*c.b+c.f)+c.i,
  6*x*c.a+2*y*c.b+2*c.e,2*x*c.b+2*y*c.c+c.f,2*x*c.c+6*y*c.d+2*c.g};
}
Cubic dirCubic(const Quad &f,double theta){
 double u=cos(theta),v=sin(theta);return directional(f,u*u,2*u*v,v*v);
}
struct Target{
 Quad step{};
 double dist=1e9;
 double x=0,y=0,theta=0;
};
Target critical(const Quad &f,Node n,double angle){
 // Newton on G_x=G_y=G_theta=0. Accept predicted births of two saddles.
 if(!n.valid||abs(n.p[2])<1e-7)return {};
 double x=n.p[0]/n.p[2],y=n.p[1]/n.p[2];
 for(int it=0;it<12;it++){
   double u=cos(angle),v=sin(angle),a=u*u,b=2*u*v,c=v*v;
   Jet j=jet(directional(f,a,b,c),x,y);
   Jet t=jet(directional(f,-b,2*(a-c),b),x,y);
   double tt=2*jet(directional(f,c-a,-2*b,a-c),x,y).val;
   Sym h{j.xx,j.yy,tt,j.xy,t.x,t.y};
   double d=h.det(),q=j.xx*j.yy-j.xy*j.xy;
   if(abs(d)<1e-15)return {};
   Vec update=h.adj()*Vec{j.x,j.y,t.val};
   for(auto &z:update)z/=d;
   if(!isfinite(update[0])||!isfinite(update[1])||!isfinite(update[2]))return {};
   if(abs(update[2])>2||max(abs(x),abs(y))>1e5)return {};
   if(abs(update[0])+abs(update[1])+abs(update[2])<1e-8){
     if(q>=0||j.val*d>=0)return {};
     Target r;
     double norm=0;
     for(int i=0;i<18;i++){
       Quad unit{};unit[i]=1;
       double w=i<7?1.:(i<12?.5:.18);
       double s=jet(directional(unit,a,b,c),x,y).val*w;
       r.step[i]=s*w;norm+=s*s;
     }
     r.dist=abs(j.val)/sqrt(norm);
     for(double &s:r.step)s*=-j.val/norm;
     r.x=x;r.y=y;r.theta=angle;return r;
   }
   x-=update[0];y-=update[1];angle-=update[2];
 }
 return {};
}
struct Score{
 int saddles=0,extrema=0,errors=0;
 int excess()const{return saddles-extrema;}
 Target best;
 int options=0;
};
Score scan(const Quad &f,int angles,bool diagnose=false){
 Score z;
 double y[1024],dt=pi/angles;
 for(int i=0;i<angles;i++){
   auto [a,b,c]=dir[i];y[i]=cubicdet(directional(f,a,b,c));
 }
 auto test=[&](Node n,double angle){
   auto t=critical(f,n,angle);
   if(t.dist>=1e9)return;
   z.options++;
   if(t.dist<z.best.dist)z.best=t;
 };
 for(int i=0;i<angles;i++){
   double v=y[(i+angles-1)%angles],w=y[i],h=y[(i+1)%angles];
   if(!w){z.errors++;continue;}
   if((w<0)!=(h<0)){
     double l=dt*(i+.243),r=l+dt;
     for(int k=0;k<7;k++){
       double m=(l+r)*.5,a=cubicdet(dirCubic(f,m));
       if((a<0)==(w<0))l=m,w=a;
       else r=m,h=a;
     }
     double m=l+(r-l)*w/(w-h);
     auto n=node(dirCubic(f,m));
     if(!n.valid)z.errors++;
     else if(n.signature<0)z.saddles++;
     else z.extrema++;
   }else if((w<0)==(v<0)&&abs(w)<min(abs(v),abs(h))){
     double m=dt*(i+.243+.5*(v-h)/(v-2*w+h));
     auto n=node(dirCubic(f,m));
     test(n,m);
   }
 }
 if(diagnose){
   printf("saddles %d extrema %d errors %d targets %d distance %.6g at %.6g %.6g %.6g\n",z.saddles,z.extrema,z.errors,z.options,z.best.dist,z.best.x,z.best.y,z.best.theta);
 }
 return z;
}
void grid(int n){
 dir.clear();
 for(int i=0;i<n;i++){
   double t=pi*(i+.243)/n,u=cos(t),v=sin(t);dir.push_back({u*u,2*u*v,v*v});
 }
}
#ifndef SIGNED_NO_MAIN
struct Run{
 mt19937_64 g;
 int mode,angles,steps;
 double u(){return generate_canonical<double,53>(g);}
 double noise(){return 2*u()-1;}
 Quad start(){
   Quad a;for(double &x:a)x=noise();
   if(mode==0||mode==3){
     // Product of five distinct real forms. Keep the binary form well scaled.
     a[12]=1;
     double offset=u()*pi;
     for(int i=0;i<5;i++){
       double t=offset+(i+u())*pi/5.,x=cos(t),y=sin(t);
       a[13+i]=0;
       for(int j=i+1;j>=0;j--)a[12+j]=y*a[12+j]+(j?x*a[11+j]:0);
     }
     double top=0;for(int j=12;j<18;j++)top=max(top,abs(a[j]));
     for(int j=12;j<18;j++)a[j]/=top;
   }else if(mode==2){
     // Y-even hyperbolic seed near the canonical 9-oval family.
     double d=.3848*noise(),k=5-pow(10,-3*u()+.6);
     double x=noise()*1.5,y=noise()*1.5,z=noise()*1.5;
     double b=u()<.5?(x+y+z)*5:noise()*6;
     a={-d/2,0,-k*x*y*z/2,0,.5,0,k*(x*y+x*z+y*z)/6,b/12,0,0,0,-k*(x+y+z)/12,0,.25,0,-.5,0,k/20};
   }
   return a;
 }
 void run(){
   vector<Quad> seeds;
   for(;;){
     Quad a;
     if(scanf("%lf",&a[0])!=1)break;
     for(int i=1;i<18;i++)if(scanf("%lf",&a[i])!=1)exit(1);
     seeds.push_back(a);
   }
   struct Trial{Quad f;Score s;double fit;};
   vector<Trial> pop;
   int hits[12]={},total=0,directed=0,eligible=0,peak=0,record=0,errors=0;
   double best=-1e50;
   int threshold=12;
   double elapsed=clock();
   for(int it=0;it<steps;it++){
     Quad a;
     if(it<(int)seeds.size())a=seeds[it];
     else if(pop.empty()||u()<.075)a=start();
     else{
       const auto &p=pop[g()%pop.size()];
       a=p.f;
       if(p.s.options&&p.s.best.dist<1.5&&u()<.62){
         double scale=1.05+1.3*u();
         for(int j=0;j<18;j++)a[j]+=p.s.best.step[j]*scale;
         directed++;
       }else{
         double amp=pow(10,-3*u())*(mode==2?.25:1);
         int limit=(mode==3||u()<.35)?12:18;
         int fixed=g()%limit;
         double prob=u();
         for(int i=0;i<limit;i++)if(i==fixed||u()<prob)a[i]+=noise()*amp;
       }
     }
     auto s=scan(a,angles,steps==1);
     if(s.errors){errors++;continue;}
     if(s.options)eligible++;
     int n=s.excess();
     double bonus=s.options?min(.8,.15-.11*log10(max(1e-6,s.best.dist))):0;
     double fit=n+bonus;
     if(mode==3)fit+=s.saddles*.34;
     bool evaluate=steps==1||n>=threshold||s.saddles>=17||abs(n)>=16;
     if(evaluate){
       Trace tr;auto r=tr.count(a);total++;
       if(tr.bad){errors++;continue;}
       fit+=.38*r.loops-.5*r.rays;
       hits[r.loops]++;
       peak=max(peak,r.loops);
       if(r.loops>=9)threshold=14;
       if(steps==1||r.loops>=10||s.saddles>record||fit>best){
         bool important=steps==1||r.loops>=10||s.saddles>=17||r.loops>=9;
         if(important&&(r.loops>=10||s.saddles>record||fit>best)){
           printf("signed %d %d targets %d dist %.6g\n",s.saddles,s.extrema,s.options,s.best.dist);
           show(a,r,it);
         }
         record=max(record,s.saddles);best=max(best,fit);
         if(r.loops>=10)break;
       }
     }
     Trial trial{a,s,fit};
     if(pop.size()<72)pop.push_back(trial);
     else{
       int j=g()%pop.size();if(fit>=pop[j].fit||u()<.025)pop[j]=trial;
     }
   }
   printf("peak %d 8/9/10 %d %d %d high-saddles %d traces %d targets %d jumps %d errors %d cpu %.3f\n",peak,hits[8],hits[9],hits[10],record,total,eligible,directed,errors,(clock()-elapsed)/CLOCKS_PER_SEC);
 }
};
int main(int argc,char **argv){
 if(argc<4)return 1;
 int k=argc>4?atoi(argv[4]):144;
 if(k<32||k>1024)return 1;
 init();grid(k);
 Run r{mt19937_64(strtoull(argv[1],nullptr,10)),atoi(argv[3]),k,atoi(argv[2])};
 r.run();
}
#endif

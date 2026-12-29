// Project onto nodal strata, then smooth within genuine Hessians.
// See ../attempts/08-nodes.md for conventions, parameters and limitations.
#define SHIFT_NO_MAIN
#include "08-shift.cpp"
struct Point{double x,y,a;};
struct State{
 Quad f{};
 Point node[5]{};
 int count=0;
 double fit=-1e9;
};
struct Row{Quad a{};double b[5]={};};
double inner(const Quad &a,const Quad &b){
 double x=0;for(int i=0;i<18;i++)x+=a[i]*b[i];return x;
}
double w(int j){return j<3?1:(j<7?.7:(j<12?.32:.11));}
struct Stratum{
 Row q[18];
 int n=0;
 bool project(State &s,int zeros){
   // Orthogonalize the constraints in the coordinates a_j / w_j.
   for(int i=0;i<s.count;i++){
     auto [x,y,theta]=s.node[i];
     double u=cos(theta),v=sin(theta);
     auto p=q+n;
     for(int j=0;j<18;j++){
       Quad unit{};unit[j]=w(j);
       if(i<zeros){
         p[0].a[j]=jet(directional(unit,1,0,0),x,y).val;
         p[1].a[j]=jet(directional(unit,0,1,0),x,y).val;
         p[2].a[j]=jet(directional(unit,0,0,1),x,y).val;
         continue;
       }
       Jet g=jet(dirCubic(unit,theta),x,y);
       p[0].a[j]=jet(directional(unit,u,v,0),x,y).val;
       p[1].a[j]=jet(directional(unit,0,u,v),x,y).val;
       p[2].a[j]=g.x;p[3].a[j]=g.y;
     }
     if(i<zeros)p[0].b[i]=p[2].b[i]=1;
     else {p[0].b[i]=u;p[1].b[i]=v;}
     for(int k=0;k<(i<zeros?3:4);k++){
       Row &r=q[n];
       for(int l=0;l<n;l++){
         double d=inner(r.a,q[l].a);
         for(int j=0;j<18;j++)r.a[j]-=d*q[l].a[j];
         for(int j=0;j<=i;j++)r.b[j]-=d*q[l].b[j];
       }
       double z=sqrt(inner(r.a,r.a));
       if(!(z>1e-7))return false;
       for(auto &t:r.a)t/=z;
       for(auto &t:r.b)t/=z;
       n++;
     }
   }
   Quad a=s.f;
   for(int j=0;j<18;j++)a[j]/=w(j);
   for(int k=0;k<n;k++){
     double z=inner(a,q[k].a);
     for(int j=0;j<18;j++)a[j]-=z*q[k].a[j];
   }
   for(int j=0;j<18;j++)s.f[j]=a[j]*w(j);
   return true;
 }
 Quad smooth(const State &s,const double *h){
   Quad f=s.f;
   for(int k=0;k<n;k++){
     double z=0;for(int j=0;j<s.count;j++)z+=h[j]*q[k].b[j];
     for(int j=0;j<18;j++)f[j]+=z*q[k].a[j]*w(j);
   }
   return f;
 }
};
#ifndef NODES_NO_MAIN
struct Search{
 mt19937_64 g;
 int nodes,mode,steps,zeros;bool emit;
 double u(){return generate_canonical<double,53>(g);}
 double noise(){return 2*u()-1;}
 Point point(){return {noise(),noise(),pi*u()};}
 void run(){
   vector<State> seeds,pop;
   for(;;){
     Quad a;
     if(scanf("%lf",&a[0])!=1)break;
     for(int i=1;i<18;i++)if(scanf("%lf",&a[i])!=1)exit(1);
     Survey r(a);r.sample(72);
     sort(r.events,r.events+r.count,[](Event x,Event y){return abs(x.value)<abs(y.value);});
     for(int k=0;k<min(12,r.count);k++){
       State s;s.f=a;s.count=nodes;
       for(int j=0;j<nodes;j++){
         auto e=r.events[(k+j)%r.count];s.node[j]={e.x,e.y,e.angle};
       }
       seeds.push_back(s);
     }
   }
   int peak=0,nine=0,checks=0,real=0,isolated=0,invalid=0,printed=0,special=0;
   double best=-1e9;
   auto start=clock();
   for(int i=0;i<steps;i++){
     State s;
     if(i<(int)seeds.size())s=seeds[i];
     else if(pop.empty()||u()<.075){
       s.count=nodes;
       if(!seeds.empty()&&u()<.5)s=seeds[g()%seeds.size()];
       else{
         for(int j=0;j<18;j++)s.f[j]=noise();
         for(int j=0;j<nodes;j++)s.node[j]=point();
       }
     }else{
       s=pop[g()%pop.size()];
       double amp=pow(10,-3.5*u()),prob=u();
       int limit=u()<.4?12:18;
       for(int j=0;j<limit;j++)if(u()<prob)s.f[j]+=amp*noise();
       for(int j=0;j<nodes;j++){
         if(u()<.03)s.node[j]=point();
         if(u()<.52){
           s.node[j].x+=amp*noise();s.node[j].y+=amp*noise();
           s.node[j].a+=amp*noise();
         }
       }
     }
     if(zeros==3&&mode==3){
       s.node[0]={0,1,0};s.node[1]={0,-1,0};s.node[2]={.5,0,0};
     }
     Stratum str;
     if(!str.project(s,zeros)||!leading(s.f))continue;
     int local=0,inner=0;
     double h[5];
     bool ok=true;
     double delta=pow(10,-2.5-2*u());
     for(int j=0;j<nodes;j++){
       auto [x,y,theta]=s.node[j];
       if(j<zeros){
         Jet a=jet(directional(s.f,1,0,0),x,y),b=jet(directional(s.f,0,0,1),x,y);
         double A=a.x,B=a.y,C=b.x,D=b.y;
         double xx=2*(A*C-B*B),xy=A*D-B*C,yy=2*(B*D-C*C);
         if(xx<0&&xx*yy-xy*xy>1e-7)local++;
         else if(mode!=4)ok=false;
         h[j]=delta*(this->u()<.5?1:-1);
         continue;
       }
       double u=cos(theta),v=sin(theta);
       Jet a=jet(dirCubic(s.f,theta),x,y),b=jet(directional(s.f,-u*v,u*u-v*v,u*v),x,y);
       double L=jet(dirCubic(s.f,theta+pi/2),x,y).val;
       double xx=L*a.xx-2*b.x*b.x,yy=L*a.yy-2*b.y*b.y,xy=L*a.xy-2*b.x*b.y;
       double d=xx*yy-xy*xy;
       if(abs(L)<1e-5||abs(d)<1e-7)ok=false;
       if(d>0){local++;inner+=xx>0;}
       double sign=(d>0?(xx>0?-1:1):(this->u()<.04?1:-1));
       h[j]=sign*clamp(L,-1.,1.)*delta;
     }
     if(!ok)continue;
     real++;if(local==nodes)isolated++;
     Quad f=str.smooth(s,h);
     if(!leading(f))continue;
     Trace tr;auto r=tr.count(f);checks++;
     if(tr.bad||r.rays){invalid++;continue;}
     double fit=100*r.loops+local*(mode==1?120:4)-.04*r.depth;
     if(mode==2&&r.euler<r.loops)fit+=280;
     s.fit=fit;
     if(r.loops>=10||(r.loops>=9&&(fit>best||r.loops>peak)&&printed<6)||(local==nodes&&r.loops>special)){
       printf("nodes %d isolated %d inner %d delta %.6g\n",nodes,local,inner,delta);
       show(f,r,i);printed++;
       if(emit&&r.loops>=8&&local==nodes&&zeros==3){
         printf("base");
         for(double z:s.f)printf(" %.17g",z);
         for(int j=0;j<3;j++)printf(" %.17g %.17g",s.node[j].x,s.node[j].y);
         printf("\n");
         if(nodes==5){
           printf("sites");
           for(int j=0;j<5;j++){
             auto p=s.node[j];printf(" %.17g %.17g",p.x,p.y);
             if(j>=3)printf(" %.17g",tan(p.a));
           }
           printf("\n");
         }
       }
     }
     if(local==nodes)special=max(special,r.loops);
     if(r.loops>=9)nine++;
     if(r.loops>=10)break;
     peak=max(peak,r.loops);best=max(best,fit);
     if(pop.size()<88)pop.push_back(s);
     else{
       int j=g()%pop.size();if(s.fit>=pop[j].fit||u()<.026)pop[j]=s;
     }
   }
   printf("peak %d all-isolated %d nine %d projected %d isolated %d traces %d errors %d cpu %.3f\n",peak,special,nine,real,isolated,checks,invalid,double(clock()-start)/CLOCKS_PER_SEC);
 }
};
int main(int argc,char **argv){
 if(argc<5)return 1;
 int count=atoi(argv[3]);int zero=argc>5?atoi(argv[5]):0;
 if(count<1||count>5||zero<0||zero>count||4*count-zero>17)return 1;
 init();
 Search s{mt19937_64(strtoull(argv[1],nullptr,10)),count,atoi(argv[4]),atoi(argv[2]),zero,argc>6};
 s.run();
}
#endif

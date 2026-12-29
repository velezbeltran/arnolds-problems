// Search near three isolated real singularities of the Hessian on x=0.
// Compile 08-triplet.cpp alone. Arguments: seed, steps, perturbation size.
#define HESSIAN_NO_MAIN
#include "08-general.cpp"
using Param=array<double,6>;
Quad make(const Param &a,double t){
 auto [u,p,q,c0,c1,d]=a;
 // F=x A(y)+x³ B(y)+x⁴ C(y)+x⁵ d+t(x²+y²)
 // A'=(y²-1)(y-u), B=-(y-p)(y-q), C=c0+c1*y.
 return {t,u,t, 0,-.5,0,-p*q, 0,-u/3,0,p+q,c0, 0,.25,0,-1,c1,d};
}
int main(int argc,char **argv){
 init();mt19937_64 g(argc>1?atoi(argv[1]):513);
 int steps=argc>2?atoi(argv[2]):20000;
 double t=argc>3?atof(argv[3]):.001;
 auto uniform=[&](){return generate_canonical<double,53>(g);};
 auto noise=[&](){return uniform()*2-1;};
 struct Trial{Param a;Result r;};
 vector<Trial> pop;
 Result best;
 int hist[13]={};
 for(int i=0;i<steps;i++){
   Param a;
   double u=.95*noise();
   a={u,u-(1+u)*uniform(),u+(1-u)*uniform(),noise(),noise(),uniform()};
   if(!pop.empty()&&uniform()<.78){
     a=pop[g()%pop.size()].a;
     double scale=pow(10,-2.5*uniform());
     for(double &x:a)if(uniform()<.5)x+=noise()*scale;
     if(!(a[1]>-1&&a[1]<a[0]&&a[0]<a[2]&&a[2]<1))continue;
   }
   auto f=make(a,t);Trace tr;auto r=tr.count(f);
   if(tr.bad){hist[12]++;continue;}
   hist[r.loops]++;
   if(r.fit>best.fit){show(f,r,i);best=r;}
   if(pop.size()<100)pop.push_back({a,r});
   else{
     int j=g()%pop.size();
     if(r.fit>=pop[j].r.fit||uniform()<.025)pop[j]={a,r};
   }
   if(i%25000==24999)pop.clear();
 }
 for(int i=0;i<13;i++)printf("hist %d %d\n",i,hist[i]);
}

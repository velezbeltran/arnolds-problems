// Optimize over additive definite Hessian shifts. Search, not certification.
// See ../attempts/08-signed.md.
#define SIGNED_NO_MAIN
#include "08-signed.cpp"
// Restrict to negative leading determinant, via univariate Bernstein subdivision.
bool negative(double *p,int depth=0){
 if(p[0]>=0||p[6]>=0)return false;
 if(*max_element(p,p+7)<0)return true;
 if(depth>=18)return false;
 double a[7],b[7];copy(p,p+7,b);
 for(int i=6;i>=0;i--){
   a[6-i]=b[0];for(int j=0;j<i;j++)b[j]=(b[j]+b[j+1])*.5;
 }
 return negative(a,depth+1)&&negative(b,depth+1);
}
bool leading(const Quad &f){
 P h=hessian(f);
 for(int w:{1,3}){
   double p[7]={};
   for(auto a:mapping[w])if(a.j<7)p[a.j]+=h.c[a.i/7][a.i%7]*a.x;
   if(!negative(p))return false;
 }
 return true;
}
// Find simple real quartic roots by bracketing between critical points.
int quartic(double *p,double *r){
 if(abs(p[4])<1e-16)return 0;
 double b=p[3]/(4*p[4]),c=p[2]/(6*p[4]),d=p[1]/(4*p[4]);
 double h=c-b*b,k=(d-3*b*c+2*b*b*b)/2;
 double delta=k*k+h*h*h;
 double v[5],limit=2;
 for(int j=0;j<4;j++)limit=max(limit,2*pow(abs(p[j]/p[4]),1./(4-j)));
 int m=0;
 v[m++]=-limit;
 if(delta>=0){
   double q=cbrt(-k-copysign(sqrt(delta),k));
   v[m++]=(q?q-h/q:0)-b;
 }else{
   double u=sqrt(-h),a=acos(clamp(-k/(u*u*u),-1.,1.))/3;
   double x=u*cos(a),y=sqrt(3.)*u*sin(a);
   v[m++]=-x-y-b;v[m++]=-x+y-b;v[m++]=2*x-b;
 }
 v[m++]=limit;
 auto val=[&](double x){return (((p[4]*x+p[3])*x+p[2])*x+p[1])*x+p[0];};
 int n=0;
 for(int i=1;i<m;i++){
   double l=v[i-1],u=v[i],a=val(l),b=val(u);
   if(a*b>0)continue;
   for(int j=0;j<23;j++){
     double x=.5*(l+u),q=val(x);
     if(q*a<=0)u=x;else l=x,a=q;
   }
   r[n++]=(l+u)/2;
 }
 return n;
}
template<class Action> void spatial(Cubic t,Action call){
     // Spatial critical points of G. Eliminate x between two quadratics.
     double a=3*t.a,b[]={2*t.e,2*t.b},c[]={t.h,t.f,t.c};
     double d=t.b,e[]={t.f,2*t.c},g[]={t.i,2*t.g,3*t.d};
     if(abs(a)<abs(d)){swap(a,d);swap(b,e);swap(c,g);}
     for(int i=0;i<2;i++)e[i]=a*e[i]-d*b[i];
     for(int i=0;i<3;i++)g[i]=a*g[i]-d*c[i];
     double poly[5]={},roots[4];
     for(int i=0;i<3;i++)for(int j=0;j<3;j++)poly[i+j]+=a*g[i]*g[j];
     for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<3;k++)
       poly[i+j+k]+=e[i]*(c[k]*e[j]-b[j]*g[k]);
     int nr=quartic(poly,roots);
     for(int k=0;k<nr;k++){
       double y=roots[k],x=-((g[2]*y+g[1])*y+g[0])/(e[1]*y+e[0]);
       call(x,y);
     }
}
struct Event{
 double x,y,angle,value;
 int jump;
 bool definite;
};
struct Survey{
 Event events[40];int count=0;
 const Quad &f;
 double anisotropy,axis;
 Survey(const Quad &a,double rho=0,double phi=0):f(a),anisotropy(rho),axis(phi){}
 Quad shifted(double t)const{
   Quad r=f;
   r[0]+=.5*t*(1-anisotropy*cos(2*axis));
   r[1]+=t*anisotropy*sin(2*axis);
   r[2]+=.5*t*(1+anisotropy*cos(2*axis));
   return r;
 }
 void descend(double x,double y,double angle){
   for(int it=0;it<14;it++){
     double u=cos(angle),v=sin(angle),a=u*u,b=2*u*v,c=v*v;
     Jet j=jet(directional(f,a,b,c),x,y);
     Jet t=jet(directional(f,-b,2*(a-c),b),x,y);
     double tt=2*jet(directional(f,c-a,-2*b,a-c),x,y).val;
     double w=1,r=0,q=0;
     if(anisotropy){
       w+=anisotropy*cos(2*(angle-axis));
       r=-2*anisotropy*sin(2*(angle-axis))/w;
       q=4*(1-w)/w;
     }
     // w times Hessian of G/w in affine coordinates (x,y,angle).
     Sym h{j.xx,j.yy,tt-2*r*t.val+j.val*(2*r*r-q),j.xy,t.x-r*j.x,t.y-r*j.y};
     double d=h.det();
     if(abs(d)<1e-14)return;
     Vec step=h.adj()*Vec{j.x,j.y,t.val-r*j.val};
     for(double &z:step)z/=d;
     if(!(abs(step[2])<3&&max(abs(x),abs(y))<1e6))return;
     if(abs(step[0])+abs(step[1])+abs(step[2])<1e-8){
       double z=-j.val/w;
       for(int i=0;i<count;i++){
         const auto &e=events[i];
         if(abs(e.x-x)+abs(e.y-y)<1e-6&&abs(sin(e.angle-angle))<1e-6)return;
       }
       if(count<40)events[count++]={x,y,angle,z,d>0?1:-1,h.x*d>0 && h.x*h.y>h.r*h.r};
       return;
     }
     x-=step[0];y-=step[1];angle-=step[2];
   }
 }
 void sample(int n){
   for(int index=0;index<n;index++){
     double angle=(index+.279)*pi/n;
     auto t=dirCubic(f,angle);
     spatial(t,[&](double x,double y){descend(x,y,angle);});
   }
   sort(events,events+count,[](const Event &a,const Event &b){return a.value<b.value;});
 }
 void describe()const{
   int m=1;
   printf("events %d\n",count);
   for(int i=0;i<count;i++){
     auto e=events[i];
     m+=e.jump;
     double t=i+1<count?(e.value+events[i+1].value)/2:e.value+1;
     Trace tr;auto z=tr.count(shifted(t));
     printf("%.9g at %.5g %.5g %.6g jump %+d definite %d m %d loops %d\n",e.value,e.x,e.y,e.angle,e.jump,int(e.definite),m,tr.bad?-1:z.loops);
   }
 }
};
#ifndef SHIFT_NO_MAIN
struct Item{
 Quad f{},step{};
 double fit=-1e9,rho=0,axis=0;
 Event events[33];int count=0;
};
// A directed mutation from linearized critical-value inequalities.
// Positive/negative margins for all other critical levels protect prior jumps.
struct Proposal{
 Quad step{};
 int wanted=0;
 double cost=1e20;
};
Proposal constrained(Survey &s,bool includeSaddle,bool fixTop){
 Proposal out;
 int n=s.count;
 double margins[32];
 Quad rows[32];
 auto weight=[&](int j){return j<7?1.:(j<12?.5:(fixTop?0.:.06));};
 auto dot=[](const Quad&a,const Quad&b){
   double v=0;
   for(int j=0;j<18;j++)v+=a[j]*b[j];
   return v;
 };
 for(int i=0;i<n;i++){
   const Event &e=s.events[i];
   double w=1+s.anisotropy*cos(2*(e.angle-s.axis));
   for(int j=0;j<18;j++){
     Quad a{};a[j]=1;
     double d=jet(dirCubic(a,e.angle),e.x,e.y).val / w;
     rows[i][j]=(e.value>0?d:-d)*weight(j);
   }
   double norm=sqrt(dot(rows[i],rows[i]));
   margins[i]=abs(e.value)/norm;
   for(double &x:rows[i])x/=norm;
 }
 for(int i=0;i<n;i++){
   const auto &e=s.events[i];
   if((e.jump*e.value<0)!=e.definite || margins[i]>1.5 || margins[i]<1e-8)continue;
   if(!includeSaddle&&!e.definite){
     auto f=s.shifted(e.value);
     double v=jet(dirCubic(f,e.angle+pi/2),e.x,e.y).val;
     if(v*e.jump<=0)continue;
   }
   out.wanted++;
   Quad d{};
   for(int k=0;k<10;k++){
     double gap=1.1*margins[i]-dot(rows[i],d);
     if(gap>0)for(int l=0;l<18;l++)d[l]+=gap*rows[i][l];
     for(int j=0;j<n;j++)if(j!=i){
       double excess=dot(rows[j],d)-.77*margins[j];
       if(excess>0)for(int l=0;l<18;l++)d[l]-=excess*rows[j][l];
     }
   }
   double cost=sqrt(dot(d,d));
   if(dot(rows[i],d)<margins[i])cost*=10;
   if(cost<out.cost){
     out.cost=cost;
     for(int j=0;j<18;j++)out.step[j]=d[j]*weight(j);
   }
 }
 return out;
}
struct Sweep{
 mt19937_64 g;
 int mode,n;
 double u(){return generate_canonical<double,53>(g);}
 double noise(){return 2*u()-1;}
 void run(int steps){
   vector<Quad> seeds;
   for(;;){
     Quad a;
     if(scanf("%lf",&a[0])!=1)break;
     for(int i=1;i<18;i++)if(scanf("%lf",&a[i])!=1)exit(1);
     seeds.push_back(a);
   }
   vector<Item> pop;
   int checked=0,curves=0,peak=0,nested=0,high=0,ev=0,pred=0,jumps=0,invalid=0;
   double best=-1e9; int printed=0,wanted=0;
   auto start=clock();
   for(int i=0;i<steps;i++){
     Quad a;
     Item p;
     double rho=0,axis=0;
     if(i<(int)seeds.size())a=seeds[i];
     else if(!pop.empty()&&u()<.94){
       p=pop[g()%pop.size()];
       a=p.f;rho=p.rho;axis=p.axis;
       if(mode%2&&u()<.18){
         rho=.92*u();axis=u()*pi;
       }
       if(p.step!=Quad{}&&u()<(mode>=8?.57:.3)){
         jumps++;
         double scale=mode>=8?.2+1.15*u():1.02+1.2*u();
         for(int j=0;j<18;j++)a[j]+=p.step[j]*scale;
       }else{
         int m=u()<.6?12:18,forced=g()%m;
         double scale=pow(10,-3*u()),prob=u();
         for(int j=0;j<m;j++)if(j==forced||u()<prob)a[j]+=scale*noise();
       }
     }else{
       for(double &x:a)x=noise();
       if(u()<.7){
         // Hyperbolic binary quintic from perturbed real lines.
         double phi=u()*pi;a[12]=1;
         for(int k=0;k<5;k++){
           double t=phi+(k+u())*pi/5,x=cos(t),y=sin(t);
           a[13+k]=0;
           for(int j=k+1;j>=0;j--)a[12+j]=y*a[12+j]+(j?x*a[11+j]:0);
         }
         double scale=0;for(int j=12;j<18;j++)scale=max(scale,abs(a[j]));
         for(int j=12;j<18;j++)a[j]/=scale;
       }
     }
     if(!leading(a))continue;
     checked++;
     Survey s(a,rho,axis);
     for(int j=0;j<p.count;j++)s.descend(p.events[j].x,p.events[j].y,p.events[j].angle);
     s.sample(n);
     if(steps==1){s.describe();return;}
     if(s.count<2||s.count>32)continue;
     int sum=0;for(int j=0;j<s.count;j++)sum+=s.events[j].jump;
     // Cumulative signed estimates indexed from the lower end.
     double quality=-1e9,t=0;
     bool target=false;
     int m=1,idx=-1,est=0;
     for(int j=0;j<s.count-1;j++){
       auto l=s.events[j].value,r=s.events[j+1].value;
       m+=s.events[j].jump;
       if(r-l<1e-8)continue;
       double v=l+(r-l)*.5;
       double dist=abs(v)/(1+abs(v)),gap=(r-l)/(1+abs(l)+abs(r));
       double wt=m-.21*dist+.18*gap;
       if(l<=0&&r>=0)wt+=.13;
       bool hole=(s.events[j].definite&&s.events[j].jump<0)||
                 (s.events[j+1].definite&&s.events[j+1].jump>0);
       if(mode>=4&&hole&&(mode<6||abs(v)<30))wt+=100;
       if(wt>quality){target=hole;quality=wt;t=v;est=m;idx=j;}
     }
     if(idx<0)continue;
     if(abs(t)>100&&s.events[idx+1].value-s.events[idx].value>.002)t=clamp(0.,s.events[idx].value+.001,s.events[idx+1].value-.001);
     if(mode>=8)t=0;
     if(mode<8&&est-min(0,sum)<6&&pop.size()>=64&&s.count<14&&!target)continue;
     if(abs(t)>30)t=0;
     Quad f=s.shifted(t);
     Trace tr;auto r=tr.count(f);curves++;
     if(tr.bad||r.rays){invalid++;continue;}
     if(r.loops>=9)high++;
     int effective=s.count-abs(sum);
     double fit=100*r.loops+effective*(mode>=2?35:11)-.03*r.depth;
     if(mode>=4)fit=100*r.loops+effective*6-.02*r.depth+((target&&abs(2*t)<60)?1200:0);
     bool foundHole=r.loops-r.euler>=2;
     if(mode>=6)fit=100*r.loops+effective*4-.02*r.depth+(foundHole?1200:0);
     if(est>=10)pred++;
     Item it;
     it.f=f;it.rho=rho;it.axis=axis;it.count=s.count;
     for(int j=0;j<s.count;j++){
       it.events[j]=s.events[j];
       it.events[j].value-=t;
     }
     // Reverse a nearby death/birth pair by first-order prediction.
     int index=-1;
     double nearest=1e9;
     for(int j=0;j<s.count-1;j++)if(it.events[j].jump<0&&it.events[j+1].jump>0){
       double cost=max(abs(it.events[j].value),abs(it.events[j+1].value));
       if(cost<nearest){nearest=cost;index=j;}
     }
     if(index>=0&&nearest<3){
       Event l=it.events[index],h=it.events[index+1];
       auto delta=[&](Quad q,const Event &e){
         return jet(dirCubic(q,e.angle),e.x,e.y).val/(1+rho*cos(2*(e.angle-axis)));
       };
       double mag=0;
       for(int j=0;j<18;j++){
         Quad q{};q[j]=1;
         double z=delta(q,h)-delta(q,l);
         double w=j<7?1:(j<12?.36:.01);
         it.step[j]=w*z;mag+=w*z*z;
       }
       if(mag>1e-9)for(auto &z:it.step)z*=(h.value-l.value)/mag;
       else it.step={};
       fit+=min(15.,6-2*log10(max(nearest,1e-6)));
     }
     if(mode>=8){
       auto m=constrained(s,mode>=10,u()<.4);
       it.step=m.step;
       target=m.wanted;
       fit=100*r.loops+.8*effective-.02*r.depth+
           (target?(180+min(50.,-8*log10(m.cost))):0.);
     }
     it.fit=fit;
     if(r.loops>=10||(mode>=8&&target&&r.loops>wanted)||(foundHole&&r.loops>nested)||(mode>=4&&fit>best&&target&&r.loops>=7&&printed<10)||(r.loops>=9&&(r.loops>peak||(fit>best&&printed<6)))||effective>max(17,ev)){
       printed++;
       printf("events %d sum %d predicted %d rho %.7g axis %.7g hole %d\n",s.count,sum,est,rho,axis,int(target));
       show(f,r,i);
     }
     if(mode>=8&&target)wanted=max(wanted,r.loops);
     if(foundHole)nested=max(nested,r.loops);
     best=max(best,fit);ev=max(ev,effective);peak=max(peak,r.loops);
     if(r.loops>=10)break;
     if(pop.size()<64)pop.push_back(it);
     else{
       int j=g()%pop.size();if(fit>=pop[j].fit||u()<.018)pop[j]=it;
     }
   }
   printf("peak %d target %d nested %d nine %d estimated10 %d balanced-events %d leading %d traces %d invalid %d jumps %d cpu %.3f\n",peak,wanted,nested,high,pred,ev,checked,curves,invalid,jumps,double(clock()-start)/CLOCKS_PER_SEC);
 }
};
int main(int argc,char **argv){
 if(argc<4)return 1;
 init();Sweep s{mt19937_64(strtoull(argv[1],nullptr,10)),atoi(argv[3]),argc>4?atoi(argv[4]):12};
 s.run(atoi(argv[2]));
}
#endif

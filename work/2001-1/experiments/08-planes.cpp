// Many quadratic translations per higher-degree part.
// Approximate singular directional branches on an angular mesh.
// Compile this translation unit alone. See ../attempts/08-signed.md.
#define SHIFT_NO_MAIN
#include "08-shift.cpp"
struct Angle{
 double a,b,c;
};
struct Vertex{
 double x,y,r,q,v;
 int weight;
 int left=-1,right=-1;
};
struct Range{
 int val=0;
 double shift=0,width=0;
};
struct Net{
 Vertex verts[2048];
 int n=0;
 void join(int l,int m,int r,int t){
   // Nearest continuation with the same type of critical point.
   for(int k=0;k<4;k++){
     double best=1.7;
     int p=-1,q=-1;
     for(int i=l;i<m;i++)for(int j=r;j<t;j++){
       auto &a=verts[i],&b=verts[j];
       if(a.right!=-1||b.left!=-1||a.weight!=b.weight)continue;
       double dx=a.x-b.x,dy=a.y-b.y;
       double z=(dx*dx+dy*dy)/(.1+a.x*a.x+a.y*a.y+b.x*b.x+b.y*b.y);
       if(z<best){best=z;p=i;q=j;}
     }
     if(p<0)break;
     verts[p].right=q;verts[q].left=p;
   }
 }
 explicit Net(const Quad &f,const vector<Angle> &grid){
   int last=0,first=0;
   for(auto g:grid){
     int start=n;
     auto t=directional(f,g.a,g.b,g.c);
     spatial(t,[&](double x,double y){
       // Correct the recovered affine point before computing its level.
       for(int k=0;k<4;k++){
         auto j=jet(t,x,y);
         double det=j.xx*j.yy-j.xy*j.xy;
         if(abs(det)<1e-13)return;
         if(abs(j.x)+abs(j.y)<1e-7*(1+x*x+y*y)){
           if(isfinite(j.val))verts[n++]={x,y,g.a-g.c,g.b,-j.val,det<0?1:-1};
           return;
         }
         x-=(j.yy*j.x-j.xy*j.y)/det;
         y-=(j.xx*j.y-j.xy*j.x)/det;
       }
     });
     if(!start)first=n;
     if(start)join(last,start,start,n);
     last=start;
   }
   if(first!=n)join(last,n,0,first);
 }
 Range sweep(double b,double c)const{
   // t(v)=-G(v)-b cos(2θ)-c sin(2θ).
   double h[2048];
   for(int i=0;i<n;i++)h[i]=verts[i].v-b*verts[i].r-c*verts[i].q;
   pair<double,int> cuts[2048];int m=0;
   for(int i=0;i<n;i++){
     int jump=0;
     for(int j:{verts[i].left,verts[i].right})if(j>=0)jump+=h[i]<h[j]?1:-1;
     if(jump)cuts[m++]={h[i],jump*verts[i].weight};
   }
   sort(cuts,cuts+m);
   Range peak;
   int s=0;
   for(int i=0;i+1<m;i++){
     s+=cuts[i].second;
     double l=cuts[i].first,r=cuts[i+1].first;
     double a=(l+r)/2,w=(r-l)/(1+abs(l)+abs(r));
     if(abs(a)>30||r-l<1e-8)continue;
     if(s>peak.val||(s==peak.val&&w>peak.width))peak={s,a,w};
   }
   return peak;
 }
};
struct Planes{
 mt19937_64 g;
 int steps,angles,lines,mode;
 double u(){return generate_canonical<double,53>(g);}
 double noise(){return 2*u()-1;}
 void run(){
   vector<Quad> seeds;
   for(;;){
     Quad q;
     if(scanf("%lf",&q[0])!=1)break;
     for(int i=1;i<18;i++)if(scanf("%lf",&q[i])!=1)exit(1);
     seeds.push_back(q);
   }
   vector<Angle> grid;
   for(int k=0;k<angles;k++){
     double theta=(k+.385)*pi/angles,a=cos(theta),b=sin(theta);
     grid.push_back({a*a,2*a*b,b*b});
   }
   struct Member{Quad q;double fit;};
   vector<Member> pop;
   int peak=0,checks=0,scans=0,high=0,promising=0,bad=0,prints=0;
   double best=-1e20;
   auto start=clock();
   for(int k=0;k<steps;k++){
     Quad q;
     if(k<(int)seeds.size())q=seeds[k];
     else if(pop.empty()||u()<.08){
       if(!seeds.empty()&&u()<.8)q=seeds[g()%seeds.size()];
       else for(double &x:q)x=noise();
     }else{
       q=pop[g()%pop.size()].q;
       double scale=pow(10,-3.5*u()),prob=u();
       int limit=u()<.5?12:18;
       int j=3+g()%(limit-3);
       for(int i=3;i<limit;i++)if(i==j||u()<prob)q[i]+=scale*noise();
     }
     if(!leading(q))continue;
     Net net(q,grid);
     double b=0,c=0,score=-1e50;
     Range peakRange{};
     int top=0;
     for(int i=0;i<lines;i++){
       double delta=pow(10,-3.3*u()+.4);
       double x=i?noise()*delta:0,y=i?noise()*delta:0;
       if(i>3&&u()<.55)x+=b,y+=c;
       auto s=net.sweep(x,y);scans++;
       if(s.val>=18)top++;
       double weight=s.val+.1*log10(1e-5+s.width);
       if(mode%2)weight+=.4*noise();
       if(weight>score)score=weight,peakRange=s,b=x,c=y;
     }
     Quad a=q;
     a[0]+=(peakRange.shift-b)/2;a[1]+=c;a[2]+=(peakRange.shift+b)/2;
     Trace tr;auto r=tr.count(a);checks++;
     if(tr.bad||r.rays){bad++;continue;}
     if(r.loops==9)high++;
     if(peakRange.val>=18)promising++;
     double fit=100*r.loops+(mode>=2?18:3)*min(22,peakRange.val)+.3*top-.15*r.depth;
     if(steps==1||r.loops>=10||(r.loops>=9&&(r.loops>peak||(fit>best&&prints<6)))){
       printf("grid %d hits %d shift %.8g %.8g %.8g\n",peakRange.val,top,peakRange.shift,b,c);
       show(a,r,k);prints++;
     }
     best=max(best,fit);peak=max(peak,r.loops);
     if(r.loops>=10)break;
     if(pop.size()<64)pop.push_back({a,fit});
     else{
       int j=g()%pop.size();if(fit>=pop[j].fit||u()<.03)pop[j]={a,fit};
     }
   }
   printf("peak %d nine %d scans %d traces %d grid18 %d bad %d cpu %.3f\n",peak,high,scans,checks,promising,bad,double(clock()-start)/CLOCKS_PER_SEC);
 }
};
int main(int argc,char **argv){
 if(argc<6)return 1;
 init();Planes p{mt19937_64(strtoull(argv[1],nullptr,10)),atoi(argv[2]),atoi(argv[3]),atoi(argv[4]),atoi(argv[5])};
 if(p.angles<8||p.angles>512||p.lines<1)return 1;
 p.run();
}

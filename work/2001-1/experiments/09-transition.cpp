// Numerical candidates near a double real root of q; never a certificate.
// Uses only score() of slot 08 with its definitions and supporting routines.
// c++ -std=c++17 -O3 09-transition.cpp -o transition; ./transition 19213 100000 -1
#define main slot08_main
#include "08-even.cpp"
#undef main
static constexpr double D0=0.38490017945975051;
int main(int argc,char** argv){
 for(int i=0;i<=12;i++){binom[i][0]=binom[i][i]=1;for(int j=1;j<i;j++)binom[i][j]=binom[i-1][j]+binom[i-1][j-1];}
 mt19937_64 rng(argc>=2?atoi(argv[1]):19213);
 int budget=argc>=3?atoi(argv[2]):10000;
 int s=argc>=4?atoi(argv[3]):-1;
 auto rand01=[&](){return generate_canonical<double,53>(rng);};
 auto r=[&](){return 2*rand01()-1;};
 struct State{Params p;double fitness;};
 double best=-1; vector<State> pop;
 int freq[8][8]={};
 for(int j=0;j<budget;j++){
    if(j%30000==0)pop.clear();
    Params p={D0+pow(10,-3-5*rand01()),{.5774+r(),.5774+r(),.5774+2*r()},5*r(),3*r(),s};
    if(!pop.empty()&&rand01()<.86){
       p=pop[rng()%pop.size()].p;
       double dr=pow(10,-4*rand01()),prob=.2+.7*rand01();
       for(double &z:p.z)if(rand01()<prob)z+=dr*r();
       if(rand01()<prob)p.b+=4*dr*r();
       if(rand01()<prob)p.logk+=2*dr*r();
       if(rand01()<prob)p.d=D0+pow(10,-2-6*rand01());
    }
    if(rand01()<.20&&s==-1)p.logk=log(5-pow(10,-5*rand01()));
    if(rand01()<.20&&s==-1)p.b=5*(p.z[0]+p.z[1]+p.z[2])+sqrt(abs(5-exp(p.logk)))*r();
    double P=-s*exp(p.logk);
    for(double z:p.z)P*=1/sqrt(3.)-z;
    if(P*s>=0||P*(sqrt(3.)+p.b)<=0)continue;
    mode=2;Result post=score(p);if(post.loops<0)continue;
    Params before=p;before.d=2*D0-p.d; mode=0;Result pre=score(before);
    if(pre.loops<0)continue;
    freq[pre.loops][post.loops]++;
    double fitness=post.fitness+0.7*pre.fitness+10*(post.loops>pre.loops);
    if(fitness>best||post.loops>=4){
       best=fitness;display(before,pre,j);display(p,post,j);
       if(post.loops>=4)break;
    }
    if(pop.size()<120)pop.push_back({p,fitness});
    else {
       int i=rng()%pop.size();
       if(pop[i].fitness<fitness||rand01()<.01)pop[i]={p,fitness};
    }
 }
 for(int i=0;i<=6;i++)for(int j=0;j<=6;j++)if(freq[i][j])printf("%d -> %d: %d\n",i,j,freq[i][j]);
}

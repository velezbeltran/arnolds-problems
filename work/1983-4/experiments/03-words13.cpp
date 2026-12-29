// Necessary old crossing words at thirteen intrusions. See 03-thirteen36.md.
// c++ -std=c++17 -O3 03-words13.cpp -o /tmp/words03
// Commute disjoint blocks into lexicographic order. The memoization
// and output recursion are adapted from reviewer 01.
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstring>
#include <cassert>
#include <numeric>
using namespace std;
using P=array<int,18>;
struct Q{unsigned long long a,b;}; Q M[1<<22]; long long visits; P goal,rankg;

#ifdef CHAIN
constexpr int length=46;
#else
constexpr int length=45;
#endif
int f0;int path[length];
bool dfs(P p,int d,int lo=0){
 if(!d)return p==goal;
 unsigned long long a0=lo,b0=0;
 for(int h=0;h<9;h++){a0=a0*21+p[h];b0=b0*21+p[h+9];}
 unsigned long long code=(a0*0x5bd1e994595645abULL)^(b0*0x9e3779b97f4a7c15ULL);
 unsigned key=(code^(code>>27))&((1<<22)-1);
 if(M[key].a==a0 && M[key].b==b0)return false;
 visits++; int r=1;
 for(int i=lo;i<16;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[length-d]=i+2;if(dfs(q,d-1,max(0,i-2)))r=2;
 }
 if(r==1)M[key]={a0,b0};return r-1;
}

void out(P p,int d,int lo,int x,int t,int e,int m,int y){
 if(!d){printf("%d %d %d %d %d %d ",x,t,e,m,y,f0);for(int v:path)printf("%d ",v);puts("");return;}
 for(int i=lo;i<16;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[length-d]=i+2;if(dfs(q,d-1,max(0,i-2)))out(q,d-1,max(0,i-2),x,t,e,m,y);
 }
}
void sw(P&p,int i){swap(p[i-1],p[i]);}

int main(){
#ifdef CHAIN
 P p;iota(p.begin(),p.end(),0);goal=p;reverse(goal.begin(),goal.end());
 for(int i:{14,15,16,10})sw(p,i);
 for(int i:{16,12})sw(goal,i);
 for(int i=1;i<18;i+=2)sw(p,i);
 for(int i=0;i<18;i++)rankg[goal[i]]=i;
 if(dfs(p,length))out(p,length,0,0,0,0,0,1);
#else
 int t,x,e,y,m;
 while(scanf("%d%d%d%d%d%d",&t,&x,&f0,&e,&y,&m)==6){
  int S[]={0,x,-2,x-2*e,t,t+f0,t-2*f0};
  int used[2]={};bool skip=false;
  ::P p;iota(p.begin(),p.end(),0);goal=p;reverse(goal.begin(),goal.end());
  for(int j=0;j<7;j++){
    int w=2*((S[j]-y+18)%9),b=m>>j&1;
    assert(w>=2 && w<=16);
    int mask=(3<<w);
    if(j<2)mask|=(3<<(w-(j?e:1)));
    if(mask&used[b])skip=true;
    used[b]|=mask;
    if(j<2)sw(b?goal:p,b?18-w+(j?e:1):w-(j?e:1));
    sw(b?goal:p,b?18-w:w);
  }
  if(skip)continue;
  assert((m&3)==2);
  for(int i=1;i<18;i+=2)sw(p,i);
  for(int i=0;i<18;i++)rankg[goal[i]]=i;
  memset(M,0,sizeof(M));visits=0;
  if(dfs(p,45))out(p,45,0,x,t,e,m,y);
  fprintf(stderr,"t%d x%d %lld\n",t,x,visits);
 }
#endif
}

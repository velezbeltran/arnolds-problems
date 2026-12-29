// Necessary old words at ten intrusions, 40 lines. See 02-ten40.md.
// Adapted by reviewers 02 and 03 from 03-words.cpp, using reviewer 01’s
// lexicographic commutation and memoized recurrence.
#include <algorithm>
#include <array>
#include <cstdio>
#include <set>
#include <map>
#include <cstdlib>
#include <numeric>
using namespace std;
using P=array<unsigned char,20>;
P goal,rankg;

map<pair<P,int>,int> memo;

int path[58];
struct Mem{P p;unsigned char lo=100;};
Mem cache[1<<22];long long calls;

bool dfs(P p,int d,int lo=0){
 if(!d)return p==goal;

 if(++calls>1500000000){fprintf(stderr,"too many calls\n");exit(2);}
 unsigned h=0;for(auto c:p)h=h*53+c;
 auto &t=cache[(h>>10)];
 if(t.lo<=lo&&t.p==p)return false;
 auto it=memo.find({p,lo});if(it!=memo.end())return true;
 int r=1;

 for(int i=lo;i<18;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;

  if(rankg[a]%2==0){bool ok=false;for(int j=0;j<i;j++)ok|=rankg[p[j]]>rankg[a];if(!ok)continue;}
  if(rankg[f]%2==1){bool ok=false;for(int j=i+4;j<20;j++)ok|=rankg[p[j]]<rankg[f];if(!ok)continue;}
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[58-d]=i+2;if(dfs(q,d-1,max(0,i-2)))r=2;
 }
 if(r==2)memo[{p,lo}]=2;else t={(p),(unsigned char)lo};return r-1;
}

void out(P p,int d,int lo,int x,int t,int e,int m,int y){
 if(!d){printf("%d %d %d %d %d ",x,t,e,m,y);for(int v:path)printf("%d ",v);puts("");return;}
 for(int i=lo;i<18;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;

  if(rankg[a]%2==0){bool ok=false;for(int j=0;j<i;j++)ok|=rankg[p[j]]>rankg[a];if(!ok)continue;}
  if(rankg[f]%2==1){bool ok=false;for(int j=i+4;j<20;j++)ok|=rankg[p[j]]<rankg[f];if(!ok)continue;}
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[58-d]=i+2;if(dfs(q,d-1,max(0,i-2)))out(q,d-1,max(0,i-2),x,t,e,m,y);
 }
}
void sw(P&p,int i){swap(p[i-1],p[i]);}

int main(){
 for(int t=5;t>=4;t--)for(int e:{-1,1}){
  if(t!=5-(1-e)/2)continue;int W[]={0,1,8,t,(t+e+10)%10,(t-2*e+10)%10};
  set<int> s(W,W+6);if(s.size()!=6)continue;
  int y=0;while(s.count(y))y++;
  int X=10;
  for(int P : {t,t+10}){
   int m=0;
   int slots[]={X,X+1,X-2,P,P+e,P-2*e};
   for(int j=0;j<6;j++)
    if((slots[j]+20-y)%20>=10)m |= (1<<j);
   ::P p;iota(p.begin(),p.end(),0);goal=p;reverse(goal.begin(),goal.end());
   for(int j=0;j<6;j++){
    int w=2*((W[j]+10-y)%10);
    if(m>>j&1)sw(goal,20-w);
    else sw(p,w);
   }
   for(int i=1;i<20;i+=2)sw(p,i);
   for(int i=0;i<20;i++)rankg[goal[i]]=i;
   fprintf(stderr,"states %zu, next %d %d %d\n",memo.size(),t,e,m);memo.clear();calls=0;for(auto &c:cache)c.lo=100;
   if(dfs(p,58))out(p,58,0,0,t,e,m,y);fprintf(stderr,"%lld calls\n",calls);
  }
 }
}

// Necessary old words at ten intrusions, 36 lines. See 02-thirtysix.md.
// Adapted by reviewers 02 and 03 from 03-words.cpp, using reviewer 01’s
// lexicographic commutation and memoized recurrence.
#include <algorithm>
#include <array>
#include <cstdio>
#include <set>
#include <map>
#include <numeric>
using namespace std;
using P=array<int,18>;
P goal,rankg;

map<pair<P,int>,int> memo;

int path[46];
bool dfs(P p,int d,int lo=0){
 if(!d)return p==goal;
 int &r=memo[{p,lo}];if(r)return r-1;r=1;

 for(int i=lo;i<16;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[46-d]=i+2;if(dfs(q,d-1,max(0,i-2)))r=2;
 }
 return r-1;
}

void out(P p,int d,int lo,int x,int t,int e,int m,int y){
 if(!d){printf("%d %d %d %d %d ",x,t,e,m,y);for(int v:path)printf("%d ",v);puts("");return;}
 for(int i=lo;i<16;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[46-d]=i+2;if(dfs(q,d-1,max(0,i-2)))out(q,d-1,max(0,i-2),x,t,e,m,y);
 }
}
void sw(P&p,int i){swap(p[i-1],p[i]);}

int main(){
 for(int t=1;t<9;t++)for(int e:{-1,1}){
  int W[]={0,1,7,t,(t+e+9)%9,(t-2*e+9)%9};
  set<int> s(W,W+6);if(s.size()!=6)continue;
  int y=0;while(s.count(y))y++;
  int X=9;
  for(int P : {t,t+9}){
   int m=0;
   int slots[]={X,X+1,X-2,P,P+e,P-2*e};
   for(int j=0;j<6;j++)
    if((slots[j]+18-y)%18>=9)m |= (1<<j);
   ::P p;iota(p.begin(),p.end(),0);goal=p;reverse(goal.begin(),goal.end());
   for(int j=0;j<6;j++){
    int w=2*((W[j]+9-y)%9);
    if(m>>j&1)sw(goal,18-w);
    else sw(p,w);
   }
   for(int i=1;i<18;i+=2)sw(p,i);
   for(int i=0;i<18;i++)rankg[goal[i]]=i;
   memo.clear();
   if(dfs(p,46))out(p,46,0,0,t,e,m,y);
  }
 }
}

// Necessary old crossing words at nine intrusions. See 03-exhaustion.md.
// c++ -std=c++17 -O3 03-words.cpp -o /tmp/words03
// Commute disjoint blocks into lexicographic order. The memoization
// and output recursion are adapted from reviewer 01.
#include <algorithm>
#include <array>
#include <cstdio>
#include <set>
#include <map>
#include <numeric>
using namespace std;
using P=array<int,16>;
P goal,rankg;

map<pair<P,int>,int> memo;

int path[35];
bool dfs(P p,int d,int lo=0){
 if(!d)return p==goal;
 int &r=memo[{p,lo}];if(r)return r-1;r=1;

 for(int i=lo;i<14;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[35-d]=i+2;if(dfs(q,d-1,max(0,i-2)))r=2;
 }
 return r-1;
}

void out(P p,int d,int lo,int x,int t,int e,int m,int y){
 if(!d){printf("%d %d %d %d %d ",x,t,e,m,y);for(int v:path)printf("%d ",v);puts("");return;}
 for(int i=lo;i<14;i+=2){
  int a=p[i],b=p[i+1],c=p[i+2],f=p[i+3];
  if(a>c||b>c||b>f||rankg[a]<rankg[c]||rankg[b]<rankg[c]||rankg[b]<rankg[f])continue;
  auto q=p;q[i]=c;q[i+1]=a;q[i+2]=f;q[i+3]=b;
  path[35-d]=i+2;if(dfs(q,d-1,max(0,i-2)))out(q,d-1,max(0,i-2),x,t,e,m,y);
 }
}
void sw(P&p,int i){swap(p[i-1],p[i]);}
int main(){
 for(int x=1;x<8;x++)for(int t=1;t<8;t++)for(int e:{-1,1}){
  int W[]={(x+6)%8,t,(t+e+8)%8,(t-2*e+8)%8};
  set<int> s={x,0};s.insert(W,W+4);if(s.size()!=6)continue;
  bool ok=true;
  for(int i=1;i<7;i++)if(i!=x&&!count(W,W+4,i)&&!count(W,W+4,i+1))ok=false;
  if(!ok)continue;
  int y=0;while(s.count(y))y++;
  int r=2*((8-y)%8),u=2*((x+8-y)%8);
  // Lift X to the left cut. The triple has two possible lifts.
  int X=x+(x<y?8:0);
  for(int P : {t,t+8}){
   int K=P+(1-e)/2, diff=(K-X+16)%16;
   if(diff<3 || diff>12)continue;
   int m=0;
   int slots[]={X-2,P,P+e,P-2*e};
   for(int j=0;j<4;j++)
    if((slots[j]+16-y)%16>=8)m |= (1<<j);
   ::P p;iota(p.begin(),p.end(),0);goal=p;sw(goal,r);reverse(goal.begin(),goal.end());
   sw(p,u-1);sw(p,u);
   bool conflict=false;
   for(int j=0;j<4;j++){
    int w=2*((W[j]+8-y)%8);
    if(m>>j&1)sw(goal,16-w);
    else if(w==u-2)conflict=true;else sw(p,w);
   }
   if(conflict)continue;
   for(int i=1;i<16;i+=2)sw(p,i);
   for(int i=0;i<16;i++)rankg[goal[i]]=i;
   memo.clear();
   if(dfs(p,35))out(p,35,0,x,t,e,m,y);
  }
 }
}

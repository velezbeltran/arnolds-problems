// 1983-4, threefold rotational obstruction at n=36. See 03-rotation.md.
// Output one 201-block word per candidate, with initial site index 2.
#include <algorithm>
#include <cstdint>
#include <cstdio>
using namespace std;
using L=uint64_t;
constexpr int N=36, M=9;
long long total,yes;
int path[202],goal[N],target[N];
bool can[N][N];
constexpr int S=N/3;constexpr L ALL=(1ull<<N)-1;
L leftset[N],seen[N][N];int turn[N],back[N];
L lo(int i){return (1ull<<i)-1;}
// Exchange the bit positions of parallel labels.
L fl(L x){constexpr L m=0x2222222222222222ull;return (x&~(3*m))|((x&m)<<1)|((x&(m<<1))>>1);}
// Proposed set below the image crossing. Only terms fixed by past
// events can be compared, except when the crossing itself is past.
bool check(int a,int b,L z){
 if(b<a)swap(a,b);
 L mask=ALL^(1ull<<a)^(1ull<<b); z&=mask;
 if((leftset[a]>>b)&1)return seen[a][b]==z;
 L A=((leftset[a]^lo(a))&mask)&(leftset[a]^z);
 L B=((leftset[b]^lo(b))&mask)&(leftset[b]^z);
 return !(A|B);
}
// Check both rotated copies and commit an adjacent swap.
bool moveok(int a,int b){
 L z=leftset[a];
 L before=z&lo(S),after=z>>S;
 if(!check(turn[a],turn[b],((before<<(2*S))|fl(after))^lo(2*S)))return false;
 before=z&lo(2*S);after=z>>(2*S);
 if(!check(back[a],back[b],((fl(before)<<S)|after)^(ALL^lo(S))))return false;
 seen[a][b]=z;
 leftset[a]|=1ull<<b;leftset[b]^=1ull<<a;return true;
}
void undo(int a,int b){leftset[a]^=1ull<<b;leftset[b]|=1ull<<a;}
bool dfs(unsigned char*p,int depth,int low){
 if(!depth){
    for(int i=0;i<N;i++)if(goal[i]!=p[i])return false;
    yes++;for(int i=(N*(N-1)/2-M-N/2)/3;i;i--)printf("%d%c",path[i],i==1?'\n':' ');
    return true;
 }
 ++total;
 bool ok=false;
 for(int i=low;i<N-2;i+=2){
    if(depth==201 && i!=2)continue;
    // Any skipped unsettled site has to move right before moving left.
    if(i>=2&&target[p[i-2]]!=i-2){
      bool cont=false;
      for(int j=i;j<N;j++)if(can[p[i-2]][p[j]]){cont=true;break;}
      if(!cont)break;
    }
    int A=p[i],B=p[i+1],C=p[i+2],D=p[i+3];
    if(!can[A][C]||!can[B][C]||!can[B][D])continue;
    if((A/4==C/4&&C-A==2&&target[C]!=i)||(B/4==D/4&&D-B==2&&target[D]!=i+2))continue;
    if(B/4==C/4&&C-B==2)continue;
    // Is each new bond final, or does it have a possible further move?
    bool xo=false,yo=false;
    if(target[C]!=i||target[A]!=i+1){
      for(int j=0;j<i&&!xo;j++)xo=can[p[j]][A];
      for(int j=i+4;j<N&&!xo;j++)xo=can[C][p[j]];
      if(!xo)continue;
    }
    if(target[D]!=i+2||target[B]!=i+3){
      for(int j=0;j<i&&!yo;j++)yo=can[p[j]][B];
      for(int j=i+4;j<N&&!yo;j++)yo=can[D][p[j]];
      if(!yo)continue;
    }
    // Terminal contacts separate the remaining action.
    bool xl=(target[C]==i&&target[A]==i+1),yl=(target[D]==i+2&&target[B]==i+3);
    if(xl||yl){
       bool feasible=true;
       for(int j=0;j<i;j++)if(target[p[j]]>=i+(xl?0:2)){feasible=false;break;}
       if(yl&&(target[A]>=i+2||target[C]>=i+2))feasible=false;
       if(!feasible)continue;
       int leftinv=0;
       for(int j=0;j<i;j++)for(int k=0;k<j;k++)leftinv+=target[p[k]]>target[p[j]];
       if(!xl){
         leftinv+=target[C]>target[A];
         for(int j=0;j<i;j++)leftinv+=(target[p[j]]>target[C])+(target[p[j]]>target[A]);
       }
       if(leftinv%3)continue;
    }
    if(!moveok(B,C))continue;
    if(!moveok(A,C)){undo(B,C);continue;}
    if(!moveok(B,D)){undo(B,C);undo(A,C);continue;}
    p[i]=C;p[i+1]=A;p[i+2]=D;p[i+3]=B;
    path[depth]=i;
    ok|=dfs(p,depth-1,max(i-2,0));
    undo(B,C);undo(A,C);undo(B,D);
    p[i]=A;p[i+1]=B;p[i+2]=C;p[i+3]=D;
 }
 return ok;
}
int main(){
 unsigned char p[N];
 for(int i=0;i<N;i++){p[i]=i^1;goal[i]=(N-i-1)^((i%4==1||i%4==2)?3:0);target[goal[i]]=i;}
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)can[i][j]=target[i]>target[j];
 for(int i=0;i<N;i++){
   turn[i]=(i+2*S)%N;
   if(i>=S&&(i%4==1||i%4==2))turn[i]^=3;
   back[turn[i]]=i;
   leftset[i]=lo(i);
 }
 for(int i=0;i<N;i+=2)if(!moveok(i,i+1)){fprintf(stderr,"bad start %d\n",i);return 1;}
 dfs(p,(N*(N-1)/2-M-N/2)/3,0);
 fprintf(stderr,"%d total %lld yes %lld\n",N,total,yes);
}

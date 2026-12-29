// 1983-4, determinant tables from 03-rotation.cpp. See 03-rotation.md.
#ifdef NDEBUG
#error assertions required
#endif
#include <cstring>
#include <algorithm>
#include <string>
#include <set>
#include <cstdio>
#include <cassert>
using namespace std;
int p[36],d[37][37][37];
void put(int a,int b,int c,int w){
 assert(!d[a][b][c]||d[a][b][c]==w);
 d[a][b][c]=d[b][c][a]=d[c][a][b]=w;
 d[b][a][c]=d[c][b][a]=d[a][c][b]=-w;
}
void cross(int i){
 int a=p[i],b=p[i+1];assert(a<b);
 for(int j=0;j<36;j++)if(j!=i&&j!=i+1)put(a,b,p[j],j>i?1:-1);
 swap(p[i],p[i+1]);
}
set<string> seen;
int row[201];
int main(){
 int read=0,ct=0;
 while(1){
  for(int i=0;i<201;i++){
    if(scanf("%d",&row[i])!=1){
      assert(i==0 && feof(stdin) && !ferror(stdin));
      fprintf(stderr,"%d input %d unique\n",read,ct);
      return 0;
    }
    assert(0<=row[i] && row[i]<=32 && !(row[i]&1));
  }
  ++read;
  for(int i=0;i<36;i++)p[i]=i;
  memset(d,0,sizeof d);
  for(int i=0;i<36;i++)for(int j=i+1;j<36;j++)put(i,j,36,i%4==1&&j==i+1?0:1);
  for(int i=0;i<36;i+=2)cross(i);
  for(int i:row){cross(i+1);cross(i);cross(i+2);}
  for(int i=0;i<36;i++)assert(p[i]==((35-i)^((i%4==1||i%4==2)?3:0)));
  // Check rotational covariance with the prescribed signs.
  int turn[37],sg[37];
  for(int i=0;i<37;i++){
    turn[i]=(i==36?36:(i+24)%36);
    sg[i]=(i>=12&&i<36?-1:1);
    if(sg[i]<0&&(i%4==1||i%4==2))turn[i]^=3;
  }
  for(int i=0;i<36;i++)for(int j=i+1;j<36;j++)for(int k=j+1;k<=36;k++)
    assert(d[i][j][k]==sg[i]*sg[j]*sg[k]*d[turn[i]][turn[j]][turn[k]]);
  // Store the lexicographically least of twelve full tables.
  string best,orig;
  for(int r:{1,-1})for(int e=0;e<24;e+=4){
    int q[37],f[37];
    q[36]=36;f[36]=1;
    for(int i=0;i<36;i++){
      int a=e+(r==1?i:71-i);
      f[i]=(a/36)%2?-1:1;
      q[i]=a%36;
      if(f[i]*r<0&&(a%4==1||a%4==2))q[i]^=3;
    }
    string w;w.reserve(7770);
    bool less=best.empty();
    for(int a=0;a<36;a++)for(int b=a+1;b<36;b++)for(int c=b+1;c<37;c++){
      int z=r*f[a]*f[b]*f[c]*d[q[a]][q[b]][q[c]];
      if(c==36)assert(z==d[a][b][c]);else assert(z);
      if(!less){
       if(z+1>best[w.size()])goto next;
       less=z+1<best[w.size()];
      }
      w.push_back(z+1);
    }
    if(r==1&&e==0)orig=w;
    if(best.empty()||best>w)best=w;
    next:;
  }
  if(!seen.insert(best).second)continue;
  ct++;
  for(char w:orig)printf("%d ",w-1);puts("");
 }
}

#include <cstdio>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>

using namespace std;
using I=int64_t;
constexpr int L=1050;
struct Row {I val[L];};
struct Net{
 alignas(64) Row f[100];
 int flag[100]={};
};
using Wide=__int128_t;
bool sep(Row const& x,Row const& y,I e,int s){
 // If true, there is a positive lambda with s*(y-lambda*x) strictly positive.
 I a=0,b=1,c=1,d=0;
 for(int i=0;i<L;i++){
 I u=s*x.val[i]+e,v=s*y.val[i]-e;
 if(u>0){
 if(v<=0)return false;
 if((Wide)c*u>(Wide)d*v)c=v,d=u;
 }else if(u<0){
 if(v>=0)continue;
 if((Wide)a*(-u)<(Wide)b*(-v))a=-v,b=-u;
 }else if(v<=0)return false;
 if((Wide)a*d>=(Wide)b*c)return false;
 }
 return true;
}
int test(Net &p,int e,int &split){
 int a=0,b=0,Z=0;
 I scores[4]={};
 static constexpr int pos[5]={0,222,352,675,829};
 for(int i=0;i<100;i++){
 if(i%25==0)a=b=0;
 auto&f=p.f[i];
 if(!p.flag[i]){
 I l=f.val[0],h=l;
 for(I x:f.val){l=min(l,x);h=max(h,x);}
 if(l>e)p.flag[i]=1;
 if(h< -e)p.flag[i]=-1;
 if(!p.flag[i]&&h!=l){
 // Split heuristic, does not enter the certificate.
 I den=h-l;
 for(int j=0;j<4;j++){
 int k[]={150,25,5,1},n[]={7,6,5,5};
 I r=0;
 for(int v:pos){
 int lo=v-v/k[j]%n[j]*k[j];
 I diff=abs(f.val[lo]-f.val[lo+(n[j]-1)*k[j]]);
 I z=(Wide(diff)<<16)/den;
 r=max(r,z);
 }
 scores[j]+=r*r;
 }
 }
 }
 int A=p.flag[i]>=0?a:-500,B=p.flag[i]<=0?b:-500;
 if(i%25){
 if(p.flag[i]>=0&&b+1>A&&
   (p.flag[i]||p.flag[i-1]||!sep(p.f[i-1],f,e,-1)))A=b+1;
 if(p.flag[i]<=0&&a+1>B&&
   (p.flag[i]||p.flag[i-1]||!sep(p.f[i-1],f,e,1)))B=a+1;
 }
 a=A;b=B;
 if(i%25==24)Z+=max(a,b);
 }
 split=int(max_element(scores,scores+4)-scores);
 return Z;
}
template<int n,int h> void cut(Net const&src,Net &out,bool up){
 for(int z=0;z<100;z++){
 out.flag[z]=src.flag[z];if(out.flag[z])continue;
 out.f[z]=src.f[z];
 auto p=out.f[z].val;
 for(int j=0;j<L;j+=n*h){
 if(up){
 for(int m=1;m<n;m++)for(int i=0;i<h*(n-m);i++)p[j+i]=(p[j+i]+p[j+i+h])>>1;
 }else{
 for(int m=1;m<n;m++)for(int i=n*h-1;i>=m*h;i--)p[j+i]=(p[j+i]+p[j+i-h])>>1;
 }
 }
 }
}
void halve(Net const&s,Net &u,int a,bool high){
 switch(a){
 case 0:cut<7,150>(s,u,high);break;
 case 1:cut<6,25>(s,u,high);break;
 case 2:cut<5,5>(s,u,high);break;
 default:cut<5,1>(s,u,high);break;
 }
}
Net st[64],aux[64];
long long work=0,fails=0;
int deepest=0;
int path[64];
void visit(int n){

 int k;
 int v=test(st[n],1+6*n,k); if(v>19){int h; int u=test(aux[n],1+6*n,h);if(u<v){k=h;v=u;}}
 if(++work%100000==0){fprintf(stderr,"progress %lld %lld %d %d ",work,fails,n,deepest);for(int i=0;i<n;i++)fprintf(stderr,"%d",path[i]);fprintf(stderr,"\n");}
 if(v<=19)return;
 deepest=max(deepest,n);
 if(n>=60){
 for(int i=0;i<n;i++)printf("%d",path[i]);printf(" %d\n",v);fails++;return;
 }
 for(int b=0;b<=1;b++){
 path[n]=2*k+b;halve(st[n],st[n+1],k,b);halve(aux[n],aux[n+1],k,b);visit(n+1);
 }
}
int main(){
 if(fread(st[0].f,sizeof(st[0].f),1,stdin)!=1)return 2;
 if(fread(aux[0].f,sizeof(aux[0].f),1,stdin)!=1)return 3;
 visit(0);
 fprintf(stderr,"total %lld fail %lld depth %d\n",work,fails,deepest);
 return fails!=0;
}

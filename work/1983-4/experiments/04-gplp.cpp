// Approximate predictor-corrector LP search on macOS. Not a proof.
// Input from 04-gplp.py. Writes m dual weights, then n log variables.
#define ACCELERATE_NEW_LAPACK
#include <Accelerate/Accelerate.h>
#include <algorithm>
#include <cmath>
#include <vector>
#include <cstdio>
#include <string>
#include <stdexcept>
using namespace std;
struct Row:vector<pair<int,double>>{
 double eval(const vector<double>&x)const{double s=0;for(auto [i,v]:*this)s+=v*x[i];return s;}
 void read(int n){
  int count,k;
  double v;
  if(scanf("%d",&count)!=1||count<0||count>n)throw runtime_error("row length");
  for(int i=0;i<count;i++){
   if(scanf("%d%lf",&k,&v)!=2||k<0||k>=n||!isfinite(v))throw runtime_error("row");
   push_back({k,v});
  }
 }
};
using V=vector<double>;
vector<Row>A;
bool strict;
int n,m;V RHS,COST;
double step(V&s,V&v){double a=1;for(int i=0;i<m;i++)if(v[i]<0)a=min(a,-s[i]/v[i]);return a;}
V go(){
 m=A.size();
 V H,x(n),y(m,1),s(m,1),r(m),dx(n),ds(m),dy(m),rc(m);
 for(int it=0;it<65;it++){
  double err=0,mu=0,cost=0,dual=0;
  // Normal matrix A^T diag(y/s) A. Sparse conversion sums repeated entries.
  vector<int>I,J;H.clear();
  for(int j=0;j<m;j++){
   double a=A[j].eval(x);cost+=a*COST[j];dual+=y[j]*RHS[j];mu+=s[j]*y[j];
   r[j]=a-RHS[j]-s[j];err=max(err,abs(r[j]));
   double p=y[j]/s[j];
   for(auto [i,b]:A[j])for(auto [l,c]:A[j])if(i>=l){H.push_back(b*c*p);I.push_back(i);J.push_back(l);}
  }
  mu/=m;
  if(it%5==0)fprintf(stderr,"%d m %d err %.5g mu %.5g cost %.5g dual %.5g\n",it,m,err,mu,cost,dual);
  if(strict ? (err<.01&&mu<.001*cost/m) : err<1e-6&&mu<1e-8&&abs(cost-dual)<.0001)break;
  if(dual>1e12)break;
  for(int i=0;i<n;i++){I.push_back(i);J.push_back(i);H.push_back(strict ? 1e-9 : 1e-11);}
  SparseAttributes_t attr={};attr.kind=SparseSymmetric;attr.triangle=SparseLowerTriangle;
  auto M=SparseConvertFromCoordinate(n,n,I.size(),1,attr,I.data(),J.data(),H.data());
  auto L=SparseFactor(SparseFactorizationCholesky,M);
  if(L.status){fprintf(stderr,"factor fail %d\n",L.status);SparseCleanup(L);SparseCleanup(M);break;}
  double pa,da;
  // Reuse the factorization for an affine predictor and a centering corrector.
  // The strict search starts at y = COST and drops dual residual correction.
  for(int pass=0;pass<2;pass++){
   fill(dx.begin(),dx.end(),0);
   for(int j=0;j<m;j++){
    rc[j]=(pass?rc[j]:0)-s[j]*y[j]-r[j]*y[j];
    for(auto [i,b]:A[j])dx[i]+=strict ? b*rc[j]/s[j] : b*(rc[j]/s[j]+y[j]-COST[j]);
   }
   DenseVector_Double d{n,dx.data()};SparseSolve(L,d);
   for(int j=0;j<m;j++){
    ds[j]=A[j].eval(dx);dy[j]=(rc[j]-ds[j]*y[j])/s[j];ds[j]+=r[j];
   }
   pa=step(s,ds);da=step(y,dy);
   if(!pass){
    double nu=0;
    for(int j=0;j<m;j++)nu+=(s[j]+pa*ds[j])*(y[j]+da*dy[j]);
    double sig=pow(nu/(m*mu),3);
    for(int j=0;j<m;j++)rc[j]=sig*mu-ds[j]*dy[j];
   }
  }
  SparseCleanup(L);SparseCleanup(M);pa*=.995;da*=.995;
  for(int j=0;j<m;j++){s[j]+=pa*ds[j];y[j]+=da*dy[j];}
  for(int i=0;i<n;i++)x[i]+=pa*dx[i];
 }
 for(auto z:y)printf("%.18g\n",z);return x;
}

int main(int argc,char** argv){
 strict=argc==2&&string(argv[1])=="strict";
 if(argc!=1&&!strict)return 1;
 if(scanf("%d%d",&n,&m)!=2||n<=0||n>7770||m<=0||m>100000)return 1;
 A.resize(m);RHS.resize(m);COST.resize(m);
 for(int i=0;i<m;i++){
  if(scanf("%lf%lf",&RHS[i],&COST[i])!=2)return 1;
  if(strict&&(RHS[i]!=1||COST[i]!=1))return 1;
  A[i].read(n);
 }
 V x=go();
 double mn=1e20;
 for(int i=0;i<m;i++)mn=min(mn,A[i].eval(x)-RHS[i]);
 fprintf(stderr,"min %.9g\n",mn);
 for(auto v:x)printf("%.17g\n",v);
}

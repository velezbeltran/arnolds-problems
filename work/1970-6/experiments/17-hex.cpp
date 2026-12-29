#include <map>
#include <tuple>
// 1970-6, 29 Dec 2026.  See attempts/17-hex.md.
// A floating calculation only proposes integer witnesses.
// triangle() checks all homogeneous coefficients with integer sums.
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <vector>
#include <cmath>
using namespace std;
using I=__int128;
using L=long long;
constexpr int R=1600, CAP=1<<22;
struct Pair{L a,b;};
// Real coefficients of trigonometric polynomials in s multiplied by exp(i t n).
// Positive m indexes cosine and negative m sine, with no sine at m=0.
struct Test{
  int N,bw,D;vector<vector<int>> id;vector<double>A,B,M,J;
  Test(int n):N(n),bw(2*n+16),id(2*n+5,vector<int>(2*n+5,-1)){
    D=0;
    for(int t=N;t>=-N;t--)for(int k=0;k<=N;k++)if((k||t)&&!((k+t)%2))for(int m:{k,-k}){
      id[m+N+2][t+N+2]=D++;J.push_back(.25*(m*m+3*t*t)*(m?.5:1.));if(!k)break;}
    M.resize(D*bw);A=M;B=M;
  }
  int ix(int m,int t){return id[m+N+2][t+N+2];}
  // Search only. Assemble constant and linear frequency coefficients
  // of the upper band of the symmetric harmonic form.
  void make(double x,double y){
    fill(A.begin(),A.end(),0);fill(B.begin(),B.end(),0);
    for(int t=-N-1;t<=N+1;t++)for(int m=-N-2;m<=N+2;m++)if(!((m+t)%2)){
      int ids[20],z=0; double val[20];
      int k=abs(m);
      auto add=[&](int l,int n,double Re,double Im){
        if(abs(l)>N||abs(n)>N)return;
        int p=ix(abs(l),n);
        if(p<0)return;
        double scale=(k?2.:1.)*(l?.5:1.);
        ids[z]=p; val[z++]=scale*(m<0?-Im:Re);
        if(l){ids[z]=ix(-abs(l),n); val[z++]=(l<0?-1.:1.)*scale*(m<0?Re:Im);}
      };
      for(int s:{1,-1}){
        for(int r:{1,-1}) add(k-s,t-r,0.,.25*((k-s)*r-(t-r)*s));
        add(k-2*s,t,.5*t*y,-s*.5*t*x);
      }
      int center=ix(m,t); double g=.25*(m*m+3*t*t),d=m?.5:1.;
      for(int i=0;i<z;i++){
        for(int j=0;j<z;j++)if(ids[i]<=ids[j]){
          if(ids[j]-ids[i]>=bw)abort();
          A[ids[i]*bw+ids[j]-ids[i]]+=d*val[i]*val[j]*(g-1);
        }
        if(center>=0){
          if(abs(ids[i]-center)>=bw)abort();
          B[min(ids[i],center)*bw+abs(ids[i]-center)]+=d*val[i]*(g-.5)*(ids[i]==center?2:1);
        }
      }
    }
  }
  // Search only. LDL^T without pivoting, returning the first bad pivot.
  int run(double w){
    for(int i=0;i<D*bw;i++)M[i]=A[i]+w*B[i];
    for(int i=0;i<D;i++)M[i*bw]+=w*w*J[i];
    int bad=0;for(int i=0;i<D;i++){
      double *p=&M[i*bw];if(*p<=0&&!bad)bad=i+1;
      int l=min(bw,D-i);
      for(int j=1;j<l;j++)if(p[j]!=0){
        if(p[0]==0)return 0;
        double t=p[j]/p[0];
        double *__restrict q=p+j*(bw-1);
        for(int k=j;k<l;k++)q[k]-=p[k]*t;
      }
    }
    return bad;
  }


  // Search for coefficients with the (1,-1) component pinned.
  map<tuple<int,int,int>,vector<int>> cache;
  const vector<int>& vertex(int x,int y,int w){
    auto key=make_tuple(x,y,w);
    auto it=cache.find(key);
    if(it!=cache.end())return it->second;
    auto &v=cache[key];
    make(x/double(R),y/double(R));
    if(!run(w/double(R)))return v;
    vector<double>q(D);
    int pin=ix(1,-1);q[pin]=1;
    for(int i=0;i<D;i++){
      if(M[i*bw]==0)return v;
      double t=q[i]/M[i*bw];
      for(int j=1;j<min(bw,D-i);j++)q[i+j]-=M[i*bw+j]*t;
    }
    for(int i=D-1;i>=0;i--){
      double s=0;
      for(int j=1;j<min(bw,D-i);j++)s+=M[i*bw+j]*q[i+j];
      q[i]=(q[i]-s)/M[i*bw];
    }
    if(!(q[pin]<0))return v;
    double mx=-q[pin];
    for(double t:q){if(!isfinite(t))return v;mx=max(mx,fabs(t));}
    for(double t:q){
      int a=lround((t/mx)*CAP);if(a>CAP||a< -CAP)abort();
      v.push_back(a);
    }
    return v;
  }
  bool triangle(int x0,int y0,int d,int w){
    int x[]={x0,x0+d,x0},y[]={y0,y0,y0+d};
    const vector<int>*v[3];
    for(int i=0;i<3;i++){
      v[i]=&vertex(x[i],y[i],w);
      if(v[i]->empty())return false;
    }
    auto coeff=[&](int i,int m,int n)->Pair{
      if(abs(m)>N||abs(n)>N||((m+n)%2)||(!m&&!n))return {0,0};
      auto&u=*v[i];
      if(!m)return {2*u[ix(0,n)],0};
      return {u[ix(abs(m),n)],(m<0?1:-1)*u[ix(-abs(m),n)]};
    };
    // Encode exponents (b,c) of the last two barycentric coordinates by b+5c.
    // Order: 00,11,22,01,02,12, each off-diagonal entry including both orders.
    const int tag[]={0,2,10,1,5,6};
    I val[21]={}; // all fifteen coefficients of degree four
    for(int n=-N-1;n<=N+1;n++)for(int m=-N-2;m<=N+2;m++)if(!((m+n)%2)){
      Pair g[6]={},P[6]={};
      for(int i=0;i<3;i++){
        g[i]=coeff(i,m,n);
        L p=4*w*g[i].a,q=4*w*g[i].b;
        for(int s:{1,-1})for(int r:{1,-1}){
          Pair z=coeff(i,m-s,n-r);
          L f=R*(m*r-n*s);
          p-=f*z.b;q+=f*z.a;
        }
        for(int j=0;j<3;j++){
          int l=i==j?i:2+i+j;
          if(i!=j){g[l].a+=g[i].a;g[l].b+=g[i].b;}
          P[l].a+=p;P[l].b+=q;
          for(int s:{1,-1}){
            Pair z=coeff(i,m-2*s,n);
            P[l].a+=2*n*(y[j]*z.a+s*x[j]*z.b);
            P[l].b+=2*n*(y[j]*z.b-s*x[j]*z.a);
          }
        }
      }
      for(int i=0;i<6;i++)for(int j=0;j<6;j++){
        val[tag[i]+tag[j]]+=(m*m+3*n*n-4)*(I(P[i].a)*P[j].a+I(P[i].b)*P[j].b)
        +16*w*(I(P[i].a)*g[j].a+I(P[i].b)*g[j].b);
      }
    }
    // Strict negativity of these coefficients suffices on the closed triangle.
    for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(val[tag[i]+tag[j]]>=0)return false;
    return true;
  }
  bool box(int x,int y,int d,int w){
    return triangle(x,y,d,w)&&triangle(x+d,y+d,-d,w);
  }
};
Test a(42),b(60),c(76),e(64),f(84),g(88);
int ok=0,failed=0;
void visit(int x,int y,int d){
  if(125LL*x*x+(x<960?258LL:293LL)*y*y>100LL*R*R)return;
  if(x<800){
    if(a.box(x,y,d,(x*x+y*y>R*R*3/10?7:5)*R/20)){ok++;return;}
    for(int m:{6,7,5})if(b.box(x,y,d,m*R/20)){ok++;return;}
  }else if(x<960){
    if((x<928&&e.box(x,y,d,R/4))||c.box(x,y,d,R/4)){ok++;return;}
  }else{
    for(int m:{5,6,7})if(f.box(x,y,d,m*R/20)){ok++;return;}
    if(d<=4){
      for(int m:{5,6,7})if(g.box(x,y,d,m*R/20)){ok++;return;}
    }
  }
  if(d<=1){
    printf("failed %d %d %d\n",x,y,d);fflush(stdout);
    if(++failed>4)exit(1);return;
  }
  for(int i:{x,x+d/2})for(int j:{y,y+d/2})visit(i,j,d/2);
}
int main(){
  for(int x=0;x<960;x+=16){
    for(int y=(x<800?0:160);y<1000;y+=16)visit(x,y,16);
    if((x+16)%80==0)printf("h<=%g  passed %d failed %d\n",(x+16)/double(R),ok,failed);fflush(stdout);
  }
  for(int x=960;x<1016;x+=8){
    for(int y=400;y<704;y+=8)visit(x,y,8);
    printf("h<=%g  passed %d failed %d\n",(x+8)/double(R),ok,failed);
    fflush(stdout);
  }
  return failed?1:0;
}

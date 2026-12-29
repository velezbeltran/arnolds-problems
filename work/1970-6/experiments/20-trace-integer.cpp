// Integer certificate for the compact odd band. C++20 plus signed __int128.
// No floating arithmetic or external libraries. The checks must stay enabled.
#ifdef NDEBUG
#error assertions required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <utility>
using namespace std;
using Z=int64_t;
using W=__int128;
constexpr int bits=50;
constexpr Z S=Z(1)<<bits;
Z fit(W x){assert(x>=-INT64_MAX && x<=INT64_MAX); return Z(x);}
Z mag(Z x){assert(x!=INT64_MIN); return x<0?-x:x;}
Z down(W a,Z b){assert(b>0); return fit(a>=0?a/b:-((-a+b-1)/b));}
Z up(W a,Z b){return -down(-a,b);}
Z floorS(W a){return fit(a>>bits);}
Z ceilS(W a){return -floorS(-a);}
Z root(W x){
 assert(x>=0); if(!x)return 0;
 W r=1;
 while(r*r<x)r*=2;
 while(true){W z=(r+x/r)/2;if(z>=r)return fit(r);r=z;}
}
// Inclusive endpoints in units of 2^-50.
struct I{
 Z l,h;
 I():l(0),h(0){}
 I(int n):l(fit(W(n)*S)),h(l){}
 I(Z x,Z y):l(x),h(y){assert(l<=h);}
 Z mid()const{return fit((W(l)+h)/2);}
 Z norm()const{return max(mag(l),mag(h));}
 Z err()const{return fit(W(h)-l);}
};
I pt(Z n){return {n,n};}
I rat(Z a,Z b){return {down(W(a)*S,b),up(W(a)*S,b)};}
I operator+(I x,I y){return {fit(W(x.l)+y.l),fit(W(x.h)+y.h)};}
I operator-(I x){return {-x.h,-x.l};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 W a=W(x.l)*y.l,b=W(x.l)*y.h,c=W(x.h)*y.l,d=W(x.h)*y.h;
 return {floorS(min(min(a,b),min(c,d))),ceilS(max(max(a,b),max(c,d)))};
}
I operator*(I x,int n){return n>=0?I(fit(W(n)*x.l),fit(W(n)*x.h)):I(fit(W(n)*x.h),fit(W(n)*x.l));}
I operator*(int n,I x){return x*n;}
I operator/(I x,int n){assert(n>0);return {down(x.l,n),up(x.h,n)};}
I operator/(I x,I y){
 assert(y.l>0);
 return {down(W(x.l)*S,x.l>=0?y.h:y.l),up(W(x.h)*S,x.h>=0?y.l:y.h)};
}
I sqr(I x){I u=x*x;u.l=max(Z(0),u.l);return u;}
I rt(I x){return {root(W(x.l)*S),root(W(x.h)*S)+1};}
I widen(I x,Z e=1){return x+I(-e,e);}
constexpr Z p0=1768559438007110LL;
const I p(p0,p0+1);
I expi(I x){
 if(x.h< -36*S)return {0,1};
 assert(x.l>=-37*S && x.h<=3*S);
 I t=x/64,y=1;
 for(int j=17;j>=1;--j)y=1+t*y/j;
 y=widen(y);
 for(int j=0;j<6;++j)y=sqr(y);
 return y;
}
I trig(I x,int cosinus){
 int j=int(down(W(x.mid())+p0/2,p0));
 I t=x-p*j,z=-sqr(t);
 assert(t.norm()<=S);
 int a=(j+cosinus+40000)%4;
 bool odd=(a%2==0);
 I y=1;
 for(int m=20;m>=2;m-=2)y=1+z*y/(m*(odd?m+1:m-1));
 if(odd)y=t*y;
 return widen(a>=2?-y:y);
}
I co(I x){return trig(x,1);}
I si(I x){return trig(x,0);}
I cosnode(int j,int n,int k=1){return co(p*((2*j+1)*k%(4*n))/n);}
pair<I,I> radial(I u){
 assert(u.l>=rat(-237,100).l && u.h<=rat(261,100).h);
 I t=expi(u),a=1,b=1;
 for(int j=1;j<=16;++j){
  I z=2*expi(-t*(2*j*j));
  a=a+z;b=b+(j%2?-z:z);
 }
 a=widen(a);b=widen(b);
 I A=sqr(a),B=sqr(b);
 return {p*A,t/p*B*(sqr(A)-sqr(B))};
}
constexpr int N=20,H=N*N,M=40,G=84,L=-59,R=65,P=R-L, Wd=92,J=2*Wd;
constexpr int Rows=P*2*M;
template<int n>using Vec=array<Z,n>;
using Row=Vec<H>;
using CRow=Vec<J>;
Row eig[2],samples[2][Rows],U[2][Wd];
I scale[2][H];
CRow C[Rows];
template<size_t n> W dot(const array<Z,n>& x,const array<Z,n>& y){
 W t=0;for(size_t i=0;i<n;++i)t+=W(x[i])*y[i];return t;
}
int idx(int panel,int mode,int sample){return (panel*2+mode)*M+sample;}
// Enclose quadrant samples in the physical sine and cosine basis.
void make_rows(){
 I sum=0;
 for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int z=0;z<2;++z){
  int a=2*i+1+z,b=2*j+1-z;
  eig[z][i*N+j]=(a*a+b*b)/2;
  sum=sum+rat(1,eig[z][i*N+j]);
  scale[z][i*N+j]=I(2)/rt(int(eig[z][i*N+j])*(z&&!j?2:1));
 }
 assert(sum.h<16*S);
 Z worst=0;
 for(int tile=0;tile<P;++tile){
  I lo=expi(rat(tile+L,25));
  int n=1+int((130*S)/lo.l),qmax=1+int((42*S)/lo.l);
  assert(n<1400 && qmax<450 && S*129<=lo.l*n);
  vector<I> sinv(8*n),cosv(8*n);
  for(int l=0;l<8*n;++l){I x=p*rat(l,2*n);sinv[l]=si(x);cosv[l]=co(x);}
  for(int node=0;node<M;++node){
   I t=expi((I(2*(tile+L)+1)+cosnode(node,M))/50);
   I X[2][2][H]={};
   vector<I> d(qmax+1);
   for(int q=1;q<=qmax;q+=2){
    I y=expi(-q*t);d[q]=(4*y)/(1+sqr(y))/q;
   }
   for(int l=0;l<n;++l){
    I a,b;
    for(int q=1;q<=qmax;q+=2){
     int j=(q*(2*l+1))%(8*n);
     a=a+(q%4==1?d[q]:-d[q])*cosv[j]; b=b+d[q]*sinv[j];
    }
    a=widen(a);b=widen(b);
    I A[2][N],B[2][N];
    for(int i=0;i<N;++i){
     A[0][i]=co(a*(2*i+1));A[1][i]=si(a*(2*i+2));
     B[0][i]=si(b*(2*i+1));B[1][i]=co(b*(2*i));
    }
    for(int m=0;m<2;++m)for(int z=0;z<2;++z){
     int k=(2*m+1)*(2*l+1);
     I w=z?cosv[k]:sinv[k];
     for(int i=0;i<N;++i){
      I y=w*A[z][i];
      for(int j=0;j<N;++j){
       I v=y*B[z][j]; I& f=X[m][z][i*N+j];
       f.l+=v.l; f.h+=v.h;
      }
     }
    }
   }
   for(int m=0;m<2;++m){
    W err=0;
    for(int z=0;z<2;++z)for(int j=0;j<H;++j){
     I x=X[m][z][j]/n*scale[z][j];
     samples[z][idx(tile,m,node)][j]=x.mid();
     err+=W(x.err())*x.err();
    }
    worst=max(worst,root(err)+1);
   }
  }
  if(tile%20==0)fprintf(stderr,"panel %d\n",tile);
 }
 assert(worst<S/30000000);
 printf("sample error %lld units\n",(long long)worst);fflush(stdout);
}
// Greedy orthogonalization proposes U. Verify every inner product and residual.
void basis(){
 for(int z=0;z<2;++z){
  vector<Row> v(samples[z],samples[z]+Rows);
  for(int k=0;k<Wd;++k){
   Row& a=U[z][k];
   if(k==0){ a.fill(0); a[0]=S;}
   else {
    W best=0;
    for(auto& r:v){W norm=dot(r,r);if(norm>best){best=norm;a=r;}}
    Z g=root(best); assert(g>10);
    for(Z& x:a)x=fit(W(x)*S/g);
    for(int j=0;j<k;++j){
     Row& q=U[z][j];Z c=floorS(dot(a,q));
     for(int l=0;l<H;++l)a[l]-=floorS(W(c)*q[l]);
    }
    g=root(dot(a,a));assert(g>S/2);
    for(Z& x:a)x=fit(W(x)*S/g);
   }
   assert(a[0]==(k?0:S));
   for(int j=0;j<=k;++j){
    Z gap=floorS(dot(a,U[z][j]))-(k==j?S:0);
    assert(mag(gap)<S/10000000000LL);
   }
   for(auto& r:v){
    Z c=floorS(dot(a,r));
    for(int j=0;j<H;++j)r[j]-=floorS(W(c)*a[j]);
   }
  }
  Z worst=0;
  for(int l=0;l<Rows;++l){
   Row& a=samples[z][l];CRow& c=C[l];
   for(int k=0;k<Wd;++k)c[z*Wd+k]=floorS(dot(U[z][k],a));
   W err=0;
   for(int j=0;j<H;++j){
    W w=0;for(int k=0;k<Wd;++k)w+=W(c[z*Wd+k])*U[z][k][j];
    Z e=mag(floorS(w)-a[j])+1;
    err+=W(e)*e;
   }
   worst=max(worst,root(err)+1);
  }
  printf("projection %d error %lld units\n",z,(long long)worst);fflush(stdout);
  assert(worst<S/100000000);
 }
}
CRow F[P][2][M];
Z cn[P][2][M];
I nodes[G],weights[G];
void interpolation(){
 I V[M][M];
 for(int j=0;j<M;++j)for(int l=0;l<M;++l)
  V[j][l]=cosnode(l,M,j)*(j?2:1)/M;
 for(int i=0;i<G;++i){
  nodes[i]=cosnode(i,G);I y=1;
  for(int j=2;j<G;j+=2)y=y-2*cosnode(i,G,j)/(j*j-1);
  weights[i]=y/G;assert(weights[i].l>0);
 }
 Z worst=0;
 for(int tile=0;tile<P;++tile)for(int m=0;m<2;++m){
  Z err=0;
  for(int j=0;j<M;++j){
   W rad2=0;
   CRow& v=F[tile][m][j];
   for(int k=0;k<J;++k){
    I r=0;
    for(int l=0;l<M;++l)r=r+V[j][l]*pt(C[idx(tile,m,l)][k]);
    v[k]=r.mid();rad2+=W(r.err())*r.err();
   }
   err+=root(rad2)+1;
   cn[tile][m][j]=root(dot(v,v))+1;
  }
  worst=max(worst,err);
 }
 printf("DCT error %lld units\n",(long long)worst);fflush(stdout);
 assert(worst<S/100000000);
}
CRow evaluate(int tile,int m,I x){
 assert(tile>=0&&tile<P);
 x={max(-S,x.l),min(S,x.h)};
 Z v=x.mid(),a=S,b=v;
 W total[J]={};Z error=0;
 for(int j=0;j<M;++j){
  Z c=j==0?S:b;
  error+=ceilS(W(j*j)*(1+x.err())*cn[tile][m][j]);
  for(int i=0;i<J;++i)total[i]+=W(c)*F[tile][m][j][i];
  if(j){Z t=floorS(2*W(v)*b)-a;a=b;b=t;}
 }
 assert(error<S/10000000);
 CRow y;
 for(int i=0;i<J;++i)y[i]=floorS(total[i]);
 assert(dot(y,y)<W(4)*S*S);
 return y;
}
struct Node{
 I K,w;
 CRow row[2];
};
vector<Node> full[P];
void panel(int tile,I a,I b,vector<Node>& vec){
 for(int j=0;j<G;++j){
  I u=(a+b+(b-a)*nodes[j])/2;
  auto [k,d]=radial(u);
  I x=50*u-(2*(tile+L)+1);
  vec.push_back({k,(b-a)*weights[j]*d,{evaluate(tile,0,x),evaluate(tile,1,x)}});
 }
}
void panels(){
 interpolation();
 for(int t=0;t<P;++t)panel(t,rat(t+L,25),rat(t+L+1,25),full[t]);
 fprintf(stderr,"full panels done\n");
}
// Bound the damped trace by direct boxes in r=U-x, sin(z)=sech(r).
I sech(I y){I v=expi(-y);return 2*v/(1+sqr(v));}
I period(I a){
 I x=1,y=a;
 for(int j=0;j<11;++j){I t=(x+y)/2;y=rt(x*y);x=t;}
 return p/I(y.l,x.h);
}
I edge(I r){
 Z a=S,b=13*S;
 for(int j=0;j<30;++j){
  Z c=(a+b)/2;
  if(period(sqr(sech(pt(c)))).h<r.l)a=c;else b=c;
 }
 Z l=a;
 a=S;b=13*S;
 for(int j=0;j<30;++j){
  Z c=(a+b)/2;
  if(period(sqr(sech(pt(c)))).l>r.h)b=c;else a=c;
 }
 assert(period(sqr(sech(pt(l)))).h<r.l && period(sqr(sech(pt(b)))).l>r.h);
 return {l,b};
}
I atan0(I x){
 assert(x.norm()<S*51/100);
 I y=0,z=-sqr(x);
 for(int j=51;j>=1;j-=2)y=rat(1,j)+z*y;
 return widen(x*y);
}
I asin0(I x){
 assert(x.norm()<S/3);
 I y=1,z=sqr(x);
 for(int j=18;j>=1;--j)y=1+z*y*((2*j-1)*(2*j-1))/(2*j*(2*j+1));
 return widen(x*y);
}
I wedge(I r,int k){
 int n=2048;
 I U=edge(r);
 I a=sqr(sech(U)),sum=0;
 for(int i=0;i<n;++i){
  I q=U*I(rat(i,n).l,rat(i+1,n).h);
  I v=expi(-q),s=2*v/(1+sqr(v));
  I z=v.h<=S/2?2*atan0(v):p-2*atan0((1-v)/(1+v));
  I Y=a/s, y=asin0(Y);
  I x=U*rat(n-i-1,n);
  I w=pt(max(Z(0),co(2*p*x/r).h));
  I g=expi(-4*k*z);
  I num=1-g+w*(expi(-2*k*(z-y))-expi(-2*k*(z+y)));
  I h=num/((1+g)*(1-sqr(Y))*s*k);
  sum=sum+h/n;
 }
 return 2*sqr(p/r)*U*sum;
}
I inverseK(I r){
 Z a=rat(L,25).h,b=rat(R,25).l;
 for(int j=0;j<32;++j){
  Z m=(a+b)/2;
  if(radial(pt(m)).first.l>r.h)a=m;else b=m;
 }
 Z l=a;
 a=rat(L,25).h;b=rat(R,25).l;
 for(int j=0;j<32;++j){
  Z m=(a+b)/2;
  if(radial(pt(m)).first.h<r.l)b=m;else a=m;
 }
 assert(radial(pt(l)).first.l>r.h&&radial(pt(b)).first.h<r.l);
 I t(l,b);
 assert(t.err()<S/100000000);
 return t;
}
I func(I x){return x*110/(110-x);}
using Mat=array<CRow,J>;
using Grid=array<array<uint64_t,J>,J>;
// Accumulate upper blocks on a 2^-60 grid modulo 2^64.
struct Gram{
 Grid grid{};
 Z mass=0,energy=0;
 void add(const CRow& x,Z a,Z b){
  // x at precision 50. Outward estimates on total weight and norm.
  Z y=fit(W(mag(a))+mag(b));
  mass+=y;
  energy+=ceilS(W(y)*ceilS(dot(x,x)));
  assert(mass<12*S&&energy<7*S);
  int32_t xx[J],plus[J],minus[J];
  for(int j=0;j<J;++j){
   Z p=fit((W(a+b)*x[j])>>65),q=fit((W(a-b)*x[j])>>65);
   assert(mag(p)<=INT32_MAX&&mag(q)<=INT32_MAX);
   xx[j]=int32_t(x[j]>>25);plus[j]=int32_t(p);minus[j]=int32_t(q);
  }
  for(int i=0;i<Wd;++i){
   Z u=xx[i],v=xx[Wd+i];
   for(int j=0;j<Wd;++j){
    grid[i][j]+=uint64_t(u*plus[j]);
    grid[i][Wd+j]+=uint64_t(u*minus[Wd+j]);
    grid[Wd+i][Wd+j]+=uint64_t(v*plus[Wd+j]);
   }
  }
 }
 void apply(const vector<Node>& nodes,I r,I s,I c,int region,bool small){
  for(auto& item:nodes){
   I k=item.K,w=item.w,dp;
   I t=k*111/110;
   switch(region){
    case 0:dp=k/(r-t); break;
    case 1:dp=0;break;
    case 2:dp=func(rat(-3999,100));break;
    default:dp=-k/(t-r);
   }
   I dm=-k/(s+t);
   add(item.row[0],(w*(dp-c)).h,(w*(dm-c)).h);
   add(item.row[1],small?(w*(k/(3*r-t)-c)).h:0,(w*(-k/(3*s+t)-c)).h);
  }
 }
 void finish(Mat& result){
  for(int i=0;i<J;++i)for(int j=i;j<J;++j){
   result[i][j]=result[j][i]=Z(grid[i][j])>>10;
  }
 }
};
int panelIndex(Z x){return int(down(W(x)*25,S))-L;}
void integrate(I r,I s,I c,Z start,Mat& out){
 Z cut[4]={inverseK(s*19/20).l,start,inverseK(r*40/39).l,inverseK(4).h};
 assert(cut[0]>cut[1]&&cut[1]>cut[2]);
 assert((s/r).h<rat(1016,1000).l);
 Gram G;
 for(int tile=0;tile<P;++tile){
  I a=rat(tile+L,25),b=rat(tile+L+1,25);
  vector<Z> points;
  for(auto v:cut)if(a.h<v&&v<b.l)points.push_back(v);
  for(auto v:cut)assert(v<a.l||v>b.h||(a.h<v&&v<b.l));
  auto apply=[&](const vector<Node>& A,Z y){
   int region=(y<cut[0])+(y<cut[1])+(y<cut[2]);
   G.apply(A,r,s,c,region,y>cut[3]);
  };
  if(points.empty())apply(full[tile],(a+b).mid()/2);
  else{
   sort(points.begin(),points.end());
   for(size_t j=0;j<=points.size();++j){
    I e=j==points.size()?b:pt(points[j]);assert(e.l>a.h+10);
    vector<Node> piece;panel(tile,a,e,piece);apply(piece,(e+a).mid()/2);a=e;
   }
  }
 }
 G.finish(out);
}
pair<CRow,I> trace(Z a,Z b){
 Z mid=(a+b)/2;
 int t=panelIndex(mid);
 CRow u=evaluate(t,0,pt(mid)*50-(2*(t+L)+1));
 Z err=0;
 for(int j=panelIndex(a);j<=panelIndex(b);++j){
  I x=pt(a)*50-(2*(j+L)+1),y=pt(b)*50-(2*(j+L)+1);
  x=pt(max(-S,x.l));y=pt(min(S,y.h));
  Z e=0;
  for(I value:{x,y}){
   CRow v=evaluate(j,0,value);
   for(int i=0;i<J;++i)v[i]-=u[i];
   e=max(e,root(dot(v,v))+1);
  }
  for(int i=2;i<M;++i){
   W z=W(cn[j][0][i])*sqr(y-x).h*((i*i*i*i-i*i)/3);
   e+=up(z,8*S);
  }
  err=max(err,e);
 }
 return {u,pt(err)+rat(3,1000000)};
}
// Each Schur step rounds down in the positive semidefinite order.
bool positive(Mat& A){
 for(int k=0;k<J;++k){
  if(A[k][k]<=0)return false;
  for(int i=k+1;i<J;++i)for(int j=i;j<J;++j){
   Z cost=up(W(A[k][i])*A[k][j],A[k][k]);
   A[i][j]=fit(W(A[i][j])-cost-(i==j?J:0));
  }
 }
 return true;
}
I dualNorm(const CRow& t,int k){
 I norm=0;
 for(int z=0;z<2;++z)for(int i=0;i<H;++i){
  W a=0;
  for(int j=0;j<Wd;++j)a+=W(t[z*Wd+j])*U[z][j][i];
  int e=int(eig[z][i]);
  norm=norm+sqr(I(floorS(a),ceilS(a)))*rat(2*e,2*e+k*k);
 }
 return rt(norm);
}
bool check(int left,int right,int k,bool show=false){
 I r=rat(left,10000),s=rat(right,10000),c=func(rat(355,100)/r);
 Z a=inverseK(s).l,b=inverseK(r).h;
 auto [t,e]=trace(a,b);assert(e.h<rat(25,1000).l);
 I eta=e*3/4;
 I loss=rat(2,1000)+e*4/3;
 I norm=dualNorm(t,k);
 int sub=1+((right-left)*400/left);
 Z top=0;
 for(int i=0;i<sub;++i){
  I l=r+(s-r)*i/sub,h=r+(s-r)*(i+1)/sub;
  top=max(top,wedge(I(l.l,h.h),k).h);
 }
 I v=pt(top)-sqr(pt(max(Z(0),norm.l-e.h)));
 I cost=(rat(85,100)-rat(111,2*H))/(1+rat(k*k,4*H));
 assert(v.l>rat(1,100).h&&cost.l>S/2);
 I denom=pt((v/cost+eta).h);
 // Enclose U D^-1 U^t from above, keeping the two base axes separate.
 Mat G,project{},tmp;
 integrate(r,s,c,a,G);
 for(int z=0;z<2;++z){
  int r0=z*Wd;
  project[r0][r0]=S;
  Z d[H];
  for(int j=1;j<H;++j){
   d[j]=(rat(85,100)-loss-(1+c)/int(eig[z][j])).l;
   assert(d[j]>S/3);
  }
  for(int i=1;i<Wd;++i)for(int j=i;j<Wd;++j){
   Z y=0;for(int l=1;l<H;++l)y+=down(W(U[z][i][l])*U[z][j][l],d[l]);
   if(i==j)y+=Wd*H;
   assert(mag(y)<5*S);
   project[r0+i][r0+j]=project[r0+j][r0+i]=y;
  }
  G[r0][r0]-=(rat(85,100)-loss+(rat(z?284:144,1000)-1-c)/(1+z)).l;
 }
 // Congruence by project removes the inverse.
 I y[J];
 for(int i=0;i<J;++i){
  W a=dot(project[i],t);
  y[i]=I(floorS(a),ceilS(a));
  for(int j=0;j<J;++j)tmp[i][j]=floorS(dot(project[i],G[j]));
 }
 for(int i=0;i<J;++i)for(int j=i;j<J;++j){
  I val=y[i]*y[j]/denom;
  assert(val.err()<S/100000000);
  Z z=(i%Wd?project[i][j]:0)-floorS(dot(tmp[i],project[j]))+val.l;
  G[i][j]=z-(i==j?S/5000:0);
 }
 bool ok=positive(G);
 if(show||!ok){
  printf("band %d %d wedge %lld V %lld error %lld %d\n",left,right,(long long)top,(long long)v.h,(long long)e.h,int(ok));
  fflush(stdout);
 }
 return ok;
}
int band(int lo,int hi,int k){
 if(check(lo,hi,k))return 1;
 assert(hi>lo+1);
 int mid=(lo+hi)/2;
 return band(lo,mid,k)+band(mid,hi,k);
}
int main(){
 make_rows();basis();panels();
 int l=39269,total=0;
 for(auto [target,step,k]:vector<array<int,3>>{
  {42500,50,15},{50000,100,15},{60000,250,15},{80000,500,16},
  {100000,1000,16},{120000,1250,12},{160000,1600,8},{200000,2200,6},{240000,3000,5}}){
  int count=0;
  while(l<target){int h=min(l+step,target);count+=band(l,h,k);l=h;}
  printf("through %d: %d bands\n",target,count);
  fflush(stdout);total+=count;
 }
 printf("passed %d bands\n",total);
}

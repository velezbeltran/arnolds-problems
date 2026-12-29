// 1970-6, 17-disk90.md. C++20 with signed __int128.
#define CAP17
#include "17-geometry.cpp"
constexpr int N=2,L=2,D=(2*N+1)*(L+1),J=32,C=(M-1)/3;
using R=double;
R value(I x){return double(x.c)/S;}
I exact(R x){if(!isfinite(x)||abs(x)>100)throw Oversize();return I::raw(Z(round(x*S)));}
constexpr int m(int j){return abs(1+3*j);}
struct Geo{
 I lam[3][2*C+1]{},B[3][3]{};
 I gram[5][J][3]{},pot[2*N+1][J]{};
 Geo(Pos& t,bool pair){
  I border[2*C+1]{};
  I w=2*t.velocity, Y=t.y;
  I k=(2*w-3*t.d+Y)/w;
  if(mag(k).hi()>2*S)throw Oversize();
  for(int i=-C;i<=C;++i)if(i){
   int n=1+3*i;
   I f=t.X[M+n]*t.u*(1-n)*w*(n>0?1:-1)/m(i);
   I chi=-n-k*n*(i>0?1:-1)/(3*abs(i));
   border[i+C]=f;
   lam[0][i+C]=f*chi;
   B[0][0]=B[0][0]+sq(f)*chi;
  }
  lam[1][C-1]=-1;
  B[0][1]=B[1][0]=-border[C-1];
  B[1][1]=pair?I(1):pt17(100,107); B[2][2]=pair?pt17(10,3):I(1);
  if(pair){lam[2][C+1]=-1; B[0][2]=B[2][0]=-border[C+1];}
  I a=t.u*2/3,b=t.s*1000/188;
  for(int j=0;j<=4;++j){
   I r=j%2?b:I(1);
   int h=j?j:2;
   for(int i=0;i<h;++i)r=r*a;

   for(int i=0;i<7;++i){
    for(int z=0;z<3;++z){
     I q=0;
     for(int l=2;l>=0;--l)q=q*sq(b)+pt17(geom17[j][i][l][z],100000000);
     gram[j][h+2*i][z]=r*q;
    }
    r=r*sq(a);
   }
  }
  gram[0][0][0]=gram[0][0][2]=pt17(9985,10000);
  I center=3*t.d/2;
  for(int j=-N;j<=N;++j)if(j){
   I denom=center-(j<0?-w:w)/m(j), c=2*Y/denom;
   I z=(center-w+pt17(23,10000))/denom;
   if(z.lo()<=0||z.hi()>=S)throw Oversize();
   for(int l=0;l<=6;++l){
    pot[j+N][2+2*l]=l==6?c/(1-z):c;
    c=c*z;
   }
  }
 }
};
template<class T> struct Trial{
 T u[2*N+1][J]{};
 T v[J]{};
 void add(int i,T x){
  int l=i%(L+1),j=i/(L+1)-N;
  if(j)u[j+N][m(j)+2*l]=x;
  else{
   v[3+2*l]=x;
   v[1]=v[1]-x*6/((l+3)*(l+4));
   for(int a=1;a<=5+2*L;a+=2)u[N][a]=v[a]-(a>=3?v[a-2]:T(0));
  }
 }
};
R cv(I q,R){return value(q);}
I cv(I q,I){return q;}

template<class T>struct Resid{
 T a[2*C+1][J]{},b[2*C+1][J]{},lam[2*C+1]{};
 Resid(Geo& g,Trial<T>& u,int row){
  if(row>=0)for(int j=-C;j<=C;++j)lam[j+C]=cv(g.lam[row][j+C],T());
  for(int j=-N;j<=N;++j){
   int n=3*j+1;
   for(int p=m(j);p<=m(j)+2*L+(j==0?4:0);p+=2){
    T f=u.u[j+N][p];
    for(int l=-4;l<=4;++l){
     int h=j+l+C;
     for(int r=abs(l);r<=abs(l)+12+(l==0?2:0);r+=2){
      I *v=g.gram[abs(l)][r];
      T off=cv(v[1],T())*(l<0?-1:1);
      a[h][p+r]=a[h][p+r]-f*(cv(v[0],T())*p+off*n);
      b[h][p+r]=b[h][p+r]-f*(cv(v[2],T())*n-off*p)*(n+3*l);
     }
    }
    if(j){
     for(int r=2;r<=14;r+=2)
      b[j+C][p+r]=b[j+C][p+r]+f*cv(g.pot[j+N][r],T());
    }else b[C][p+2]=b[C][p+2]+u.v[p]*cv(pt17(2000,248),T());
   }
  }
 }
 T eval(Trial<T>& u){
  T w=0;
  for(int j=-N;j<=N;++j){
   for(int p=m(j);p<=m(j)+2*L+(j==0?4:0);p+=2){

    T q=lam[j+C];
    for(int r=(p%2?1:2);r<J;r+=2)q=q+(p*a[j+C][r]+b[j+C][r])/(p+r);
    w=w+q*u.u[j+N][p];
   }
  }
  return w;
 }
};
void choose(Geo& g,Trial<I>* u){
 R mat[D][D+3]{};
 Trial<R> t[D]{};
 for(int i=0;i<D;++i)t[i].add(i,1.);
 for(int i=0;i<D;++i){
  Resid<R> r(g,t[i],-1);
  for(int j=0;j<D;++j)mat[i][j]=-r.eval(t[j]);
  int m=i/(L+1)-N;
  for(int j=0;j<3;++j)mat[i][D+j]=value(g.lam[j][m+C]);
 }
 for(int i=0;i<D;++i){
  R x=mat[i][i];
  if(!(x>1e-11))throw Oversize();
  for(int j=i;j<D+3;++j)mat[i][j]/=x;
  for(int k=0;k<D;++k)if(k!=i){
   R z=mat[k][i];
   for(int j=i;j<D+3;++j)mat[k][j]-=mat[i][j]*z;
  }
 }
 for(int j=0;j<3;++j)for(int i=0;i<D;++i)u[j].add(i,exact(mat[i][D+j]));
}
struct Dual{
 I v[2*C+1][J]{};
 Dual(Resid<I>& r){
  for(int j=-C;j<=C;++j){
   int h=j+C,l=m(j);
   I sum=0; v[h][0]=r.lam[h];
   if(abs(j)<=N+4)for(int p=(l%2?1:2);p<J;p+=2){

    v[h][0]=v[h][0]+(l*r.a[h][p]+r.b[h][p])/(l+p);
    v[h][p]=(p*r.a[h][p]-r.b[h][p])/(l+p);
    if(!j)sum=sum+v[h][p]/(p+3);
   }
   if(!j){v[h][0]=0;v[h][3]=v[h][3]-6*sum;}
  }
 }
 I inner(Dual& t){
  I e=0;
  for(int j=-C;j<=C;++j){
   int h=j+C,l=m(j);
   e=e+v[h][0]*t.v[h][0]/l;
   if(abs(j)<=N+4)for(int p=(l%2?1:2);p<J;p+=2){
    I a=0;
    for(int q=(l%2?1:2);q<J;q+=2)a=a+t.v[h][q]/(p+q);
    e=e+v[h][p]*a;
   }
  }
  return e;
 }
};
int boxes=0,numerical=0;
void check(Geo& g){
 Trial<I> u[3]{};
 choose(g,u);
 Resid<I> r[3]={{g,u[0],0},{g,u[1],1},{g,u[2],2}};
 Dual v[3]={r[0],r[1],r[2]};
 I a[3][3]{};
 for(int i=0;i<3;++i)for(int j=i;j<3;++j){
  I cost=0;
  for(int l=-N;l<=N;++l)if(l)
   for(int p=m(l);p<=m(l)+2*L;p+=2)
    cost=cost+u[i].u[l+N][p]*g.lam[j][l+C];
  a[i][j]=g.B[i][j]-cost-r[i].eval(u[j])-v[i].inner(v[j])/pt17(155);
 }
 a[0][0]=a[0][0]-pt17(1,100000000);

 if(a[2][2].lo()<=0)throw Oversize();
 for(int i=0;i<2;++i)for(int j=i;j<2;++j)a[i][j]=a[i][j]-a[i][2]*a[j][2]/a[2][2];
 I det=a[0][0]*a[1][1]-sq(a[0][1]);
 if(a[0][0].lo()<=0||det.lo()<=0){
  throw Oversize();
 }
}
void verify(I s,I u){
 Pos t(s,u);
 t.solve();t.positions();
 if(t.velocity.lo()*2>S||t.velocity.hi()*2<pt17(900).lo())return;
 if(2*t.velocity.lo()<pt17(898).hi())throw Oversize();
 ++numerical;
 for(bool pair:{false,true}){Geo g(t,pair);check(g);}
}

void run(I s,I u,int n=0){
 try{
  verify(s,u);
  ++boxes;
  return;
 }catch(Oversize){}
 if(n>32){printf("failed %g %g after %d\n",double(s.c)/S,double(u.c)/S,boxes);exit(1);}
 int j=(s.rad()>u.rad())?0:1;
 I *x=j?&u:&s;
 Z a=x->lo(),m=x->c,b=x->hi();
 *x=I::var(j,a,m); run(s,u,n+1);
 *x=I::var(j,m,b); run(s,u,n+1);
}
int main(){run(I::var(0,0,pt17(188).hi()),I::var(1,5*S/4,3*S/2));printf("pass %d, %d\n",boxes,numerical);}


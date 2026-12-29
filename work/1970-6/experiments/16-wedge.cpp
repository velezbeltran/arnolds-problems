// Integer wedge proof for attempts/16-wedge.md. Dyadic arithmetic from 20-grid.h. Compile C++20
// with assertions and -fsanitize=undefined -fno-sanitize-recover=all.
#ifdef NDEBUG
#error Assertions are required.
#endif
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <compare>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
using W=__int128;
using Z=W;
constexpr int bits=44;
constexpr Z S=Z(1)<<bits;
struct Oversize{};
Z fit(W z){return Z(z);}
struct D{
 Z n;
 D():n(0){}
 D(int i):n(fit(W(i)*S)){}
 static D raw(W z){D a;a.n=fit(z);return a;}
 explicit operator int() const {return int(n/S);}
 auto operator<=>(const D&)const=default;
};
D operator+(D a,D b){return D::raw(W(a.n)+b.n);}
D operator-(D a){return D::raw(-a.n);}
D operator-(D a,D b){return a+(-b);}
D operator*(D a,D b){return D::raw(W(a.n)*b.n>>bits);}
D operator/(D a,D b){assert(b.n);return D::raw(W(a.n)*S/b.n);}
D& operator+=(D& a,D b){return a=a+b;}
D& operator-=(D& a,D b){return a=a-b;}
D& operator*=(D& a,D b){return a=a*b;}
D abs(D a){return a<0?-a:a;}
D up(D a){return D::raw(W(a.n)+1);}
D dn(D a){return D::raw(W(a.n)-1);}
D unit(int n){return D::raw(n);}
D radical(D x){
 assert(x>=0);if(x==0)return 0;
 W y=W(x.n)*S,r=1;
 while(r*r<y)r*=2;
 for(;;){W s=(r+y/r)/2;if(s>=r)return D::raw(r);r=s;}
}
struct I{
 D a,b;
 I(int n=0):a(n),b(n){}
 I(D x):a(x),b(x){}
 I(D x,D y):a(x),b(y){assert(a<=b);}
 D mid()const{return (a+b)/2;}
};
I operator+(I x,I y){return {x.a+y.a,x.b+y.b};}
I operator-(I x){return {-x.b,-x.a};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 auto a=x.a*y.a,b=x.a*y.b,c=x.b*y.a,d=x.b*y.b;
 return {min(min(a,b),min(c,d)),up(max(max(a,b),max(c,d)))};
}
I operator/(I x,I y){
 assert(y.a>0);
 return {dn(x.a/(x.a<0?y.a:y.b)),up(x.b/(x.b<0?y.b:y.a))};
}
#define MIX(OP) I operator OP(D x,I y){return I(x) OP y;} I operator OP(I x,D y){return x OP I(y);} \
 I operator OP(int x,I y){return I(x) OP y;} I operator OP(I x,int y){return x OP I(y);} \
 D operator OP(int x,D y){return D(x) OP y;} D operator OP(D x,int y){return x OP D(y);}
MIX(+)
MIX(-)
MIX(*)
MIX(/)
#undef MIX
I sq(I x){auto y=x*x;return {max(D(0),y.a),y.b};}
I root(I x){return {radical(x.a),up(radical(x.b))};}
I hull(I x,I y){return {min(x.a,y.a),max(x.b,y.b)};}
I clip(I x,I y){return {max(x.a,y.a),min(x.b,y.b)};}
I exponential(I x){
 assert(x.a>=-16&&x.b<=0);
 x=x/32;
 I y=1;
 for(int i=19;i>=1;i--)y=1+x*y/i;
 y=y+I(unit(-1),unit(1));for(int i=0;i<5;i++)y=sq(y);
 return y;
}
I sinpoint(I x){
 assert(x.a>=D(-1)/100&&x.b<D(8)/5);
 I y=1,z=sq(x);
 for(int j=25;j>=3;j-=2)y=1-z*y/(j*(j-1));
 return x*y+I(unit(-1),unit(1));
}
I k0(D::raw(1768559438007110LL>>(50-bits)),D::raw((1768559438007110LL>>(50-bits))+1));
I spos(I x){
 x=clip(x,{0,k0.b});
 return clip({sinpoint(x.a).a,x.b>=k0.a?D(1):sinpoint(x.b).b},{0,1});
}
struct Ke{I a,k,e;};
Ke agm(D z){
 I a=clip(exponential(-z),{0,1}),x=1,y=a,p=0,q=1;
 for(int i=0;i<9;i++){
  I pp=(x*p+y*q)/(x+y),qq=(p+q)/2;
  I xx=(x+y)/2,yy=root(x*y);
  x=xx;y=yy;p=pp;q=qq;
 }
 I k=k0/hull(x,y);
 return {a,k,k*hull(p,q)};
}

// Upper estimates for the second character in attempts/18-wedge.md.
#include <array>
D rat(int a, int b=1){return D::raw((W(a)*S)/b);}
I ex(I x){
 // nonpositive, to -81
 assert(x.b<=0 && x.a>=-82);
 I y=exponential(clip(x/8,{-16,0}));
 return sq(sq(sq(y)));
}
I csch(I x){
 assert(x.a>0);
 assert(x.b<=82); I e=ex(-x);
 return 2*e/(1-sq(e));
}
struct Orbit {D K; I z,a,t;D mass;};
Orbit orbit(D k){
 const static Ke base=agm(10);
 assert(base.k.b<12 && k>k0.b);
 I z;
 if(k>=12){
  z=I(10)+k-base.k+I(0,base.a.b);
 } else {
  D a=0,b=11;
  static const D kmax=agm(11).k.a;assert(kmax>12);
  for(int j=0;j<34;j++){
   D m=(a+b)/2;
   I w=agm(m).k;
   if(w.b<k)a=m; else if(w.a>k)b=m;
   else { I r=(k-w)/I(rat(78,100),1); a=max(a,m+r.a);b=min(b,m+r.b);break;}
  }
  z=I(a,b);
 }
 assert(z.a>=0&&z.b-z.a<rat(1,10000));
 I a=ex(-z),g=k0/k,x=1,y=root(1-sq(a));
 assert(a.b<rat(999,1000));
 for(int j=0;j<8;j++){I r=(x+y)/2;y=root(x*y);x=r;}
 I t=4*g*csch(2*k0*g/hull(x,y));
 I e=(k>=12?I(1-a.b,1):agm(z.a).e);
 D mass=(I(k)*a/(e*sq(k0))).b;
 return {k,z,a,t,mass};
}
void tails(){
 I e0=0,e1=0,e2=0,e3=0,e4=0;
 assert(orbit(rat(785,100)).t.a>up(rat(119,100)));
 D prev=k0.a,mass=up(rat(82,100));
 // round K bin endpoints down; use an upper envelope on any straddling bin
 for(int i=786;i<=20000;i++){
  D right=rat(i,500);
  I dm=(right-prev)*I(mass), gl=k0/right,gh=k0/prev;
  I weight=(right<rat(22549,1000)?I(right)/(rat(2355,100)-right):
       I(right)*(right+1)/rat(2355,1000));
  I w=clip(hull(0,weight-rat(19,100)),{0,2000});
  e0=e0+dm*sq(w);
  e1=e1+dm*right*right*right*right;
  I y=0,z=0;
  for(int j=3;j<=103;j+=2){
    I arg=2*k0*gl*j;
    I f=(arg.a>=40?I(0,unit(1)):csch(arg));
    I a=sq(4*gl*f);
    y=y+(j==103?3:1)*a;
    z=z+(j==103?3:1)*a*gh*gh*(2*j)*(2*j);
  }
  e2=e2+dm*weight*y;e3=e3+dm*weight*z;
  e4=e4+2*dm*right*right*(sq(4*gl*csch(2*k0*gl))+y);
  prev=right;mass=orbit(right).mass;
 }
 for(I x:{e0,e1,e2,e3,e4})printf("upper x1e8 = %lld\n",(long long)((W(x.b.n)*100000000+S-1)/S));
 fflush(stdout);
 assert(e0.b<sq(I(rat(579,10000))).a && e1.b<198);
 assert(e2.b<rat(135,100000)&&e3.b<rat(39,10000)&&e4.b<rat(174,10));
 assert((sq(I(105)/103)*ex(-8*sq(k0)/40)).b<rat(65,100));
 int i=0;
 for(int d:{2,4,5}){
   I sum=I(5)/4096;
   for(int k=-64;k<=64;k++)for(int l=-64;l<=64;l++){
     int n=k*k+l*l;
     if(n>=d)sum=sum+I(1)/(n-1)/(n-1);
   }
   assert(sum.b<sq(I(rat(array<int,3>{235,123,103}[i++],100))).a);
 }
}

I sinc(I x){
 I z=sq(x),p=1;
 assert(x.a>=0&&x.b<=2);
 for(int i=25;i>=3;i-=2)p=1-z*p/(i*(i-1));
 return p+I(unit(-1),unit(1));
}
I arcsineratio(I y){
 // asin(v)/v by half angle, y=v^2
 assert(y.a>=0&&y.b<=1);
 I d=2+2*root(1-y),z=y/d;
 assert(z.b<=rat(51,100));
 I a=1;
 for(int j=46;j>=1;j--)a=1+z*a*((2*j-1)*(2*j-1))/(2*j*(2*j+1));
 return 2*(a+I(0,unit(1)))/root(d);
}
struct Point {I x,s;};
struct Val {I h,r;bool on,maybe;};
Val eval(const Orbit &o,const Point &p){
 I w=2*p.x-o.z;
 if(w.a>=1)return {1/root(1-o.a),1,false,false};
 w.b=min(D(1),w.b);
 I a=ex((w-1));
 // exponent e^w reconstructed from e^(w-1) and e^-1
 a=a/exponential(I(-1))/sq(k0);
 I b=clip(a/p.s,{0,10}),c=clip(b/p.s,{0,10});
 I y=clip(o.a*I(min(D(1),c.a),min(D(1),c.b)),{0,o.a.b});
 I r=b*arcsineratio(y);
 assert(r.a>=0);
 return {1/root(1-y),{min(D(1),r.a),min(D(1),r.b)},c.b<=1,c.a<=1};
}
struct Entry {
 int32_t F,W,G,H,J,V,Z,R;
};
constexpr int bp=17;
int32_t rd(D a,bool high){
 Z q=high?-((-a.n)>>(bits-bp)):(a.n>>(bits-bp));
 assert(q>=-(128<<bp)&&q<=128<<bp);return int32_t(q);
}
struct Cell{Entry l,h;};
using Row=vector<Cell>;
Row profile(const Orbit &o,const Orbit &p,const vector<Point>&grid,D dx){
 Row out;
 I a0=0;
 const I freq=2*k0/I(o.K,p.K);
 Val w0=eval(p,grid[0]);
 for(size_t j=0;w0.maybe;j++){
   assert(j+1<grid.size());
   Val v=eval(o,grid[j+1]),w=eval(p,grid[j+1]);
   I L=I(w0.h.a,v.h.b)/I(grid[j].s.a,grid[j+1].s.b);
   I t=a0+L*dx;
   bool on=v.on;
   I phase=clip(freq*I(a0.a,t.b),{0,k0.b});
   phase.a=max(D(0),phase.a); if(!on)phase.b=k0.b;
   I F=spos(k0-phase),W=L*freq*spos(phase),V=L*freq*F;
   if(!on)F.a=W.a=V.a=0;
   I r(w0.r.a,v.r.b);
   I P=(I(1)/6-sq(r)/2)*W;
   I A=hull((I(1)/3-r.a+sq(r.a)/2),(I(1)/3-r.b+sq(r.b)/2))*W;
   array<I,8> items={F,W,4*F/3+P,P,A,V,(1-r)*V,W*sq(r)/2};
   assert(F.a>=0&&W.a>=0&&V.a>=0&&r.a>=0&&r.b<=1);
   Cell f;
   auto make=[&](bool high){
     array<int32_t,8> k{};
     for(int i=0;i<8;i++)k[i]=rd(high?items[i].b:items[i].a,high);
     return Entry{k[0],k[1],k[2],k[3],k[4],k[5],k[6],k[7]};
   };
   f.l=make(false);f.h=make(true);
   out.push_back(f);
   w0=w;a0=t;
 }
 return out;
}


struct Gram {I d,v;};
Z product(Z x,Z a,Z b){return x*(x>=0?a:b);}
Gram gram(const Row&A,const Row&B,D dx){
 assert(A.size()<=B.size()&&A.size()<=5000);
 Z dl=0,dh=0,vl=0,vh=0;
 for(size_t i=0;i<A.size();i++){
   Entry a=A[i].l,b=A[i].h,c=B[i].l,d=B[i].h;
   dl+=product(a.G,c.F,d.F)+product(c.H,a.F,b.F)+product(a.J,c.W,d.W)+Z(a.W)*c.R;
   dh+=product(b.G,d.F,c.F)+product(d.H,b.F,a.F)+product(b.J,d.W,c.W)+Z(b.W)*d.R;
   vl+=Z(a.Z)*c.V; vh+=Z(b.Z)*d.V;
 }
 auto exact=[&](Z l,Z h){
   return I(D::raw((W(l)*dx.n)>>(2*bp)),D::raw(-((-W(h)*dx.n)>>(2*bp))));
 };
 return {exact(dl,dh),exact(vl,vh)};
}
void certify(int rule){
 vector<D> K;
 for(D x=rat(1572,1000);x<k0.a+rat(3,10);x=x+(x-k0.a)*rat(8,100))K.push_back(x);
 int lo=rule==0?785:rule==1?1000:1600;
 int hi=rule==0?1000:rule==1?1600:8000;
 D dx=rat(3<<rule,1000);
 for(D x=k0.a+rat(3,10);x<rat(hi,100);){
    K.push_back(x);
    x+=rat(rule==0?10:rule==1?16:x<12?25:x<20?65:x<40?200:600,1000);
 }
 K.push_back(up(rat(hi,100)));K.push_back(rat(lo,100));
 sort(K.begin(),K.end());
 int n=int(K.size())-1;
 int idx=int(lower_bound(K.begin(),K.end(),rat(lo,100))-K.begin());
 vector<Orbit> O;
 vector<Point> grid;
 for(int j=0;j<4850&&D(j)*dx<=41;j++){
   D x=D(j)*dx;
   I s=sinc(k0*ex(-x));
   grid.push_back({x,s});
 }
 for(D x:K)O.push_back(orbit(x));
 assert(O[0].a.a>up(rat(998,1000)));
 vector<Row> profiles;
 for(int i=0;i<n;i++)profiles.push_back(profile(O[i],O[i+1],grid,dx));
 printf("profiles %d max size %zu\n",n,profiles.back().size());fflush(stdout);
 vector<vector<Gram>> G(n,vector<Gram>(n));
 for(int i=0;i<n;i++)for(int j=i;j<n;j++)G[j][i]=G[i][j]=gram(profiles[i],profiles[j],dx);
 printf("Gram ready\n");fflush(stdout);
 for(int cond=0;cond<2;cond++){
   I c=cond?I(4)/3:I(5)/4,d=cond?I(4)/3:I(6)/5,e=cond?I(0):I(2)/5;
   vector<I> t(n);
   vector<vector<I>> A(n,vector<I>(n));
   for(int i=0;i<n;i++){
     t[i]=I(O[i].t.a,O[i+1].t.b);
     for(int j=0;j<=i;j++)A[j][i]=A[i][j]=c*G[i][j].d+d*G[i][j].v;
   }
   Z best=0;
   for(int j=idx;j<n;j++){
     D r=K[j],s=K[j+1];
     assert(A[j][j].a>=0);
     vector<I> q(n),l(n),E(n);
     vector<Z> mass(n);
     int m=0;
     for(;m<=j&&K[m]<min(D(40),s-rat(25,1000));m++){
       D k=K[m+1];
       I w=I(O[m].mass)*(k-K[m])*k/max(r-k,rat(25,1000));
       mass[m]=-((-w.b.n)>>(bits-27));
       assert(mass[m]>=0 && mass[m]<(Z(1)<<27));
       q[m]=t[m]/t[j];
       l[m]=2*k0*t[m]*(I(1)/I(K[m],k)-I(1)/I(r,s));
       l[m].a=max(D(0),l[m].a);
       E[m]=A[m][j];
     }
     W sum=0;
     for(int x=0;x<m;x++){
       I Q=A[j][j]*q[x],P=e*l[x];
       for(int y=0;y<=x;y++){
         I z=A[x][y]-E[x]*q[y]-E[y]*q[x]+Q*q[y]+P*l[y];
         Z h=-((-max(abs(z.a),abs(z.b)).n)>>(bits-21));
         assert(h<(Z(1)<<31));
         sum+=W(h)*h*mass[x]*mass[y]*(x==y?1:2);
       }
     }
     best=max(best,fit((sum*1000000)>>96));
   }
   printf("%d HS^2 x 1e6 floor %lld\n",cond,(long long)best);fflush(stdout);assert(best<490000);
 }
}
int main(){
 tails();
 for(int i=0;i<3;i++)certify(i);
 puts("all wedge checks passed");
}

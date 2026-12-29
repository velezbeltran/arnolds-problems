// Candidate certificate for 17-seam.md, adapted from 16-pair.cpp.
#include <algorithm>
#include <cfenv>
#include <limits>
#ifdef NDEBUG
#error Assertions are required.
#endif
#include <bit>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
using namespace std;
inline double up(double x) {
    assert(isfinite(x));
    if (x==0) return 0x1p-1074;
    return bit_cast<double>(bit_cast<uint64_t>(x)+(x>0?1:-1));
}
inline double dn(double x) {return -up(-x);}
struct I{
    double a,b;
    I(double x=0):a(x),b(x){}
    I(double x,double y):a(x),b(y){assert(a<=b);}
};
I operator+(I x,I y){return {dn(x.a+y.a),up(x.b+y.b)};}
I operator-(I x){return {-x.b,-x.a};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
    auto a=x.a*y.a,b=x.a*y.b,c=x.b*y.a,d=x.b*y.b;
    return {dn(min(min(a,b),min(c,d))),up(max(max(a,b),max(c,d)))};
}
I operator/(I x,I y){assert(y.a>0);return x*I(dn(1/y.b),up(1/y.a));}
I sq(I x){auto y=x*x;return {max(0.,y.a),y.b};}
I root(I x){assert(x.a>=0);return {max(0.,dn(sqrt(x.a))),up(sqrt(x.b))};}
I hull(I x,I y){return {min(x.a,y.a),max(x.b,y.b)};}
I exponential(I x){
    assert(x.a>=-16&&x.b<=16);
    x=x/32;
    I y=I(1)+I(-1.e-17,1.e-17);
    for(int i=19;i>=1;i--)y=1+x*y/i;
    y=y+I(-1e-23,1e-23); for(int i=0;i<5;i++)y=sq(y);
    return y+I(-1e-19,1e-19);
}
I k0(1.5707963267948965,1.570796326794897);
struct Ke{I a,k,e;};
Ke agm(double z){
    I a=1/exponential(z),x=1,y=a,p=0,q=1;
    for(int i=0;i<9;i++){
        I pp=(x*p+y*q)/(x+y),qq=(p+q)/2;
        I xx=(x+y)/2,yy=root(x*y);
        x=xx;y=yy;p=pp;q=qq;
    }
    I k=k0/hull(x,y);
    return {a,k,k*hull(p,q)};
}
I nome(I a,I K){
    I x=1,y=root(1-sq(a));
    for(int i=0;i<6;i++){
        I xx=(x+y)/2;
        y=root(x*y);x=xx;
    }
    return exponential(-2*sq(k0)/(K*hull(x,y)));
}
I cost(double zl,double zr,int b,int upper=0){
 auto l=agm(zl),r=agm(zr);
 I a=hull(l.a,r.a),K=hull(l.k,r.k),E=hull(l.e,r.e);
 I a2=sq(a),A=1-a2,g=k0/K;
 if(zl==0){assert(zr<=1./128&&b>=5);return I(0,1e-6);}
 I R=1/(2*a2/A+2*sq(E/K)),T=sq(g)/(2*A),dt=sq(g)/A;
 I q=nome(a,K);
 I sum=0,qp=1;
 for(int j=0;j<b;j++)qp=qp*q;
 if(upper>0){
   for(int j=b;j<=upper;j+=2){
     sum=sum+16*qp/sq(1+qp)*(T+R*sq(dt*(1-qp)/(1+qp)));
     qp=qp*sq(q);
   }
 }else sum=16*qp/(1-sq(q))*(T+R*sq(dt));
 return (I(zr)-zl)*a*K/(2*sq(k0))*sum;
}
void costs(){
 const int M=1024;
 I c1=0,c2=0,c3=0,c4=0;
 for(int i=0;i<14*M;i++){
  double l=i*1./M,r=(i+1)*1./M;
  c1=c1+cost(l,r,5);
  if(agm(r).k.b>9)c2=c2+cost(l,r,1);
  if(agm(r).k.b>(I(302)/100).a)c3=c3+cost(l,r,3);
  if(agm(r).k.b>(I(302)/100).a)c4=c4+cost(l,r,3,3);
 }

 printf("upper %.8f %.8f %.8f %.8f\n",c1.b,c2.b,c3.b,c4.b);
 assert(c1.b<.00245&&c2.b<.00068&&c3.b<.0188&&c4.b<.0135);
}
int main(){
    static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
    assert(fegetround()==FE_TONEAREST);
    costs();
    puts("All integral bounds passed.");
}


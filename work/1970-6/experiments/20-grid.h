// Outward dyadic arithmetic for the angular comparisons. Compile C++20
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
#ifdef ANGULAR_WIDE
using Z=W;
#else
using Z=int64_t;
#endif
constexpr int bits=44;
constexpr Z S=Z(1)<<bits;
struct Oversize{};
#ifdef ANGULAR_WIDE
Z fit(W z){return Z(z);}
#else
Z fit(W z){if(z< -INT64_MAX||z>INT64_MAX)throw Oversize();return Z(z);}
#endif
struct D{
 Z n;
 D():n(0){}
 D(int i):n(fit(W(i)*S)){}
 static D raw(W z){D a;a.n=fit(z);return a;}
 explicit operator int() const {assert(n>=0&&n/S<100);return int(n/S);}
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
I nome(I a,I K){
 I x=1,y=root(1-sq(a));
 for(int i=0;i<6;i++){
  I xx=(x+y)/2;
  y=root(x*y);x=xx;
 }
 return exponential(-2*sq(k0)/(K*hull(x,y)));
}

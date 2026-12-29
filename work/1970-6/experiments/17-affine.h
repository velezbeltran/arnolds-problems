// 1970-6, see attempts/17-geometry.md. C++20 with signed __int128.
// Affine arithmetic with two shared variables.
#include <cstdlib>
#include <cassert>
#include <cstdio>
#include <algorithm>
#include <cstdint>
#include <cmath>
using namespace std;
using Z=int64_t;
using W=__int128;
constexpr int bits=44;
constexpr Z S=Z(1)<<bits;
struct Oversize{};
Z fit(W z){if(z<-(W(1)<<59)||z>(W(1)<<59))throw Oversize();return Z(z);}
Z up(W z){return fit(-((-z)>>bits));}
struct I{
 Z c,a[2]{},e{};
 I(Z x=0):c(fit(W(x)*S)){}
 static I raw(Z n,Z r=0){I y;y.c=fit(n);y.e=fit(r);return y;}
 Z lin()const{return abs(a[0])+abs(a[1]);}
 Z rad()const{return lin()+e;}
 Z lo()const{return c-rad();}
 Z hi()const{return c+rad();}
 static I var(int j,Z lo,Z hi){I r=raw((lo+hi)>>1);r.a[j]=fit(hi-r.c);return r;}

};
I operator-(I x){x.c=-x.c;for(Z &n:x.a)n=-n;return x;}
I operator+(I x,I y){x.c=fit(x.c+y.c);for(int i=0;i<2;i++)x.a[i]=fit(x.a[i]+y.a[i]);x.e=fit(x.e+y.e);return x;}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 I t=I::raw(fit(W(x.c)*y.c>>bits));
 for(int i=0;i<2;i++)t.a[i]=fit((W(x.a[i])*y.c+W(x.c)*y.a[i])>>bits);
 t.e=fit(up(W(abs(x.c))*y.e+W(abs(y.c))*x.e+W(x.rad())*y.rad())+5);return t;
}
I sq(I x){return x*x;}
I operator/(I x,I y){
 Z l=y.lo();if(l<=0)throw Oversize();
 I t=I::raw(fit(W(x.c)*S/y.c));
 for(int i=0;i<2;i++)t.a[i]=fit((W(x.a[i])*S-W(t.c)*y.a[i])/y.c);
 W loss=W(5)*y.c+W(x.e)*S+W(abs(t.c))*y.e+W(t.lin())*y.rad();
 t.e=fit(loss/l+1);return t;
}
I reciprocal(I x){return I(1)/x;}
Z rt0(Z x){
 if(x<=0)throw Oversize();
 W y=W(x)*S;
 Z r=Z(sqrt(double(y)));
 while(W(r)*r>y)--r;
 while(W(r+1)*(r+1)<=y)++r;
 return r;
}
I rt(I x){
 if(x.lo()<=0)throw Oversize();
 I u=I::raw(rt0(x.c));
 for(int i=0;i<2;i++)u.a[i]=fit(W(x.a[i])*S/(2*u.c));
 Z q=rt0(x.lo())+u.c-u.lin();
 if(q<=0)throw Oversize();
 u.e=fit((W(11)*u.c+W(x.e)*S+W(u.lin())*u.lin())/q+1);
 return u;
}

I pt17(Z n,int base=1000){
 W v=W(n)*S/base;
 return I::raw(fit(v),1);
}
I mag(I x){return I::raw(fit(abs(x.c)+x.rad()));}
I cube(I x){return sq(x)*x;}
I widen(I x,Z e){x.e=fit(W(x.e)+e);return x;}


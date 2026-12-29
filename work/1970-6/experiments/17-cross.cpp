// See attempts/17-secondary.md, 1970-6. C++20 with signed __int128.
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
using namespace std;
using Z=long long;
using W=__int128;
constexpr int bits=40;
constexpr Z S=Z(1)<<bits;
struct Split{};
Z fit(W n){
 if(n<-(W(1)<<60)||n>(W(1)<<60)) throw Split();
 return Z(n);
}
struct I {
 Z a,b;
 I(Z x=0):a(fit(W(x)*S)),b(a){}
 I(Z x,Z y):a(fit(x)),b(fit(y)){}
};
I operator-(I x){return {-x.b,-x.a};}
I operator+(I x,I y){return {x.a+y.a,x.b+y.b};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 auto [a,b]=minmax({W(x.a)*y.a,W(x.b)*y.a,W(x.a)*y.b,W(x.b)*y.b});
 return {fit(a>>bits),fit((b>>bits)+1)};
}
I operator/(I x,I y){
 if(y.a<=0)throw Split();
 return {fit(W(x.a)*S/(x.a<0?y.a:y.b)-1),
         fit(W(x.b)*S/(x.b<0?y.b:y.a)+1)};
}
Z rt(Z n){
 W z=W(n)*S;
 Z r=Z(sqrt(double(z)));
 while(W(r)*r>z)--r;
 while(W(r+1)*(r+1)<=z)++r;
 return r;
}
I root(I x){
 if(x.a<0)throw Split();
 return {rt(x.a),rt(x.b)+1};
}
I sq(I x){return x*x;}
I cube(I x){return x*x*x;}
// Decimal fractions below are exact with the indicated denominator.
I pt(Z n){return I(n)/1000;}
void between(I x,int lo,int hi){
 if(x.a*1000<W(S)*lo||x.b*1000>W(S)*hi)throw Split();
}
void lower(I x,int lo){
 if(W(x.a)*1000<W(S)*lo)throw Split();
}
I pi0=I(314159)/100000+I(0,S/100000+1);
I series(I t,int sign){ // atan for sign=-1, atanh for sign=+1
 between(t,-580,580);
 I y=sign*sq(t),r=0;
 for(int i=47;i>=1;i-=2)r=I(1)/i+y*r;
 return t*r+I(-1,1);
}
I log2val=2*series(I(1)/3,1);
int passed=0,skipped=0;
Z worst[2]={100*S,100*S};
void test(I h,I t,bool){
 I A=root(1+sq(t)),k=t*(2*h-A)/(1-sq(t));
 if(k.a>pt(190).b){skipped++;return;}
 I u=1/A-(2*h-A)/(1-sq(t));
 I D=4/sq(A)-4*u*A;
 I sig=root(3*D)/4;
 I Dpq=D/sq(u),mid=2*(k/u+t);
 I half=root(Dpq+sq(mid)),p=half+mid,q=half-mid;
 I tan0=2*sig*A/3;
 I Q=2*series(tan0,-1);
 I C=4*Dpq/half/sq(A)*root(1+sq(tan0));
 between(u,220,510);between(sig,500,745);between(Q,720,940);
 between(C,8000,31000);between(p,2600,9300);between(q,1450,6800);
 if(sig.a<=pt(560).b)between(C,8000,13000);
 lower(sig,505);if(sig.a<=pt(520).b)between(C,8000,9300);

 between(sig,555,698);between(C,9700,20300);between(Q,750,880);
 between(A,999,1071); lower(2/sq(A)*root(1+sq(tan0)),1870);
 between(t,-1,380);
 between(p,2740,8000);between(q,1700,5200);
 if(sig.a<pt(565).b)between(C,9700,10700);
 if(sig.a<pt(590).b)between(C,9700,12000);
 ++passed;
}
void check(I h,I t,bool n,int dep=0){
 try{test(h,t,n);return;}catch(Split){}
 if(dep>40){
  printf("failed %.9g %.9g\n",double(h.a)/S,double(t.a)/S);
  exit(1);
 }
 if((h.b-h.a)*3>t.b-t.a){
  Z m=(h.a+h.b)/2;
  check(I(h.a,m),t,n,dep+1);check(I(m,h.b),t,n,dep+1);
 }else{
  Z m=(t.a+t.b)/2;
  check(h,I(t.a,m),n,dep+1);check(h,I(m,t.b),n,dep+1);
 }
}
int main(){
 I t(0,pt(620).b);
 check(I(pt(750).a,pt(824).b),t,true);
 printf("%d passed %d skipped\n",passed,skipped);
 return 0;
}

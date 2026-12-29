// Hexagon first resonance, see attempts/20-hex.md.
#define ANGULAR_WIDE
#include "20-grid.h"
#include <array>
// Scaled Taylor jets. The final two components are unused after two derivatives.
constexpr int N=8;
struct J{
 I a[N+1]{};
 J(I b=0){a[0]=b;}
 J(int b){a[0]=b;}
 I& operator[](int j){return a[j];}
};
J operator+(J x,J y){for(int j=0;j<=N;j++)x[j]=x[j]+y[j];return x;}
J operator-(J x){for(int j=0;j<=N;j++)x[j]=-x[j];return x;}
J operator-(J x,J y){return x+(-y);}
J operator*(J x,J y){J v;for(int j=0;j<=N;j++)for(int i=0;i<=j;i++)v[j]=v[j]+x[i]*y[j-i];return v;}
J operator/(J x,J y){for(int j=0;j<=N;j++){
 for(int i=0;i<j;i++)x[j]=x[j]-x[i]*y[j-i]; x[j]=x[j]/y[0];}return x;}
J rt(J x){x[0]=root(x[0]);for(int j=1;j<=N;j++){
 for(int i=1;i<j;i++)x[j]=x[j]-x[i]*x[j-i]; x[j]=x[j]/(2*x[0]);}return x;}
J der(J x){for(int i=0;i<N;i++)x[i]=(i+1)*x[i+1];x[N]=0;return x;}
J sq(J x){return x*x;}
J ld(J x){return der(x)/x;}
array<J,3> calc(I xx){
 J z(xx);z[1]=1;J r=3-z, b=r*r*(1+r)/4;
 J m=z*z*z*(1+r)/(16*r*r*r),d=sq(z/(2*r));
 J F,U;
 I c=1,store[40];
 for(int j=0;j<=39;j++){
  c=j?c*sq(I(2*j-1)/(2*j)):I(1);
  store[j]=c;
 }
 for(int l=39;l>=0;l--){
    F=F*m+J(store[l]);U=U*m+J(store[l]*(2*l+1)/(2*l+2));
 }
 // Holomorphic tail on radius 1/10, including derivatives through order 8.
 for(int j=0;j<=N;j++){F[j]=F[j]+I(unit(-1),unit(1));U[j]=U[j]+I(unit(-1),unit(1));}
 J O=rt(3*r*r*r)/(6*F),p=z*b/(25*sq(O));
 assert(p[0].b<D(1)/2);
 J M=1-d*U/F, a=b*M;
 J D0=(3-z/(1+r)+3*z/r)*b*(d-m*U/F)/(r*rt(3*r*r*r)*(1-m));
 J L=1/(8*rt(1-m));
 J P=a/(1+L*(sq(d)/M+sq(D0)*M/(1-p))/(1-d));
 J T=sq(O)/a*(1-p*sq(d)*L/(M*(1-p)));
 J q;
 for(int i:{36,51,73,102,144,201,279,381,504,631,114})q=q*z+i;
 q=q*z*z*z/1000000;
 J v=-ld(O);
 J l=(1+z*ld(a))/2+z*v;
 J e=1+z*ld(P)+2*l+z/r+z*v;
 J A=z*z*(der(v)-sq(v)+2*v*q)+z*e*v-z*r*r/P;
 J B=l-z*der(l)-e*l+l*l+r*r*T/P-z*z*(der(q)+sq(q))-z*e*q;
 return {A,A+(1-14/(25*O))*B,O};
}

int main(){
 for(int k=0;k<142;k++){
  D a=D(k)/100,b=D(k+1)/100,x=(a+b)/2;
  auto z=calc(I(a,b)),y=calc(x);
  I dist=I(a-x,b-x);
  for(int i=0;i<2;i++){
   if(k<5){
    // Enclose the fourth derivative divided by 4!, using a second order remainder.
    I coeff=y[i][4]+5*y[i][5]*dist+15*z[i][6]*sq(dist);
    assert(coeff.a>0);
   }else{
    I q=z[i][4];
    for(int j=3;j>=0;--j)q=y[i][j]+dist*q;
    assert(q.a>0);
   }
  }
 }
 assert(calc(D(142)/100)[2][0].b<D(14)/25);
 puts("Hexagonal first resonance passed 142 panels.");
}

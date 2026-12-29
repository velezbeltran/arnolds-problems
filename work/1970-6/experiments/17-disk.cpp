// Sharpened angular averages for the principal disk.
// Adapted from 20-hex.cpp, including Taylor jet arithmetic.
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
 J moment[7];
 I c[46]; c[0]=1;
 for(int i=1;i<=45;i++)c[i]=c[i-1]*(2*i-1)/(2*i);
 for(int k=0;k<=6;k++){
  for(int n=39;n>=0;n--)moment[k]=moment[k]*m+J(c[n]*c[n+k]);
  for(int j=0;j<=N;j++)moment[k][j]=moment[k][j]+I(unit(-1),unit(1));
 }
 J F=moment[0];
 for(int k=1;k<=6;k++)moment[k]=moment[k]/F;
 moment[0]=1;
 J O=rt(3*r*r*r)/(6*F),p=z*b/(25*sq(O));
 assert(p[0].b<D(1)/2);
 J a=b*(1-d*moment[1]);
 J D0=(3-z/(1+r)+3*z/r)*b*(d-m*moment[1])/(r*rt(3*r*r*r)*(1-m));
 // Centered moments. Entry k at stage l is E[X^k (X-1/2)^l].
 J h[5][7];
 for(int j=0;j<=6;j++)h[0][j]=moment[j];
 for(int l=1;l<=4;l++)for(int j=0;j+l<=6;j++)h[l][j]=h[l-1][j+1]-h[l-1][j]/2;
 J V=1-d/2,W=1-p*V;
 J f1,f2,f3,t1=1,t2=1;
 for(int l=0;l<=4;l++){
   J b1=t1/(l<4?V:1-d),b2=t2/(l<4?W:1-p);
   f1=f1+h[l][0]*b1;
   f2=f2+(h[l][1]-h[l][2])*(b1+p*b2);
   f3=f3+(h[l][0]-d*h[l][1])*b2;
   t1=t1*d/V;t2=-t2*p*d/W;
 }
 J P=b/(f1+sq(D0)*f2),T=sq(O)/b*(1/f3+p);
 J q;
 for(int i:{-226418,635587,-716990,515500,176123})q=q*z+J(I(i)/1000000000);
 q=q*z*z*z/sq(1-11*z/20);
 J v=-ld(O);
 J l=(1+z*ld(a))/2+z*v;
 J e=1+z*ld(P)+2*l+z/r+z*v;
 J A=z*z*(der(v)-sq(v)+2*v*q)+z*e*v-z*r*r/P;
 J B=l-z*der(l)-e*l+l*l+r*r*T/P-z*z*(der(q)+sq(q))-z*e*q;
 return {A,A+(1-49/(100*O))*B,O};
}

int main(){
 for(int k=0;k<775;k++){
  D a=D(k)/500,b=D(k+1)/500,x=(a+b)/2;
  auto z=calc(I(a,b)),y=calc(x);
  I dist=I(a-x,b-x);
  for(int i=0;i<2;i++){
   if(k<25){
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
 assert(calc(D(155)/100)[2][0].b<D(49)/100);
 puts("Hexagonal first resonance passed 775 panels through .49.");
}


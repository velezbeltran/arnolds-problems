// Integer variant of 17-seam.cpp. See 20-grid.md.
#include "20-grid.h"
I cost(D zl,D zr,int b,int upper=0){
 auto l=agm(zl),r=agm(zr);
 I a=hull(l.a,r.a),K=hull(l.k,r.k),E=hull(l.e,r.e);
 I a2=sq(a),A=1-a2,g=k0/K;
 if(zl==0){assert(zr<=D(1)/128&&b>=5);return I(0,up(D(1)/1000/1000));}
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
  D l=i*D(1)/M,r=(i+1)*D(1)/M;
  c1=c1+cost(l,r,5);
  if(agm(r).k.b>9)c2=c2+cost(l,r,1);
  if(agm(r).k.b>(I(302)/100).a)c3=c3+cost(l,r,3);
  if(agm(r).k.b>(I(302)/100).a)c4=c4+cost(l,r,3,3);
 }

 printf("upper units %lld %lld %lld %lld\n",(long long)c1.b.n,(long long)c2.b.n,(long long)c3.b.n,(long long)c4.b.n);
 assert(c1.b<D(245)/100000&&c2.b<D(68)/100000&&c3.b<D(188)/10000&&c4.b<D(135)/10000);
}
int main(){
    costs();
    puts("All integral bounds passed.");
}


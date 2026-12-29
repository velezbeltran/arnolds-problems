// 1970-6. Polar metric comparison in the principal cap.
#define INTERMEDIATE18
#include "18-high.cpp"
struct Law {
 static constexpr int N=34;
 I h[N+1];
 explicit Law(I c){
  I a=4/(3*(1+sq(c)));
  I b[N+1],r[N+1],p[N+1],u[N+1];
  b[0]=1;p[0]=1;
  for(int i=1;i<=N;++i){
   b[i]=b[i-1]*(3*i-2)/(3*i);
   r[i]=a*b[i-1]-b[i];
   p[i]=((3*i*i-3*i+1)*p[i-1]-(i>1?(i-1)*(i-1)*p[i-2]:I(0)))/(3*i*i);
  }
  for(int i=N;i>=0;--i){
   for(int j=N-i;j>0;--j){
    I s=0;
    for(int k=1;k<=j;++k)s=s+u[j-k]*r[k];
    u[j]=s;
   }
   u[0]=p[i];
  }
  for(int i=0;i<=N;++i)
   for(int j=0;j<=i;++j)h[i]=h[i]+b[j]*u[i-j];
 }
 void get(I v,I& w,I& beta,I& b)const{
  I t=sq(v),g=0,r=0,p=0;
  assert(t.b<.216);
  for(int i=N;i>0;--i){
   g=h[i]+t*g;
   r=h[i]/(i+1)+t*r;
   p=i*h[i]+t*p;
  }
  g=g+pm(1.e-7);r=r+pm(1.e-7);p=p+pm(1.e-5);
  I H=1+t*g;
  w=(1-t)*p/H;
  beta=(r-(H+1)*g)/sq(H);
  b=1+t*beta;
 }
};
struct Cap:Cell{
 I beta,b;
 Cap(I C,I V,const Law& f):Cell(0,C){
  v=V;m=1-sq(v);
  f.get(v,w,beta,b);
 }
 bool test(int n){
  if(!endpoints())return false;
  I limit=I(441)/10000/(Q+I(21)/100*v*rt(Q));
  for(I yy:Y){
   I eta=0;
   for(int i=0;i<n;++i){
    I z=yy*(I(n-i-1,n-i)/n),p=c+v*z,J=1+sq(p);
    I U=z*(1-sq(z)/J),T=c+v*U;
    I delta=-2*c*U+v*(sq(T)/3-1),P=A+v*delta;
    I a=P/A;
    I D=m*(c*(-9*A+(11+3*c2)*sq(v))*U+v*(-2-c2+3*sq(c2)+2*sq(v)+(3+c2-I(10)/3*sq(v))*sq(T)))/(3*sq(P));
    I dlt=sq(z)-J;
    I g=sq(A)*sq(z)-4*(sq(A)+c*A*v*z+sq(v)*dlt)*dlt;
    if(g.a<=0||a.a<=0||b.a<=0)return false;
    I val=(v*w+D)*Q/(d*rt(g));
    I next=eta-(yy/n)*val;
    I cost=sq(delta/A-v*beta)/(a*b)+9*a*b*sq(hull(eta,next))/(A*sq(m));
    if(cost.b>=limit.a)return false;
    eta=next;
   }
  }
  return true;
 }
};
int main(){
 constexpr int M=160,N=240,n=128;
 for(int i=0;i<M;++i){
  I c=I(192)/1000*I(i,i+1)/M;
  Law f(c);
  for(int j=0;j<N;++j){
   I v=I(464)/1000*I(j,j+1)/N;
   if(!Cap(c,v,f).test(n)){printf("failed c %.6f v %.6f\n",c.a,v.a);return 1;}
  }
 }
 puts("success");
}

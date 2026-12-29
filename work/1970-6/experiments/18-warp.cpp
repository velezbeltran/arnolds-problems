// 1970-6. Polar metric comparison in the principal cap.
#define INTERMEDIATE18
#include "18-high.cpp"
struct Law {
 static constexpr int N=99;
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
 void get(I v,I& w,I& beta,I& b,I& Omega,I& gain)const{
  I t=sq(v),g=0,r=0,p=0;
  assert(t.b<.41);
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
  Omega=1/H;gain=1+t*r;
 }
};
struct Cap:Cell{
 I beta,b,Omega,gain;
 Cap(I C,I V,const Law& f):Cell(0,C){
  v=V;m=1-sq(v);
  f.get(v,w,beta,b,Omega,gain);
  Omega=Omega*1.5/rt(A);gain=I(8)/5*c/A*rt(gain/3);
 }
 bool test(int n){
  if(!endpoints())return false;
  I limit=sq(I(90)/1000)/Q;
  for(I yy:Y){
   I eta=0,angle=0;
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
    I h=hull(eta,next);
    I step=3*Omega*Q/(d*rt(g))*(yy.a>=0?yy:-yy)/n;
    I ang=hull(angle,angle+step);
    if(ang.mag()>3.5)return false;
    double x=ang.mid();
    I X=x,r2=sq(X),co=1,si=1;
    for(int k=15;k>0;--k){
     co=1-r2*co/((2*k-1)*(2*k));
     si=1-r2*si/((2*k+1)*(2*k));
    }
    double eps=(ang-X).mag()+1.e-12;
    si=X*si+pm(eps);co=co+pm(eps);
    if(yy.a>=0)co=-co;
    I re=(delta/A-v*beta)*(a+b)/(2*a*b)-9*v*a*b*sq(h)/(2*A*sq(m));
    I im=-3*a*h/(rt(A)*m);
    I cost=sq(re-co*gain)+sq(im+si*gain);
    I radial=sq(delta/A-v*beta)/(a*b)+9*a*b*sq(h)/(A*sq(m));
    I target=sq(I(264)/1000)/(Q+I(264)/1000*v*rt(Q));
    if(cost.b>=limit.a||radial.b>=target.a)return false;
    eta=next;angle=angle+step;
   }
  }
  return true;
 }
};
int main(){
 constexpr int M=192,N=240;
 for(int i=M-1;i>=0;--i){
  I c=I(192)/1000*I(i,i+1)/M;
  Law f(c);
  for(int j=N-1;j>=0;--j){
   I v=I(64)/100*I(j,j+1)/N;
   if(Cap(c,v,f).test(128))continue;
   for(int k=0;k<4;++k){
    I T=I(192)/1000*I(4*i+k,4*i+k+1)/(4*M);
    Law h(T);
    for(int a=0;a<6;++a){
     I V=I(64)/100*I(6*j+a,6*j+a+1)/(6*N);
     if(!Cap(T,V,h).test(640)){printf("failed c %.6f v %.6f\n",T.a,V.a);return 1;}
    }
   }
  }
 }
 puts("success");
}

// 1970-6. Inverse angular speed and physical radial coefficients.
#define INTERMEDIATE18
#include "18-high.cpp"
bool valid(I X,I c){
 Cell g(X,c);
 I O,w;
 if(!speed(X,c,O,w)||O.a<=.05)return false;
 if((O*72).a>25)return true;
 if(X.a<2)return false;
 I a=4/(3*(1+sq(c))),u=expon(X/3),b=expon((-2*X)/3);
 I t=(1-a)*u+a*b,dt=t/3-a*b,ddt=t/9+a*b/3;
 int at=-1;
 double best=.60;
 for(int i=0;i<(int)periods.size();++i){
  double e=(t-periods[i].u).mag()/periods[i].rho.a;
  if(e<best){best=e;at=i;}
 }
 if(at<0)return false;
 auto& v=periods[at];
 auto [f,h]=v.value(t);
 I dd=0;
 for(int i=Period::N;i>=2;--i)dd=(t-v.u)*dd+(i*(i-1))*v.a[i];
 dd=dd+pm(0x1p-46)/sq(v.rho);
 if(f.a<=0)return false;
 I wp=ddt*h/f+sq(dt)*(dd/f-sq(h/f));
 I G=O*(1+wp/w)/w;
 if(G.mag()>=(g.hex?1.3:3.3))return false;
 I r,B;
 return g.frame(X.a>=6?480:256,r,B)&&(r/(X*sq(w))).b<2.4;
}
bool split(I X,I c,int depth=0){
 if(valid(X,c)){++boxes;return true;}
 if(depth>=32){printf("fail %.12g %.12g\n",X.a,c.a);return false;}
 if(X.width()>c.width()*(c.b<1?5:1))
  return split({X.a,X.mid()},c,depth+1)&&split({X.mid(),X.b},c,depth+1);
 return split(X,{c.a,c.mid()},depth+1)&&split(X,{c.mid(),c.b},depth+1);
}
int main(){
 init();
 for(I c:{I(0,.067),I(1.49,2.04)})for(int i=0;i<10;++i){
  boxes=0;
  if(!split(I(i,i+1),c))return 1;
  printf("%.3f %d %lld\n",c.a,i,boxes);fflush(stdout);
 }
}

// Center estimate for the deep triangle.
#define INTERMEDIATE18
#include "18-high.cpp"
bool valid(I X,I c){
 Cell g(X,c);
 I r,B;
 if(!g.frame(160,r,B))return false;
 I O=g.O,w=g.w,v=g.v,A=g.A;
 I s1=0,s2=0;
 int n=112;
 for(I y:g.Y){
  I h=0;
  for(int i=0;i<n;++i){
   I z=y*I(i,i+1)/n;
   z=y-z;
   I s,N,val;
   if(!g.geom(z,s,N,val))return false;
   I nx=h-(y/n)*val;
   I p=c+v*z,J=1+sq(p);
   I u=sq(A)+c*A*v*z,del=sq(z)-J;
   I G=sq(A)*sq(z)-4*(u+sq(v)*del)*del;
   if(G.a<=0)return false;
   I dth=(y.a>0?y:-y)*O*g.Q/(n*d*rt(G));
   s1=s1+dth*(N+sq(v)*s*sq(hull(h,nx)));
   s2=s2+dth*s;
   h=nx;
  }
 }
 I U=g.Xv*s1*3*100000/314159;
 I V=g.Xv*sq(O)*314159/(300000*s2);
 I T=g.Xv*sq(O)/B;
 if((4*T/5-X).a<=0||(16*T/5-2*X).a<=0)return false;
 I rho=5/(1/r+4/U);
 I C=I(78)/100-X/5,b=I(64)/100+X/5;
 I D=X*((1-w)*C-I(4)/5)-rho*sq(C)+(T+4*V)/5;
 I E=((2*w-1)*X+1)*b+X/5+2*rho*C*b-I(126)/100;
 I F=b*(w-rho*b);
 return D.a>0&&F.a>0&&(E.a>=0||(4*D*F-sq(E)).a>0);
}
bool split(I X,I c,int depth=0){
 if(valid(X,c)){++boxes;return true;}
 if(depth>=28){printf("fail %.12g %.12g\n",X.a,c.a);return false;}
 if(X.width()>c.width())
  return split({X.a,X.mid()},c,depth+1)&&split({X.mid(),X.b},c,depth+1);
 return split(X,{c.a,c.mid()},depth+1)&&split(X,{c.mid(),c.b},depth+1);
}
int main(){
 init();
 if(!split(I(0,.25),I(1.15,1.334)))return 1;
 printf("%lld\n",boxes);
}

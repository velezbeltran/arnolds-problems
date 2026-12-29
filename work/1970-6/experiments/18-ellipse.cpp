// Three separate ellipse checks for the six-row interpolation, 1970-6.
// Integer interval utilities shared with 17-cross.cpp.
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wreturn-type"
#define main cross18_unused
#include "17-cross.cpp"
#undef main
#pragma clang diagnostic pop
struct C { I x,y; C(int a=0):x(a),y(0){} C(I a,I b):x(a),y(b){} };
C operator+(C a,C b){return {a.x+b.x,a.y+b.y};}
C operator-(C a,C b){return {a.x-b.x,a.y-b.y};}
C operator*(C a,C b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
I square(I x){ I y=x*x;if(x.a<=0&&x.b>=0)y.a=0;return y;}
I norm(C a){return square(a.x)+square(a.y);}
C operator/(C a,C b){I d=norm(b);C c=a*C(b.x,-b.y);return {c.x/d,c.y/d};}
C operator/(C a,int n){return {a.x/n,a.y/n};}
C sr(C a){
 if(a.x.a<=0)throw Split();
 I x=root((a.x+root(norm(a)))/2);
 return {x,a.y/(2*x)};
}
C ellipse(I v,int j,int sign){
    I b=I(j==2?1000:3145)/10000;
    I a=(1+square(b))/(1-square(b)),c=2*b/(1-square(b));
    I e=square(v);
    return {sign*a*(1-e)/(1+e),c*2*v/(1+e)};
}
bool narrow18;
int mode,orient;
bool ratio18(C x,C y){
    int a=mode==2?(narrow18?720:940):(narrow18?170:242);
    I c=x.x*y.y-y.x*x.y;
    I s=norm(x)+norm(y);

    if(s.a>=S/64000&&W(2)*(a*a+10000)*max(c.b,-c.a)<=W(a*a-10000)*s.a)return true;
    I plus=norm({x.x-y.y,x.y+y.x}),minus=norm({x.x+y.y,x.y-y.x});
    return plus.a>S/4000000&&minus.a>S/4000000&&
    W(10000)*plus.b<=W(a)*a*minus.a&&W(10000)*minus.b<=W(a)*a*plus.a;
}

struct Fr {
    C h,t,k,l,D,g,s,v,K,J,Tc,z;
};
bool checkr(Fr& a, I u){
    C r=mode==2?ellipse(u,mode,orient):C(u,0);
    C r2=r*r,f=1-r2,f2=1+r2;
    C y=(1-a.k*a.k)*f,z=2*a.D*r-a.h*a.k*f;
    if(!ratio18(y,z)||!ratio18(a.k*z-a.h*y,a.l*a.D*f2))return false;
    for(int sign:{1,-1}){
        C V=f2-sign*a.K*f;
        C Z=sign*a.z*f-a.t*V;
        if(!ratio18(V,Z))return false;
        C X=a.Tc*V*V+a.J*f*(f-sign*a.K*f2);
        C Y=2*r*f;
        if(!ratio18(X,Y))return false;
    }
    return true;
}
bool subdiv(Fr& a,I r,int maxlev){
    if(checkr(a,r))return true;
    if(!maxlev)return false;
    Z mid=(r.a+r.b)/2;
    return subdiv(a,I(r.a,mid),maxlev-1)&&subdiv(a,I(mid,r.b),maxlev-1);
}
int leaves=0;
bool check(I* range,int){
    C l[2];
    for(int j=0;j<2;++j)l[j]=(j==mode)?ellipse(range[j],j,orient):C(range[j],0);
    C h=narrow18?(787+37*l[0])/1000:(8085+585*l[0])/10000;
    C t=(narrow18?C(39)/100:(62-340*(h-C(3)/4))/100)*((1+l[1])/2);
    C A=sr(1+t*t),k=t*(2*h-A)/(1-t*t),D=sr(1-k*k-h*h),sl=sr(1-k*k);

    C s=sr((2*h-A)*A/(1-t*t)),g=t/A,v=sr(s*s-g*g),K=g/s,J=s/v;
    C w=1-s*s;
    Fr a{h,t,k,sl,D,g,s,v,K,J,w*s/(2*v*v*v),2*v*v*A/(s*w)};
    int cnt=mode==2?13:10;
    bool pass=subdiv(a,range[2],cnt);
    if(pass)++leaves;
    return pass;
}

long long calls;
void visit(I* v,int depth=0){
  if(++calls>500000){puts("many");exit(2);}
  try{if(check(v,depth))return;}catch(Split){}
  if(depth>52){
    for(int j=0;j<3;j++)printf("%.9g ",double(v[j].a)/S);
    puts("failed");exit(1);
  }
  int j=0;
  if(v[1].b-v[1].a>v[0].b-v[0].a)j=1;
  I x=v[j];Z m=(x.a+x.b)/2;
  v[j]=I(x.a,m);visit(v,depth+1);
  v[j]=I(m,x.b);visit(v,depth+1);
  v[j]=x;
}
long long hit=0;
void para(I x,I y,I z,int deep=0){
    if(deep>55){printf("failure %g %g %g\n",double(x.a)/S,double(y.a)/S,double(z.a)/S);exit(1);}
    try{
        C a{x,mode?I(0):z},b{y,mode?z:I(0)};
        C h=narrow18?(787+37*a)/1000:(8085+585*a)/10000;
        C t=(narrow18?C(39)/100:(62-340*(h-C(3)/4))/100)*((1+b)/2);
        C A=sr(1+t*t),k=t*(2*h-A)/(1-t*t),D=sr(1-k*k-h*h),l=sr(1-k*k);
        C s=sr((2*h-A)*A/(1-t*t)),g=t/A,v=sr(s*s-g*g),K=g/s;
        C w=1-s*s;
        between(norm(t),0,640);
        between(norm(k),0,250);
        between(k.y,-195,195);
        between(norm(l),680,1400);
        between(norm(D),80,1200);
        between(norm(s),250,1500);
        between(norm(v),160,1400);
        between(norm(K),0,960);
        between(w.x,100,800);
        between(norm(w),0,800);
        ++hit;return;
    }catch(Split){}
    I* r=&x;
    if(y.b-y.a>r->b-r->a)r=&y;
    if(z.b-z.a>r->b-r->a)r=&z;
    Z l=r->a,h=r->b,mid=(l+h)/2;
    *r=I(l,mid);para(x,y,z,deep+1);
    *r=I(mid,h);para(x,y,z,deep+1);
}

int main(){
 for(bool b:{false,true}){
    narrow18=b;
    for(mode=0;mode<2;mode++){
        I x(-S,S),y(-S,S),z(0,pt(700).b);
        (mode?y:x)=I(pt(-1221).a,pt(1221).b);
        hit=0;para(x,y,z);
        printf("parameter %d %d %lld\n",int(b),mode,hit);
    }
    for(mode=0;mode<3;mode++)for(int j:{-1,1}){
        orient=j;
        I v[3]={I(-S,S),I(-S,S),I(-S,S)};
        v[mode]=I(0,S);
        calls=leaves=0;
        visit(v);printf("phase %d %d %d %d\n",int(b),mode,j,leaves);fflush(stdout);
    }
 }
}


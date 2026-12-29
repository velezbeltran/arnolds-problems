// Real rectangle enclosures for the complex parameters of 17-cross.h.
#define main cross_main
#include "17-cross.cpp"
#undef main
struct C{I x,y; C(int n=0):x(n),y(0){} C(I a,I b):x(a),y(b){} };
C operator+(C a,C b){return {a.x+b.x,a.y+b.y};}
C operator-(C a,C b){return {a.x-b.x,a.y-b.y};}
C operator*(C a,C b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
I norm(C a){return sq(a.x)+sq(a.y);}
C operator/(C a,C b){I d=norm(b);C c=a*C(b.x,-b.y);return {c.x/d,c.y/d};}
C sqrtC(C a){
 if(a.x.a<=0)throw Split();
 I x=root((a.x+root(norm(a)))/2);
 return {x,a.y/(2*x)};
}
int ok=0;
void box(C h,C t,int depth=0){
 try{
    C A=sqrtC(1+t*t);
    C u=1/A-(2*h-A)/(1-t*t);
    C D=4/(A*A)-4*u*A;
    C s=sqrtC(3*D)/4,v=2*s*A/3;
    C C0=2*D*sqrtC(1+v*v)/(u*sqrtC(1-u*A)*A*A);
    between(s.x,470,770);between(s.y,-155,155);
    between(v.x,300,585);between(v.y,-110,110);
    between(C0.x,3500,35000);between(C0.y,-25000,25000);
    ok++;return;
 }catch(Split){}
 if(depth>=42){
    printf("failed h=(%.7g %.7g) t=(%.7g %.7g)\n",double(h.x.a)/S,double(h.y.a)/S,double(t.x.a)/S,double(t.y.a)/S);
    exit(1);
 }
 I* a=&h.x;
 for(I* b:{&h.y,&t.x,&t.y})if(b->b-b->a>a->b-a->a)a=b;
 Z l=a->a,r=a->b,m=(l+r)/2;
 *a=I(l,m);box(h,t,depth+1);
 *a=I(m,r);box(h,t,depth+1);
}
I rg(int a,int b){return I(pt(a).a,pt(b).b);}
int main(){
 box({rg(741,833),rg(0,26)}, {rg(0,390),I(0)});
 box({rg(750,824),I(0)}, {rg(-44,434),rg(0,137)});
 printf("%d accepted\n",ok);
}

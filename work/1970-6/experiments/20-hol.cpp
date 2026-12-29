// 1970-6. Analytic continuation checks by integer intervals.
#ifdef NDEBUG
#error checks required
#endif
#include <algorithm>
#include <cassert>
#include <cstdio>
using namespace std;
using I=long long;
using H=__int128;
constexpr I Q=I(1)<<38;
I safe(H a){assert(a>=-H(1000000)*Q&&a<=H(1000000)*Q);return I(a);}
struct R{
    I a,b;
    R(int x=0):a(I(x)*Q),b(a){}
    R(I x,I y):a(x),b(y){assert(x<=y && x>=-1000000*Q && y<=1000000*Q);}
    I abs()const{return max(-a,b);}
};
R operator+(R x,R y){return {x.a+y.a,x.b+y.b};}
R operator-(R x){return {-x.b,-x.a};}
R operator-(R x,R y){return x+-y;}
R operator*(R x,R y){
    H a=H(x.a)*y.a,b=H(x.a)*y.b,c=H(x.b)*y.a,d=H(x.b)*y.b;
    return {safe(min(min(a,b),min(c,d))>>38),safe((max(max(a,b),max(c,d))+Q-1)>>38)};
}
R inv(R x){
    assert(x.a>0 || x.b<0);
    return {safe(H(Q)*Q/x.b-1),safe(H(Q)*Q/x.a+1)};
}
R operator/(R x,R y){return x*inv(y);}
R operator/(R x,int k){assert(k>0);return {x.a/k-1,x.b/k+1};}
R sq(R x){I t=x.abs(),u=max(I(0),max(x.a,-x.b));return {safe(H(u)*u>>38),safe((H(t)*t+Q-1)>>38)};}
R pm(I a){return {-a,a};}
R box(int l,int r,int den=1000){return R(l*Q,r*Q)/den;}
R f(int n,int d=1000){return box(n,n,d);}


struct Z{
    R x,y;
    Z(int a=0):x(a),y(0){}
    Z(R a,R b=0):x(a),y(b){}
    Z bar()const{return {x,-y};}
    Z rot()const{return {-y,x};}
    R norm()const{return sq(x)+sq(y);}
    Z operator-()const{return {-x,-y};}
};
Z operator+(Z a,Z b){return {a.x+b.x,a.y+b.y};}
Z operator-(Z a,Z b){return a+-b;}
Z operator*(Z a,Z b){return {a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x};}
Z operator/(Z a,Z b){return a*b.bar()*Z(inv(b.norm()));}
Z operator/(Z a,int k){return {a.x/k,a.y/k};}
Z enlarge(Z a,I e){return a+Z(pm(e),pm(e));}
Z exp0(Z x){
    assert(x.norm().b<8*Q/10);
    Z y=1;
    for(int j=16;j>=1;j--)y=1+x*y/j;
    return enlarge(y,1);
}
Z pulse(Z x){
    assert(x.x.a>=-100);
    if(x.x.a>=24*Q)return enlarge(0,12);
    R a=x.x;
    if(a.b>24*Q)a.b=24*Q;
    R e=1;
    for(int j=16;j>=1;j--)e=1-(a/32)*e/j;
    e=e+pm(1);
    for(int j=0;j<5;j++)e=sq(e);
    if(x.x.b>24*Q)e.a=0;
    if(x.y.abs()>=3*Q)return enlarge(0,e.b);
    Z t=exp0(Z(0,-x.y/4));
    t=t*t;t=t*t;
    return Z(e)*t;
}
static const R d(238051250352,238051250354);
bool bound(Z z,int n){return z.norm().b<sq(f(n)).a;}


struct Mat{
    Z A,B,C,D;
};
Mat jac(bool hex,Z delta,Z chi){
    // rows d log speed, d phase in log T, chi.
    int h=hex?1:-1;
    int c6[]={0,-1,-1,0,1,1},c3[]={0,-1,1};
    auto c=[&](int j){return hex?c6[(j+60)%6]:c3[(j+60)%3];};
    Z w=pulse(delta),y=exp0(chi.rot()),v=exp0(-chi.rot()),L[2],M[2];
    Z z[]={y*y,v*v};
    Z a=w;
    if(delta.x.a<24*Q){
        for(int j=1;j<=12;j++,a=a*w){
            int t=hex&&(j%2)?-1:1;
            for(int s:{-1,1})if(c(1+s*j)){
                Z b=t*a, e=b/(1-b);
                for(int k:{0,1}){
                    int m=h*s*(1-2*k);
                    Z r=b*z[(1-m)/2],u=r/(1+r);
                    L[k]=L[k]+(t*c(1+s*j)*j)*delta*(e+u);
                    M[k]=M[k]-(2*t*c(1+s*j)*m)*u.rot();
                }
            }
        }
    }
    for(int k:{0,1}){
        L[k]=enlarge(L[k],1200);M[k]=enlarge(M[k],1200);
    }
    return {(L[0]+L[1])/2-1,(M[0]+M[1])/2+((y-v)/(y+v)).rot(),
            (3*(L[1]-L[0])).rot()/2,h+(3*(M[1]-M[0])).rot()/2};
}


struct Cell{
    R X,Y,U,V;
    Z delta()const{return Z(X,X*Y);}
    Z chi()const{return Z(U,V);}
    bool split(Cell& l,Cell& r)const{
        l=*this;r=*this;
        R *a[]={&l.X,&l.Y,&l.U,&l.V},*b[]={&r.X,&r.Y,&r.U,&r.V};
        I e[]={1,6,5,6};
        int j=0;
        for(int k=1;k<4;k++)if((a[k]->b-a[k]->a)*e[k]>(a[j]->b-a[j]->a)*e[j])j=k;
        I m=(a[j]->a+a[j]->b)/2;
        a[j]->b=m;b[j]->a=m;
        return b[j]->b-a[j]->a>Q/2000;
    }
    void out()const{
        for(R x:{X,Y,U,V})printf("[%.7f,%.7f]",double(x.a)/Q,double(x.b)/Q);
        puts("");fflush(stdout);
    }
};
long long count1;
bool test(Cell c,bool hex){
    Mat m=jac(hex,c.delta(),c.chi());
    Z det=m.A*m.D-m.B*m.C;
    if(det.norm().a<Q/10 || (hex?m.D.x.a<=0:m.D.x.b>=0))return false;
    return bound(m.D/det,hex?1100:1400)&&bound(m.C/det,hex?490:400)
        &&bound(m.B/det,hex?500:620)&&bound(m.A/det,hex?1100:1330);
}
void go(Cell c,bool hex){
    if(test(c,hex)){count1++;return;}
    Cell l,r;
    if(!c.split(l,r)){c.out();assert(false);}
    go(l,hex);go(r,hex);
}
void testjac(){
    for(bool hex:{false,true}){
        int i=hex?2250:3650;
        while(i<24000){
            int j=min(i+i/6,24000);
            for(int k=0;k<4;k++){
                int w=hex?80:90;
                go({box(i,j),box(-80,80),box(k*w,k*w+w),box(-110,110)},hex);
            }
            i=j;
        }
        printf("%lld\n",count1);count1=0;
    }
}


bool field(bool hex,Cell c,R t){
    // t is the distance to the nearest pulse in units of Re(T).
    if(2*t.a>c.X.b)return true;
    t.b=min(t.b,(c.X.b+1)/2);
    int h=hex?1:-1;
    Z y=exp0(c.chi().rot()),v=exp0(-c.chi().rot());
    Z co=(y+v)/2,si=(v-y).rot()/2;
    Z A=0,B=0,C=f(-2*h,3),D=R(-h)/d;
    for(int j=-5;j<=5;j++){
        int k=j<=0?1:-1,m=(60-(hex?1:-2)*j)%6,s=(hex&&j%2)?-1:1;
        R a=k*(t-j*c.X);a.a=max(a.a,I(0));if(a.a>=12*Q)continue;
        if(j>0)a.a=max(a.a,(2*j-1)*c.X.a/2);
        if(a.a>=12*Q)continue;
        Z x(a,c.Y*a),w=pulse(x);
        Z den=1+w*w-2*s*w*si;
        if(den.norm().a<Q/10)return false;
        Z b=(2*w)/den,r=x*co*b,g=(s*w-si)*b;
        static constexpr int sn[]={0,1,1,0,-1,-1},cs[]={2,1,-1,-2,-1,1};
        Z i=-sn[m]*k*h,l=R(cs[m]*k*h)/(2*d);
        A=A-i*r;B=B-l*r;C=C+i*g;D=D+l*g;
    }
    return (A.norm()+B.norm()).b<sq(f(1840)).a && (C.norm()+D.norm()).b<sq(f(1940)).a;
}


void pulsecheck(bool hex,Cell c,R t){
    if(field(hex,c,t)){count1++;return;}
    Cell l,r;
    I w=(t.b-t.a)*3;
    if(w>=max({c.X.b-c.X.a,6*(c.Y.b-c.Y.a),5*(c.U.b-c.U.a),6*(c.V.b-c.V.a)})){
        assert(w>Q/100);
        I m=(t.a+t.b)/2;
        pulsecheck(hex,c,{t.a,m});pulsecheck(hex,c,{m,t.b});
    }else{
        assert(c.split(l,r));pulsecheck(hex,l,t);pulsecheck(hex,r,t);
    }
}
void testfield(){
    for(bool hex:{false,true}){
        int i=hex?2250:3650;
        while(i<24000){
            int j=min(i+i/6,24000);
            for(int k=-4;k<4;k++){
                int w=hex?80:90;
                pulsecheck(hex,{box(i,j),box(-80,80),box(k*w,k*w+w),box(0,110)},box(0,j/2+1));
            }
            i=j;
        }
        printf("%lld\n",count1);count1=0;
    }
}


Z logarithm(Z r){
    assert(r.norm().b<Q/6);
    Z s=0;
    for(int j=24;j>=1;j--)s=r*(Z(1)/j-s);
    return enlarge(s,8);
}
Z greal(bool hex,R x,R chi){
    int h=hex?1:-1;
    int c6[]={0,-1,-1,0,1,1},c3[]={0,-1,1};
    auto c=[&](int j){return hex?c6[(j+60)%6]:c3[(j+60)%3];};
    Z y=exp0(Z(0,2*chi)),g=0;
    R w=pulse(x).x,a=w;
    for(int j=1;j<=11;j++,a=a*w){
        int t=hex&&(j%2)?-1:1;
        for(int s:{-1,1})if(c(1+s*j)){
            Z b=t*a;
            g=g-t*c(1+s*j)*(logarithm(b*(h*s==1?y:y.bar()))-logarithm(-b));
        }
    }
    return enlarge(g,20);
}
R cs(R a){return exp0(Z(0,a)).x;}
R speed(bool hex,R x,R u,Z g){
    R pi=R(863554413089,863554413090);
    return d*cs(u)*exp0(g.x).x*(pi*(hex?1:2)/3)/x;
}


void realcheck(bool hex){
    int start=hex?2400:4000,limit=hex?220:250;
    for(int k=start-20;k<12000;k+=20){
        R x=box(k,k+20),u=f(limit);
        Z g=greal(hex,x,u);
        if(hex)assert(g.y.a>=0);
        else assert((u-3*g.y).a>f(220).b);
    }
    for(int k=0;k<limit;k++){
        R x=f(start),u=box(k,k+1);
        Z g=greal(hex,x,u);
        if(hex&&(u+3*g.y).a>f(220).b)continue;
        assert(speed(hex,x,u,g).a>f(420).b);
    }
}
int main(){realcheck(false);realcheck(true);testfield();testjac();}


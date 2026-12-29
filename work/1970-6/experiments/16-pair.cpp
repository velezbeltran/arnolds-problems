// Interval certificate for attempts/16-pair.md. Compile in IEEE binary64 with
// clang++ -std=c++20 -O3 -fno-fast-math -ffp-contract=off and assertions on.
#ifdef NDEBUG
#error Assertions are required.
#endif
#include <algorithm>
#include <cfenv>
#include <limits>
#include <cstdlib>
#include <bit>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
inline double up(double x) {
    assert(isfinite(x));
    if (x==0) return 0x1p-1074;
    return bit_cast<double>(bit_cast<uint64_t>(x)+(x>0?1:-1));
}
inline double dn(double x) {return -up(-x);}
struct I{
    double a,b;
    I(double x=0):a(x),b(x){}
    I(double x,double y):a(x),b(y){assert(a<=b);}
    double mid()const{return (a+b)*.5;}
};
I operator+(I x,I y){return {dn(x.a+y.a),up(x.b+y.b)};}
I operator-(I x){return {-x.b,-x.a};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
    auto a=x.a*y.a,b=x.a*y.b,c=x.b*y.a,d=x.b*y.b;
    return {dn(min(min(a,b),min(c,d))),up(max(max(a,b),max(c,d)))};
}
I operator/(I x,I y){assert(y.a>0);return x*I(dn(1/y.b),up(1/y.a));}
I sq(I x){auto y=x*x;return {max(0.,y.a),y.b};}
I root(I x){assert(x.a>=0);return {max(0.,dn(sqrt(x.a))),up(sqrt(x.b))};}
I hull(I x,I y){return {min(x.a,y.a),max(x.b,y.b)};}
I clip(I x,I y){return {max(x.a,y.a),min(x.b,y.b)};}
I exponential(I x){
    assert(x.a>=-16&&x.b<=16);
    x=x/32;
    I y=I(1)+I(-1.e-17,1.e-17);
    for(int i=19;i>=1;i--)y=1+x*y/i;
    y=y+I(-1e-23,1e-23); for(int i=0;i<5;i++)y=sq(y);
    return y+I(-1e-19,1e-19);
}
I sinpoint(I x){
    assert(x.a>=-.01&&x.b<1.6);
    I y=1,z=sq(x);
    for(int j=25;j>=3;j-=2)y=1-z*y/(j*(j-1));
    return x*y+I(-1e-20,1e-20);
}
I k0(1.5707963267948965,1.570796326794897);
I spos(I x){
    x=clip(x,{0,k0.b});
    return clip({sinpoint(x.a).a,x.b>=k0.a?1.:sinpoint(x.b).b},{0,1});
}
struct Ke{I a,k,e;};
Ke agm(double z){
    I a=1/exponential(z),x=1,y=a,p=0,q=1;
    for(int i=0;i<9;i++){
        I pp=(x*p+y*q)/(x+y),qq=(p+q)/2;
        I xx=(x+y)/2,yy=root(x*y);
        x=xx;y=yy;p=pp;q=qq;
    }
    I k=k0/hull(x,y);
    return {a,k,k*hull(p,q)};
}
struct Sym{I a,b,c;};
struct Mat{
    I k,g,r,j1,j2,d1,d2,u1,u2;
};
constexpr int maxD=44;
struct Trig{double c[maxD],s[maxD];};
vector<Trig> tab[maxD];
void trig(int d){
    int N=24*(d+1)+4;
    if(!tab[d].empty())return;
    tab[d].resize(N/2);
    for(int j=0;j<N/2;j++)for(int l=1;l<=d;l++){
        int y=((2*j+1)*l)%(2*N);
        int q=(2*y)/N;
        I arg=k0*(2*y-q*N)/N;
        I c=spos(k0-arg),s=spos(arg);
        auto &t=tab[d][j];
        assert(c.b-c.a<1e-12&&s.b-s.a<1e-12);
        t.c[l]=(q==0?c:q==1?-s:q==2?-c:s).mid();
        t.s[l]=(q==0?s:q==1?c:q==2?-s:-c).mid();
    }
}
I nome(I a,I K){
    I x=1,y=root(1-sq(a));
    for(int i=0;i<6;i++){
        I xx=(x+y)/2;
        y=root(x*y);x=xx;
    }
    return exponential(-2*sq(k0)/(K*hull(x,y)));
}
Mat make(double zl,double zr){
    auto l=agm(zl),r=agm(zr);
    I a=hull(l.a,r.a),K=hull(l.k,r.k), E=hull(l.e,r.e);
    I a2=sq(a), A=1-a2, om=k0/K, p=I(3)/5;
    I R=1/(2*a2/A+2*sq(E/K)),T=sq(om)/(2*A),det=4*a2/sq(om);
    int d=int(4*K.b)+1;
    assert(d<maxD);trig(d);
    I q=nome(a,K),dt=-sq(om)/A,gtt=E*A/(K*sq(om));
    I A0=4*A*E/(k0*om), C0=0;
    for(I u=q;u.b>1e-17;u=u*sq(q))C0=C0+32*u*sq((1-u)/sq(1+u));
    C0=C0+I(0,1e-15);
    I X0=C0*sq(dt);
    double xc[maxD],yc[maxD],zc[maxD];
    double ex=0,ey=0,ez=0;
    I q2=sq(q),ql=q2;
    for(int l=1;l<=d;l++,ql=ql*q2){
        I cs=2*ql/(1-sq(ql)),ct=(1+sq(ql))/(1-sq(ql)),al=16*l*cs;
        I cl=2*A0*cs*ct-al*(1+2*sq(cs));
        I bl=al*(-ct+gtt/(4*l));
        I X=2*sq(dt)*cl,Y=2*al,Z=2*dt*bl;
        auto set=[](I v,double& c,double& e){
            c=v.mid();
            e=(I(e)+max(up(c-v.a),up(v.b-c))+I(1.e-11)*abs(c)+1.e-20).b;
        };
        set(X,xc[l],ex);set(Y,yc[l],ey);set(Z,zc[l],ez);
    }
    I xp=0,xm=0,yp=0,ym=0,off=0;
    for(auto &t:tab[d]){
        double x=0,y=0,b=0;
        for(int l=1;l<=d;l++){
            x+=xc[l]*t.c[l];y+=yc[l]*t.c[l];b+=zc[l]*t.s[l];
        }
        I X=X0+x+I(-ex,ex),Y=A0+y+I(-ey,ey),Z=I(b)+I(-ez,ez);
        I den=clip(1-p*(R*X+T*Y)+sq(p)*R*T*det,{.1599999,1.000001});
        I x1=(X-p*T*det)/den,y1=(Y-p*R*det)/den;
        I co=t.c[1]+I(-1e-12,1e-12),si=t.s[1]+I(-1e-12,1e-12);
        xp=xp+x1*(1+co);xm=xm+x1*(1-co);
        yp=yp+y1*(1+co);ym=ym+y1*(1-co);
        off=off+Z*si/den;
    }
    double nodes=tab[d].size();
    I err(-1e-7,1e-7);
    xp=xp/nodes+err/R;xm=xm/nodes+err/R;
    yp=yp/nodes+err/T;ym=ym/nodes+err/T;off=off/nodes+err/root(R*T);
    auto block=[&](I x,I y,I &j,I &d,I &u){
        I L=x-sq(off)/y;
        L.a=max(0.,L.a);
        I coeff=1/(1+p*R*L);
        j=L*coeff;
        d=off/y*coeff;
        u=p*T+1/y+p*R*coeff*sq(off/y);
    };
    I jp,jm,dp,dm,up_,um;
    block(xp,ym,jp,dp,um);
    block(xm,yp,jm,dm,up_);
    // angular sum and difference, Z=(0 off; -off 0).
    // in (+,-) coordinates Z=(0 -off; off 0)
    // D22=-D11, D12=-D21
    return {K,E/K-1,R,(jp+jm)/2,(jp-jm)/2,(dm-dp)/2,(dp+dm)/2,(up_+um)/2,(up_-um)/2};
}
Sym rhs(Mat z,int n,I wl,I wr,Sym x){
    int m=n-4;
    I v1=n*k0/(n*k0-wr*z.k), v2=(-m)*k0/((-m)*k0+wl*z.k);
    I A=x.a,B=x.b,C=x.c, d=z.d1*n,e=z.d2*m,f=-z.d2*n,g=-z.d1*m;
    return {n*n*z.u1-v1-(z.g+2*d)*A-2*f*B-z.j1*(sq(A)+sq(B))-2*z.j2*A*B,
            n*m*z.u2-A*e-C*f-(z.g+d+g)*B-z.j1*B*(A+C)-z.j2*(A*C+sq(B)),
            m*m*z.u1-v2-2*e*B-(z.g+2*g)*C-z.j1*(sq(C)+sq(B))-2*z.j2*B*C};
}
Sym add(Sym a,I h,Sym b){return {a.a+h*b.a,a.b+h*b.b,a.c+h*b.c};}
bool step(Mat z,int n,I wl,I wr,double h,Sym &x){
    auto v=rhs(z,n,wl,wr,x);
    v={v.a.a,v.b.mid(),v.c.a};
    for(int iteration=0;iteration<10;iteration++){
        auto r=rhs(z,n,wl,wr,add(x,I(0,h),v));
        I s=r.b-v.b;
        double err=max(-s.a,s.b);
        double va=dn(r.a.a-err),vc=dn(r.c.a-err);
        if(va>=v.a.b&&vc>=v.c.b){
            x=add(x,h,v);
            return true;
        }
        if(va<v.a.b)v.a=va-.15*(v.a.b-va)-1.e-10;
        if(vc<v.c.b)v.c=vc-.15*(v.c.b-vc)-1.e-10;
    }
    return false;
}
vector<Mat> mats;
double h;
int leaves;
bool run(int n,I wl,I wr){
    Sym x{n*I(9)/20,0,(4-n)*I(9)/20};
    for(const auto &z:mats){
        I gap=n*k0/wr-z.k;
        if(gap.a<=0)return false;
        if(z.k.a>4){
            I delta=(n*k0/wl-z.k)*4/3;
            if(delta.b<.08){
                I t=x.a+I(5)*sq(z.k)/16/delta;
                if(t.a>0&&x.c.a>1&&((x.c-1)*t-sq(x.b)).a>0)return true;
            }
        }
        if(!step(z,n,wl,wr,h,x))return false;
    }
    return false;
}
void cert(int n,int a,int b,int scale){
    auto l=I(a)/scale,r=I(b)/scale;
    if(run(n,l,r)){leaves++;return;}
    if(scale>500000){printf("fail n%d  %.8f %.8f\n",n,l.a,r.b);exit(1);}
    cert(n,2*a,a+b,scale*2);cert(n,a+b,2*b,scale*2);
}
void verify(int n, int M, int minw){
    mats.clear();
    leaves=0;
    h=1./M;
    for(int i=M/128;i<8*M+M/4;i++){
        if(i*8<M){
            auto a=agm(i*h);auto b=agm((i+1)*h);
            I aa=hull(a.a,b.a),k=hull(a.k,b.k),e=hull(a.e,b.e);
            I j=2*sq(aa)/(1-sq(aa))+2*sq(e/k);
            mats.push_back({k,e/k-1,1/j,j,0,0,0,sq(k0/k)/(2*(1-sq(aa))),0});
        }else mats.push_back(make(i*h,(i+1)*h));
    }
    for(int hi=740;hi>minw;hi-=20){
        cert(n,max(minw,hi-20),hi,1000);
    }
    printf("Orders %d,%d from %d/1000 to 740/1000: %d bands passed.\n",n,n-4,minw,leaves);
}
int main(){
    static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
    assert(fegetround()==FE_TONEAREST && 0x1p-1074*1.0>0);
    verify(2,1024,400);
    verify(3,8192,520);
}

// Triangular torus regularized trace. C++20, assertions required,
// binary64 round-to-nearest, no fast math or contraction.
#ifdef NDEBUG
#error Keep checks enabled
#endif
#ifdef __FAST_MATH__
#error No fast math
#endif
#include <algorithm>
#include <bit>
#include <cassert>
#include <cfenv>
#include <cfloat>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using U = uint64_t;
static_assert(FLT_RADIX==2 && DBL_MANT_DIG==53 && FLT_EVAL_METHOD==0);
constexpr double pi=3.14159265358979323846, rt=1.73205080756887729353;
constexpr double ln2=.69314718055994530942;
constexpr U D=U(1)<<40;

double absd(double x){return x>=0?x:-x;}
double ex(double x){
    assert(x>=0 && x<120);
    int n=int(x/ln2);
    double a=n*ln2-x,y=1;
    for(int k=18;k>=1;k--)y=1+y*a/k;
    return y*bit_cast<double>(U(1023-n)<<52);
}
double at(double x){
    bool high=x>.42;
    double a=high?(x-1)/(x+1):x;
    double v=a*a,y=0;
    for(int k=43;k>=1;k-=2)y=1./k-v*y;
    return (high?pi/4:0)+a*y;
}
double cs(double x){
    assert(x>=0 && x<2*pi+.01);
    if(x>pi)x=2*pi-x;
    double s=x>pi/2?-1.:1.;
    if(s<0)x=pi-x;
    double v=x*x,y=1;
    for(int k=26;k>0;k-=2)y=1-y*v/(k*(k-1));
    return s*y;
}
double lg(double x){
    assert(x>1e-80 && x<1e6);
    U b=bit_cast<U>(x);
    int k=int(b>>52)-1023;
    x=bit_cast<double>((b&((U(1)<<52)-1))|(U(1023)<<52));
    if(x>1.5){x*=.5;k++;}
    double a=(x-1)/(x+1),t=a*a;
    return k*ln2+2*a*(1+t*(1./3+t*(1./5+t*(1./7+t*(1./9+t/11)))));
}

struct Vec{
    double x,y;
    Vec operator+(Vec b)const{return {x+b.x,y+b.y};}
    Vec operator-(Vec b)const{return {x-b.x,y-b.y};}
    Vec operator*(double t)const{return {x*t,y*t};}
    double sq()const{return x*x+y*y;}
    double l1()const{return absd(x)+absd(y);}
};
struct Pos{
    int a,b;
    Vec p,p1,p2,d,d1,d2;
    double h,eh;
};
Pos series(double T,int N,int i){
    // Coordinates use units 4 pi/sqrt(3). Store the half-lattice
    // vertex separately to preserve the displacements near saddles.
    static constexpr int X[]={1,0,-1,-1,0,1}, Y[]={-1,-2,-1,1,2,1};
    static constexpr Vec dir[]={{0,1},{rt/2,.5},{rt/2,-.5},{0,-1},{-rt/2,-.5},{-rt/2,.5}};
    int n=N/6,r=i/n;
    Pos z{};
    z.a=X[r];z.b=Y[r];
    z.h=min(i-r*n,(r+1)*n-i)*(2*pi*T/N);z.eh=ex(z.h);
    for(int j=r-32;j<=r+33;j++){
        int l=i-j*n;
        double x=absd(l)*(2*pi*T/N);
        if(x>112)continue;
        Vec v=dir[(j+36)%6]*(1/(2*pi));
        double a=ex(x),b=a*a,c=2*a/(1+b),t=(1-b)/(1+b),u=x*t;
        z.d=z.d-v*c;
        z.d1=z.d1-v*(c*(1-u));
        z.d2=z.d2-v*(c*(u*u-.5*x*x-u));
        if(l<0)v=v*(-1);
        z.p=z.p+v*(2*at(a));
        z.p1=z.p1-v*(x*c);
        z.p2=z.p2+v*(.5*x*u*c);
    }
    return z;
}

int nearInt(double x){return int(x+(x>=0?.5:-.5));}
Vec chord(const Pos& a,const Pos& b,bool& same){
    Vec p=a.p-b.p;
    int x=a.a-b.a,y=a.b-b.b;
    int m=nearInt(x*.5+2*p.x/rt);x-=2*m;y-=2*m;
    y-=4*nearInt(y*.25+p.y);
    same=x==0 && y==0;
    return {x*(rt/4)+p.x,y*.25+p.y};
}

// Hexagonal lattice coefficients of Re(u^(6j)), up to j=7.
constexpr double cc[]={0,-.9771719517943116,.500803330974201,
 -.333317686465659,.250000485315204,-.1999999862484774,
 .1666666670986638,-.1428571428441498};
double regularTerm(Vec u,double d){
    double x=u.x*u.x,y=u.y*u.y;
    double a=u.x*(x-3*y),b=u.y*(3*x-y);
    double r=a*a-b*b,i=2*a*b,t=cc[7],v=0;
    for(int j=6;j>0;j--){
        double q=cc[j]+t*r-v*i;
        v=t*i+v*r;t=q;
    }
    return pi/rt*d+t*r-v*i;
}

void verify(Vec a,Vec b,Vec c,double h,double eh,bool diag){
    // Check variation of exp(h*z) times a normalized chord on |z|<=.04.
    Vec t=b+a*h, s=c+b*h+a*(h*h/2);
    double m=.04*t.l1()+.0016*s.l1()+.0026*eh;
    if(!(a.sq()>.00001*eh*eh && m*m<.49*a.sq())){
        fprintf(stderr,"fail %.9g %.9g %.9g %.9g %.9g %.9g\n",h,eh,a.sq(),m,t.l1(),s.l1());
        assert(false);
    }
    if(!diag){
        double move=.04*b.l1()+.0016*c.l1()+.0026;
        assert(a.sq()<.44 && move<.18);
    }else assert(a.sq()<5);
}

U row1[18],row2[18];
void evaluate(double T,int N,bool test,int slot=0){
    vector<Pos> p(N);
    vector<double> cs1(N),sines(N);
    for(int i=0;i<N;i++){
        p[i]=series(T,N,i);
        cs1[i]=cs(2*pi*i/N);
        if(i)sines[i]=.5*lg(2*(1-cs1[i]));
    }
    int n=N/12;
    double a=0,b=0;
    for(int i=0;i<=n;i++){
        const Pos& z=p[i];
        if(test)verify(z.d,z.d1,z.d2,z.h,z.eh,true);
        assert(z.d.sq()>.001*z.eh*z.eh);
        double c=-.5*lg(z.d.sq()*T*T),d=c;
        for(int j=0;j<N;j++)if(j!=i){
            bool same;
            Vec v=chord(z,p[j],same);
            double r=v.sq();
            if(test){
                verify(v,z.p1-p[j].p1,z.p2-p[j].p2,
                       same?min(z.h,p[j].h):0,same?max(z.eh,p[j].eh):1,false);
            }else{
                assert(r<.44 && r>(same?.000001*max(z.eh,p[j].eh)*max(z.eh,p[j].eh):.000001));
                int k=j>i?j-i:i-j;
                double u=-.5*lg(r)+sines[k]+regularTerm(v,r),h=cs1[k];
                c+=u*h;
                d+=u*(2*h*h-1);
            }
        }
        a+=(i==0||i==n?.5:1.)*c;
        b+=(i==0||i==n?.5:1.)*d;
    }
    if(!test){
        auto out=[&](double x){assert(x>=0 && x<1000);return U(.5+D*x*4*pi/rt);};
        U x=out(a/(n*N)+.5), y=out(b/(n*N)+.25);
        row1[slot]=x; row2[slot]=y;
    }
}

int main(int argc,char**){
    assert(fegetround()==FE_TONEAREST);
    U limit=(argc>1?116:58)*D;
    for(U a=D*19/8,b;a<limit;a=b){
        b=min((a<58*D?58*D:limit),a*104/100);
        double t=double(a+b)/(2*D),h=double(b-a)/(2*D);
        int N=12*(1+int(9*(t+h)));
        assert(N<=12600);
        assert(108*(t+h)<=N && N>=250);
        evaluate(t,N,true);
        printf("%llu %llu",(unsigned long long)a,(unsigned long long)b);
        for(int i=0;i<18;i++)evaluate(t+h*cs(pi*(2*i+1)/36),N,false,i);
        for(U x:row1) printf(" %llu",(unsigned long long)x);
        for(U x:row2) printf(" %llu",(unsigned long long)x);
        puts("");fflush(stdout);
    }
}

// Triangular torus regularized trace, integer arithmetic version.
// C++20 with __int128, assertions required.
#ifdef NDEBUG
#error Keep checks enabled
#endif
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
static_assert(sizeof(int)>=4);
using U=uint64_t;
using I=int64_t;
using B=__int128;

// Real value m*2^e, nonzero absolute mantissa in [2^60,2^61).
struct F{
    I m;
    int e;
    constexpr F(I x=0,int d=0):m(x),e(d){
        if(!x){e=0;return;}
        assert(x!=INT64_MIN);
        int k=countl_zero(U(x<0?-x:x))-3;
        m=k>=0?x<<k:(x<0?-((-x)>>(-k)):x>>(-k));
        e-=k;
        assert(-1000<e && e<1000);
    }
    explicit operator I()const{
        if(e<=-61)return 0;
        assert(e<=1);
        return e>=0?m<<e:(m<0?-((-m)>>(-e)):m>>(-e));
    }
    explicit operator int()const{
        I x=I(*this);
        assert(-(I(1)<<31)<x && x<(I(1)<<31));
        return int(x);
    }
    explicit operator U()const{assert(m>=0);return U(I(*this));}
    constexpr F operator-()const{return F(-m,e);}
    F& operator+=(F b);
};

F operator+(F a,F b){
    if(!b.m)return a;
    if(!a.m)return b;
    if(a.e<b.e)swap(a,b);
    int d=a.e-b.e;
    if(d>=62)return a;
    if(d==1)return F(2*a.m+b.m,a.e-1);
    return F(a.m+(b.m>>d),a.e);
}
F& F::operator+=(F b){return *this=*this+b;}
F operator-(F a,F b){return a+(-b);}
F operator*(F a,F b){
    return F(I((B(a.m)*b.m)>>60),a.e+b.e+60);
}
constexpr F operator/(F a,F b){
    assert(b.m!=0);
    return F(I((B(a.m)<<61)/b.m),a.e-b.e-61);
}
bool operator<(F a,F b){return (a-b).m<0;}
bool operator>(F a,F b){return b<a;}
bool operator>=(F a,F b){return !(a<b);}
bool operator<=(F a,F b){return !(b<a);}
constexpr F half(1,-1),quarter(1,-2);
constexpr F frac(I n,I d){return F(n)/d;}
constexpr F pi=F(7244019458077122842,-61), rt=F(3993837246235628775,-61);
constexpr F ln2=F(1598288580650331957,-61);
constexpr U D=U(1)<<40;

F absd(F x){return x>=0?x:-x;}
F ex(F x){
    assert(x>=0 && x<120);
    int n=int(x/ln2);
    F a=n*ln2-x,y=1;
    for(int k=18;k>=1;k--)y=1+y*a/k;
    return y*F(1,-n);
}
F at(F x){
    bool high=x>frac(42,100);
    F a=high?(x-1)/(x+1):x;
    F v=a*a,y=0;
    for(int k=43;k>=1;k-=2)y=F(1)/k-v*y;
    return (high?pi/4:0)+a*y;
}
F cs(F x){
    assert(x>=0 && x<2*pi+frac(1,100));
    if(x>pi)x=2*pi-x;
    F s=x>pi/2?-F(1):F(1);
    if(s<0)x=pi-x;
    F v=x*x,y=1;
    for(int k=26;k>0;k-=2)y=1-y*v/(k*(k-1));
    return s*y;
}
F lg(F x){
    assert(x.m>0 && x.e>=-326 && x.e<=-41);
    int k=x.e+60;
    x.e=-60;
    if(x>frac(15,10)){x=x*half;k++;}
    F a=(x-1)/(x+1),t=a*a;
    return k*ln2+2*a*(1+t*(F(1)/3+t*(F(1)/5+t*(F(1)/7+t*(F(1)/9+t/11)))));
}

struct Vec{
    F x,y;
    Vec operator+(Vec b)const{return {x+b.x,y+b.y};}
    Vec operator-(Vec b)const{return {x-b.x,y-b.y};}
    Vec operator*(F t)const{return {x*t,y*t};}
    F sq()const{return x*x+y*y;}
    F l1()const{return absd(x)+absd(y);}
};
struct Pos{
    int a,b;
    Vec p,p1,p2,d,d1,d2;
    F h,eh;
};
void series(F T,int N,int i,vector<Pos>& table,bool test){
    // Coordinates use units 4 pi/sqrt(3). Store the half-lattice
    // vertex separately to preserve the displacements near saddles.
    static constexpr int X[]={1,0,-1,-1,0,1}, Y[]={-1,-2,-1,1,2,1};
    static constexpr Vec dir[]={{0,1},{rt/2,half},{rt/2,-half},{0,-1},{-rt/2,-half},{-rt/2,half}};
    int n=N/6;
    F h=min(i,n-i)*(2*pi*T/N),eh=ex(h);
    for(int r=0;r<6;r++){
        Pos& z=table[i+r*n];
        z.a=X[r];z.b=Y[r];
        z.h=h;z.eh=eh;
    }
    for(int j=-32;j<=33;j++){
        int l=i-j*n;
        F x=absd(l)*(2*pi*T/N);
        if(x>112)continue;
        F a=ex(x),b=a*a,c=2*a/(1+b),t=(1-b)/(1+b),u=x*t;
        F w=2*at(a);
        for(int r=0;r<6;r++){
            Pos& z=table[i+r*n];
            Vec v=dir[(j+r+36)%6]*(1/(2*pi));
            if(test || i+r*n<=N/12)z.d=z.d-v*c;
            if(test){
                z.d1=z.d1-v*(c*(1-u));
                z.d2=z.d2-v*(c*(u*u-half*x*x-u));
            }
            if(l<0)v=v*(-1);
            z.p=z.p+v*w;
            if(test){
                z.p1=z.p1-v*(x*c);
                z.p2=z.p2+v*(half*x*u*c);
            }
        }
    }
}

int nearInt(F x){return int(x+(x>=0?half:-half));}
Vec chord(const Pos& a,const Pos& b,bool& same){
    Vec p=a.p-b.p;
    int x=a.a-b.a,y=a.b-b.b;
    int m=nearInt(x*half+2*p.x/rt);x-=2*m;y-=2*m;
    y-=4*nearInt(y*quarter+p.y);
    same=x==0 && y==0;
    return {x*(rt/4)+p.x,y*quarter+p.y};
}

// Hexagonal lattice coefficients of Re(u^(6j)), up to j=7.
constexpr F cc[]={0,-F(2253205113844614145,-61),F(1154773859717793178,-61),
 -F(1537156514368243395,-62),F(1152923742728187793,-62),-F(1844674280535546149,-63),
 F(1537228676793599581,-63),-F(1317624576573699601,-63)};
// Fixed point inner loop with Q=2^60. Convert small dyadics.
constexpr I Q=I(1)<<60;
constexpr I fx(F x,int k=60){
    int d=-k-x.e;
    if(!x.m || d>61)return 0;
    assert(d>=-1);
    return d>=0?x.m>>d:x.m<<1;
}
constexpr I mul(I x,I y){return I((B(x)*y)>>60);}
constexpr I ca[]={0,fx(cc[1]),fx(cc[2]),fx(cc[3]),fx(cc[4]),fx(cc[5]),fx(cc[6]),fx(cc[7])};
I regularTerm(I x,I y){
    I xx=mul(x,x),yy=mul(y,y);
    assert(xx+yy<fx(frac(44,100)));
    I a=mul(x,xx-3*yy),b=mul(y,3*xx-yy);
    I r=mul(a,a)-mul(b,b),i=2*mul(a,b),t=ca[7],v=0;
    for(int j=6;j>0;j--){
        I z=ca[j]+mul(t,r)-mul(v,i);
        v=mul(t,i)+mul(v,r);t=z;
    }
    return mul(fx(pi/rt),xx+yy)+mul(t,r)-mul(v,i);
}

// Log of r/Q/4^s. Return -log/2 in units of 2^-56.
I singular(I r,int s){
    assert(r>Q/1000000);
    int k=countl_zero(U(r))-3;
    I x=k<0?r>>(-k):r<<k;
    if(x>Q*3/2){x>>=1;k--;}
    I a=I((B(x-Q)<<60)/(x+Q)),t=mul(a,a),z=Q/11;
    for(int j=9;j>0;j-=2)z=Q/j+mul(t,z);
    return I((B(2*s+k)*fx(ln2)-B(2)*mul(a,z))>>5);
}
struct Scaled{
    int a,b,s;
    I x,y,u,v;
};
Scaled pack(const Pos& z){
    int s=-60-z.eh.e;
    assert(s>=0 && s<90);
    I x=fx(z.p.x,60+s), y=fx(z.p.y,60+s);
    assert(-Q<x && x<Q && -Q<y && y<Q);
    return {z.a,z.b,s,x,y,fx(z.p.x),fx(z.p.y)};
}
I pairKernel(const Scaled& a,const Scaled& b){
    I dx=a.u-b.u,dy=a.v-b.v;
    int i=a.a-b.a,j=a.b-b.b;
    constexpr I q=fx(rt/4);
    while(dx+i*q>q){i-=2;j-=2;}
    while(dx+i*q<-q){i+=2;j+=2;}
    while(dy+j*(Q/4)>Q/2)j-=4;
    while(dy+j*(Q/4)<-Q/2)j+=4;
    I x=dx+i*q,y=dy+j*(Q/4);
    I v=regularTerm(x,y)>>4;
    int s=0;
    if(i==0 && j==0){
        s=min(a.s,b.s);
        auto shift=[&](I h,int e){return h>>min(62,e-s);};
        x=shift(a.x,a.s)-shift(b.x,b.s);
        y=shift(a.y,a.s)-shift(b.y,b.s);
    }
    return v+singular(mul(x,x)+mul(y,y),s);
}
void verify(Vec a,Vec b,Vec c,F h,F eh,bool diag){
    // Check variation of exp(h*z) times a normalized chord on |z|<=0.04.
    Vec t=b+a*h, s=c+b*h+a*(h*h/2);
    F m=frac(4,100)*t.l1()+frac(16,10000)*s.l1()+frac(26,10000)*eh;
    assert(a.sq()>frac(1,100000)*eh*eh && m*m<frac(49,100)*a.sq());
    if(!diag){
        F move=frac(4,100)*b.l1()+frac(16,10000)*c.l1()+frac(26,10000);
        assert(a.sq()<frac(44,100) && move<frac(18,100));
    }else assert(a.sq()<5);
}

U row1[18],row2[18];
void evaluate(F T,int N,bool test,int slot=0){
    vector<Pos> p(N);
    vector<F> cs1(N),sines(N);
    for(int i=0;i<N;i++){
        if(i<N/6)series(T,N,i,p,test);
        cs1[i]=cs(2*pi*i/N);
        if(i)sines[i]=half*lg(2*(1-cs1[i]));
    }
    int n=N/12;
    F a=0,b=0;
    vector<Scaled> data(N);
    vector<I> f(N),g(N),l(N);
    for(int i=0;i<N;i++){
        data[i]=pack(p[i]);
        f[i]=fx(cs1[i]); g[i]=2*mul(f[i],f[i])-Q;
        l[i]=fx(sines[i],56);
    }
    for(int i=0;i<=n;i++){
        const Pos& z=p[i];
        if(test)verify(z.d,z.d1,z.d2,z.h,z.eh,true);
        assert(z.d.sq()>frac(1,1000)*z.eh*z.eh);
        F c=-half*lg(z.d.sq()*T*T);
        B u=0,v=0;
        for(int j=0;j<N;j++)if(j!=i){
            if(test){
                bool same;
                Vec w=chord(z,p[j],same);
                verify(w,z.p1-p[j].p1,z.p2-p[j].p2,
                       same?min(z.h,p[j].h):0,same?max(z.eh,p[j].eh):1,false);
            }else{
                int k=j>i?j-i:i-j;
                I x=pairKernel(data[i],data[j])+l[k];
                u+=mul(x,f[k]);
                v+=mul(x,g[k]);
            }
        }
        F weight=i==0||i==n?half:F(1);
        assert(u>-(B(1)<<80) && u<(B(1)<<80) && v>-(B(1)<<80) && v<(B(1)<<80));
        a+=weight*(c+F(I(u>>18),-38));
        b+=weight*(c+F(I(v>>18),-38));
    }
    if(!test){
        auto out=[&](F x){assert(x>=0 && x<1000);return U(half+D*x*4*pi/rt);};
        U x=out(a/(n*N)+half), y=out(b/(n*N)+quarter);
        row1[slot]=x; row2[slot]=y;
    }
}

int main(int argc,char**){
    U limit=(argc>1?116:58)*D;
    for(U a=D*19/8,b;a<limit;a=b){
        b=min((a<58*D?58*D:limit),a*104/100);
        F t=F(a+b)/(2*D),h=F(b-a)/(2*D);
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

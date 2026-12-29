// Triangular torus regularized trace, phase-dependent pair of triangles. Adapted from 05-green-integer.cpp and the shifted hexagon implementation..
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
constexpr F half(1,-1);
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
    return k*ln2+2*a*(1+t*(F(1)/3+t*(F(1)/5+t*(F(1)/7+t*(F(1)/9+t*(F(1)/11+t*(F(1)/13+t/15)))))));
}

struct Vec{
    F x,y;
    Vec operator+(Vec b)const{return {x+b.x,y+b.y};}
    Vec operator-(Vec b)const{return {x-b.x,y-b.y};}
    Vec operator*(F t)const{return {x*t,y*t};}
    F sq()const{return x*x+y*y;}
    F l1()const{return absd(x)+absd(y);}
};
static constexpr int X[]={-1,0,1}, Y[]={1,-2,1};
static constexpr Vec dir[]={{0,-1},{rt/2,half},{-rt/2,half}};
static constexpr Vec bend[]={{rt/6,half},{-rt/3,0},{rt/6,-half}};
struct Pos{
    int a,b;
    Vec p,d,offset;
    F h,eh;
};
void series(F T,F chi,int N,vector<Pos>& table){
    int n=N/3;
    const F C=cs(chi),S=cs(pi/2-chi);
    for(int i=0;i<n;i++){
        F h=min(i,n-i)*(2*pi*T/N),eh=ex(h);
        for(int r=0;r<6;r++){
            Pos& z=table[i+r*n];
            z.a=X[r%3];z.b=Y[r%3];
            z.offset=bend[r%3]*(chi/pi);
            z.h=h;z.eh=eh;
        }
        for(int j=-10;j<=11;j++){
            int l=i-j*n;
            F x=absd(l)*(2*pi*T/N);
            if(x>54)continue;
            F a=ex(x);
            for(int s:{1,-1}){
                F b=s*a*S;
                F w=2*at(a*C/(1-b));
                F f=2*a*C/(1+a*a-2*b);
                for(int r=(s==1?0:3);r<(s==1?3:6);r++){
                    Pos& z=table[i+r*n];
                    Vec v=dir[(j+r+12)%3]*(s/(2*pi));
                    if(i<=n/2 && r%3==0)z.d=z.d-v*f;
                    if(l<0)v=v*(-1);
                    z.p=z.p+v*w;
                }
            }
        }
    }
}
// Fixed point inner loop with Q=2^60. Convert small dyadics.
constexpr I Q=I(1)<<60;
constexpr I fx(F x,int k=60){
    int d=-k-x.e;
    if(!x.m || d>61)return 0;
    assert(d>=-1);
    return d>=0?x.m>>d:x.m<<1;
}
constexpr I mul(I x,I y){return I((B(x)*y)>>60);}
constexpr I ca[]={0, -1126602553801711664, 577386929859593407, -384289128591336323, 288230935682760400, -230584285066222749, 192153584599918010, -164703072070985966, 144115188076365114, -128102389400745534, 115292150460683712};
I regularTerm(I x,I y){
    I xx=mul(x,x),yy=mul(y,y);
    assert(xx+yy<fx(frac(44,100)));
    I a=mul(x,xx-3*yy),b=mul(y,3*xx-yy);
    I r=mul(a,a)-mul(b,b),i=2*mul(a,b),t=ca[10],v=0;
    for(int j=9;j>0;j--){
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
    I a=I((B(x-Q)<<60)/(x+Q)),t=mul(a,a),z=Q/15;
    for(int j=13;j>0;j-=2)z=Q/j+mul(t,z);
    return I((B(2*s+k)*fx(ln2)-B(2)*mul(a,z))>>5);
}
struct Scaled{
    int a,b,s;
    I x,y,u,v;
};
Scaled pack(const Pos& z){
    int s=max(0,-61-z.eh.e);
    assert(s>=0 && s<90);
    I x=fx(z.p.x,60+s), y=fx(z.p.y,60+s);
    assert(-Q<x && x<Q && -Q<y && y<Q);
    return {z.a,z.b,s,x,y,fx(z.p.x+z.offset.x),fx(z.p.y+z.offset.y)};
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
// Coefficients with T=t(1+dz*u), chi=dc*v, weight 2*i+j<=deg.
// Returned angular derivative scalar f_+(x(1+dz*u), dc*v)*(1+dz*u)
// and primitive R_+(x(1+dz*u),dc*v). For minus, negate odd columns.
constexpr F dz=frac(4,100),dc=frac(25,100);
constexpr int deg=10,K=deg/2;
template<typename V> struct Poly{V t[K+1][deg+1]{};};
#define EACH(i,j) for(int i=0;i<=K;i++)for(int j=0;j<=deg-2*i;j++)
void germ(F x,Poly<F>& R,Poly<F>& f){
    F S[deg+1]={},C[deg+1]={1};
    for(int j=1;j<=deg;j++){
        S[j]=C[j-1]*dc/j;
        C[j]=-S[j-1]*dc/j;
    }
    F a[K+1]={ex(x)},b[K+1]={a[0]*a[0]};
    for(int i=1;i<=K;i++){
        a[i]=-x*dz*a[i-1]/i;
        b[i]=-2*x*dz*b[i-1]/i;
    }
    Poly<F> den,G;
    EACH(i,j){
        F d=-2*a[i]*S[j];
        den.t[i][j]=d+(j==0?b[i]:F(0))+F(i==0&&j==0);
        F y=2*a[i]*C[j],z=d+(j==0?2*b[i]:F(0));
        for(int k=0;k<=i;k++)for(int l=0;l<=j;l++)if(k||l){
            y=y-den.t[k][l]*f.t[i-k][j-l];
            z=z-den.t[k][l]*G.t[i-k][j-l];
        }
        f.t[i][j]=y/den.t[0][0];
        G.t[i][j]=z/den.t[0][0];
    }
    R.t[0][0]=2*at(a[0]);
    for(int i=K;i>=0;i--)for(int j=0;j<=deg-2*i;j++){
        if(j)R.t[i][j]=dc*G.t[i][j-1]/j;
        else if(i)R.t[i][0]=-x*dz*f.t[i-1][0]/i;
        if(i)f.t[i][j]+=dz*f.t[i-1][j];
    }
}
struct Germ{
    Poly<Vec> p,d;
    F h,eh;
};
void germs(F T,int N,vector<Germ>& table){
    int n=N/3;
    for(int i=0;i<n;i++){
        const F h=min(i,n-i)*(2*pi*T/N),eh=ex(h);
        for(int r=0;r<6;r++){
            Germ& z=table[i+r*n];
            z.h=h;z.eh=eh;
            z.p.t[0][1]=bend[r%3]*(dc/pi);
        }
        for(int j=-28;j<=29;j++){
            int l=i-j*n;
            F x=absd(l)*(2*pi*T/N);
            if(x>77)continue;
            Poly<F> g,f;
            germ(x,g,f);
            for(int r=0;r<6;r++){
                Germ& z=table[i+r*n];
                Vec v=dir[(j+r+30)%3]*((r>=3?-1:1)/(2*pi));
                EACH(k,b){
                    Vec w=r>=3 && b%2?v*(-1):v;
                    if(i<=n/2 && r%3==0)z.d.t[k][b]=z.d.t[k][b]-w*f.t[k][b];
                    z.p.t[k][b]=z.p.t[k][b]+w*(l<0?-g.t[k][b]:g.t[k][b]);
                }
            }
        }
    }
}
int nearest(F x){return int(x+(x>=0?half:-half));}
void certify(F T,int N){
    int n=N/6;
    vector<Germ> table(2*N);
    germs(T,N,table);
    for(int s0:{0,N}) for(int i=s0;i<=s0+n;i++)for(int j=s0;j<2*N;j++){
        const Germ& a=table[i];
        const Germ& b=table[j];
        bool diag=i==j;
        int r=(i%(N))/(2*n),s=(j%N)/(2*n);
        Vec p=a.p.t[0][0]-b.p.t[0][0];
        int x=X[r]-X[s],y=Y[r]-Y[s];
        int k=nearest(x*half+2*p.x/rt);
        x-=2*k;y-=2*k;
        y-=4*nearest(F(y)/4+p.y);
        bool scale=!x&&!y;
        F h=scale?min(a.h,b.h):F(0);
        F eh=scale?max(a.eh,b.eh):F(1);
        F change=0,scaled=0;
        Poly<Vec> q;
        Vec off={x*(rt/4),F(y)/4};
        F e[K+1]={1};
        for(int l=1;l<=K;l++)e[l]=e[l-1]*h*dz/l;
        EACH(l,u){
            Vec t=diag?a.d.t[l][u]:a.p.t[l][u]-b.p.t[l][u];
            if(!l&&!u)t=t+off;
            q.t[l][u]=t;
            if(!l&&!u)continue;
            if(!diag)change+=t.l1();
            if(scale)for(int v=1;v<=l;v++)t=t+q.t[l-v][u]*e[v];
            scaled+=t.l1();
        }
        F v=q.t[0][0].sq();
        scaled+=frac(35,100000)*eh;
        if(!(v>frac(1,100000)*eh*eh && scaled*scaled<frac(94,100)*v && (diag||change<frac(31,100)))){
            assert(false);
        }
        if(!diag)assert(v<frac(44,100));
    }
}
U evaluate(F T,F chi,int N,const vector<I>& f,const vector<I>& l){
    vector<Pos> p(2*N);
    series(T,chi,N,p);
    int n=N/6;
    F a=0;
    vector<Scaled> data(2*N);
    for(int i=0;i<2*N;i++)data[i]=pack(p[i]);
    for(int i=0;i<=n;i++){
        F weight=i==0||i==n?half:F(1);
        for(int s:{0,N}){
            const Pos& z=p[i+s];
            assert(z.d.sq()>frac(1,1000)*z.eh*z.eh);
            F c=-half*lg(z.d.sq()*T*T);
            B u=0;
            for(int j=0;j<N;j++)if(j!=i){
                int k=j>i?j-i:i-j;
                I x=pairKernel(data[i+s],data[j+s])+l[k];
                u+=mul(x,f[k]);
            }
            assert(u>-(B(1)<<80) && u<(B(1)<<80));
            a+=weight*(c+F(I(u>>16),-40));
        }
        B v=0;
        for(int j=0;j<N;j++){
            int k=j>i?j-i:i-j;
            v+=mul(pairKernel(data[i],data[j+N]),f[k]);
        }
        assert(v>-(B(1)<<80) && v<(B(1)<<80));
        a+=weight*F(I(v>>15),-40);
    }
    F w=(a/(n*N)+1)*4*pi/rt;
    assert(w>0 && w<1000);
    return U(half+D*w);
}
int main(int argc,char** argv){
    assert(argc<=2);
    char part=argc==2?argv[1][0]:0;
    assert(!part || part=='a' || part=='b' || part=='c');
    constexpr int nt=20,nx=24;
    constexpr U limit=22*D;
    for(U a=D*19/8,b;a<limit;a=b){
        b=min(limit,a*104/100);
        F t=F(a+b)/(2*D),h=F(b-a)/(2*D);
        int N=6*(1+int(19*(t+h)));
        assert(114*(t+h)<=N && N>=270 && N<=3312);
        if((part=='a' && a>=16*D) || (part=='b' && a<16*D))continue;
        certify(t,N);
        if(part=='c')continue;
        vector<I> f(N),l(N);
        for(int i=0;i<N;i++){
            F c=cs(2*pi*i/N);
            f[i]=fx(c);
            if(i)l[i]=fx(half*lg(2*(1-c)),56);
        }
        printf("%llu %llu %d %d",(unsigned long long)a,(unsigned long long)b,nt,nx);
        for(int i=0;i<nt;i++)
            for(int j=0;j<nx;j++){
                F T=t+h*cs(pi*(2*i+1)/(2*nt));
                F chi=cs(pi*(2*j+1)/(4*nx))*frac(22,100);
                printf(" %llu",(unsigned long long)evaluate(T,chi,N,f,l));
            }
        puts("");fflush(stdout);
    }
}

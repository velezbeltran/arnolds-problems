// 1970-6 six rows. C++20, GMP. Initial fixed-point utilities adapted from 16-domain.cpp.
#ifdef NDEBUG
#error assertions required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <vector>
#include <gmp.h>
using namespace std;
using I=__int128;
using U=unsigned __int128;
using L=mp_limb_t;
using Z=int64_t;
static_assert(GMP_NUMB_BITS==64);
constexpr I B=I(1)<<108;
#ifdef HIGH18
constexpr int N=240,M=1024,R=64,MF=2*R,NF=74,om=48;
#else
constexpr int N=240,M=768,R=40,MF=2*R,NF=47,om=33;
#endif
constexpr Z T=Z(1)<<60;
I ab(I x){return x<0?-x:x;}
I mul(I a,I b){
    U x=ab(a),y=ab(b);
    U mid=(U(L(x))*L(y)>>64)+(x>>64)*L(y)+(y>>64)*L(x);
    U h=(x>>64)*(y>>64)+(mid>>64);
    assert(h<(U(1)<<107));
    I v=I((h<<20)+(L(mid)>>44));
    return (a<0)!=(b<0)?-v:v;
}
I divi(I a,I b){
    assert(b>0);
    U x=ab(a),y=b;
    L n[4]={0,L(x<<44),L(x>>20),L(x>>84)};
    L d[2]={L(y),L(y>>64)},q[4]={},r[2];
    mpn_tdiv_qr(q,r,0,n,4,d,d[1]?2:1);
    assert(!q[3]&&!q[2]&&q[1]<(L(1)<<63));
    I v=I(q[1])<<64|q[0];
    return a<0?-v:v;
}
I root(I x){
    assert(x>0);
    L n[4]={0,L(U(x)<<44),L(U(x)>>20),L(U(x)>>84)},s[2]={};
    mpn_sqrtrem(s,nullptr,n,n[3]?4:n[2]?3:2);
    return (I(s[1])<<64)|s[0];
}
I at(I x){
    for(int i=0;i<5;++i)x=divi(x,B+root(B+mul(x,x)));
    assert(ab(x)<B/8);
    I z=x,sum=0,xx=mul(x,x);
    for(int i=0;i<20;++i){sum+=z/(2*i+1);z=-mul(z,xx);}
    return sum*32;
}
const I pi=16*at(B/5)-4*at(B/239);
struct C{I x,y;};
C trig(I x){
    assert(ab(x)<2*B);
    I xx=mul(x,x),c=B,s=x,f=B,g=x;
    for(int j=1;j<=22;++j){
        f=-mul(f,xx)/(2*j*(2*j-1));
        g=-mul(g,xx)/(2*j*(2*j+1));
        c+=f;s+=g;
    }
    return {c,s};
}
C cm(C a,C b){return {mul(a.x,b.x)-mul(a.y,b.y),mul(a.x,b.y)+mul(a.y,b.x)};}

I sq(I x){return mul(x,x);}
I cosine(int j,int n){
    j%=2*n;
    if(j>n)j=2*n-j;
    if(j>n/2)return -trig((n-j)*pi/n).x;
    return trig(j*pi/n).x;
}
Z shr(I x,int j){
    x>>=j;assert(ab(x)<(I(1)<<63));return Z(x);
}
struct P{Z x,y;};
P narrow(C a){return {shr(a.x,48),shr(a.y,48)};}
P prod(P a,P b){
    return {Z((I(a.x)*b.x-I(a.y)*b.y)>>60),Z((I(a.x)*b.y+I(a.y)*b.x)>>60)};
}
P conjp(P a){return {a.x,-a.y};}
constexpr I omega=om*B/1000;
const I d=root(3*B)/2;
I cgl[2*M+1],ch[2*N+1];
Z tab[M+1][M+1];
void init(){
    for(int i=0;i<=2*N;++i)ch[i]=cosine(i,N);
    for(int i=0;i<=2*M;++i)cgl[i]=cosine(i,M);
    for(int i=0;i<=M;++i)for(int j=0;j<=M;++j)
        tab[i][j]=shr(cgl[(i*j)%(2*M)],48);
}

// Lobatto weights for (i/omega) integral exp(i omega tau) dY
void weights(I speed,P* w){
    I eps=divi(omega,speed),z=mul(pi,eps),t=B,c=B;
    for(int i=1;i<=16;++i){t=mul(t,sq(z))/(2*i*(2*i+1));c+=t;}
    I a=0,b=2*divi(B,c);
    Z s[M+1]={};
    for(int n=1;n<=M;++n){
        assert(ab(b)<4*B);
        s[n]=shr((n%4>=2?-b:b),54);
        I g=-a+4*mul(eps,b)/n;a=b;b=g;
    }
    I sum=0;
    for(int i=0;i<=M/2;++i){
        I x=0,y=0;
        for(int j=1;j<M;j+=2){x+=I(tab[i][j+1])*s[j+1];y+=I(tab[i][j])*s[j];}
        x-=I(tab[i][M])*(s[M]/2);
        // 2^114 to 2^53
        auto conv=[&](I t){return shr((t/(om*M))*((i?2:1)*1000),61);};
        w[i]={conv(x),conv(y)};
        if(i<M/2)w[M-i]=conjp(w[i]);else w[i].y=0;
    }
    for(int i=0;i<=M;++i){
        assert(ab(w[i].x)+ab(w[i].y)<(I(1)<<61));
        sum+=ab(w[i].x)+ab(w[i].y);
    }
    assert(sum<(I(1)<<64));
}
struct Geo {
    I h,u,t,A,k,level,p,q,sig,l,D,kap;
    void set(I h0,I u0){
        h=h0;u=u0;
        t=mul(om==48?39*B/100:62*B/100-34*(h-3*B/4)/10,u);
        A=root(B+sq(t));
        k=divi(mul(t,2*h-A),B-sq(t));

        level=divi(B,A)-divi(2*h-A,B-sq(t));
        I pq=4*divi(divi(B,sq(A))-mul(level,A),sq(level));
        I c=2*divi(k,level)+2*t;
        p=root(sq(c)+pq)+c;q=divi(pq,p);
        sig=mul(mul(d,level),root(pq))/2;
        l=root(B-sq(k));D=root(sq(l)-sq(h));kap=mul(d,l);
        assert(level>B/6&&p<13*B&&q> B&&sig>4*B/10&&D>B/3);
    }
    // Unnormalized cos,sin pair for s and t, both of the same norm
    void edge(int kind,I r,C& x,C& y)const{
        I f=B-sq(r);
        if(kind==0){
            x={mul(f,sq(l)),2*mul(D,r)-mul(f,mul(h,k))};
            y={mul(k,x.y)-mul(h,x.x),mul(mul(l,D),B+sq(r))};
        }else{
            I a=kind>0?p:-q, b=kind>0?divi(p,q):divi(q,p);
            I v=B+mul(b,sq(r)),z=-t+divi(mul(a,f),v);
            x={B,z};
            y={-mul(level,B+sq(z))/2-h+mul(k,z),
               -divi(mul(mul(divi(sig,d),mul(a,B+b)),mul(r,f)),sq(v))};
        }
        I rad=root(sq(x.x)+sq(x.y));
        assert(rad>B/2&&ab(sq(y.x)+sq(y.y)-sq(rad))<(I(1)<<60));
        x={divi(x.x,rad),divi(x.y,rad)};
        y={divi(y.x,rad),divi(y.y,rad)};
    }
};
constexpr int width=MF+1;
struct Col {I x,y;};
Col moment[2*NF+1][width];

struct Raw { C y[6]; };
Raw data18[2*NF+1][width];
int cap[2*NF+1];
void line(const Geo& g,int kind,P* w){
    for(int n=-NF;n<=NF;++n)for(int m=0;m<=MF;++m)
        moment[n+NF][m]={};
    for(int i=0;i<=(kind?M/2:M);++i){
        C x,y;g.edge(kind,cgl[i],x,y);
        P xs=narrow(x),ys=narrow(y),X[width],Y[2*NF+1];
        X[0]={T,0};
        for(int m=1;m<=MF;++m)X[m]=prod(X[m-1],xs);
        Y[NF]={T,0};
        for(int n=1;n<=NF;++n){
            Y[NF+n]=prod(Y[NF+n-1],ys);Y[NF-n]=conjp(Y[NF+n]);
        }
        for(int n=0;n<=2*NF;++n){
            P v=prod(w[i],Y[n]);
            Col* arr=moment[n];
            int hi=cap[n];
            Z scale=kind?(i==M/2?v.x:2*v.x):v.y;
            for(int m=(n+NF)&1;m<=hi;m+=2){
                arr[m].x+=I(X[m].x)*scale;
                arr[m].y+=I(X[m].y)*scale;
            }
            if(!kind)for(int m=(n+NF)&1;m<=hi;m+=2){
                // separate primary real time weight
                data18[n][m].y[3].x+=I(X[m].x)*v.x;
                data18[n][m].y[3].y+=I(X[m].y)*v.x;
            }
        }
    }
    for(int n=0;n<=2*NF;++n)for(int m=(n+NF)&1;m<=cap[n];m+=2){
        C* a=data18[n][m].y;
        Col z=moment[n][m];

        if(kind){
            a[kind>0?4:5]={z.x>>36,z.y>>36};
        }else{
            a[0]={z.x>>36,z.y>>36};
            a[3]={a[3].x>>36,a[3].y>>36};
        }
    }
}
C plus18(C a,C b){return {a.x+b.x,a.y+b.y};}
C minus18(C a,C b){return {a.x-b.x,a.y-b.y};}
C rot(C a){return {-a.y,a.x};}
C scale(C a,int m,int n){return {m*a.x/n,m*a.y/n};}
void process(const Geo& g){
    P w[M+1];
    for(int n=-NF;n<=NF;++n){
        int m=MF;while(m>=0&&m*m+3*n*n>4*R*R)--m;
        cap[n+NF]=m;
        for(int j=n&1;j<=m;j+=2)data18[n+NF][j]={};
    }
    weights(g.kap,w);
    line(g,0,w);
    I v[2][2*NF+1]={};
    for(int b=0;b<2;++b)for(int i=0;i<=M/2;++i){
        I z=divi(mul(cgl[i],g.l),B+(b?-g.k:g.k));
        P y=narrow({divi(b?sq(z)-B:B-sq(z),B+sq(z)),divi(-2*z,B+sq(z))}),t{T,0};
        for(int n=0;n<=NF;++n){
            I x=I(w[i].x)*t.x,s=I(w[i].y)*t.y;
            v[b][NF+n]+=(x-s)*(i==M/2?1:2);
            if(n)v[b][NF-n]+=(x+s)*(i==M/2?1:2);
            t=prod(t,y);
        }
    }
    weights(g.sig,w);
    line(g,1,w);line(g,-1,w);

    for(int n=0;n<=2*NF;++n)for(int m=(n+NF)&1;m<=cap[n];m+=2){
        C* a=data18[n][m].y;
        C x{v[0][n]>>36,0},y{v[1][n]>>36,0};
        for(int j=0;j<m%4;++j){x=rot(x);y=rot(y);}
        C f=scale(a[0],2,1),t=scale(a[3],2,1);
        a[0]=scale(rot(plus18(f,minus18(x,y))),1,4);
        a[1]=scale(rot(minus18(f,minus18(x,y))),1,4);
        a[2]=scale(rot(minus18(t,plus18(x,y))),om,8000);
        a[3]=scale(rot(plus18(t,plus18(x,y))),-om,8000);
        C e=rot(a[4]),o=rot(a[5]);
        a[4]=scale(minus18(o,e),1,2);
        a[5]=scale(plus18(o,e),-1,2);
    }
}

constexpr int maxrho=4*R*R, Nm=(om==48?20:16), Js=(om==48?19:15);
constexpr I radius=16*B/100;
struct Cache {
    Z z[Nm+1][Js];
    P b[Nm+1];
    bool set;
} cache18[maxrho+1];
C phaseR[2];
P direction;
C phaseEta[2][2*NF+1];
I log18(I x){
    // natural log by four successive square roots
    for(int i=0;i<4;++i)x=root(x);
    I p=divi(x-B,x+B),q=p,w=p;
    assert(ab(p)<B/5);
    for(int i=1;i<29;++i){q=mul(q,sq(p));w+=q/(2*i+1);}
    return 32*w;
}
void bessel_init(){
    for(int n=0;n<=NF;++n)for(int m=n%2;m<=MF;m+=2){
        int a=m*m+3*n*n;
        if(!a||a>maxrho||cache18[a].set)continue;
        auto& e=cache18[a];e.set=true;
        I u=mul(radius,root(a*B))/4,x=B;
        for(int j=0;j<=2*Nm-1;++j){
            if(j)x=mul(u,x)/j;
            if(j&&j%2==0)continue;
            I y=x,tot[Js]={};
            for(int b=1;b<=27;++b){
                y=-mul(sq(u),y)/(b*(j+b));
                I v=j?B:-B,w=B;
                for(int p=0;p<Js;++p){
                    if(j||p)v/=j+2*b;
                    if(j)w/=j;
                    tot[p]+=mul(y,j?v-w:v);
                }
            }
            for(int p=0;p<Js;++p)e.z[(j+1)/2][p]=shr(tot[p],51);
        }
    }
}

void bessel_node(const Geo& g){
    I eps=divi(omega,g.kap);
    Z q=shr(sq(eps),48);
    for(int a=1;a<=maxrho;++a)if(cache18[a].set){
        auto& e=cache18[a];
        for(int j=0;j<=Nm;++j){
            Z x=0,y=0;
            for(int p=Js-1;p>=0;p-=2)x=e.z[j][p]-Z((I(x)*q)>>60);
            for(int p=Js-2;p>=0;p-=2)y=e.z[j][p]-Z((I(y)*q)>>60);
            e.b[j]={x,Z((I(y)*shr(eps,48))>>60)};
        }
    }
    I v=divi(g.h,g.kap),A=root(4*B+sq(v));
    direction=narrow({-divi(2*B,A),divi(v,A)});
    I cv=divi(2*g.l,d),cc=divi(2*mul(sq(g.l),A),g.D);
    phaseR[0]=trig(mul(eps,log18(divi(cv,radius))));
    phaseR[1]=trig(mul(eps,log18(divi(cc,radius))));
    C z{B,0};
    for(int n=0;n<=NF;++n){
        phaseEta[0][NF+n]=phaseEta[1][NF-n]=z;
        phaseEta[1][NF+n]=phaseEta[0][NF-n]={z.x,-z.y};
        z=cm(z,{g.k,g.l});
    }
}
C muls(C a,I b){return {mul(a.x,b),mul(a.y,b)};}
void subtract18(const Geo& g,int m,int n,C* res){
    int a=m*m+3*n*n;
    I l=root(a*B);
    P z=narrow({divi(m*B,l),divi(-2*n*d,l)});
    auto& e=cache18[a];
    C out[4]={};

    for(int parity=0;parity<2;++parity){
        int eta=1-2*parity;
        C f=phaseEta[parity][n+NF];
        for(int i=0;i<m%4;++i)f=rot(f);
        for(int curved=0;curved<2;++curved){
            int sig=curved?eta:-eta;
            P v=curved?direction:P{0,-T};
            if(parity)v.y=-v.y;
            P h=prod(z,v),hh=prod(h,h);
            C r{0,0};
            for(int j=1;j<=Nm;++j){
                I b=j%2?h.x:-h.x;
                r.x+=e.b[j].x*b;r.y+=e.b[j].y*b;
                h=prod(h,hh);
            }
            C t=cm(f,{phaseR[curved].x,sig*phaseR[curved].y});
            C w=cm(t,{(-sig*r.y)>>9,r.x>>9});
            int label=curved?2*parity:1;
            if(label==2)w=scale(w,-1,1);
            if(label==1)w=rot(w);
            out[0]=plus18(out[0],w);
            out[1]=label==1?minus18(out[1],w):plus18(out[1],w);
            C d0=cm(t,{I(e.b[0].x)<<51,I(sig*e.b[0].y)<<51});
            out[2]=minus18(out[2],scale(d0,eta,4));
            out[3]=plus18(out[3],scale(d0,sig,4));
        }
    }
    for(int j=0;j<4;++j){
        C p=j<2?muls(out[j],divi(B,g.kap)):out[j];
        res[j]=minus18(res[j],{p.x>>31,p.y>>31});
    }
}

#ifdef HIGH18
#include "17-cross.h"
#endif
void diag18(const Geo& g,I* w){
    I v=divi(g.h,g.kap),A=root(4*B+sq(v)),b0=divi(2*pi,d);
    I cv=divi(2*g.l,d),cc=divi(2*mul(sq(g.l),A),g.D);
    I lr=log18(divi(root(mul(cv,cc)),radius));
    I eps=divi(omega,g.kap),L0=divi(pi,4*eps)-lr;
    I M0=L0+divi(pi,4*eps)-7*B;
    I f=divi(trig(14*eps).y-trig(2*mul(eps,lr)).y,4*eps);
    w[2]=mul(b0/2,M0/2+f)-(om==48?220:185)*B/100;
    w[3]=mul(b0/2,M0/2-f)-(om==48?10:11)*B;
    C z=trig(2*mul(eps,L0));
    for(int j=0;j<2;++j){
        int s=j?1:-1;
        I s0=sq(pi)/8,s1=mul(pi,at(v/2))*s/4;
        I e=2*mul(L0,s0)+mul(s1,divi(z.y,eps));
        C a{divi(s*v,A),divi(2*B,A)},aa=cm(a,a);
        for(int i=1;i<=63;i+=2){
            I h=divi(B,i*i*B+sq(eps));
            I u=2*L0+mul(a.x,divi(z.y,eps));
            e-=mul(u,mul(h,sq(eps)))/(i*i);
            e-=2*mul(sq(h),i*(B+mul(a.x,z.x))+mul(mul(a.x,z.y),eps));
            a=cm(a,aa);
        }
        w[j]=mul(divi(b0,sq(g.kap)),e)-(om==48?(j?9000:560):(j?10800:540))*B/1000-4*B/1000;
    }

#ifdef HIGH18
    w[4]=energy17(g)-30*B;
    w[5]=divi(500*B,omega)/501*500;
    for(int j=0;j<6;++j)assert(w[j]>(j<2?80:j==2?20:j==3?8:j==4?200:10000)*B);
#else
    w[4]=divi(43*B,omega)/501*500;
    w[5]=divi(3000*B,omega)/501*500;
    for(int j=0;j<6;++j)assert(w[j]>(j<2?100:j==2?40:j==3?20:j==4?1200:90000)*B);
#endif
}

struct Witness {
    int a,b,r,num;
    vector<vector<Z>> coeff;
    vector<I> values;
    C f[2*NF+1][2*MF+1]={};
    void read(const char* path){
        ifstream in(path);
        in>>a>>b>>r;
        assert(in&&a<=12&&b<=14&&r<=20&&r>0);
        num=0;
        for(int n=-NF;n<=NF;++n)for(int m=n&1;m<=MF;m+=2)
            if((m||n)&&m*m+3*n*n<=4*r*r)++num;
        values.resize(2*num+8);coeff.resize(values.size());
        I sum=0,sum2=0,sum3=0;
        for(int i=0;i<2*num+8;++i){
            auto& row=coeff[i];row.resize((a+1)*(b+1));
            for(auto& z:row){
                in>>z;assert(in);sum+=ab(z);
                if(i<2)sum2+=ab(z);
                if(i>=2*num+2)sum3+=ab(z);
            }
        }
        assert(sum<(I(2000)<<24)&&sum2<(I(7)<<24)&&sum3<(I(5)<<24));
    }
    void load(int i,int j){
        I phi[195];int p=0;
        for(int x=0;x<=a;++x)for(int y=0;y<=b;++y)
            phi[p++]=mul(ch[(x*i)%(2*N)],ch[(y*j)%(2*N)])>>18;
        for(int q=0;q<2*num+8;++q){
            I t=0;
            for(int z=0;z<p;++z)t+=phi[z]*coeff[q][z];
            values[q]=t>>37;
        }
        p=2;
        for(int n=-NF;n<=NF;++n)for(int m=n&1;m<=MF;m+=2)
            if((m||n)&&m*m+3*n*n<=4*r*r){

                I x=values[p],y=m?values[p+num]:0;
                f[NF+n][MF+m]={x,y};
                f[NF+n][MF-m]={x,-y};
                ++p;
            }
    }
    C deriv(const Geo& g,int m,int n){
        C v{};
        for(int i:{-1,1}){
            for(int j:{-1,1}){
                v=plus18(v,scale(f[NF+n-j][MF+m-i],j*m-i*n,4));
            }
            C t{g.h,i*g.k};
            v=minus18(v,scale(cm(t,f[NF+n][MF+m-2*i]),i*n,2));
        }
        return muls(v,d);
    }
} witness;
constexpr I H=I(1)<<77;
I dot(C a,C b){
    return mul(a.x<<31,b.x)+mul(a.y<<31,b.y);
}
using Point=array<Z,7>;
Point trial(int i,int j){
    Geo g;
    g.set((om==48?7870*B+370*ch[i]:8085*B+585*ch[i])/10000,(B+ch[j])/2);
    process(g);bessel_node(g);witness.load(i,j);
    I wm[6],lam[6],tar[6]={},pen[6]={};
#ifdef HIGH18
    secondary_node(g);
#endif
    diag18(g,wm);
    auto& v=witness.values;
    I a=v[0]<<31,r=v[1]<<31;
    for(int t=0;t<6;++t){
        lam[t]=v[2+2*witness.num+t]<<31;
        pen[t]=mul(wm[t],lam[t])>>31;
    }
    I bulk= -4*(divi(mul(mul(d,g.h),a)+mul(g.k,r),omega)>>31);
    I z2=0;
    for(int n=-NF;n<=NF;++n)for(int m=n&1;m<=cap[NF+n];m+=2){
        int k=m*m+3*n*n;
        if(!k)continue;
        int count=m?2:1;
        C* s=data18[NF+n][m].y;

        if(k<=4*(witness.r+1)*(witness.r+1)){
            C p0{};
            if(k==4){
                if(!n)p0={-mul(d,g.h)>>31,-mul(d,g.k)>>31};
                else p0={(m*(n*r-d))>>32,(-n*mul(a,d))>>32};
            }
            C l=witness.deriv(g,m,n),f=witness.f[NF+n][MF+m];
            C y=minus18(p0,muls(l,omega));
            bulk+=count*(dot(l,l)*(k-4)/k-2*dot(p0,rot(f))+mul(omega,dot(l,rot(f))));
            z2+=count*4*dot(y,y)/k;
            C t=muls(y,divi(B,omega));
            t.y=-t.y;
            for(int c=0;c<6;++c)tar[c]+=count*4*dot(t,s[c])/k;
        }
        subtract18(g,m,n,s);
#ifdef HIGH18
        subtract17(g,m,n,s);
#endif
        C w{};
        for(int c=0;c<6;++c)w=plus18(w,muls(s[c],lam[c]));
        for(int c=0;c<6;++c)pen[c]+=count*2000*dot(w,s[c])/(501*k);
    }
    I tot=bulk+divi(om==48?z2/50000+H/1000000:z2/500000+H/100000000,sq(omega));
    Point p{};
    for(int c=0;c<6;++c){
        p[c+1]=shr(tar[c]-pen[c],37);
        tot+=mul(lam[c],2*tar[c]-pen[c]);
    }
    p[0]=shr(tot,37);
    return p;
}

int main(int argc,char** argv){
    assert(argc==2);
    init();bessel_init();witness.read(argv[1]);
    for(int i=0;i<=N;++i){
        for(int j=0;j<=N;++j){
            auto p=trial(i,j);
            for(auto q:p)printf("%lld ",(long long)q);
            puts("");
        }
        fflush(stdout);
    }
}


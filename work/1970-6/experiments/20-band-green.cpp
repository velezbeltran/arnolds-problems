// C++20. Regular parts of the three triangular phase rows.
#ifdef NDEBUG
#error Assertions required
#endif
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <bit>
#include <vector>
using namespace std;
using L=int64_t;
using H=__int128;
constexpr int K=49;
constexpr L S=L(1)<<K;

L narrow(H v) {
    assert(v>=-INT64_MAX && v<=INT64_MAX);
    return L(v);
}
struct I{
    L a,b;
    I(int x=0):a(L(x)*S),b(a){assert(-16000<x && x<16000);}
    I(L x,L y):a(x),b(y){assert(x<=y);}
    I operator-()const{return I(-b,-a);}
    I operator+(I x)const{return I(a+x.a,b+x.b);}
    I operator-(I x)const{return *this+(-x);}
    I operator*(I x)const{
        H u=H(a)*x.a,v=H(a)*x.b,w=H(b)*x.a,t=H(b)*x.b;
        return I(narrow(min(min(u,v),min(w,t))>>K),narrow(-((-max(max(u,v),max(w,t)))>>K)));
    }
    I operator/(I x)const{
        assert(x.a>0);
        return I(narrow(H(a)*S/(a<0?x.a:x.b)-1),
                 narrow(H(b)*S/(b>0?x.a:x.b)+1));
    }
    I operator/(int x)const {assert(x>0);return I(a/x-1,b/x+1);}
    void print()const {printf("%lld %lld ",(long long)a,(long long)b);}
};
I rr(L a,int r=1){return I(a-r,a+r);}
I sq(I a){return a*a;}
I pi=rr(1768559438007110),ln2=rr(390207173010334),d=rr(487528960722122);
I lg(I x){
    assert(x.a>1024 && x.b<4*S);
    int n=countl_zero(uint64_t(x.a))-(63-K);
    if(n>=0)x=I(narrow(H(x.a)<<n),narrow(H(x.b)<<n));
    else x=x/(1<<-n);
    if(x.a>S*3/2){x=x/2;--n;}
    I u=(x-1)/(x+1),t=sq(u);
    assert(t.a>=-1 && t.b<S/21);
    I y=I(1)/21;
    for(int k=19;k>0;k-=2)y=I(1)/k+t*y;
    return (u+u)*y-ln2*n+rr(0);
}
I ex(I x){
    assert(x.a>=0 && x.b<=31*S);
    I y=1,z=x/64;
    for(int k=18;k>0;k--)y=I(1)-z*y/k;
    y=y+rr(0);
    for(int i=0;i<6;i++)y=sq(y);
    return y;
}
I cs(I x){
    I y=1,t=sq(x);
    assert(t.b<S*3);
    for(int k=26;k>0;k-=2)y=I(1)-t*y/(k*(k-1));
    return y+rr(0);
}
I sn(I x){return cs(pi/2-x);}
// atan(v)/v
I ar(I v){
    assert(v.a>=-10 && v.b<2*S);
    bool large=v.b>S/2;
    I t=large?(v-1)/(v+1):v;
    assert(t.a>=-S/2 && t.b<=S/2);
    I y=0;
    for(int k=53;k>0;k-=2)y=I(1)/k-sq(t)*y;
    y=y+rr(0);
    return large?(pi/4+t*y)/v:y;
}

struct Z{
    I x,y;
    Z operator+(Z z)const{return {x+z.x,y+z.y};}
    Z operator-(Z z)const{return {x-z.x,y-z.y};}
    Z operator*(Z z)const{return {x*z.x-y*z.y,x*z.y+y*z.x};}
    Z operator*(I a)const{return {x*a,y*a};}
    I dot(Z z)const{return x*z.x+y*z.y;}
    I norm()const{return dot(*this);}
};
Z e(int j){return (j%3==0)?Z{1,0}:Z{I(-1)/2,d*((j+9)%3==1?1:-1)};}
Z axis(int j,int h,int s){Z p=e(j+h);return Z{-p.y,p.x}*I(s*h);}
Z shift(int j,I phi){
    if(j==0)return {0,0};
    return axis(0,-j,1)*((pi-phi*2)/(pi*2));
}
I c[]={{},rr(-(2253205113844614145LL>>12),24000000),rr(1154773859717793178LL>>12,24000000),
        rr(-(1537156514368243395LL>>13),24000000),rr(1152923742728187793LL>>13,24000000),
        rr(-(1844674280535546149LL>>14),24000000),rr(1537228676793599581LL>>14,24000000),
        rr(-(1317624576573699601LL>>14),24000000)};
I regularPart(Z z){
    I x=z.norm();
    assert(x.b<=S*34/100);
    Z w=z*z*z;
    w=w*w;
    Z v{c[7],0};
    for(int i=6;i>0;i--)v=v*w+Z{c[i],0};
    return pi/(d*2)*x+(v*w).x+rr(0,4000);
}
Z reduce(Z z){
    // one candidate in the nearest-neighbour Voronoi hexagon
    for(int i=0;i<3;i++){
        for(int j=0;j<3;j++){
            Z u=axis(j,1,1);
            I p=z.dot(u);
            if(p.a>S/2)z=z-u;
            if(p.b<-S/2)z=z+u;
        }
        if(z.norm().b<=S*34/100)break;
    }
    return z;
}
I green(Z z){z=reduce(z);return regularPart(z)-lg(z.norm())/2;}

L nodes[]={556983210268551,531748465242010,487307045064264,425254876497702,
           347833403006603,257840523648315,158528705794459,53487287987539};
L weights[]={15285475761121,35045618401574,53569479719300,70159873563248,
             84215054936306,95226654714327,102796583994112,106651212331319};
struct Pt{I x,wt,u,r,v;Z z,w;I single;};
constexpr int N=120;
vector<Pt> line(int j,int h,int s,I k,I l,I eps,I D,Z offset,I f0){
    vector<Pt> v;
    for(int n=0;n<N;n++)for(int i=-8;i<8;i++){
        int a=i<0?i+8:7-i;
        I x=(I(2*n+1)+rr(nodes[a],2)*(i<0?-1:1))/8;
        I wt=rr(weights[a],2)/8;
        I u=ex(x),m=I(1)-k*s*u;
        I r=ar(l*u/m)/m;
        Z z=axis(j,h,s)*(D*u*r);
        Z w=(e(-j-h)*Z{cs(x*eps),sn(x*eps)*h})*wt;
        I single=(offset.norm().b>100?green(offset+z)-f0:regularPart(z)-lg(r));
        v.push_back({x,wt,u,r,I(),z,w,single});
    }
    return v;
}


I pairIntegral(int j,int s,int h2,int s2,I k,I l,I eps,I D,Z shift0,I f0){
    auto a=line(0,1,s,k,l,eps,D,shift0,f0);
    auto b=line(j,h2,s2,k,l,eps,D,Z{-shift0.x,-shift0.y},f0);
    bool contact=(1-j-h2)%3==0 && s==s2 && j!=0;
    I out=0;
    I dot=axis(0,1,s).dot(axis(j,h2,s2));
    static I expo[N][16][16];
    static bool ready=false;
    if(!ready){
        for(int n=0;n<N;n++)for(int i=0;i<16;i++)for(int m=0;m<16;m++){
            I dx=a[16*n+i].x-a[m].x;
            expo[n][i][m]=(n==0 && i==m)?I(1):ex(dx.a<0?-dx:dx);
        }
        ready=true;
    }
    for(int u=0;u<int(a.size());u++)for(int v=0;v<int(b.size());v++){
        auto &p=a[u];auto &q=b[v];
        I F;
        if(j==0){
            int g=max(u,v),f=min(u,v);
            I t=expo[g/16-f/16][g%16][f%16];
            I A=u<=v?p.r:q.r,B=u<=v?q.r:p.r;
            I r;
            if(h2==1 && s==s2){
                r=u==v?I(1)/(I(1)-k*p.u*(2*s)+sq(p.u)):(A-t*B)/(I(1)-t);
                r=lg(r);
            }else{
                I r2=(sq(A)+sq(t*B)-dot*t*A*B*2)/(I(1)+sq(t)-dot*t*2);
                r=lg(r2)/2;
            }
            F=regularPart(p.z-q.z)-r;
        }else{
            F=green(shift0+p.z-q.z)-f0;
            if(contact) F=F+lg(I(1)-p.u*q.u);
        }
        out=out+p.w.dot(q.w)*(F-p.single-q.single);
    }
    return out;
}
void evaluate(int m){
    I phi=I(567)/1000+(I(35)/1000/1000)*m;
    I k=sn(phi),l=cs(phi),kap=d*l,eps=I(1)/500/kap;
    I B0=pi*2/d,D=l/pi,ae=I(1)/(kap*6),be=eps/(d*12);
    I aa=0,ab=0,bb=0;
    for(int j=-1;j<=1;j++){
        Z z=shift(j,phi);
        I f0=j?green(z):-lg(D);
        bb=bb+e(j).x*f0/9;
        for(int s:{-1,1}){
            auto a=line(0,1,s,k,l,eps,D,z,f0);
            I single=0;
            for(auto &x:a)single=single+x.w.dot(e(-j))*x.single;
            ab=ab+single*ae*(2*s)/3;
            bb=bb+single*be*4/3;
            for(int h2:{-1,1})for(int s2:{-1,1}){
                // identify the swap orbit after reflection to the first upper ray
                int js=-h2*j;
                if(j>js || (j==js && s>s2))continue;
                int factor=(j==js && s==s2)?2:4;
                I x=pairIntegral(j,s,h2,s2,k,l,eps,D,z,f0)*factor;
                aa=aa+x*(s*s2);
                bb=bb+x*sq(be);
                ab=ab+x*ae*be*(s+s2)/2;
            }
        }
    }
    // sum 1/m * Re(1/(m-i eps)^2)
    I edge=0;
    for(int r=1;r<=5000;r++){
        I u=eps/r;
        edge=edge+(I(1)-sq(u))/sq(I(1)+sq(u))/r/r/r;
    }
    edge=edge+I(0,S/50000000+1);
    aa=(aa+edge*4)*sq(ae);
    bb=bb+edge*4*sq(be);
    printf("%d ",m);
    (aa*3*B0).print();(ab*3*B0).print();(bb*3*B0).print();
    puts("");fflush(stdout);
}
int main(int argc,char**){
    int count=argc>1?1:5;
    for(int m=0;m<count;m++)evaluate(m);
}


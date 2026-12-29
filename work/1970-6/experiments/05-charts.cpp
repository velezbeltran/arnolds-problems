// 1970-6, analytic period charts. See attempts/05-charts.md.
#include "20-grid.h"
#include <map>

#include "05-nome.h"
#include <array>
#include <cstdio>
#include <algorithm>
#include <cstdlib>
#include <vector>
using namespace std;
namespace chart {
using Z=mpz_class;
constexpr int N=28, bits=250;
const Z S=Z(1)<<bits;
Z mul(Z a,Z b){return (a*b)>>bits;}
Z res(Z a,Z b){return ((a*b)>>bits)+1;}
Z dv(Z a,Z b){return (a<<bits)/b;}
struct P{
    array<Z,N> a;
    Z e;
    P(int n=0){a[0]=S*n;}
    static P raw(Z n){P p;p.a[0]=n;return p;}
    Z norm(int from=0)const{
        Z z=0;
        for(int j=from;j<N;j++)z+=abs(a[j]);
        return z;
    }
};
P operator+(P a,const P& b){
    a.e+=b.e;
    for(int j=0;j<N;j++)a.a[j]+=b.a[j];
    return a;
}
P operator-(P a){
    for(Z& x:a.a)x=-x;
    return a;
}
P operator-(P a,const P& b){return a+(-b);}
P operator*(const P&a,const P&b){
    P c;
    Z err=a.e*(b.norm()+b.e)+b.e*a.norm();
    for(int i=0;i<N;i++)if(a.a[i]!=0)
        for(int j=0;j<N;j++)if(b.a[j]!=0){
            if(i+j<N)c.a[i+j]+=a.a[i]*b.a[j];
            else err+=abs(a.a[i]*b.a[j]);
        }
    for(Z& x:c.a)x>>=bits;
    c.e=(err>>bits)+N+1;
    return c;
}
P pow(P a,int n){
    P b=1;
    while(n>0){
        if(n&1)b=b*a;
        n/=2;
        if(n)a=a*a;
    }
    return b;
}
struct Retry{};
P inv(const P& a){
    P b;
    if(a.a[0]==0)throw Retry{};
    b.a[0]=dv(S,a.a[0]);
    for(int i=1;i<N;i++){
        Z z=0;
        for(int j=1;j<=i;j++)z+=a.a[j]*b.a[i-j];
        b.a[i]=-z/a.a[0];
    }
    P r=1-a*b;
    Z t=r.norm()+r.e;
    if(t>=S)throw Retry{};
    b.e=b.norm()*t/(S-t)+1;
    return b;
}
P operator/(P a,P b){return a*inv(b);}
P cbrt(const P& a){
    P b;
    if(a.a[0]<=0)throw Retry{};
    b.a[0]=nome05::cube(a.a[0]<<(2*bits));
    Z d=3*b.a[0]*b.a[0];
    for(int i=1;i<N;i++){
        Z z=a.a[i]<<(2*bits);
        for(int j=0;j<=i;j++)
            for(int k=0;k<=i-j;k++)z-=b.a[j]*b.a[k]*b.a[i-j-k];
        b.a[i]=z/d;
    }
    P r=(a-pow(b,3))*pow(inv(b),3);
    Z t=r.norm()+r.e;
    if(t>=S)throw Retry{};
    b.e=res(b.norm(),t);
    return b;
}
P theta(Z q,Z rad,int m,bool der){
    if((abs(q)+rad)*100>95*S)throw Retry{};
    P y=der?0:1;
    array<Z,N> v;
    v[0]=S;
    Z tail=0,err=0;
    int n=0;
    for(int j=1;j<=64;j++){
        int k=m*j*j;
        int s=(j%2?-2:2)*(der?k:1);
        while(n<k-int(der)){
            tail=res(abs(q)+rad,tail)+res(rad,abs(v.back()));
            for(int i=N-1;i>0;i--)v[i]=mul(q,v[i])+mul(rad,v[i-1]);
            v[0]=mul(v[0],q);
            err=res(abs(q)+rad,err)+2*N;
            n++;
        }
        for(int i=0;i<N;i++)y.a[i]+=s*v[i];
        y.e+=abs(s)*(tail+err);
        if(n>=300 && j%2==0){
            Z z=tail+err;
            for(const Z& w:v)z+=abs(w);
            if(z<(S>>170)){
                y.e+=10000000*z;
                return y;
            }
        }
    }
    y.e+=(S>>230);
    return y;
}
struct Atlas{
    P A,B;
    Z center,radius;
    bool tail;
    Atlas(Z q,Z r,bool late):center(q),radius(r),tail(late){
        P a=theta(q,r,1,0), b=theta(q,r,3,0);
        P u=theta(q,r,1,1), v=theta(q,r,3,1);
        P n=9*pow(b,4)-pow(a,4), m=3*pow(b,4)-pow(a,4);
        P h=-a*n/(72*pow(b,3)*(u*b-a*v));
        if(late){
            P f=h/pow(b,4);
            A=f*m;
            B=A*(u/a+v/b)-f*(12*pow(b,3)*v-4*pow(a,3)*u);
        }else{
            A=h*cbrt(n*pow(a,8))/(3*pow(b,4));
            B=-A*((36*pow(b,3)*v-4*pow(a,3)*u)/n+5*u/a-3*v/b)/3;
        }
    }
};

struct Disk{
    D c,r;
    Disk(int i=0):c(i){}
    Disk(D x,D y=0):c(x),r(y){}
    Disk(I x):c(x.mid()),r(max(x.b-c,c-x.a)){}
    D size() const{return abs(c)+r;}
};
Disk operator+(Disk a,Disk b){return {a.c+b.c,a.r+b.r};}
Disk operator-(Disk a){return {-a.c,a.r};}
Disk operator-(Disk a,Disk b){return a+(-b);}
Disk operator*(Disk a,Disk b){
    return {a.c*b.c,up(up(a.size()*b.r)+up(b.c<0?-b.c*a.r:b.c*a.r))};
}
Disk operator/(Disk a,Disk b){
    if(abs(b.c)<=b.r)throw Retry{};
    Disk y(1/b.c,up((I(b.r)/abs(b.c)/(abs(b.c)-b.r)).b));
    return a*y;
}
Disk ex(Disk a){
    if(a.size()>32)throw Retry{};
    a=a/64;
    Disk z=1;
    for(int i=18;i>0;i--)z=1+z*a/i;
    z.r=up(z.r);
    for(int j=0;j<6;j++)z=z*z;
    return z;
}
Disk trig(Disk a,bool sine){
    assert(a.size()<=1);
    Disk z=1;
    for(int i=22;i>0;i-=2)z=1-z*a*a/((i+sine)*(i+sine-1));
    z.r=up(z.r);
    return sine?z*a:z;
}
D ceilD(Z a){
    Z k=(a>>(250-44))+1;
    if(!k.fits_slong_p())throw Retry{};
    return D::raw(k.get_si());
}
D truncD(Z a){
    Z k=(a>>(250-44));
    if(!k.fits_slong_p())throw Retry{};
    return D::raw(k.get_si());
}
struct Sum{
    array<D,N> c;
    D r;
    explicit Sum(const P& p){
        for(int j=0;j<N;j++)c[j]=truncD(p.a[j]);
        r=ceilD(p.e);
    }
    Disk operator()(Disk u)const{
        Disk z;
        for(int j=N;j-->0;)z=z*u+Disk(c[j],unit(1));
        z.r+=r;
        return z;
    }
};
struct Data{
    Sum A,B;
    D m,r;
    explicit Data(const Atlas& a):A(a.A),B(a.B),m(truncD(a.center)),r(truncD(a.radius)){}
};
map<tuple<long,long,bool>,Data> cache;
const Data& data(D q,D radius,bool tail){
    D m=D::raw((q.n>>36)<<36);
    m+=D::raw(1L<<35);
    auto key=make_tuple(m.n,radius.n,tail);
    auto it=cache.find(key);
    if(it!=cache.end())return it->second;
    Atlas a(Z(long(m.n))<<206,Z(long(radius.n))<<206,tail);
    return cache.emplace(key,Data(a)).first->second;
}
struct Result{
    Disk qu,qf,wu,wf,wp;
};
Result chartcheck(int c,Disk p,Disk phi,D q0,bool tail,D radius){
    Disk C=trig(phi/3,false), H=trig(phi/3,true), rt=root(3);
    Disk x=c?(C-rt*c*H)/2:C;
    Disk xf=c?(-H-rt*c*C)/6:-H/3;
    Disk k=4*x*x,kf=8*x*xf;
    Disk Zp,Zf,Fp,Ff;
    if(tail){
        Disk t=ex(-p),Y=3+k*(t-1);
        Fp=-k*t/Y;
        Ff=kf*(t-1)/Y;
        Zp=Disk(1)/3+Fp;
        Zf=Ff;
    }else{
        Disk t=ex(p/3),s=ex(-2*p/3);
        Zp=((3-k)*t-2*k*s)/3;
        Zf=kf*(s-t);
        Fp=-Disk(1)/3;
        Ff=0;
    }
    const Data& a=data(q0,radius,tail);
    D width=unit(3);
    for(int j=0;j<40;j++){
        Disk v=(Disk(q0,width)-Disk(a.m))/Disk(a.r);
        if(v.size()>=1)throw Retry{};
        Disk A=a.A(v),B=a.B(v);
        D gap=up(A.size()*(up(p.r*Zp.size())+up(phi.r*Zf.size())))+unit(2);
        if(gap<width){
            Disk wu=p*(Fp+B*Zp);
            Disk wf=xf/x+Ff+B*Zf;
            return {p*A*Zp,A*Zf,wu,wf,Fp+B*Zp};
        }
        width=gap+gap/100+unit(2);
    }
    throw Retry{};
}

Result run(int c,Disk p,Disk phi,D q0){
    D m=D::raw(((q0.n>>36)<<36)+(1L<<35));
    D r=min(D(8)/100,(1-abs(m))*13/100);
    bool late=c?(p.c>1):(p.c>4);
    return chartcheck(c,p,phi,q0,late,r);
}
D pos(int a,int b){return up(D(a)/b);}
void check(int c,I po,I ph,int depth){
    Disk p(po),h(ph);
    long long q,w;
    nome05::compute(c,p.c.n<<14,h.c.n<<14,q,w);
    D q0=D::raw(q>>14),w0=D::raw(w>>14);
    D t=po.b>4?pos(4,100):po.b>1?pos(1,10):po.b>pos(41,100)?pos(15,100):pos(4,10);
    int stage=0;
    try{
        Disk pp=p,hh=h;
        pp.r+=up(t*po.b);
        hh.r+=pos(8,100);
        Result z=run(c,pp,hh,q0);
        stage=1;
        if(z.wu.size()>D(8)/5 || z.wf.size()>D(3)/4 || z.wp.c+z.wp.r>=0)throw Retry{};
        D dw=up(p.r*z.wp.size())+up(h.r*z.wf.size());
        Disk ew=Disk(w0,unit(2))*ex(Disk(0,dw));
        stage=2;
        bool join=ew.c-ew.r<=pos(2,5) && ew.c+ew.r>=D(2)/5;
        if(po.a==0)assert(ew.c-ew.r>D(2)/5);
        if(po.b==25)assert(ew.c+ew.r<D(2)/5);
        if(join){
            assert(po.a>(c?D(187):D(235))/100);
            assert(po.b<(c?D(273):D(241))/100);
            pp=p;hh=h;
            pp.r+=up(pos(84,1000)*po.b);
            hh.r+=pos(4,100);
            Result v=chartcheck(c,pp,hh,q0,false,D(8)/100);
            stage=3;
            if(v.wu.c+v.wu.r>=-pos(26,100) || (v.wf/v.wu).size()>D(19)/10)throw Retry{};
        }
        printf("%d %ld %ld %ld %ld %ld %ld %ld %ld %ld %ld %d\n",c,long(po.a.n),long(po.b.n),long(ph.a.n),long(ph.b.n),long(z.qu.size().n),long(z.qf.size().n),long(z.wu.size().n),long(z.wf.size().n),long((ew.c-ew.r).n),long((ew.c+ew.r).n),int(join));
        return;
    }catch(Retry&){}
    if(depth==10){
        fprintf(stderr,"FAIL %d %d %ld %ld\n",stage,c,long(p.c.n),long(h.c.n));abort();
    }
    if(depth%2==0){
        check(c,{po.a,p.c},ph,depth+1);
        check(c,{p.c,po.b},ph,depth+1);
    }else{
        check(c,po,{ph.a,h.c},depth+1);
        check(c,po,{h.c,ph.b},depth+1);
    }
}
void all(){
    for(int c:{0,1,-1}){
        for(int j=-22;j<22;j++){
            I ph{j==-22?-pos(22,100):D(j)/100,j==21?pos(22,100):D(j+1)/100};
            Disk phi(ph);
            phi.r+=pos(8,100);
            auto z=run(c,Disk(0,pos(15,100)),phi,0);
            assert(z.wu.size()<D(8)/5&&z.wf.size()<D(4)/5&&z.wp.c+z.wp.r<0);
            for(int i=0;i<2500;){
                int k=i<400?4:i<800?10:25;
                check(c,{D(i)/100,D(i+k)/100},ph,0);
                i+=k;
            }
        }
    }
}
}
int main(){chart::all();}

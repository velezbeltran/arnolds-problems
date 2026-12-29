// 1970-6 positive cell test, C++20 with GMP 64-bit limbs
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
constexpr int N=144,M=2048,MM=60,NN=30;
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
I ch[2*N+1],ct[M/2],st[M/2];
void init(){
    for(int i=0;i<=2*N;++i){
        I x=pi*i/N;
        ch[i]=(i<=N/2?trig(x).x:i<=3*N/2?-trig(x-pi).x:trig(x-2*pi).x);
    }
    for(int i=0;i<M/2;++i){
        C z=trig((pi*(2*i+1))/M-pi/2);
        ct[i]=-z.y;st[i]=z.x;
    }
}
I endpoint(I h,I k,I e,int sig){
    // positive magnitude of the root
    I l=4*B,r=26*B;
    auto f=[&](I z){
        return mul(e,B+mul(z,z))+2*sig*mul(k,z)-2*h-2*root(B+mul(z,z));
    };
    assert(f(l)<0&&f(r)>0);
    while(r-l>1){
        I m=(l+r)/2;
        if(f(m)>0)r=m;else l=m;
    }
    return r;
}
struct Pair{Z x,y;};
Pair mul60(Pair a,Pair b){
    return {Z((I(a.x)*b.x-I(a.y)*b.y)>>60),Z((I(a.x)*b.y+I(a.y)*b.x)>>60)};
}
C MMom[MM+1][NN+1];
Pair moment[MM+1][NN+1];
Z shift(I x,int s){
    x>>=s;assert(ab(x)<(I(1)<<63));return Z(x);
}
I disk(I h,I k,I e){
    I a=endpoint(h,k,e,-1),b=endpoint(h,k,e,1);
    I u=(a-b)/2-divi(2*k,e),v=divi(4*B-mul(2*h-e,2*h-e),mul(mul(e,e),mul(a,b)))-mul(u,u);
    assert(ab(u)<B*6/10&&v>B/4&&v<2*B);
    I l=at(divi(B,a))-pi/2,r=pi/2-at(divi(B,b));
    I d=(r-l)/2,m=(l+r)/2;
    I J=0;
    for(auto& row:MMom)for(C& z:row)z={};
    for(int i=0;i<M/2;++i){
        C p=trig(m-mul(d,ct[i]));
        I w=mul(d,st[i]);
        assert(p.x>B/28);
        I c=divi(e,2*p.x)+mul(k,p.y)-mul(h,p.x);
        I s=root(B-mul(c,c));
        assert(c>-B*9/10&&s>B/300&&divi(w,mul(p.x,s))<40*B);
        J+=divi(w,mul(p.x,s));
        Pair ps{shift(p.x,48),shift(p.y,48)},pt{shift(c,48),shift(s,48)};
        Pair aa{shift(w,50),0},bb{T,0};
        Z g[NN+1];
        g[0]=shift(2*at(divi(s,B+c)),51);
        for(int j=1;j<=NN;++j){
            bb=mul60(bb,pt);g[j]=bb.y/(8*j);
        }
        for(int j=0;j<=MM;++j){
            for(int n=j&1;n<=NN;n+=2){
                MMom[j][n].x+=I(aa.x)*g[n];
                MMom[j][n].y+=I(aa.y)*g[n];
            }
            aa=mul60(aa,ps);
        }
    }
    for(int j=0;j<=MM;++j)for(int n=j&1;n<=NN;n+=2){
        auto c=MMom[j][n];
        moment[j][n]={shift(divi(c.x>>17,pi),48),shift(divi(c.y>>17,pi),48)};
    }
    J/=(M/2);
    assert(J>B&&J<5*B);
    return J;
}
struct Row{
    int who,m,n;
    vector<Z> coef;
};
int kh,kk,kind;
vector<Row> rows;
void load(const char* path,int id){
    kind=id;
    ifstream f(path);
    int size;
    f>>kh>>kk>>size;
    assert(f&&kh<=11&&kk<=12&&kh>0&&kk>0&&size<1800);
    I l=0;bool seen[3][69][35]={};
    for(int i=0;i<size;++i){
        Row r;
        f>>r.who>>r.m>>r.n;
        int b=r.who==0?17:r.who==1?10:11;
        assert(r.who>=0&&r.who<3&&(r.m+r.n)%2==0&&abs(r.m)<=2*b&&abs(r.n)<=b&&r.m*r.m+3*r.n*r.n<=4*b*b);
        assert(!seen[r.who][r.m+34][r.n+17]);seen[r.who][r.m+34][r.n+17]=true;
        for(int j=0;j<=(kh+1)*(kk+1)-1;++j){
            Z x;f>>x;assert(f);
            l+=ab(x);
            r.coef.push_back(x);
        }
        rows.push_back(r);
    }
    assert(l<1400*(I(1)<<30));
}
struct Pol{
    C data[73][37];
    C& at(int m,int n){assert(abs(m)<=36&&abs(n)<=18);return data[m+36][n+18];}
    void add(int m,int n,I x,I y){C& z=at(m,n);z.x+=x;z.y+=y;}
};
struct Term{int m,n;Z x,y;};
using Vec=vector<Term>;
void op(Pol& rhs,int m,int n,I x,I y,bool F,I h,I k,I e){
    constexpr I d=I(1)<<58;
    for(int i:{-1,1}){
        for(int j:{-1,1}){
            I a=F?d/2:0, b=F?0:(n*i-m*j)*(d/4);
            rhs.add(m+i,n+j,a*x-b*y,a*y+b*x);
        }
        I a=(F?h:-n*k)/2,b=(F?k:n*h)*i/2;
        rhs.add(m+2*i,n,a*x-b*y,a*y+b*x);
    }
    if(F)rhs.add(m,n,(h-e)*x,(h-e)*y);
}
C products[MM+1][NN+1];
void cross(const Vec& f,const Vec& g){
    for(auto [m,n,a,b]:f)for(auto [u,v,x,y]:g){
        int l=u-m;
        C& w=products[abs(l)][abs(v-n)];
        w.x+=I(a)*x+I(b)*y;
        I p=I(a)*y-I(b)*x;
        w.y+=l>=0?p:-p;
    }
}
I energy(int j,int l){
    I h0=(675*B+75*ch[j])/1000,k0=((kind?315:105)*B+105*ch[l])/1000;
    I e0=kind?B/8:B/5;
    I J=disk(h0,k0,e0);
    I h=h0>>50,k=k0>>50,e=e0>>50,w=divi(B,J)>>50;
    Pol Q{},W{},F{},U{},V{};
    I basis[156];
    int idx=0;
    for(int a=0;a<=kh;++a)for(int b=0;b<=kk;++b)
        basis[idx++]=mul(ch[(a*j)%(2*N)],ch[(b*l)%(2*N)])>>33;
    I input=0;
    for(auto& r:rows){
        I d=0;
        for(int i=0;i<idx;++i)d+=basis[i]*r.coef[i];
        d>>=52; // 54 bits, including half
        assert(ab(d)<(I(1)<<58));
        input+=2*ab(d);
        for(int sm:{-1,1}){
            int m=sm*abs(r.m),n=r.n;
            I x=r.m>=0?d:0,y=r.m>=0?0:-sm*d;
            op(r.who==0?W:r.who==1?F:U,m,n,x,y,r.who==1,h,k,e);
            if(r.who!=1)(r.who?V:Q).add(m,n,w*x,w*y);
        }
    }
    assert(input<(I(1)<<64));
    Vec a,b,c,d;
    I bulk=0,total=0;
    for(int m=-36;m<=36;++m)for(int n=-18+abs(m)%2;n<=18;n+=2){
        C q=Q.at(m,n),f=F.at(m,n),z=W.at(m,n),u=U.at(m,n),v=V.at(m,n);
        auto take=[](I t){return shift(t,62);};
        I r=m*m+3*n*n;
        assert(ab(take(z.x))<(I(1)<<58)&&ab(take(z.y))<(I(1)<<58));
        I x=take(q.x+z.x),y=take(q.y+z.y);
        I xx=r*x-4*take(z.x),yy=r*y-4*take(z.y);
        bulk+=x*xx+y*yy;
        I fx=take(f.x),fy=take(f.y),ux=take(u.x),uy=take(u.y);
        I bx=r*fx+2*xx-8*ux,by=r*fy+2*yy-8*uy;
        I vx=4*take(v.x+u.x),vy=4*take(v.y+u.y);
        total+=x*x+y*y+fx*fx+fy*fy+ux*ux+uy*uy+vx*vx+vy*vy;
        if(fx||fy)a.push_back({m,n,shift(fx,0),shift(fy,0)});
        if(bx||by)b.push_back({m,n,shift(bx,0),shift(by,0)});
        if(ux||uy)c.push_back({m,n,shift(ux,0),shift(uy,0)});
        if(vx||vy)d.push_back({m,n,shift(vx,0),shift(vy,0)});
    }
    for(auto& r:products)for(auto& x:r)x={};
    cross(a,b);
    cross(c,d);
    I norm=0,cap=0;
    for(int m=0;m<=MM;++m)for(int n=m&1;n<=NN;n+=2){
        C z=products[m][n];auto w0=moment[m][n];
        norm+=ab(z.x)+ab(z.y);
        cap+=(z.x>>58)*w0.x-(z.y>>58)*w0.y;
    }
    assert(norm<(I(1)<<123) && total<(I(1)<<116));
    return mul(((bulk+(cap>>2))*64),mul(J,J));
}
constexpr int G=1024;
constexpr Z D=Z(1)<<46;
Z grid[N+1][N+1],co[N+1][N+1],aux[N+1][N+1],ctab[G+1][N+1];
void sample(int stride){
    for(int i=0;i<=N;i+=stride)for(int j=0;j<=N;j+=stride){
        I a=energy(i,j);
        grid[i][j]=shift(a,62);
        assert(ab(grid[i][j])<D);
        if(stride>1)printf("%d %d %lld\n",i,j,(long long)grid[i][j]);
    }

}
void dct(Z a[][N+1],Z b[][N+1]){
    for(int j=0;j<=N;++j)for(int i=0;i<=N;++i){
        I v=0;
        for(int k=0;k<=N;++k){
            Z c=shift(ch[(k*i)%(2*N)],48);
            v+=I(a[j][k])*c*((k==0||k==N)?1:2);
        }
        b[i][j]=shift(v/(i==0||i==N?2*N:N),60);
    }
}
void verify(){
    dct(grid,aux);
    dct(aux,co);
    I margin=0,norm=0;
    for(int i=0;i<=N;++i)for(int j=0;j<=N;++j){
        norm+=ab(co[i][j]);
        margin+=ab(co[i][j])*(i*i+j*j);
    }
    assert(norm<100*D);
    I table[2*G+1];
    for(int j=0;j<=2*G;++j){
        I x=j*pi/G;
        table[j]=j<=G/2?trig(x).x:j<=3*G/2?-trig(x-pi).x:trig(x-2*pi).x;
    }
    for(int i=0;i<=G;++i)for(int k=0;k<=N;++k)ctab[i][k]=shift(table[(i*k)%(2*G)],48);
    I mx=-D;
    for(int i=0;i<=G;++i){
        Z a[N+1];
        for(int j=0;j<=N;++j){
            I s=0;
            for(int k=0;k<=N;++k)s+=I(co[k][j])*ctab[i][k];
            a[j]=shift(s,60);
        }
        for(int j=0;j<=G;++j){
            I h=(675*B+75*table[min(i+1,G)])/1000;
            I k=((kind?315:105)*B+105*table[min(j+1,G)])/1000;
            if(125*mul(h,h)+293*mul(k,k)>100*B+B/100000)continue;
            I v=0;
            for(int k=0;k<=N;++k)v+=I(a[k])*ctab[j][k];
            mx=max(mx,v>>60);
        }
    }
    printf("mesh max %lld, curvature %lld, upper %lld, scale 2^46\n",
      (long long)mx,(long long)margin,(long long)(mx+5*margin/(4*G*G)+1));
    assert(mx+5*margin/(4*G*G)+1<-D/600);
}
int main(int argc,char**argv){
    assert(argc==3);
    init();
    int id=atoi(argv[2]);assert(id==0||id==1);
    load(argv[1],id);
    sample(1);
    verify();
}

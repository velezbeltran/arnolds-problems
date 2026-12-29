// 1970-6. Interval conclusion from one of the two 18-six.cpp nodal tables.
// C++20, signed 128-bit integer type. See 16-check.md.
#ifdef NDEBUG
#error assertions needed
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
using namespace std;
using I = __int128;
using Z = long long;
constexpr int n=240;
constexpr Z B=Z(1)<<56, T=Z(1)<<40;
constexpr Z pi=0x3243f6a8885a308dLL; // floor(2^60 pi)
using V=array<Z,7>;
static V f[n+1][n+1],p[n+1][n+1],c[n+1][n+1];
Z ab(I x){if(x<0)x=-x;assert(x<(I(1)<<62));return Z(x);}
Z cosine(int j,int N){
    j%=2*N;
    if(j>N)j=2*N-j;
    if(2*j>N)return -cosine(N-j,N);
    I x=I(pi)*j/(16*N), t=B, z=B;
    for(int k=1;k<=18;++k){
        t=-((t*x/B)*x/B)/(2*k*(2*k-1));
        z+=t;
    }
    assert(ab(z)<B+200);return Z(z);
}
Z C[n+1][n+1];
void transform(V (&a)[n+1][n+1],V (&b)[n+1][n+1]){
    for(int j=0;j<=n;++j)for(int i=0;i<=n;++i){
        I s[7]={};
        for(int r=0;r<=n;++r){
            I v=I(C[i][r])*((r==0||r==n)?1:2);
            for(int h=0;h<7;++h)s[h]+=v*a[j][r][h];
        }
        for(int h=0;h<7;++h){
            I r=s[h]/B/n/((i==0||i==n)?2:1);
            assert(ab(r)<3000*T);
            b[i][j][h]=Z(r);
        }
    }
}
constexpr Z D=1000000;
Z kbound(Z h,Z t,bool upper){
    assert(h>=0&&h<D&&0<=t&&t<700000);
    Z a=D,b=2*D;
    while(a+1<b){
        Z v=(a+b)/2;
        if(v*v<=D*D+t*t)a=v;
        else b=v;
    }
    I val=I(t)*(2*h-(upper?a:b))*D/(D*D-t*t);
    return Z(val)+(upper?1:0);
}
bool high;
void cover(){
    // Coordinates in millionths. Ensure all needed parameters occur.
    for(Z h=750000;h<867000;h+=10){
        Z t=620000-(h+10-750000)*34/10;
        Z k=kbound(h,t,false);
        assert(125*h*h+293*k*k>100*D*D);
    }
    assert(kbound(750000,390000,false)>190000);
}
bool needed(int i,int j,int N){
    Z H=high?787000:808500,A=high?37000:58500;
    Z h=H+Z(I(A)*cosine(i+1,N)/B)-2;
    Z H1=H+Z(I(A)*cosine(i,N)/B)+2;
    Z u=max(Z(0),Z(I(D)*(B+cosine(j+1,N))/(2*B))-2);
    Z U=min(D,Z(I(D)*(B+cosine(j,N))/(2*B))+2);
    Z t=high?390000:(620000-(H1-750000)*34/10-1);
    Z t1=high?390000:(620000-(h-750000)*34/10+1);
    Z k=kbound(h,t*u/D,false);
    Z K=kbound(H1,t1*U/D+1,true);
    if(high)return k<=190000&&(H1>=780000||K>=60000);
    return 125*h*h+293*k*k<=100*D*D&&(H1>=823000||K>=190000);
}
int main(int argc,char**argv){
    assert(argc==2);
    high=atoi(argv[1])==48;
    assert(high||atoi(argv[1])==33);
    cover();
    for(int i=0;i<=n;++i)for(int j=0;j<=n;++j){
        C[i][j]=cosine(i*j,n);
        for(auto& v:f[i][j]){
            assert(scanf("%lld",&v)==1&&ab(v)<512*T);
        }
    }
    char extra=0;
    assert(scanf(" %c",&extra)==EOF);
    transform(f,p);transform(p,c);
    V err{};
    for(int h=0;h<7;++h){
        I z=0;
        for(int i=0;i<=n;++i)for(int j=0;j<=n;++j)
            z+=I(ab(c[i][j][h])+128)*(i*i+j*j);
        I v=1+z*10/(8*n*n)+T/100;
        assert(v<100*T);
        err[h]=Z(v);printf("%lld ",err[h]);
    }
    puts("");
    V lower=high?V{0,80,80,20,8,200,10000}:V{0,100,100,40,20,1200,90000};
    Z worst=-10000*T;int ni=0,nj=0,count=0;
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){
        if(!needed(i,j,n))continue;
        ++count;
        V v{};v[0]=-1000*T;
        for(int a=i;a<=i+1;++a)for(int b=j;b<=j+1;++b)
            for(int h=0;h<7;++h)v[h]=max(v[h],h?ab(f[a][b][h]):f[a][b][h]);
        I total=v[0]+err[0];
        for(int h=1;h<7;++h){
            I z=v[h]+err[h];
            total+=1+z*z/lower[h]/T;
        }
        assert(ab(total)<1000000*T);
        if(total>worst){worst=Z(total);ni=i;nj=j;}
    }
    printf("%d %lld %d %d\n",count,worst,ni,nj);
    return worst<0&&count>0?0:1;
}

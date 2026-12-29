// 1970-6. Position chart from angular speed. C++20, signed __int128.
#pragma once
#ifdef NDEBUG
#error Checks required
#endif
#include <cassert>
namespace rap20 {
using I=__int128;
using L=long long;
constexpr I Q=I(1)<<104,M=I(1)<<52,U=I(1)<<46;
constexpr I D=3900231685776981LL*M+1017678442969148LL;
constexpr I PI=14148475504056880LL*M+2483878800010755LL;
inline I mul(I a,I b){
    I x=a>>52,y=b>>52;
    return x*y+((x*(b&(M-1))+y*(a&(M-1)))>>52);
}
inline I mag(I a){return a<0?-a:a;}
inline I inv(I x){
    int h=x>0?1:-1; x*=h;
    assert(x>=Q/4 && x<=4*Q);
    I y=Q/4;
    for(int j=0;j<11;j++)y=mul(y,2*Q-mul(y,x));
    return h*y;
}
inline I exp1(I x){
    assert(mag(x)<=Q);
    I y=Q;
    for(int j=28;j>0;j--)y=Q+mul(x,y)/j;
    return y;
}
inline void compute(int c,L omega,L phi,L& T,L& chi,L& dt,L& dc){
    assert(c>=-1 && c<=1);
    I w=omega*U,b=phi*U;
    assert(w>=Q*29/1000 && w<=Q*421/1000 && mag(b)<=Q*221/1000);
    int h=c?-1:1;
    I t=mul(D,inv(9*w))*9,x=h*b;
    // Newton proposals. Acceptance uses the final residual only.

    constexpr int c6[]={0,-1,-1,0,1,1},c3[]={0,-1,1};
    auto coeff=[&](int j){return c?c3[(j+60)%3]:c6[(j+60)%6];};
    for(int it=0;it<12;it++){
        assert(t>=Q && t<31*Q && mag(x)<Q/3);
        I delta=mul(PI,t)/(c?3:6)*2;
        assert(delta>2*Q && delta<64*Q);
        I P=exp1(-delta/64);
        for(int k=0;k<6;k++)P=mul(P,P);
        I C=Q,S=Q,z=mul(x,x);
        for(int k=14;k;k--){
            C=Q-mul(z,C)/(2*k*(2*k-1));
            S=Q-mul(z,S)/(2*k*(2*k+1));
        }
        S=mul(x,S);
        I a=Q-2*mul(C,C),b1=-2*h*mul(S,C);
        I R=0,J=0,Rt=0,Jt=0,Rx=0,Jx=0;
        I X=Q,Y=0,pn=Q;
        for(int n=1;n<=26;n++){
            I xx=mul(X,a)-mul(Y,b1);
            Y=mul(X,b1)+mul(Y,a);
            X=xx;
            pn=mul(pn,P);
            if(!pn)break;
            I f=Q;
            for(int j=1;j*n<=26;j++){
                f=mul(f,pn);
                if(!f)break;
                int r=coeff(1+j),l=coeff(1-j);
                int sign=!c && j%2 && !(n%2)?1:-1;
                I A=sign*(r+l)*f,B=sign*(r-l)*f;
                I u=mul(A,Q-X),v=-mul(B,Y);
                R+=u/n;J+=v/n;Rt-=j*u;Jt-=j*v;
                Rx+=2*h*mul(A,Y);Jx-=2*h*mul(B,X);
            }
        }

        Rt=mul(delta,Rt);Jt=mul(delta,Jt);
        assert(mag(R)<Q && mag(J)<Q && mag(Rt)<2*Q && mag(Jt)<2*Q
               && mag(Rx)<2*Q && mag(Jx)<2*Q);
        I f=mul(D,exp1(R)),W=mul(C,f);
        I A=mul(W,Rt-Q),B=mul(f,mul(C,Rx)-S),G=3*Jt,H=h*Q+3*Jx;
        I det=mul(A,H)-mul(B,G),k=inv(det);
        I y=mul(t,w)-W,q=b-h*x-3*J;
        if(mag(y)+mag(q)<Q/1000000000000000000LL/100){
            assert(delta>(c?399:239)*Q/100 && mag(x)<(c?251:221)*Q/1000);
            assert(W>Q/2 && mag(det)>Q/3);
            T=L(t/U);chi=L(x/U);
            assert(mag(mul(mul(H,k),W))<30*Q && mag(mul(mul(G,k),W))<30*Q);
            dt=L(-mul(mul(H,k),W)/U);
            dc=L(mul(mul(G,k),W)/U);
            return;
        }
        I r=mul(k,mul(H,y)-mul(B,q)),s=mul(k,mul(A,q)-mul(G,y));
        assert(mag(r)<Q/2 && mag(s)<Q/3);
        t+=mul(t,r);
        x+=s;
    }
    assert(false);
}
}


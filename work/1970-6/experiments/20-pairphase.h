// Real inversion for the signed profiles. C++20, __int128, assertions.
#pragma once
#include <cassert>
#ifdef NDEBUG
#error Keep assertions enabled
#endif
namespace phase20{
using I=__int128;
using L=long long;
static constexpr I Q=I(1)<<104,M=I(1)<<52,U=I(1)<<46;
static constexpr I D=3900231685776981LL*M+1017678442969148LL;
inline I mul(I a,I b){
    I x=a>>52,y=b>>52;
    return x*y+((x*(b&(M-1))+y*(a&(M-1)))>>52);
}
inline I ab(I a){return a<0?-a:a;}
inline I root(I c,I s,I rhs,I guard){
    auto fun=[=](I y){
        I z=mul(y,y),h=c+mul(s,y),g=mul(c,Q-z)-2*mul(s,y);
        if(h<=0||g<=0)return -Q;
        return mul(g,mul(h,h))-mul(rhs,mul(Q+z,Q+z));
    };
    I lo=0,hi=2*Q;
    for(int j=0;j<81;j++){
        I mid=(lo+hi)/2;
        if(fun(mid)>0)lo=mid;else hi=mid;
    }
    assert(lo>guard && hi<Q*13/10);
    assert(fun(lo-guard)>1000000 && fun(lo+guard)<-1000000);
    return lo;
}
inline I ratio(I q,I r){
    // floor-scale quotient for q/r up to the last few units
    assert(r>=Q/200000 && r<=Q && 0<=q && q<=r);
    while(r<Q/2){r+=r;q+=q;}
    I x=Q;
    for(int i=0;i<8;i++)x=mul(x,2*Q-mul(x,r));
    return mul(q,x);
}


struct Solver{
    I q,powers[32],sine,cosine,tol;
    I test(I r){
        I x=mul(r,r);
        if(r<=0||x<q-4)return -8*Q;
        I b=ratio(q,r),y=mul(b,b);
        I u=Q,v=Q,re=2*Q,im=0;
        static constexpr int cs[]={2,1,-1,-2,-1,1},sn[]={0,1,1,0,-1,-1};
        for(int j=1;j<=32;j++){
            u=mul(u,x);v=mul(v,y);
            I f=powers[j-1];
            if(f<=0)break;
            re+=cs[j%6]*mul(f,u+v);
            im+=sn[j%6]*mul(f,u-v);
        }
        assert(ab(re)<=130*Q&&ab(im)<=65*Q);
        return mul(cosine,2*mul(D,im))-mul(sine,re);
    }
    void bracket(I absq,I& r,I& b){
        q=absq;
        I t=mul(q,q),a=Q;
        powers[0]=Q;
        for(int j=1;j<32;j++){
            a=mul(a,t);
            powers[j]=mul(a,powers[j-1]);
        }
        I lo=Q/150000,hi=Q;
        for(int k=0;k<60;k++){
            I m=(lo+hi)/2;
            if(test(m)<0)lo=m;else hi=m;
        }
        I g=Q/25000000000000LL;
        assert(lo-g>=Q/150000 && hi+g<Q);
        assert(test(lo-g)<-tol&&test(hi+g)>tol);
        assert(mul(hi+g,hi+g)>q+4);
        r=lo;
        assert(q<r);
        b=ratio(q,r);
    }
};


inline void compute(int c,L p,L phi,L q,L& a,L& b){
    assert(-1<=c&&c<=1 && I(p)*U>=Q/100000001 && I(p)*U<=25*Q);
    assert(ab(I(phi)*U)<=Q*201/1000 && ab(I(q)*U)<=Q*92/100);
    I X=-I(phi)*U/3,z=mul(X,X),C=Q,S=Q;
    for(int i=10;i>0;i--){
        C=Q-mul(z,C)/(2*i*(2*i-1));
        S=Q-mul(z,S)/(2*i*(2*i+1));
    }
    S=mul(S,X);
    if(c){
        I t=C/2+c*mul(D,S);
        S=S/2-c*mul(D,C);C=t;
    }
    I e=Q;
    for(int j=22;j>=1;j--)e=Q-mul(I(p)*U/64,e)/j;
    for(int j=0;j<6;j++)e=mul(e,e);
    I rhs=mul(mul(C,C),mul(C,e));
    I guard=I(p)*U<Q/10?Q>>66:Q>>57;
    I y=root(C,S,rhs,guard),w=root(C,-S,rhs,guard);
    Solver solver{};
    solver.sine=ab(y-w);solver.cosine=Q+mul(y,w);
    solver.tol=60*guard;
    I qraw=ab(I(q)*U),lo,hi,blo,bhi;
    solver.bracket(qraw>U?qraw-U:0,lo,blo);
    solver.bracket(qraw+U,hi,bhi);
    if(q<0){blo=-blo;bhi=-bhi;}
    if(!q)blo=-bhi;
    assert(ab(hi-lo)<Q/1250000000000LL && ab(bhi-blo)<Q/1250000000000LL);
    L u=L((hi+lo)/(2*U)),v=L((bhi+blo)/(2*U));
    if(c<0||(!c&&phi<0)){a=-v;b=-u;}
    else{a=u;b=v;}
}
}


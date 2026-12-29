#pragma once
#include <cassert>
#include <cstdlib>
#include <initializer_list>
#include <gmpxx.h>
namespace nome05 {
using Z = mpz_class;
static_assert(sizeof(long)==8);
inline const Z S = Z(1)<<196, U = Z(1)<<58, eps= Z(1)<<30;
inline Z cube(const Z& t) {
    assert(t>=0);
    Z a;
    mpz_root(a.get_mpz_t(),t.get_mpz_t(),3);
    return a;
}
inline Z mul(const Z& a,const Z& b) { return (a*b)>>196; }
inline Z series(Z x,int which) { // exp(-p/32), cos or sin
    Z v=which==2?x:S, sum=v;
    Z h=which?-mul(x,x):x;
    for(int i=1;i<=48;i++) {
        int k=2*i+(which==2);
        v=mul(v,h)/(which?k*(k-1):i);
        sum+=v;
        if(v==0)break;
    }
    return sum;
}
inline Z theta(Z q) {
    Z sum=S, odd=q, square=q, two=mul(q,q);
    for(int j=1;j<=48;j++){
        sum+=2*square;
        if(abs(square)<=4)break;
        odd=mul(odd,two);
        square=mul(square,odd);
    }
    return sum;
}
inline Z fourth(const Z& x) { Z y=x*x; return y*y; }
struct Orbit {
    Z x,y,g; // X, delta E, cube root X
    Orbit(int c,Z p,Z f) {
        assert(-1<=c && c<=1 && p>=0 && p<=25*U && abs(f)*1000<=221*U);
        p<<=138; f<<=138;
        Z rt("173956146079496024327621873483597546074086625018473546545548");
        assert(rt*rt<=3*S*S && (rt+1)*(rt+1)>3*S*S);
        Z l=series(f,1), ec=3*series(f/3,1);
        if(c!=0) ec=(3*c*mul(rt,series(f/3,2))-ec)/2;
        Z t=series(-p/32,0);
        for(int i=0;i<5;i++)t=mul(t,t);
        x=mul(abs(ec+l),t);
        y=x-(c?-1:1)*l;
        g=cube(x<<392);
    }
    Z residual(const Z &q) const {
        Z a=theta(-q), b=theta(-mul(q,mul(q,q)));
        Z m=fourth(a), h=3*fourth(b);
        return y*cube(4*(3*h-m)*m*m)-3*g*(h-m);
    }
    bool certify(Z q,long long& retq,long long& retw) const {
        Z radius=S>>128;
        Z lo=q-radius, hi=q+radius;
        if(100*maxval(abs(lo),abs(hi))>93*S)return false;
        Z al,ah,bl,bh;
        for(int s:{-1,1}) {
            Z z=q-s*radius;
            Z a=theta(-z), b=theta(-mul(z,mul(z,z)));
            Z m=fourth(a-s*eps), h=3*fourth(b+s*eps);
            int d=(s*(y-s*eps)<0)?-1:1;
            Z t=4*(9*fourth(b-d*eps)-fourth(a+d*eps));
            if(t<=0 || a<=eps || b<=eps || g<=(eps<<18))return false;
            Z D=cube(t*fourth(a-d*eps)*fourth(a-d*eps));
            if((y-s*eps)*(D+(d<0))*s<=3*(g+(((s*(h-m)>0)?eps:-eps)<<18))*(h-m)*s)return false;
            al=a-(S>>112); ah=a+(S>>112); bl=b-(S>>112); bh=b+(S>>112);
        }
        return output(q,al,ah,bl,bh,retq,retw);
    }
    static Z maxval(Z a,Z b){ return a>b?a:b; }
    bool output(const Z& q,const Z& al,const Z& ah,const Z& bl,const Z& bh,
                long long& retq,long long& retw) const {
        Z G=eps<<18;
        Z m=fourth(al), n=fourth(ah);
        if(al<=0 || bl<=0 || 9*fourth(bl)<=n || g<=G)return false;
        Z dl=cube(4*(9*fourth(bl)-n)*m*m);
        Z dh=1+cube(4*(9*fourth(bh)-m)*n*n);
        if(dl==0)return false;
        Z wl=3*U*S*al*bl*(g-G)/dh;
        Z wh=1+3*U*S*ah*bh*(g+G)/dl;
        if(wh-wl>1 || wh>=2*U)return false;
        Z z=(q*U+S/2)>>196;
        retq=z.get_si();
        retw=wh.get_si();
        return true;
    }
    Z solve() const {
        Z l=-93*S/100,h=93*S/100;
        Z z=0,r=0,t=0,b=0,z0=0;
        for(int i=0;i<160;i++) {
            z=(l+h)/2;
            if(i>=5 && b!=r) {
                Z v=t-r*(t-z0)/(r-b);
                if(abs(v-t)<(S>>135))return t;
                if(v>l && v<h)z=v;
            }
            Z f=residual(z);
            if(f==0 || (i>0 && abs(z-t)<(S>>135)))return z;
            if(f>0)l=z;
            else h=z;
            z0=t; b=r; t=z; r=f;
        }
        return z;
    }
};
inline void compute(int c,long long p,long long phi,long long& q,long long& speed) {
    Orbit orbit(c,long(p),long(phi));
    Z z=orbit.solve();
    if(!orbit.certify(z,q,speed)) {
        Z l=-93*S/100,h=93*S/100;
        for(int i=0;i<140;i++){
            z=(l+h)/2;
            if(orbit.residual(z)>0)l=z;
            else h=z;
        }
        if(!orbit.certify(z,q,speed))std::abort();
    }
}
}

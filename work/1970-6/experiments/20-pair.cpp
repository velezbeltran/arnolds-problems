// Integer variant of 16-pair.cpp. See 20-grid.md.
#include "20-grid.h"
struct Sym{I a,b,c;};
struct Mat{
    I k,g,r,j1,j2,d1,d2,u1,u2;
};
constexpr int maxD=44;
struct Trig{D c[maxD],s[maxD];};
vector<Trig> tab[maxD];
void trig(int d){
    int N=24*(d+1)+4;
    if(!tab[d].empty())return;
    tab[d].resize(N/2);
    for(int j=0;j<N/2;j++)for(int l=1;l<=d;l++){
        int y=((2*j+1)*l)%(2*N);
        int q=(2*y)/N;
        I arg=k0*(2*y-q*N)/N;
        I c=spos(k0-arg),s=spos(arg);
        auto &t=tab[d][j];
        assert(c.b-c.a<unit(32)&&s.b-s.a<unit(32));
        t.c[l]=(q==0?c:q==1?-s:q==2?-c:s).mid();
        t.s[l]=(q==0?s:q==1?c:q==2?-s:-c).mid();
    }
}

Mat make(D zl,D zr){
    auto l=agm(zl),r=agm(zr);
    I a=hull(l.a,r.a),K=hull(l.k,r.k), E=hull(l.e,r.e);
    I a2=sq(a), A=1-a2, om=k0/K, p=I(3)/5;
    I R=1/(2*a2/A+2*sq(E/K)),T=sq(om)/(2*A),det=4*a2/sq(om);
    int d=int(4*K.b)+1;
    assert(d<maxD);trig(d);
    I q=nome(a,K);assert(q.b<D(7)/10); I dt=-sq(om)/A,gtt=E*A/(K*sq(om));
    I A0=4*A*E/(k0*om), C0=0;
    for(I u=q;u.b>unit(10);u=u*sq(q))C0=C0+32*u*sq((1-u)/sq(1+u));
    C0=C0+I(0,unit(1024));
    I X0=C0*sq(dt);
    D xc[maxD],yc[maxD],zc[maxD];
    D ex=0,ey=0,ez=0;
    I q2=sq(q),ql=q2;
    for(int l=1;l<=d;l++,ql=ql*q2){
        I cs=2*ql/(1-sq(ql)),ct=(1+sq(ql))/(1-sq(ql)),al=16*l*cs;
        I cl=2*A0*cs*ct-al*(1+2*sq(cs));
        I bl=al*(-ct+gtt/(4*l));
        I X=2*sq(dt)*cl,Y=2*al,Z=2*dt*bl;
        auto set=[](I v,D& c,D& e){
            c=v.mid();
            e=(I(e)+max(up(c-v.a),up(v.b-c))+I(unit(64))*abs(c)+unit(3)).b;
        };
        set(X,xc[l],ex);set(Y,yc[l],ey);set(Z,zc[l],ez);
    }
    I xp=0,xm=0,yp=0,ym=0,off=0;
    for(auto &t:tab[d]){
        D x=0,y=0,b=0;
        for(int l=1;l<=d;l++){
            x+=xc[l]*t.c[l];y+=yc[l]*t.c[l];b+=zc[l]*t.s[l];
        }
        I X=X0+x+I(-ex,ex),Y=A0+y+I(-ey,ey),Z=I(b)+I(-ez,ez);
        I den=clip(1-p*(R*X+T*Y)+sq(p)*R*T*det,{D(1599)/10000,D(1)+up(D(1)/1000/1000)});
        I x1=(X-p*T*det)/den,y1=(Y-p*R*det)/den;
        I co=t.c[1]+I(-unit(32),unit(32)),si=t.s[1]+I(-unit(32),unit(32));
        xp=xp+x1*(1+co);xm=xm+x1*(1-co);
        yp=yp+y1*(1+co);ym=ym+y1*(1-co);
        off=off+Z*si/den;
    }
    D nodes=int(tab[d].size());
    I err(-unit(1800000),unit(1800000));
    xp=xp/nodes+err/R;xm=xm/nodes+err/R;
    yp=yp/nodes+err/T;ym=ym/nodes+err/T;off=off/nodes+err/root(R*T);
    auto block=[&](I x,I y,I &j,I &d,I &u){
        I L=x-sq(off)/y;
        L.a=max(D(0),L.a);
        I coeff=1/(1+p*R*L);
        j=L*coeff;
        d=off/y*coeff;
        u=p*T+1/y+p*R*coeff*sq(off/y);
    };
    I jp,jm,dp,dm,up_,um;
    block(xp,ym,jp,dp,um);
    block(xm,yp,jm,dm,up_);
    // angular sum and difference, Z=(0 off; -off 0).
    // in (+,-) coordinates Z=(0 -off; off 0)
    // D22=-D11, D12=-D21
    return {K,E/K-1,R,(jp+jm)/2,(jp-jm)/2,(dm-dp)/2,(dp+dm)/2,(up_+um)/2,(up_-um)/2};
}
Sym rhs(Mat z,int n,I wl,I wr,Sym x){
    int m=n-4;
    I v1=n*k0/(n*k0-wr*z.k), v2=(-m)*k0/((-m)*k0+wl*z.k);
    I A=x.a,B=x.b,C=x.c, d=z.d1*n,e=z.d2*m,f=-z.d2*n,g=-z.d1*m;
    return {n*n*z.u1-v1-(z.g+2*d)*A-2*f*B-z.j1*(sq(A)+sq(B))-2*z.j2*A*B,
            n*m*z.u2-A*e-C*f-(z.g+d+g)*B-z.j1*B*(A+C)-z.j2*(A*C+sq(B)),
            m*m*z.u1-v2-2*e*B-(z.g+2*g)*C-z.j1*(sq(C)+sq(B))-2*z.j2*B*C};
}
Sym add(Sym a,I h,Sym b){return {a.a+h*b.a,a.b+h*b.b,a.c+h*b.c};}
bool step(Mat z,int n,I wl,I wr,D h,Sym &x){
    auto v=rhs(z,n,wl,wr,x);
    v={v.a.a,v.b.mid(),v.c.a};
    for(int iteration=0;iteration<10;iteration++){
        auto r=rhs(z,n,wl,wr,add(x,I(0,h),v));
        I s=r.b-v.b;
        D err=max(-s.a,s.b);
        D va=dn(r.a.a-err),vc=dn(r.c.a-err);
        if(va>=v.a.b&&vc>=v.c.b){
            x=add(x,h,v);
            return true;
        }
        if(va<v.a.b)v.a=va-D(15)/100*(v.a.b-va)-unit(2000);
        if(vc<v.c.b)v.c=vc-D(15)/100*(v.c.b-vc)-unit(2000);
    }
    return false;
}
vector<Mat> mats;
D h;
int leaves;
bool run(int n,I wl,I wr){
    Sym x{n*I(9)/20,0,(4-n)*I(9)/20};
    for(const auto &z:mats){
        I gap=n*k0/wr-z.k;
        if(gap.a<=0)return false;
        if(z.k.a>4){
            I delta=(n*k0/wl-z.k)*4/3;
            if(delta.b<D(8)/100){
                I t=x.a+I(5)*sq(z.k)/16/delta;
                if(t.a>0&&x.c.a>1&&((x.c-1)*t-sq(x.b)).a>0)return true;
            }
        }
        if(!step(z,n,wl,wr,h,x))return false;
    }
    return false;
}
void cert(int n,int a,int b,int scale){
    auto l=I(a)/scale,r=I(b)/scale;
    try{if(run(n,l,r)){leaves++;return;}}catch(Oversize){}
    if(scale>500000){printf("fail n%d\n",n);exit(1);}
    cert(n,2*a,a+b,scale*2);cert(n,a+b,2*b,scale*2);
}
void verify(int n, int M, int minw){
    mats.clear();
    leaves=0;
    h=D(1)/M;
    for(int i=M/128;i<8*M+M/4;i++){
        if(i*8<M){
            auto a=agm(i*h);auto b=agm((i+1)*h);
            I aa=hull(a.a,b.a),k=hull(a.k,b.k),e=hull(a.e,b.e);
            I j=2*sq(aa)/(1-sq(aa))+2*sq(e/k);
            mats.push_back({k,e/k-1,1/j,j,0,0,0,sq(k0/k)/(2*(1-sq(aa))),0});
        }else mats.push_back(make(i*h,(i+1)*h));
    }
    for(int hi=740;hi>minw;hi-=20){
        cert(n,max(minw,hi-20),hi,1000);
    }
    printf("Orders %d,%d from %d/1000 to 740/1000: %d bands passed.\n",n,n-4,minw,leaves);
}
int main(){
    verify(2,1024,400);
    verify(3,8192,520);
}

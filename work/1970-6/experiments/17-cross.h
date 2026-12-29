// 1970-6. Include after the fixed point helpers and log18 in 18's six-row checker.
// The m row receives -i times the projection in its local coordinates.
namespace disk17 {
constexpr int count17=13, terms=23, bound=4*64*64;
constexpr I rim=35*B/1000;
struct Table {
    bool ready;
    I a[count17][terms];
    C b[count17];
};
Table tab17[bound+1];
C center[161], phases[2];
I E, eps, inv;
void init17(int a){
    auto &t=tab17[a];
    if(t.ready)return;
    t.ready=true;
    I u=mul(root(a*B),rim)/4, p=sq(u), x=B;
    for(int m=1;m<=2*count17-1;m++){
        x=mul(x,u)/m;
        if(!(m&1))continue;
        I y=x;
        for(int j=1;j<=19;j++){
            y=-mul(y,p)/(j*(m+j));
            I b=B,c=B;
            for(int k=0;k<terms;k++){
                b/=m+2*j;c/=m;
                t.a[m/2][k]+=mul(y,b-c);
            }
        }
    }
}
void setup(int a,C shift){
    auto &t=tab17[a];
    for(int j=0;j<count17;j++){
        C z={0,0};
        for(int k=terms-1;k>=0;k--)
            z={t.a[j][k]-mul(z.y,eps),mul(z.x,eps)};
        t.b[j]=cm(z,shift);
    }
}
} // namespace disk17
void secondary_node(const Geo &g){
    using namespace disk17;
    assert(g.t>=-B/100 && g.t<=B/2);
    assert(g.sig>B/2 && g.sig<3*B/4);
    I t=2*mul(g.sig,g.A)/3;
    assert(t>B/3 && t<3*B/5);
    I a=root(B+sq(t));
    phases[0]={divi(B,a),divi(t,a)};
    phases[1]={phases[0].x,-phases[0].y};
    C z={-divi(B,g.A),divi(g.t,g.A)};
    center[0]={B,0};
    for(int j=1;j<=160;j++)center[j]=cm(z,center[j-1]);
    I c=divi(8*mul(mul(g.p,g.q),a),mul(g.p+g.q,sq(g.A)));
    assert(c>7*B && c<32*B);
    inv=divi(2*B,g.sig);
    eps=divi(omega,g.sig);
    assert(eps>6*B/100 && eps<B/10);
    I lr=log18(divi(c,2*rim))+log18(2*B);
    assert(lr>5*B && lr<7*B);
    C shift=trig(mul(eps,lr));
    static vector<int> ids;
    if(ids.empty()){
        for(int n=0;n<=73;n++)for(int m=n&1;m<=128;m+=2){
            int k=m*m+3*n*n;
            if(k&&k<=bound&&!tab17[k].ready){ids.push_back(k);init17(k);}
        }
    }
    for(int k:ids)setup(k,shift);
    I L0=divi(pi,2*eps)-lr;
    assert(L0>8*B && L0<20*B);
    C f=trig(2*mul(eps,lr)); // 2 eps L0 = pi minus this angle
    I b=divi(f.y,eps);
    I e=mul(2*L0,sq(pi)/8)+mul(b,mul(pi,at(t)-pi/4)/2);
    C z0=cm(phases[1],phases[1]);
    C y={-z0.x,-z0.y},y2=cm(y,y);
    for(int j=1;j<=511;j+=2){
        I h=divi(B,(j*j)*B+sq(eps));
        I v=2*L0+mul(y.x,b);
        e-=mul(v,mul(h,sq(eps)))/(j*j);
        e-=2*mul(sq(h),j*(B-mul(y.x,f.x))+mul(mul(y.x,f.y),eps));
        y=cm(y,y2);
    }
    e-=B/(2*512*512); E=mul(divi(divi(4*pi,d),sq(g.sig)),e)-B/1000;
}
I energy17(const Geo&){return disk17::E;}
void subtract17(const Geo&,int m,int n,C* res){
    using namespace disk17;
    assert(m>=0 && m<=160 && (m+n)%2==0);
    int a=m*m+3*n*n;
    assert(a>0&&a<=bound&&tab17[a].ready);
    I l=root(a*B);
    C z={divi(m*B,l),divi(-2*n*d,l)},v{};
    for(int k=0;k<2;k++){
        C y=cm(z,phases[k]),y2=cm(y,y);
        for(int j=0;j<count17;j++){
            C t=tab17[a].b[j];
            I w=j%2?-y.x:y.x;
            v.x+=mul(t.x,w);
            v.y+=mul(t.y,k?-w:w);
            y=cm(y,y2);
        }
    }
    C s=muls(cm(center[m],v),inv);
    res[4].x-=s.x>>31;res[4].y-=s.y>>31;
}

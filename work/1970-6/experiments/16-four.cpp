// Interval certificate for attempts/16-four.md. Compile in IEEE binary64 with
// clang++ -std=c++20 -O3 -fno-fast-math -ffp-contract=off and assertions on.
#ifdef NDEBUG
#error Assertions are required.
#endif
#include <algorithm>
#include <cfenv>
#include <limits>
#include <cstdlib>
#include <bit>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
inline double up(double x) {
    assert(isfinite(x));
    if (x==0) return 0x1p-1074;
    return bit_cast<double>(bit_cast<uint64_t>(x)+(x>0?1:-1));
}
inline double dn(double x) {return -up(-x);}
struct I{
    double a,b;
    I(double x=0):a(x),b(x){}
    I(double x,double y):a(x),b(y){assert(a<=b);}
    double mid()const{return (a+b)*.5;}
};
I operator+(I x,I y){return {dn(x.a+y.a),up(x.b+y.b)};}
I operator-(I x){return {-x.b,-x.a};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
    auto a=x.a*y.a,b=x.a*y.b,c=x.b*y.a,d=x.b*y.b;
    return {dn(min(min(a,b),min(c,d))),up(max(max(a,b),max(c,d)))};
}
I operator/(I x,I y){assert(y.a>0);return x*I(dn(1/y.b),up(1/y.a));}
I sq(I x){auto y=x*x;return {max(0.,y.a),y.b};}
I root(I x){assert(x.a>=0);return {max(0.,dn(sqrt(x.a))),up(sqrt(x.b))};}
I hull(I x,I y){return {min(x.a,y.a),max(x.b,y.b)};}
I clip(I x,I y){return {max(x.a,y.a),min(x.b,y.b)};}
I exponential(I x){
    assert(x.a>=-16&&x.b<=16);
    x=x/32;
    I y=I(1)+I(-1.e-17,1.e-17);
    for(int i=19;i>=1;i--)y=1+x*y/i;
    y=y+I(-1e-23,1e-23); for(int i=0;i<5;i++)y=sq(y);
    return y+I(-1e-19,1e-19);
}
I sinpoint(I x){
    assert(x.a>=-.01&&x.b<1.6);
    I y=1,z=sq(x);
    for(int j=25;j>=3;j-=2)y=1-z*y/(j*(j-1));
    return x*y+I(-1e-20,1e-20);
}
I k0(1.5707963267948965,1.570796326794897);
I spos(I x){
    x=clip(x,{0,k0.b});
    return clip({sinpoint(x.a).a,x.b>=k0.a?1.:sinpoint(x.b).b},{0,1});
}
struct Ke{I a,k,e;};
Ke agm(double z){
    I a=1/exponential(z),x=1,y=a,p=0,q=1;
    for(int i=0;i<9;i++){
        I pp=(x*p+y*q)/(x+y),qq=(p+q)/2;
        I xx=(x+y)/2,yy=root(x*y);
        x=xx;y=yy;p=pp;q=qq;
    }
    I k=k0/hull(x,y);
    return {a,k,k*hull(p,q)};
}

constexpr int N=4,L=2*N,H=N+1;
struct Mat{
 I k,g,R,T,f[N]{},t[N]{};
 I x[N]{},y[N]{},b[N]{};
};
constexpr int maxD=57;
struct Trig{double c[maxD],s[maxD];};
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
        assert(c.b-c.a<1e-12&&s.b-s.a<1e-12);
        t.c[l]=(q==0?c:q==1?-s:q==2?-c:s).mid();
        t.s[l]=(q==0?s:q==1?c:q==2?-s:-c).mid();
    }
}
I nome(I a,I K){
    I x=1,y=root(1-sq(a));
    for(int i=0;i<6;i++){
        I xx=(x+y)/2;
        y=root(x*y);x=xx;
    }
    return exponential(-2*sq(k0)/(K*hull(x,y)));
}
Mat make(double zl,double zr){
    auto l=agm(zl),r=agm(zr);
    I a=hull(l.a,r.a),K=hull(l.k,r.k), E=hull(l.e,r.e);
    I a2=sq(a), A=1-a2, om=k0/K, p=I(61)/100;
    I R=1/(2*a2/A+2*sq(E/K)),T=sq(om)/(2*A),det=4*a2/sq(om);
    int d=int(4.5*K.b)+1;
    assert(d<maxD);trig(d);
    I q=nome(a,K),dt=-sq(om)/A,gtt=E*A/(K*sq(om));
    I A0=4*A*E/(k0*om), C0=0;
    for(I u=q;u.b>1e-17;u=u*sq(q))C0=C0+32*u*sq((1-u)/sq(1+u));
    C0=C0+I(0,1e-15);
    I X0=C0*sq(dt);
    double xc[maxD],yc[maxD],zc[maxD];
    double ex=0,ey=0,ez=0;
    I q2=sq(q),ql=q2;
    for(int l=1;l<=d;l++,ql=ql*q2){
        I cs=2*ql/(1-sq(ql)),ct=(1+sq(ql))/(1-sq(ql)),al=16*l*cs;
        I cl=2*A0*cs*ct-al*(1+2*sq(cs));
        I bl=al*(-ct+gtt/(4*l));
        I X=2*sq(dt)*cl,Y=2*al,Z=2*dt*bl;
        auto set=[](I v,double& c,double& e){
            c=v.mid();
            e=(I(e)+max(up(c-v.a),up(v.b-c))+I(1.e-11)*abs(c)+1.e-20).b;
        };
        set(X,xc[l],ex);set(Y,yc[l],ey);set(Z,zc[l],ez);
    }
    Mat M{K,E/K-1,R,T};
    for(auto &t:tab[d]){
        double x=0,y=0,b=0;
        for(int l=1;l<=d;l++){
            x+=xc[l]*t.c[l];y+=yc[l]*t.c[l];b+=zc[l]*t.s[l];
        }
        I X=X0+x+I(-ex,ex),Y=A0+y+I(-ey,ey),Z=I(b)+I(-ez,ez);
        I den=clip(1-p*(R*X+T*Y)+sq(p)*R*T*det,{.1520999,1.000001});
        I x1=(X-p*T*det)/den,y1=(Y-p*R*det)/den;

        for(int j=0;j<N;j++){
          I co=j?t.c[j]+I(-1e-12,1e-12):I(1),si=j?t.s[j]+I(-1e-12,1e-12):I(0);
          M.x[j]=M.x[j]+x1*co;
          M.y[j]=M.y[j]+y1*co;
          M.b[j]=M.b[j]+Z*si/den;
        }
    }
    double nodes=tab[d].size();
    I err(-4e-8,4e-8);
    for(int j=0;j<N;j++){
      M.x[j]=M.x[j]/nodes+err/R;
      M.y[j]=M.y[j]/nodes+err/T;
      M.b[j]=M.b[j]/nodes+err/root(R*T);
    }
    return M;
}
struct Jet{
 I x,y,z;
 Jet(I a,I b=0,I c=0):x(a),y(b),z(c){}
 Jet(double a):x(a){}
};
Jet operator+(Jet a,Jet b){return {a.x+b.x,a.y+b.y,a.z+b.z};}
Jet operator-(Jet a){return {-a.x,-a.y,-a.z};}
Jet operator-(Jet a,Jet b){return a+(-b);}
Jet operator*(Jet a,Jet b){return {a.x*b.x,a.x*b.y+a.y*b.x,a.x*b.z+a.y*b.y+a.z*b.x};}
Jet operator/(Jet a,Jet b){
 I x=a.x/b.x,y=(a.y-b.y*x)/b.x;
 return {x,y,(a.z-b.y*y-b.z*x)/b.x};
}
Jet sq(Jet x){return x*x;}
double ab(I x){return max(-x.a,x.b);}
I major(I a,I K,I E,I R,I T,I q,double h){
 I a2=sq(a),A=1-a2,J=a2*(K-2*E)/A;
 I J1=a2*(E-2*J)/A-2*J/A;
 Jet k(K,E,J/2),e(E,J,J1/2),u(A,2*a2,-2*a2),om=Jet(k0)/k,dt=-sq(om)/u;
 Jet r(q,-2*q*dt.x,q*(2*sq(dt.x)-dt.y)),r2=sq(r);
 Jet Y=4*u*e/(Jet(k0)*om),gtt=e*u/(k*sq(om)),C=0;
 int d=int(4.5*K.b)+1;
 for(Jet v=r;v.x.b>1.e-17;v=v*r2)C=C+32*v*sq((1-v)/sq(1+v));
 I mx=ab((C*sq(dt)).z),my=ab(Y.z),mb=0;
 Jet w=r2;
 for(int l=1;l<=d;l++,w=w*r2){
   Jet cs=2*w/(1-sq(w)),ct=(1+sq(w))/(1-sq(w)),al=16*l*cs;
   Jet cl=2*Y*cs*ct-al*(1+2*sq(cs));
   Jet bl=al*(-ct+gtt/(4*l));
   mx=mx+2*ab((sq(dt)*cl).z);my=my+2*ab(al.z);mb=mb+2*ab((dt*bl).z);
 }
 return (mx*R+my*T+mb*root(R*T))*sq(I(h))/4+1e-10;
}
constexpr int n[N]={3,-1,7,-5};
using D=double;
I p=I(61)/100;
struct Arr{I x[H][H];};
struct Map{
 I M[L][L],v[N],g,R,T;
 D Q[L][H]; I B[N][H],C[N];
 void init(const Mat& m,I wl,I wr,Arr s){
  R=p*m.R;T=p*m.T;g=m.g;
  D a[L][L+H];
  for(int i=0;i<N;i++){
   B[i][i]=n[i];
   B[i][N]=-n[i]*m.f[i];
   C[i]=m.t[i];
  }
  for(int i=0;i<N;i++){
   v[i]=n[i]>0?n[i]*k0/(n[i]*k0-wr*m.k):-n[i]*k0/(-n[i]*k0+wl*m.k);
   for(int j=0;j<N;j++){
    int d=(n[i]-n[j])/4;
    M[i][j]=m.x[abs(d)];
    M[i+N][j+N]=m.y[abs(d)];
    M[i][j+N]=M[j+N][i]=(d==0?0:d>0?m.b[d]:-m.b[-d]);
   }
  }
  for(int i=0;i<L;i++){
   for(int j=0;j<L;j++)a[i][j]=M[i][j].mid()+(i==j&&i<N?1/R.mid():0.);
   for(int j=0;j<H;j++)a[i][j+L]=i<N?s.x[i][j].mid()/R.mid():B[i-N][j].mid();
  }
  for(int i=0;i<L;i++){
   D den=1/a[i][i];
   for(int j=i;j<L+H;j++)a[i][j]*=den;
   for(int k=0;k<L;k++)if(k!=i){
    D b=a[k][i];
    for(int j=i;j<L+H;j++)a[k][j]-=b*a[i][j];
   }
  }
  for(int i=0;i<L;i++)for(int j=0;j<H;j++)Q[i][j]=a[i][j+L];
 }
 Arr base(){
  I mq[L][H];
  for(int i=0;i<L;i++)for(int j=0;j<H;j++)
   for(int k=0;k<L;k++)mq[i][j]=mq[i][j]+M[i][k]*Q[k][j];
  Arr Z;
  for(int i=0;i<H;i++)for(int j=i;j<H;j++){
   I b=i==j&&i<N?-v[i]:I(0);
   for(int k=0;k<N;k++){
    b=b+B[k][i]*(T*B[k][j]+Q[k+N][j])+B[k][j]*Q[k+N][i];
   }
   for(int k=0;k<L;k++)b=b-Q[k][i]*mq[k][j];
   Z.x[i][j]=Z.x[j][i]=b;
  }
  return Z;
 }
 Arr rhs(Arr s,Arr U){
  for(int i=0;i<H;i++)for(int j=i;j<H;j++){
   I c=0,d=0;
   for(int k=0;k<N;k++){
    c=c+(s.x[k][i]-Q[k][i])*(s.x[k][j]-Q[k][j]);
    if(i==N)d=d+C[k]*s.x[k][j];
    if(j==N)d=d+C[k]*s.x[k][i];
   }
   U.x[i][j]=U.x[j][i]=U.x[i][j]-g*(i==N?0:j==N?.5:1)*s.x[i][j]-c/R-d;
  }
  return U;
 }
};
Arr add(Arr a,I h,Arr b){
 for(int i=0;i<H;i++)for(int j=i;j<H;j++)
  a.x[i][j]=a.x[j][i]=a.x[i][j]+h*b.x[i][j];
 return a;
}
bool step(const Mat&m,const Mat&m2,Arr &s,I wl,I wr,double h){
 Map A,A2; A.init(m,wl,wr,s);A2.init(m2,wl,wr,s);
 for(int i=0;i<L;i++)for(int j=0;j<H;j++)A2.Q[i][j]=A.Q[i][j];
 Arr B=A.base(),B2=A2.base();
 for(int i=0;i<H;i++)for(int j=0;j<H;j++)B.x[i][j]=hull(B.x[i][j],B2.x[i][j]);
 Arr v=A.rhs(s,B);
 for(int i=0;i<H;i++)for(int j=0;j<H;j++)v.x[i][j]=v.x[i][j].mid();
 for(int z=0;z<10;z++){
  auto w=A.rhs(add(s,I(0,h),v),B);
  bool ok=true;
  for(int i=0;i<H;i++){
   I rest=w.x[i][i];
   for(int j=0;j<H;j++)if(i!=j){
    auto d=w.x[i][j]-v.x[i][j];rest=rest-I(max(-d.a,d.b))*(i==N?8:j==N?.125:1);
   }
   if(rest.a<=v.x[i][i].b){
    v.x[i][i]=rest.a-.07*(v.x[i][i].b-rest.a)-1.e-9;
    ok=false;
   }
  }
  if(ok){s=add(s,h,v);return true;}
 }
 return false;
}
struct Box{Mat a,b;};vector<Box> mats;
double h;
int cnt=0,steps=0;
double budget=4;
bool run(I wl,I wr,Arr S={},int start=0,int level=0){
 if(start==0)for(int i=0;i<N;i++)S.x[i][i]=I(42)*abs(n[i])/100;
 for(int l0=start;l0<(int)mats.size();l0++){
  const auto &[m,m2]=mats[l0];
  I gap=3*k0/wr-m.k;
  if(gap.a<=0)return false;
  I delta=(3*k0/wl-m.k)*4/3;
  if(delta.b<.03&&m.k.a>9){
   Arr X=S; X.x[0][0]=X.x[0][0]+I(4)*sq(m.k)/16/delta;
   X.x[1][1]=X.x[1][1]-1;
   X.x[2][2]=X.x[2][2]-180;
   X.x[3][3]=X.x[3][3]-3;
   bool pos=true;
   int P[5]={0,2,3,1,4};
   for(int l=0;l<3;l++){
    int k=P[l];
    if(X.x[k][k].a<=0){pos=false;break;}
    for(int i=l+1;i<H;i++)for(int j=l+1;j<H;j++)
      X.x[P[i]][P[j]]=X.x[P[i]][P[j]]-X.x[P[i]][k]*X.x[k][P[j]]/X.x[k][k];
   }
   if(pos){
    I c=X.x[1][1],y=X.x[1][4],b=X.x[4][4];
    if(c.a>0 || (b.b<budget && (c+sq(y)/(budget-b)).a>0)){cnt++;return true;}
   }
  }
  if(level<10 && gap.a<3*(3*k0/wl-3*k0/wr).b){
   I mid=(wl+wr)/2;
   return run(wl,mid,S,l0,level+1)&&run(mid,wr,S,l0,level+1);
  }
  steps++;
  if(!step(m,m2,S,wl,wr,h)){printf("step fail K%g\n",m.k.a);return false;}
 }
 return false;
}
int main(){
 static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53);
 volatile double low=0x1p-1022,half=.5,sm=0x1p-1074;
 assert(fegetround()==FE_TONEAREST && low*half==0x1p-1023 && sm+sm==0x1p-1073);
 int M=4096;h=1./M;

 Mat last{};
 for(int i=M/128;i<21*M/2;i++){
    auto a=agm(i*h);auto b=agm((i+1)*h);
    I aa=hull(a.a,b.a),k=hull(a.k,b.k),e=hull(a.e,b.e);
    I j=2*sq(aa)/(1-sq(aa))+2*sq(e/k);
    Mat d{k,e/k-1,1/j,sq(k0/k)/(2*(1-sq(aa)))};
    I q=nome(aa,k);
    I sm=root(aa*k/(2*sq(k0)));
    for(int j=0;j<N;j++){
     I qn=1;
     for(int l=0;l<abs(n[j]);l++)qn=qn*q;
     d.f[j]=(abs(n[j])%4==1?4:-4)*sm*root(qn)/(abs(n[j])*(1+qn));
     d.t[j]=abs(n[j])*2*d.T*(1-qn)/(1+qn)*d.f[j];
    }
    if(i*8<M){
      d.x[0]=1/((1-p)*d.R);d.y[0]=1/((1-p)*d.T);mats.push_back({d,d});
    }else{
      if(i*8==M)last=make(i*h,i*h);
      auto right=make((i+1)*h,(i+1)*h);
      auto m=last,m2=right;last=right;
      I eps=hull(d.R/d.R,d.T/d.T)-1;
      I mult=1+p*eps.b/(1-p*(1+I(eps.b)));
      I err=major(aa,k,e,d.R,d.T,nome(aa,k),h);

      assert(err.b<.001&&eps.b<.01&&k.b<12);
      for(auto v:{&m,&m2}){
        v->k=k;v->g=e/k-1;v->R=d.R;v->T=d.T;for(int j=0;j<N;j++){v->f[j]=d.f[j];v->t[j]=d.t[j];}
        for(int j=0;j<N;j++){
          v->x[j]=v->x[j]*mult;v->b[j]=v->b[j]*mult;v->y[j]=v->y[j]*mult;
        }
        v->x[0]=v->x[0]+7*err.b/d.R;
        v->y[0]=v->y[0]+7*err.b/d.T;
      }
      mats.push_back({m,m2});
    }
 }

 for(int i=400;i<520;i+=4){
  if(!run(I(i)/1000,I(i+4)/1000)){printf("fail %d at cnt %d steps %d\n",i,cnt,steps);return 1;}
  printf("pass %d cnt %d steps %d\n",i,cnt,steps);fflush(stdout);
 }
}

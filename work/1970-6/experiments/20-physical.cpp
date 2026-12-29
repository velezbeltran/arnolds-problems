// Physical harmonic enclosure for the triangular triple. C++20 plus signed __int128.
// Input on stdin for positive characters is the output of 05-green.cpp.
#ifdef NDEBUG
#error assertions required
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <utility>
using namespace std;
using Z=long long;
static_assert(sizeof(Z)==8);
using W=__int128;
constexpr int bits=50;
constexpr Z S=Z(1)<<bits;
Z fit(W x){assert(x>=-INT64_MAX && x<=INT64_MAX); return Z(x);}
Z mag(Z x){assert(x!=INT64_MIN); return x<0?-x:x;}
Z down(W a,Z b){assert(b>0); return fit(a>=0?a/b:-((-a+b-1)/b));}
Z up(W a,Z b){return -down(-a,b);}
Z floorS(W a){return fit(a>>bits);}
Z ceilS(W a){return -floorS(-a);}
Z root(W x){
 assert(x>=0); if(!x)return 0;
 W r=1;
 while(r*r<x)r*=2;
 while(true){W z=(r+x/r)/2;if(z>=r)return fit(r);r=z;}
}
// Inclusive endpoints in units of 2^-50.
struct I{
 Z l,h;
 I():l(0),h(0){}
 I(int n):l(fit(W(n)*S)),h(l){}
 I(Z x,Z y):l(x),h(y){assert(l<=h);}
 Z mid()const{return fit((W(l)+h)/2);}
 Z norm()const{return max(mag(l),mag(h));}
 Z err()const{return fit(W(h)-l);}
};
I pt(Z n){return {n,n};}
I rat(Z a,Z b){return {down(W(a)*S,b),up(W(a)*S,b)};}
I operator+(I x,I y){return {fit(W(x.l)+y.l),fit(W(x.h)+y.h)};}
I operator-(I x){return {-x.h,-x.l};}
I operator-(I x,I y){return x+(-y);}
I operator*(I x,I y){
 W a=W(x.l)*y.l,b=W(x.l)*y.h,c=W(x.h)*y.l,d=W(x.h)*y.h;
 return {floorS(min(min(a,b),min(c,d))),ceilS(max(max(a,b),max(c,d)))};
}
I operator*(I x,int n){return n>=0?I(fit(W(n)*x.l),fit(W(n)*x.h)):I(fit(W(n)*x.h),fit(W(n)*x.l));}
I operator*(int n,I x){return x*n;}
I operator/(I x,int n){assert(n>0);return {down(x.l,n),up(x.h,n)};}
I operator/(I x,I y){
 assert(y.l>0);
 return {down(W(x.l)*S,x.l>=0?y.h:y.l),up(W(x.h)*S,x.h>=0?y.l:y.h)};
}
I sqr(I x){I u=x*x;u.l=max(Z(0),u.l);return u;}
I rt(I x){return {root(W(x.l)*S),root(W(x.h)*S)+1};}
I widen(I x,Z e=1){return x+I(-e,e);}
constexpr Z p0=1768559438007110LL;
const I p(p0,p0+1);
I expi(I x){
 if(x.h< -36*S)return {0,1};
 assert(x.l>=-37*S && x.h<=3*S);
 I t=x/64,y=1;
 for(int j=17;j>=1;--j)y=1+t*y/j;
 y=widen(y);
 for(int j=0;j<6;++j)y=sqr(y);
 return y;
}
I trig(I x,int cosinus){
 int j=int(down(W(x.mid())+p0/2,p0));
 I t=x-p*j,z=-sqr(t);
 assert(t.norm()<=S);
 int a=(j+cosinus+40000)%4;
 bool odd=(a%2==0);
 I y=1;
 for(int m=20;m>=2;m-=2)y=1+z*y/(m*(odd?m+1:m-1));
 if(odd)y=t*y;
 return widen(a>=2?-y:y);
}
I co(I x){return trig(x,1);}
I si(I x){return trig(x,0);}
I cosnode(int j,int n,int k=1){return co(p*((2*j+1)*k%(4*n))/n);}
#include <map>
#include <memory>
#include <ctime>
#include <cstdlib>
const I h3=rt(3);
Z mul(Z x,Z y){return floorS(W(x)*y);}
I hull(I x,I y){return {min(x.l,y.l),max(x.h,y.h)};}
I limit(I x,I y){return {max(x.l,y.l),min(x.h,y.h)};}
struct C{Z r,i;};
C operator+(C a,C b){return {fit(W(a.r)+b.r),fit(W(a.i)+b.i)};}
C operator-(C a,C b){return {fit(W(a.r)-b.r),fit(W(a.i)-b.i)};}
C operator*(C a,C b){return {floorS(W(a.r)*b.r-W(a.i)*b.i),floorS(W(a.r)*b.i+W(a.i)*b.r)};}
C conj(C a){return {a.r,-a.i};}
using Row=vector<Z>;
W dot(const Row& a,const Row& b){
 assert(a.size()==b.size());W sum=0;
 for(size_t i=0;i<a.size();i++)sum+=W(a[i])*b[i];
 return sum;
}
Z norm(const Row& a){return root(dot(a,a))+1;}
struct Wave{int k,l,L;I scale;};
vector<Wave> waves;
Row lam;
int N,j,H;
void setup(int radius,int sect){
 N=radius;j=sect;lam.clear();waves.clear();
 assert(N<=32&&j>=-2&&j<=2&&j);
 for(int k=1;k<=2*N;k++)for(int l=0;l<=k/2;l++){
  int L=k*k-k*l+l*l;
  if(L>N*N)continue;
  bool pair=l&&2*l<k;
  I scale=rt(rat(pair?12:6,L));assert(scale.err()<=128);
  waves.push_back({k,l,L,scale});lam.push_back(L);
  if(pair)lam.push_back(L);
 }
 H=int(lam.size());
 I v=0;for(Z k:lam)v=v+rat(1,k);
 assert(H<650&&v.h<18*S&&lam[0]==1);
 for(int k=1;k<H;k++)assert(lam[k]>=3);
}
map<int,vector<C>> cache;
const vector<C>& roots(int M){
 auto& z=cache[M];if(!z.empty())return z;
 for(int k=0;k<M;k++){
  I a=p*rat(4*k,M),x=co(a),y=si(a);
  assert(x.err()+y.err()<128);
  z.push_back({x.mid(),y.mid()});
 }
 return z;
}
void fft(vector<C>& a){
 int m=int(a.size());
 for(int i=1,b=0;i<m;i++){
  int d=m/2;
  while(b&d){b^=d;d/=2;}
  b|=d;if(b>i)swap(a[b],a[i]);
 }
 for(int s=1;s<m;s*=2){
  const auto& z=roots(s*2);
  for(int k=0;k<m;k+=2*s)for(int i=0;i<s;i++){
   C x=a[k+i],y=a[k+i+s]*conj(z[i]);a[k+i]=x+y;a[k+i+s]=x-y;
  }
 }
}
using Block=vector<Row>;
Block sample(I u,bool tri,const vector<int>& orders){
 I t=expi(u);
 int M=128;
 while(W(t.l)*(M-24)<W(360)*S)M*=2;
 assert(M<=131072);
 vector<C> a(M);I E=0,F=0;
 int s=tri?3:6;
 for(int n=(tri?2:1);W(n)*t.l<=W(36)*S;n+=s){
  I w=expi(-t*n),c=h3*(tri?-2:4)*w/(1+sqr(w))/n;
  E=E+pt(c.err());F=F+pt(c.norm());a[n].r=c.mid();
 }
 for(int n=(tri?1:5);W(n)*t.l<=W(36)*S;n+=s){
  I w=expi(-t*n),c=h3*(tri?2:-4)*w/(1+sqr(w))/n;
  E=E+pt(c.err());F=F+pt(c.norm());a[M-n].r=c.mid();
 }
 assert(E.h<16000&&F.h<10*S);
 fft(a);
 const auto& z=roots(M);
 int m=tri?M:M/2;
 vector<vector<W>> r(orders.size(),vector<W>(H));
 auto phase=[](I x){
  I c=co(x),s=si(x);
  assert(c.err()+s.err()<=1024);
  return C{c.mid(),s.mid()};
 };
 C shift=phase(p*j/3);
 for(int k=0;k<m;k++){
  I x=pt(a[k].r),y=(pt(a[k].i)*h3-x)/2;
  if(tri){x=x+p*4/3;y=y+p*4/3;}
  assert(x.err()+y.err()<=80);
  C u1=phase(x),u2=phase(y);
  C c1[74]={{S,0}},c2[74]={{S,0}};
  for(int n=1;n<=2*N;n++){c1[n]=c1[n-1]*u1;c2[n]=c2[n-1]*u2;}
  C ang[32],ang2[32];assert(orders.size()<=32);
  for(size_t q=0;q<orders.size();q++){
   assert(abs(orders[q])<=24);
   ang[q]=z[(k*orders[q])&(M-1)];ang2[q]=ang[q]*shift;
  }
  int b=0;
  for(auto& w:waves){
   C e=c1[w.k]*c2[w.l];
   Z v=(j%2)?e.i:e.r;
   bool pair=w.l&&2*w.l<w.k;
   for(size_t q=0;q<orders.size();q++){
    if(2*w.l==w.k)r[q][b]+=W(v)*ang2[q].r;
    else{r[q][b]+=W(v)*ang[q].r;if(pair)r[q][b+1]+=W(v)*ang[q].i;}
   }
   b+=1+pair;
  }
 }
 Block R(orders.size(),Row(H));
 for(size_t q=0;q<orders.size();q++){
  int b=0;
  for(auto& w:waves){
   int sz=1+(w.l&&2*w.l<w.k);
   while(sz--){R[q][b]=mul(floorS(r[q][b]/m),w.scale.mid());b++;}
  }
 }
 return R;
}
struct Orbit{I r,w,m,logd;};
pair<I,I> theta(I x){
 assert(x.l>S/2);
 I a=1,d=0;
 for(int k=1;k<=9;k++){
  if(x.l>36*S/(k*k))break;
  I z=x*(k*k),q=2*expi(-z);a=a+q;d=d+q*z;
 }
 return {widen(a),widen(d,30)};
}
Orbit orb(I u,bool tri){
 I t=expi(u),s=t*(tri?1:2);
 bool rev=s.mid()<p.l;
 I x=rev?sqr(2*p)/s:s;
 auto [a,da]=theta(x);auto [b,db]=theta(rev?x/3:3*x);
 I z=sqr(b/a)*(rev?1:3);
 I w=(rev?h3*s/(4*p):rat(3,2))*(b/a)/sqr(a);
 I r=tri?(3-z)/(1+z):z;
 I d=2*(db/b-da/a)*(rev?1:-1);
 I logd=(rev?I(1):I(0))+(db/b-3*da/a)*(rev?1:-1);
 I den=tri?sqr(1+z):I(1);
 if(tri){w=8*w/den;logd=logd-2*z*d/(1+z);}
 I m=(h3/(p*8))*(r*z*d/w)*(tri?8:1)/den;
 return {r,w,m,logd};
}
I invert(I freq,bool tri){
 Z a=-6*S,b=0;
 while(b-a>2){
  Z c=(a+b)/2;
  if(orb(pt(c),tri).w.mid()<freq.mid())a=c;else b=c;
 }
 for(Z d=1;d<100000000;d*=2){
  if(orb(pt(a-d),tri).w.h<=freq.l&&orb(pt(b+d),tri).w.l>=freq.h)return {a-d,b+d};
 }
 assert(false);
}
constexpr int M=40,G=100;
constexpr int lo[2]={-48,-36},hi=46;
I edge(int k){return rat(3*k,50);}
I cheb[2][G][M],node[G],fw[G];
void rules(){
 for(int i=0;i<G;i++){
  I w=1;for(int k=1;k<G/2;k++)w=w-2*cosnode(i,G,2*k)/(4*k*k-1);
  fw[i]=w/G;assert(fw[i].l>0);
  node[i]=cosnode(i,G);
 }
 for(int k=0;k<M;k++)for(int i=0;i<M;i++){
  cheb[0][k][i]=cosnode(i,M,k)*(k?2:1)/M;assert(cheb[0][k][i].err()<=10);
 }
 for(int k=0;k<M;k++)for(int i=0;i<G;i++){cheb[1][i][k]=cosnode(i,G,k);assert(cheb[1][i][k].err()<=160);}
}
Row transform(const Block& x,const I c[]){
 Row a(H);
 for(int i=0;i<H;i++){
  W s=0;for(int k=0;k<M;k++)s+=W(x[k][i])*c[k].mid();
  a[i]=floorS(s);
 }
 return a;
}
struct Poly{
 Block x;
 void init(Block& sam){
  for(int k=0;k<M;k++){x.push_back(transform(sam,cheb[0][k]));assert(norm(x.back())<31*S);}
 }
 Row eval(I t,bool derive=false)const {
  t=limit(t,{-S,S});assert(t.err()<=1024);
  I a[M]={1,t},b[M]={0,1};
  for(int k=2;k<M;k++){
   a[k]=pt(fit(2*W(mul(t.mid(),a[k-1].mid()))-a[k-2].mid()));
   b[k]=pt(fit(2*W(mul(t.mid(),b[k-1].mid()))-b[k-2].mid()+2*a[k-1].mid()));
  }
  auto z=transform(x,derive?b:a);if(derive)for(auto& v:z)v=fit(W(v)*100/3);
  return z;
 }
};
struct Channel{
 int n; Poly pol;Block grid;
};
struct Panel{
 int k;bool tri;
 array<Orbit,G> orbgrid;vector<Channel> list;
 I coord(I u)const{return (u-edge(k))*100/3-1;}
 void init(int index,bool t,const vector<int>& orders,bool full){
  k=index;tri=t;
  vector<Block> samples(orders.size());
  for(int i=0;i<M;i++){
   auto s=sample(edge(k)+(1+cosnode(i,M))*3/100,t,orders);
   for(size_t q=0;q<orders.size();q++)samples[q].push_back(std::move(s[q]));
  }
  if(full)for(int i=0;i<G;i++)orbgrid[i]=orb(edge(k)+(1+node[i])*3/100,t);
  for(size_t q=0;q<orders.size();q++){
   Channel c;c.n=orders[q];c.pol.init(samples[q]);
   if(full)for(int i=0;i<G;i++)c.grid.push_back(transform(c.pol.x,cheb[1][i]));
   list.push_back(std::move(c));
  }
 }
};
map<int,Panel> grids[2];
void panels(int start){
 for(int t=0;t<2;t++){
  vector<int> ns; int s=t?3:6;
  for(int k=-12;k<=(t?10:21);k++)if((k+(t?j:-j))%s==0)ns.push_back(k);
  for(int k=t?lo[t]:min(lo[t],start);k<hi;k++){
   grids[t][k].init(k,t,k<lo[t]?vector<int>{j}:ns,k>=lo[t]);
   if(k%10==0)printf("sample %d %d %lld\n",t,k,(Z)clock());
  }
 }
}
struct Rule{
 int n;bool tri,active;
 I lower,upper,charge;
 Z a,b,c;
 void make(int nn,bool t,I l,I r){
  n=nn;tri=t;lower=l;upper=r;active=false;
  if(n<0)return;
  I zero=orb(edge(lo[t]),t).w;
  if((r*50/49/n).h<zero.l)return;
  active=true;
  a=invert(l/n,t).l;b=invert(r*50/49/n,t).h;
  c=invert(r*63/64/n,t).h;
  assert(c<a&&a<b);
  auto [ra,wa,ma,da]=orb(pt(a),t);
  auto [rb,wb,mb,db]=orb(pt(b),t);
  assert((wa/wb).l>=rat(975,1000).h);
  assert(wa.l>=rat(t?60:29,1000).h);
  auto o=orb({a,b},t);
  charge=(r.h<S/10?8:3)*o.m*pt(b-a)/o.logd;
 }
 I multiplier(I om,Z u,int Y){
  if(n<0)return -lower/(om*(-n)+lower+lower/Y);
  if(!active||u>b)return upper/(om*n-upper-upper/Y);
  if(u>a)return I(0);
  if(u>c)return -I(64)/(1+rat(64,Y));
  return -upper/(upper+upper/Y-om*n);
 }
};
Z coef[20];
struct Gram{
 vector<const Row*> rows;Row weight;vector<unique_ptr<Row>> memory;
 I total[2]={0,0},trace[2]={0,0};
 void add(const Row& v,I w,bool deriv){

  rows.push_back(&v);weight.push_back(w.h);
  Z z=norm(v);assert(z<=(deriv?16:4)*S);
  total[deriv]=total[deriv]+pt(mag(w.h));
  trace[deriv]=trace[deriv]+pt(mag(w.h))*pt(z);
 }
 void build(I l,I r,int Y,I cap){
  for(int t=0;t<2;t++){
   map<int,Rule> rules;
   for(auto& c:grids[t][lo[t]].list)rules[c.n].make(c.n,t,l,r);
   for(int k=lo[t];k<hi;k++){
    Panel& g=grids[t][k];
    for(auto& c:g.list){
     Rule& e=rules[c.n];
     vector<Z> cuts={edge(k).l,edge(k+1).l};
     if(e.active)for(Z z:{e.a,e.b,e.c}){
      assert(mag(z-cuts[0])>1000&&mag(z-cuts[1])>1000);
      if(cuts[0]<z&&z<cuts[1])cuts.push_back(z);
     }
     sort(cuts.begin(),cuts.end());
     for(size_t i=1;i<cuts.size();i++){
      bool full=cuts.size()==2;
      I a=i==1?edge(k):pt(cuts[i-1]);
      I d=(i+1==cuts.size()?edge(k+1):pt(cuts[i]))-a;
      assert(d.l>1000);
      Z mid=a.l+d.l/2;
      bool deriv=e.active&&mid>=e.a&&mid<e.b;
      for(int h=0;h<G;h++){
       I u=a+d*(node[h]+1)/2;
       auto o=full?g.orbgrid[h]:orb(u,t);
       I w=d*fw[h]*o.m*(e.multiplier(o.w,mid,Y)-cap);
       if(full)add(c.grid[h],w,false);
       else {
        memory.push_back(make_unique<Row>(c.pol.eval(g.coord(u))));
        add(*memory.back(),w,false);
       }
       if(deriv){
        memory.push_back(make_unique<Row>(c.pol.eval(g.coord(u),true)));
        add(*memory.back(),d*fw[h]*e.charge,true);
       }
      }
     }
    }
   }
  }
 }
 Row apply(const Row& x,bool rough)const{
  vector<W> v(H);
  for(size_t i=rough?2:0;i<rows.size();i+=rough?5:1){
   auto& r=*rows[i];
   Z k=mul(rough?mul(weight[i],coef[(i%G)/5]):weight[i],floorS(dot(r,x)));
   if(k)for(int h=0;h<H;h++)v[h]+=W(r[h])*k;
  }
  Row a(H);for(int h=0;h<H;h++)a[h]=floorS(v[h]);
  return a;
 }
};
struct Green{
 Z l,h;
 array<I,18> coef;
 I value(I v)const{
  I x=limit(2*(v-pt(l))/pt(h-l)-1,{-S,S});
  I t=1,z=pt(x.mid()),y=coef[0]+x*coef[1];
  for(int k=2;k<18;k++){
   I u=2*pt(x.mid())*z-t;
   // center recurrence with explicit Markov error
   t=z;z=pt(u.mid());
   y=y+limit(widen(z,(x.err()+3)*k*k),{-S,S})*coef[k];
  }
  return y;
 }
};
vector<Green> greens;
void init_green(){
 FILE* f=stdin;
 Green g;
 while(fscanf(f,"%lld%lld",&g.l,&g.h)==2){
  g.l*=1024;g.h*=1024;
  if(!greens.empty())assert(g.l==greens.back().h);
  for(int a=1;a<=2;a++){
   I x[18];for(auto& v:x){Z z;assert(fscanf(f,"%lld",&z)==1);v=pt(z*1024);}
   if(a==j)for(int k=0;k<18;k++){
    I y=0;for(int i=0;i<18;i++)y=y+x[i]*cosnode(i,18,k);
    g.coef[k]=y/(k?9:18);
   }
  }
  greens.push_back(g);
 }
 assert(feof(f));fclose(f);
}
I green(I u,I w){
 if((j==1&&w.h<=rat(155,10000).h)||(j==2&&w.h<=rat(30,1000).h))
  return j==1?(rat(4767,1000)+25*w)*w:rat(102,100)/w;
 I T=p/expi(u);
 assert(T.l>=greens[0].l&&T.h<=greens.back().h);
 I y=0;
 for(const auto& g:greens)if(T.l<=g.h&&T.h>=g.l)y=hull(y,g.value(limit(T,{g.l,g.h})));
 return y+rat(1,10000);
}
Row trace(I u){
 for(auto& [k,g]:grids[0])if(u.mid()>=edge(k).l&&u.mid()<=edge(k+1).h){
  for(auto& c:g.list)if(c.n==j)return c.pol.eval(g.coord(pt(u.mid())));
 }
 assert(false);
}
Z divq(Z a,Z b){return down(W(a)*S,b);}
Z bil(const Row& x,const Row& y){return floorS(dot(x,y));}
void inc(Row& x,Z a,const Row& y){
 for(int i=0;i<H;i++)x[i]=fit(W(x[i])+mul(a,y[i]));
}
Row apply(const Gram& g,const Row& D,const Row& x,bool rough=false){
 auto z=g.apply(x,rough);for(int i=0;i<H;i++)z[i]=mul(D[i],x[i])-z[i];return z;
}
Row inv(const Row& D){
 Row e(H);for(int i=1;i<H;i++)e[i]=divq(S,D[i]);
 return e;
}
Row diag(const Row& D,const Row& x){
 Row e(H);for(int i=0;i<H;i++)e[i]=mul(D[i],x[i]);return e;
}
void witness(const Gram& g,const Row& D,const Row& a,Z d,Row& x){
 Row e=inv(D),b=diag(e,a);
 Z v=d+bil(a,b);
 auto A=[&](const Row& z){
  Row y=apply(g,D,z,true);
  inc(y,divq(bil(a,z),d),a);y[0]=0;return y;
 };
 auto P=[&](const Row& z){
  Row y=diag(e,z);inc(y,-divq(bil(b,z),v),b);return y;
 };
 Row r=A(x),p=P(r);Z energy=bil(r,p);
 for(int k=0;k<24&&energy>100000;k++){
  Row u=A(p);Z s=bil(u,p);
  if(s<=0)break;
  Z alpha=divq(energy,s);inc(x,-alpha,p);inc(r,-alpha,u);
  Row y=P(r);Z next=bil(y,r);inc(y,divq(next,energy),p);p=y;energy=next;
 }
 assert(x[0]==S&&norm(x)<4*S);
}
Z qtrace(const Gram& g,Row D,const Row& a,Z d,Z loss){
 for(int i=1;i<H;i++)D[i]-=loss;
 for(int i=1;i<H;i++)assert(D[i]>S/10);
 Row e=inv(D);for(int i=1;i<H;i++)e[i]++;
 Row b=diag(e,a);
 I denom=pt(d)+widen(pt(bil(a,b)),256);
 I q=0;
 for(size_t i=0;i<g.weight.size();i++)if(g.weight[i]>0){
  const Row& v=*g.rows[i];
  W s=0;for(int k=1;k<H;k++)s+=W(mul(e[k],v[k]))*v[k];
  I main=widen(pt(floorS(s)),1024),sub=widen(pt(bil(v,b)),1024);
  q=q+pt(g.weight[i])*(main-sqr(sub)/denom);
 }
 return q.h;
}
struct Micro{
 Row a;Z d,e;
};
I distance(const Row& x,const Row& y){
 Row z(H);for(int i=0;i<H;i++)z[i]=x[i]-y[i];return pt(norm(z));
}
void slope(I u,I w,I b,vector<Micro>& data,Z maxerr){
 if(j<0){data.push_back({Row(H),S,0});return;}

 Z err=S/2000000;
 for(auto& [k,g]:grids[0])if(edge(k).l<=u.h&&edge(k+1).h>=u.l)
  for(auto& c:g.list)if(c.n==j){
   W v=0;for(int i=1;i<M;i++)v+=W(i*i)*norm(c.pol.x[i]);
   err=max(err,fit(S/2000000+ceilS(v*100*(u.err()+2)/6)));
  }
 if(err>maxerr){
  I m=pt(u.mid());
  slope({u.l,m.l},w,b,data,maxerr);slope({m.l,u.h},w,b,data,maxerr);return;
 }
 Row a=trace(u);
 I v=green(u,w)-sqr(pt(max(Z(0),norm(a)-err-1)));
 assert(v.h>0);
 assert(norm(a)<4*S&&v.h>S/1000);
 data.push_back({a,(v/b).h+err,err});
}
Z gap(Row x,Row y,Row f,Row g,const Micro& t,Z m){
 const Row& a=t.a;
 Z d=t.d;
 auto val=[&](Row z,Row v){
  inc(v,-t.e,z);inc(v,divq(bil(z,a),d),a);return v;
 };
 Row v=val(x,f),u=val(y,g);
 if(j>0){
  Z c=-divq(bil(v,y),bil(u,y));
  if(mag(c)>=2*S)return -S;
  inc(x,c,y);inc(v,c,u);
 }
 assert(norm(x)<8*S);
 Z e=bil(x,v);v[0]=0;
 Z res=norm(v)+S/10000000;
 return e-S/500000-up(W(res)*res,m);
}
bool band(int k,int h,Row& x){
 bool low=h<=(j==1?2800:5000);
 int Y=low?22:(h<10000?90:160);
 I l=rat(k,100000),r=rat(h,100000);
 I b=1-rat(low?44:(h<10000?95:125),1000)-rat(1+Y,N*N);
 assert(b.l>0);
 I cap=rat(Y,Y-1);
 Gram g;g.build(l,r,Y,cap);
 assert(g.rows.size()<150000);
 assert(g.total[0].h<12*S&&g.total[1].h<S/500);
 assert(g.trace[0].h<10*S&&g.trace[1].h<S/200);
 I err=rat(6,100000);
 Row D(H);for(int i=0;i<H;i++)D[i]=(1-err-(1+cap)/int(lam[i])).l;
 vector<Micro> ms;I u=j>0?hull(invert(l/j,0),invert(r/j,0)):I(0);
 slope(u,hull(l,r),b,ms,S/12000);
 auto& t=ms[ms.size()/2];
 Row& a=t.a;
 Z d=t.d,maxd=d,maxdist=0;for(auto& v:ms){maxd=max(maxd,v.d);maxdist=max(maxdist,distance(v.a,a).h);}
 Z m=S/25,pad=S/20;
 Z q=qtrace(g,D,a,maxd+pad,m+S/12000+up(W(maxdist)*maxdist,pad));
 if(q>=S)printf("band %d-%d rows %zu total %lld %lld trace %lld %lld q %lld n %zu at %lld\n",k,h,g.rows.size(),g.total[0].h,g.total[1].h,g.trace[0].h,g.trace[1].h,q,ms.size(),(Z)clock());
 witness(g,D,a,d,x);
 Row y=a;y[0]=0;
 Row f=apply(g,D,x),w=apply(g,D,y);
 Z score=S;for(auto& v:ms)score=min(score,gap(x,y,f,w,v,m));
 printf("score %d %d %lld %lld t %lld\n",k,h,score,q,(Z)clock());
 return q<S&&score>0;
}
int checked;
void cover(int k,int h,Row& x){
 if(band(k,h,x)){checked++;return;}
 assert(h>k+1);int m=(k+h)/2;cover(m,h,x);cover(k,m,x);
}
int main(int argc,char** argv){
 assert(argc==2);
 int part=std::atoi(argv[1]);assert(part>=-2&&part<=3&&part);
 setbuf(stdout,nullptr);
 int sect=part==3?1:part;
 setup(part==1?32:part>0?20:16,sect);rules();
 if(j>0)init_green();
 for(int i=0;i<20;i++){
  I w=1;for(int k=1;k<10;k++)w=w-2*cosnode(i,20,2*k)/(4*k*k-1);
  coef[i]=(w/20/fw[i*5+2]).mid();
 }
 int start=part==1?-51:part==3?-80:part==2?-91:-48;
 panels(start);
 Row x(H);x[0]=S;
 int L=part==1?2800:500,H0=part==1?32000:part==3?2800:part==-1?34000:33000;
 for(int h=H0;h>L;){
  int width=h<=5000&&part!=1?(j<0?20:70):210;
  if(part==1&&h>30000)width=400;
  int k=max(L,h-h/width);
  for(int z:{1550,2800,3000,5000,9999})if(k<z&&z<h)k=z;
  cover(k,h,x);h=k;
 }
 printf("Success part %d count %d\n",part,checked);
}

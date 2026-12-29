// 1970-6. Extension with projected angular energy. Same arithmetic as 18-high.
#define INTERMEDIATE18
#include "18-high.cpp"
const int fluxes[25][16]={
 {1277392,1608563,225753,-353434,-319861,-213319,-84456,-6854},
 {57268,-9057,-21699,1875,-3830,-217,3275,-285},
 {977543,1219230,228886,-161400,-136035,-61373,10503,18955},
 {51920,-7713,-14370,971,-5453,2095,2476,-1090},
 {1709239,2118126,523795,-105485,-156199,-106940,-31042,-5699},
 {48502,-8014,-12395,496,895,49,1753,-298},
 {2111406,2485126,241129,-607157,-518024,-295082,-98793,-13680},
 {57587,-6199,-24478,-2484,82,1713,3677,1861},
 {3412567,3942910,473851,-478981,-495039,-627792,-502435,-200042},
 {56414,-14108,-21356,17559,4103,-8986,-2256,3882},
 {1573027,1837049,432559,-67418,-59390,-18964,10533,9101},
 {51005,-4016,-15615,10,-930,584,1395,26},
 {1590770,2070552,395446,-150656,-212666,-135040,-121394,-72942,-59411,-31964},
 {44197,4999,-34446,17323,-11286,9600,-6953,5853,-5275,2695},
 {1101212,1447112,315161,-83391,-232076,-168067,-141638,-83112,-64692,-29781},
 {43315,11758,-25434,11729,-16979,8725,-7008,4765,-4514,2432},
 {38542,35340,35099,13034,8536,2496,926,194,-50,-15,-44},
 {40771,34827,33664,12783,8129,2254,868,109,-99,-30,-61},
 {64233,27546,29449,9848,6360,990,785,66,443,195,240},
 {68603,26288,30753,10526,7060,1383,1016,-12,410,55,181},
 {83133,26956,32431,8643,5224,-291,866,27,1117,495,421},
 {37242,50677,11820,31779,-6225,12033,-5773,4507,-2801,1652,-1059,410,-355,-21,-110,-44},
 {36632,49183,11959,32447,-6817,12516,-6023,4740,-2937,1784,-1102,487,-339,31,-89,-28},
 {116961,105838,-43678,75282,-36253,23880,-10177,643,3294,-6611,6037,-6380,3534,-3657,797,-1198},
 {107273,91420,-38564,76927,-39627,27391,-12464,3329,1063,-4642,4719,-5189,3108,-3043,754,-976},
};
pair<I,I> negpoly(I X,const int* c){
 I y=X.mid()/I(5)-1;
 I a[18]={},b[18]={},p[18]={};
 a[0]=1;
 for(int i=0;i<16;++i){
  for(int k=i;k>=0;--k){
   p[k]=p[k]+a[k]*c[i];
   b[k]=2*y*a[k]+(k?2*a[k-1]:I(0))-b[k];
  }
  b[i+1]=2*a[i];
  if(!i){b[0]=y;b[1]=1;}
  for(int k=0;k<=i+1;++k)swap(a[k],b[k]);
 }
 I f=0,g=0,h=(X-X.mid())/5;
 for(int k=15;k>=0;--k){
  g=f+h*g;
  f=p[k]+h*f;
 }
 return {f/100000,g/500000};
}

bool residual(Cell& g,I r,I B,int j){
 I X=g.X,w=g.w,O=g.O;
 I F=I(122)/100,K=g.Xv/B;
 bool hex=j<2;
 const double cut=.3203125;
 if(hex){
  if(X.a<cut&&X.b>cut)return false;
  if(X.b<=cut&&O.a<=1.15)return false;
  if(X.a>=cut&&O.b>=F.a)return false;
  if(X.a<1.51&&(w.a<=.5||O.a<=.6))return false;
 }
 auto positive=[&](int idx,int n0,I base,I gamma){
  auto [C,dC]=negpoly(X,fluxes[2*idx]);
  auto [b,db]=negpoly(X,fluxes[2*idx+1]);
  if(b.a<=0||(idx>=6&&X.a==cut&&negpoly(cut,fluxes[2*idx]).first.b>=0))return false;
  I D=X*((1-w)*C-dC-base)-r*sq(C);
  I G=((2*w-1)*X+1)*b+X*db+2*r*C*b-gamma;
  I J=b*(w-r*b);
  return polytest(D.a,G.a,J.a,(sq(n0*O)*K).a,(sq(F)*K).a,X.a);
 };
 if(!positive(j,2,1,j==2?I(1):F))return false;
 if(j==2&&!positive(5,3,1,F))return false;
 if(hex&&X.a>=cut&&!positive(j+6,4,1.25,1.25))return false;
 auto negative=[&](int idx,int n0,I base,I gamma){
  auto [A,dA]=negpoly(X,fluxes[16+idx]);
  if(n0>1&&O.b>=F.a&&A.b>0)return false;
  I D=X*((1-w)*A-dA-base)-r*sq(A);
  I Y=n0*O;
  I M=gamma*F*X;
  M.a=max(0.,M.a);
  if(n0==2){
   I T=K;
   if(X.a>.05){
    I xc=4/g.Q,l=g.L/g.Q,x=xc*g.m;
    I z=I(max(x.a,l.a),max(x.b,l.b));
    I m=2*rt(z)*(rt(xc)-rt(z))*((xc+rt(xc*z)+z)/3-l);
    double m0=(m*min(1.,(O*5/3).b)).b;
    if(m0<=0)return false;
    T=K+max(0.,((X/m0-K)/5).a);
   }
   return (D+T*sq(Y)+M/(F+Y)).a>0;
  }
  double t=Y.a;
  for(int i=0;i<12;++i){
   double z=1.22+t;
   t=max(Y.a,t-(2*K.a*t-M.a/(z*z))/(2*K.a+2*M.a/(z*z*z)));
  }
  I p=M.a/sq(F+t);
  I u=Y.a;
  I H=D+K*sq(u)+M.a/(F+t)+(t-u)*p;
  I H1=2*K*u-p;
  return H.a>0&&(H1.a>=0||(4*K*H-sq(H1)).a>0);
 };
 return negative(j,1,1,hex?F:I(1))&&
      (!hex||(negative(j+5,2,1,1)&&negative(j+7,5,1.25,1.25)));
}
bool solve(I X,I c,int j,int depth=0){
 Cell g(X,c);I r,B;
 ++tries;
 if(g.frame((j<2?280:320)+(X.a>=5?320:0),r,B)&&residual(g,r,B,j)
    ){
  boxes++;
  return true;
 }
 if(depth>=30){
  printf("FAIL X %.12g c %.12g r %.12g B %.12g\n",X.a,c.a,r.a,B.a);return false;
 }
 if(X.width()/(.4+X.a)>(g.hex?3.:1.)*c.width())
  return solve({X.a,X.mid()},c,j,depth+1)&&solve({X.mid(),X.b},c,j,depth+1);
 else
  return solve(X,{c.a,c.mid()},j,depth+1)&&solve(X,{c.mid(),c.b},j,depth+1);
}
int main(){
 init();
 for(int j=0;j<5;++j)for(int i=0;i<10;++i){
  tries=boxes=0;
  int k=j+(j>=2);
  I c(limits[k],limits[k+1]);
  bool ok=solve(I(i,i+1),c,j);
  printf("j %d X %d tries %lld boxes %lld\n",j,i,tries,boxes);
  fflush(stdout);
  if(!ok)return 1;
 }
}

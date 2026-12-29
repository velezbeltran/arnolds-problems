// 1970-6. Extension with projected angular energy. Same arithmetic as 18-high.
#define INTERMEDIATE18
#include "18-high.cpp"
const int fluxes[29][16]={
 {1430337,1729401,201414,-373834,-360101,-241860,-131655,-53316,-31569,-4987,-1633},
 {56514,-9930,-24916,5850,-3714,493,2900,-900,196,519,-244},
 {1068570,1315324,294118,-159266,-223292,-167413,-79150,-22381,-3058,8171,3223},
 {53570,-770,-18036,1739,-9665,1053,1440,-908,936,173,-224},
 {1555925,1890457,404998,-206316,-270340,-225576,-142803,-84034,-38529,-10347,-674},
 {55294,-1110,-19353,821,-4052,1635,-195,893,-1066,255,-571},
 {1826961,1980885,-67745,-704233,-429549,-86570,117099,132291,70556,22992,4109},
 {64002,-6898,-30694,-321,-357,2208,1640,1425,348,1071,244},
 {3183210,3636104,189018,-785553,-554927,-472737,-510130,-512117,-428840,-250828,-86671},
 {63849,-15185,-29080,10997,10721,-3710,-951,-2810,175,-186,1392},
 {1532959,1675770,153094,-415446,-318692,-107715,65384,109364,80787,38817,12777,3358},
 {58290,-2820,-20637,-4402,-829,-3345,5963,-1950,3805,-1175,1062,-570},
 {1382490,1849942,170985,-269378,-399566,-231141,-177897,-81000,-52186,-19476,-2861,-3126},
 {26739,47513,-76367,49098,-36555,23173,-11937,6819,-3409,1982,-271,-113},
 {1042317,1481488,280572,-38294,-262807,-158067,-143116,-69232,-50969,-26609,-11955,-7491},
 {17938,70684,-81627,56372,-53067,32183,-20694,11748,-6835,3625,-1667,625},
 {36710,30336,32262,11134,7825,2179,836,210,17,70,19,40,12},
 {38809,29484,30489,10976,7546,2094,911,196,-1,60,-13,27,0},
 {64244,21996,25562,7406,5214,424,619,47,489,249,269},
 {69356,20437,27085,8162,6073,890,874,-56,430,75,207},
 {84201,20964,29014,6376,4361,-691,761,-30,1127,482,426},
 {45094,32111,17390,23429,-2368,8272,-3427,2679,-1686,797,-627,119,-150},
 {42669,34781,13562,27634,-6202,11376,-5952,4750,-3250,2126,-1419,858,-466,318,-79,91},
 {104766,129257,-47525,54009,-20179,-9123,10051,-20639,15153,-11847,10102,-2673,3797},
 {91513,118710,-50828,65629,-27307,1313,6208,-15337,12298,-10030,8059,-2562,2890},
 {2696,-97983,-49086,-27286,-14489,-7029,-2940,-914,-174},
 {60250,16933,1886,343,447,430,126,189,40},
 {46455,-20393,17002,25844,23327,16335,8878,3635,1022,1},
 {55488,17266,-1221,3737,-2619,2135,-2152,695,-742,108},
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
 I F=I(1),H=I(129)/100,K=g.Xv/B;
 bool hex=j<2;
 const double cut=.65625;
 if(hex){
  if(X.a<cut&&X.b>cut)return false;
  if(X.b<=cut&&O.a<=.96)return false;
  if(X.a>=cut&&O.b>=F.a)return false;
  if(X.b<=.25&&O.a<=1.22)return false;
  if(X.a<.25&&X.b>.25)return false;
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
 if(hex&&X.a>=2&&O.b>=.5)return false;
 if(hex&&X.b<=2&&O.b>=.5){
  auto [C,dC]=negpoly(X*5,fluxes[25+j*2]);
  auto [b,db]=negpoly(X*5,fluxes[26+j*2]);
  I D=X*((1-w)*C-5*dC-1)-r*sq(C)+K*sq(2*O);
  I G=((2*w-1)*X+1)*b+5*X*db+2*r*C*b-H;
  I J=b*(w-r*b);
  if(O.b==.5)return false;
  I lo=(X.a/(2*I(O.b)-1)).a;
  I d0=D+lo*(G+lo*J);
  I g0=G+2*J*lo;
  if(d0.a<=0)return false;
  if(J.a<=0||(g0.a<0&&(4*d0*J-sq(g0)).a<=0)){
   I z=2*O*50/61-1;
   if(z.a<=0)return false;
   I hi=(X/z).b;
   I d1=D+hi*(G+hi*J);
   I g1=2*D+(lo+hi)*G+2*lo*hi*J;
   if(d1.a<=0||(g1.a<0&&(4*d0*d1-sq(g1)).a<=0))return false;
  }
 }
 if(!positive(j,hex?3:2,1,j==2?I(1):H))return false;
 if(j==2&&!positive(5,3,1,H))return false;
 if(hex&&X.a>=cut&&!positive(j+6,4,I(7)/6,I(7)/6))return false;
 auto negative=[&](int idx,int n0,I base,I gamma){
  auto [A,dA]=negpoly(X,fluxes[16+idx]);
  if(n0>1&&X.b<=.25)return true;
  if(n0>1&&O.b>=F.a&&A.b>0){
   if(n0!=2||(A*4*g.m/(g.Q*O)).b>=.90)return false;
  }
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
    T=K+max(0.,((X/m0-K)/7).a);
   }
   return (D+T*sq(Y)+M/(F+Y)).a>0;
  }
  double t=Y.a;
  for(int i=0;i<12;++i){
   double z=1.+t;
   t=max(Y.a,t-(2*K.a*t-M.a/(z*z))/(2*K.a+2*M.a/(z*z*z)));
  }
  I p=M.a/sq(F+t);
  I u=Y.a;
  I H=D+K*sq(u)+M.a/(F+t)+(t-u)*p;
  I H1=2*K*u-p;
  return H.a>0&&(H1.a>=0||(4*K*H-sq(H1)).a>0);
 };
 return negative(j,1,1,hex?H:I(1))&&
      (!hex||(negative(j+5,2,1,1)&&negative(j+7,5,I(7)/6,I(7)/6)));
}
bool solve(I X,I c,int j,int depth=0){
 Cell g(X,c);I r,B;
 ++tries;
 int n=j<2?(X.a>=1.375&&X.b<=2?560:320):(j==2&&X.a<3?960:480);
 if(X.a>=5)n+=j==2&&X.a>=6?1400:320;
 if(g.frame(n,r,B)&&residual(g,r,B,j)){
  boxes++;
  return true;
 }
 if(depth>=35){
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

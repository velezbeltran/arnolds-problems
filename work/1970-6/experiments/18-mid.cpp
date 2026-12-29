// 1970-6. Companion to 18-high. Same arithmetic requirements.
#define INTERMEDIATE18
#include "18-high.cpp"

const int pos[7][16]={
 {1782871,2368846,618545,-59474,-43869,-37248,-11694,10103,51977,-14886,-19096,7797,-428,-247,1982,-618},
 {981992,1232266,232921,-170126,-151050,-76294,1802,18090,50849,-7546,-13251,667,-5383,1735,2522,-979},
 {1429432,1672709,301250,-137732,-84076,-29314,9403,6462,54198,-7683,-16706,-1446,1188,1347,2552,91},
 {2637721,3285968,717404,-225465,-243048,-200238,-109175,-32862,50738,-9996,-17271,6951,1817,-2219,-564,1302},
 {3431973,3891027,375562,-470091,-472568,-667042,-575834,-252793,57178,-15422,-22125,19139,4452,-9421,-2916,4285},
 {1190534,1480961,91738,-320336,-190121,-91766,-36711,-6620,49476,-7237,-20455,5868,-2311,-1878,661,4054},
 {1068804,1408659,263933,-189025,-220445,-130398,-34918,-5074,46491,-5069,-14594,2137,-6684,2721,2192,993}
};
const int neg[7][12]={
 {38063,34748,34612,12753,8521,2656,1120,317},
 {39899,34097,33241,12613,8247,2423,1095,229},
 {67218,33336,30525,8102,3064,-1662,-1186,-767},
 {78028,39679,32934,5324,-1005,-5096,-3070,-1517},
 {95987,45184,36109,2283,-5286,-8929,-4780,-2408},
 {48936,56968,10844,23825,-12913,7372,-8845,3889,-2375,3291,260,1396},
 {48519,53629,10482,24265,-11807,8200,-8309,3842,-2429,2864,120,1246}
};
pair<I,I> negpoly(I X,const int* c){
 I y=X.mid()/I(5)-1;
 I a[14]={},b[14]={},p[14]={};
 a[0]=1;
 for(int i=0;i<12;++i){
  for(int k=i;k>=0;--k){
   p[k]=p[k]+a[k]*c[i];
   b[k]=2*y*a[k]+(k?2*a[k-1]:I(0))-b[k];
  }
  b[i+1]=2*a[i];
  if(!i){b[0]=y;b[1]=1;}
  for(int k=0;k<=i+1;++k)swap(a[k],b[k]);
 }
 I f=0,g=0,h=(X-X.mid())/5;
 for(int k=11;k>=0;--k){
  g=f+h*g;
  f=p[k]+h*f;
 }
 return {f/100000,g/500000};
}
bool residual(Cell& g,I r,I B,int j){
 bool outer=j>=5;
 I X=g.X,w=g.w,Omega=g.O;
 I omega=I(13)/10,gamma=I(121)/100;
 auto [C,dC]=poly(X,pos[j]);
 auto [b,db]=poly(X,pos[j]+8);
 if(b.a<=0)return false;
 I D=X*((1-w)*C-dC-1)-r*sq(C);
 I G=((2*w-1)*X+1)*b+X*db+2*r*C*b-(outer?I(1):gamma);
 I J=b*(w-r*b);
 I K=g.Xv/B;
 if(!polytest(D.a,G.a,J.a,((outer?16:4)*sq(Omega)*K).a,(sq(omega)*K).a,X.a))return false;
 auto [A,dA]=negpoly(X,neg[j]);
 if(outer&&Omega.b>=omega.a&&(C.b>0||A.b>0))return false;
 I D0=X*((1-w)*A-dA-1)-r*sq(A);
 I Y=(outer?2:1)*Omega;
 I M=(j<=1?gamma:I(1))*omega*X;
 M.a=max(0.,M.a);
 double t=Y.a;
 for(int i=0;i<12;++i){
  double z=1.3+t;
  t=max(Y.a,t-(2*K.a*t-M.a/(z*z))/(2*K.a+2*M.a/(z*z*z)));
 }
 I p=M.a/sq(omega+t);
 I u=Y.a;
 I H=D0+K*sq(u)+M.a/(omega+t)+(t-u)*p;
 I H1=2*K*u-p;
 return H.a>0&&(H1.a>=0||(4*K*H-sq(H1)).a>0);
}
bool solve(I X,I c,int j,int depth=0){
 Cell g(X,c);I r,B;
 ++tries;
 if(g.frame((j<2?208:320)+(X.a>=5?320:0),r,B)&&residual(g,r,B,j)
    &&(j>=2||residual(g,r,B,j+5))){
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

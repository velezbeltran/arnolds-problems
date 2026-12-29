// Input: exactly 8115 rows from 03-rotation-signs.cpp. See proofs/01-c3.md.
// Rounding and elimination only search for candidates. Acceptance requires
// an exact positive dependence or an exactly vanishing strict inequality.
#include <stdexcept>
#include <algorithm>
#include <vector>
#include <map>
#include <cassert>
#include <numeric>
#include <iostream>
#include <cstdlib>
using namespace std;
constexpr int n=37;
int chi[n][n][n],id[n][n][n],nvar=0;
using Row=map<int,int>;
vector<Row> ge,eq;
void put(int a,int b,int c,int s,int var){
 for(int j=0;j<3;j++){
  chi[a][b][c]=s;chi[b][a][c]=-s;id[a][b][c]=id[b][a][c]=var;
  swap(a,b);swap(b,c);
 }
}
void norm(Row &x){
 int d=0;
 for(auto it=x.begin();it!=x.end();)
   if(it->second==0)it=x.erase(it);else d=gcd(d,abs((it++)->second));
 if(d>1)for(auto&p:x)p.second/=d;
}
// Reduce signs to necessary linear constraints on log absolute brackets.
// ge denotes strictly positive rows, eq denotes homogeneous equations.
void gen(){
 ge.clear();eq.clear();nvar=0;

 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   int v; if(!(cin>>v)||v< -1||v>1)throw runtime_error("invalid sign list");
   put(i,j,k,v,nvar++);
 }

 // The signs are invariant up to reorientation. Average candidate log
 // moduli over the three label permutations before selecting inequalities.
 int turn[n],sg[n];
 for(int i=0;i<n;i++){
    turn[i]=i==36?36:((i+24)%36)^((i>=12&&(i%4==1||i%4==2))?3:0);
    sg[i]=i>=12&&i<36?-1:1;
 }
 constexpr int P=3;
 map<int,int> bind;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   int x=i,y=j,z=k,l=id[i][j][k];
   for(int d=0;d<P;d++){
    l=min(l,id[x][y][z]);
    assert(chi[x][y][z]==sg[x]*sg[y]*sg[z]*chi[turn[x]][turn[y]][turn[z]]);
    x=turn[x];y=turn[y];z=turn[z];
   }
   assert(x==i&&y==j&&z==k);
   bind[id[i][j][k]]=l;
 }
 int nv=0;map<int,int>red;
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
  int l=bind[id[i][j][k]];if(!red.count(l))red[l]=nv++;
  put(i,j,k,chi[i][j][k],red[l]);
 }
 nvar=nv;
 for(int e=0;e<n;e++){if(e>=12&&e<36)continue;

  vector<int> p;
  int sign[n];
  for(int a=0;a<n;a++)if(a!=e){
    bool found=false;
    for(int b:p)if(!chi[e][a][b]){
      found=true;
      int k=0;while(k<n&&!chi[e][b][k])k++;assert(k<n);
      for(int j=0;j<n;j++)if(chi[e][b][j]&&j!=k){
        assert(chi[e][a][j]&&chi[e][a][k]);
        Row u;u[id[e][a][j]]++;u[id[e][b][j]]--;u[id[e][b][k]]++;u[id[e][a][k]]--;
        norm(u);if(u.size())eq.push_back(u);
      }
      break;
    }
    if(!found){sign[a]=p.empty()?1:chi[e][p[0]][a];p.push_back(a);}
  }
  assert(p.size()>1);
  // Projectively sort distinct directions. Only the sign tests below
  // matter, so even malformed input cannot break comparator assumptions.
  for(int i=2;i<(int)p.size();i++)for(int j=i;j>1;j--){
    int a=p[j], b=p[j-1];
    if(chi[e][a][b]*sign[a]*sign[b]<=0)break;
    swap(p[j],p[j-1]);
  }
  int l=p.size();
  for(int i=0;i<l;i++)for(int j=i+2;j<l;j++){
    if(i==0&&j==l-1)continue;
    int a=p[i],b=p[(i+1)%l],c=p[j],d=p[(j+1)%l];
    assert(chi[e][a][c]&&chi[e][b][d]);
    assert(chi[e][a][c]*chi[e][b][d]==chi[e][a][d]*chi[e][b][c]);
    assert(chi[e][a][c]*chi[e][b][d]==chi[e][a][b]*chi[e][c][d]);
    Row u;u[id[e][a][c]]++;u[id[e][b][d]]++;u[id[e][a][d]]--;u[id[e][b][c]]--;
    norm(u);ge.push_back(u);
  }
 }
}
#include <cmath>
// Try to repair a tentative positive dependence by solving for pivot
// variables over the integers. Recheck from scratch regardless of repair.
bool verify(vector<double> w,double cutoff){
 int M=ge.size();
 for(double q:w)if(!isfinite(q)||abs(q)>1e6)return false;
 // Indexed buckets favor short pivot rows. Lists of rows per column
 // are lazy. Check the presence of each coefficient before use.
 using RV=vector<pair<int,int>>;
 vector<RV> U(M);vector<vector<int>> cols(nvar);
 vector<int> counts(nvar);
 vector<pair<int,RV>> st;
 vector<vector<int>> Q(1024);
 int start=1024;vector<int> keys(M,-1);
 auto ins=[&](int i){
   int key=U[i].empty()?-1:min(1023,8*(int)U[i].size()+max(0,7-int(100*w[i])));
   if(key>=0&&keys[i]!=key){Q[key].push_back(i);start=min(start,key);}
   keys[i]=key;
 };
 for(int i=0;i<M;i++)if(w[i]>cutoff){
    for(auto t:ge[i]){U[i].push_back(t);cols[t.first].push_back(i);counts[t.first]++;} ins(i);
 }else w[i]=0;
 vector<int>T(nvar);
 while(start<1024){
    if(Q[start].empty()){start++;continue;}
    int i=Q[start].back();Q[start].pop_back();
    if(keys[i]!=start)continue;
    keys[i]=-1;
    auto&r=U[i];int j=-1;
    for(auto [k,v]:r)if(abs(v)==1&&(j<0||counts[k]<counts[j]))j=k;
    if(j<0)continue;
    for(auto [k,v]:r){T[k]=v;counts[k]--;}
    RV vs;
    for(int k:cols[j])if(k!=i){
      auto &u=U[k];int f=0;for(auto t:u)if(t.first==j){f=-t.second*T[j];break;}
      if(!f)continue;
      vs.push_back({k,f});
      for(auto [a,b]:r){
       int l=0;while(l<u.size()&&u[l].first!=a)l++;
       if(l==u.size()){cols[a].push_back(k);u.push_back({a,0});counts[a]++;}
       long long z=u[l].second+1LL*f*b;
       if(abs(z)>1000000)return false;
       if(z)u[l].second=z;
       else{u[l]=u.back();u.pop_back();counts[a]--;}
      }
      ins(k);
    }
    r.clear();st.emplace_back(i,std::move(vs));
 }

 // Reconstruct integer pivot weights, then check every column.
 vector<long long> z(M);
 for(int i=0;i<M;i++){if(!isfinite(w[i])||w[i]<0||w[i]>1e6)return false;z[i]=llround(w[i]*1.e10);}
 reverse(st.begin(),st.end());
 int total=0;
 for(auto &p:st){
    __int128 s=0;for(auto u:p.second)s+=(__int128)u.second*z[u.first];
    if(s<0||s>1000000000000000LL)return false;
    z[p.first]=s;
 }
 vector<__int128> chk(nvar);
 for(int i=0;i<M;i++)if(z[i]){
   assert(z[i]>0&&z[i]<=10000000000000000LL);
   total++;for(auto p:ge[i])chk[p.first]+=(__int128)z[i]*p.second;
 }
 int rem=nvar-count(chk.begin(),chk.end(),0LL);

 if(!rem&&total)cout<<"Support "<<total<<", ";
 return !rem&&total;
}


// Project approximately onto the null space on a candidate support.
bool improve(vector<double> w,int step=0){
 vector<double> r(nvar),d(nvar),s(nvar),a(ge.size());
 vector<int> ids;
 for(int i=0;i<(int)w.size();i++)if(w[i]>(step?1e-6:0.00004)){
  ids.push_back(i);
  for(auto q:ge[i])r[q.first]+=q.second*w[i];
 }else w[i]=0;
 d=r;
 vector<int> P,I,A;
 for(int i:ids){P.push_back(I.size());for(auto p:ge[i]){I.push_back(p.first);A.push_back(p.second);}}
 P.push_back(I.size());
 for(int it=0;it<1200;it++){
  double yy=0,rr=0;
  fill(s.begin(),s.end(),0);
  for(int l=0;l<(int)ids.size();l++){
    int i=ids[l];double t=0;
    for(int j=P[l];j<P[l+1];j++)t+=A[j]*d[I[j]];
    a[i]=t;yy+=t*t;
    for(int j=P[l];j<P[l+1];j++)s[I[j]]+=A[j]*t;
  }
  for(double t:r)rr+=t*t;
  if(rr<1e-15||yy<1e-30)break;
  double g=rr/yy;
  for(int i:ids)w[i]-=g*a[i];
  double r1=0;
  for(int i=0;i<nvar;i++){r[i]-=g*s[i];r1+=r[i]*r[i];}
  for(int i=0;i<nvar;i++)d[i]=r[i]+d[i]*r1/rr;
 }

 if(verify(w,.00000001))return true;
 if(step<2)return improve(w,step+1);
 return false;
}


// Accelerated descent for sum(max(0,1-row*y)^2) to guess multipliers.
bool opt(){
 vector<double> x(nvar),y(nvar),grad(nvar),weights(ge.size());
 vector<int>I,V,P;

 for(auto &r:ge){
  P.push_back(I.size());

  for(auto q:r){I.push_back(q.first);V.push_back(q.second);}

 }
 P.push_back(I.size());
 double eta=1.;vector<double>S(nvar);for(auto&r:ge){double z=0;for(auto p:r)z+=abs(p.second);for(auto p:r)S[p.first]+=abs(p.second)*z;}
 for(int it=1;it<=25600;it++){
   double loss=0;
   fill(grad.begin(),grad.end(),0.);
   for(int i=0;i<(int)ge.size();i++){
      double v=1;
      for(int j=P[i];j<P[i+1];j++)v-=V[j]*y[I[j]];
      weights[i]=max(0.,v);
      if(v<=0)continue;
      loss+=v*v;
      for(int j=P[i];j<P[i+1];j++)grad[I[j]]+=V[j]*v;
   }

   if(it%800==0&&((it/800)&(it/800-1))==0){if(improve(weights))return true;
   }
   if(loss<=.1)break;
   if(loss>1e9){eta*=.25;fill(x.begin(),x.end(),0.);fill(y.begin(),y.end(),0.);continue;}
   for(int k=0;k<nvar;k++){
      double t=y[k]+eta*grad[k]/max(1.,S[k]);
      y[k]=t+(t-x[k])*(it-1)/(it+3);x[k]=t;
   }
 }
 return false;
}
// Eliminate equations using positive scaling of the strict inequalities.
// Omit rows with a variable occurring in only one sign in the whole set.
bool reduce(){
 vector<Row> basis(nvar);
 auto rem=[&](Row&r){
  while(true){
   int c=-1;
   for(auto p:r)if(!basis[p.first].empty()){c=p.first;break;}
   if(c<0)break;
   int a=r[c],b=basis[c][c];
   assert(abs(a)<20000&&abs(b)<20000);
   for(auto p:r)assert(abs(p.second)<20000);
   for(auto p:basis[c])assert(abs(p.second)<20000);
   for(auto&p:r)p.second*=abs(b);
   for(auto p:basis[c])r[p.first]-=p.second*a*(b>0?1:-1);
   norm(r);
  }
 };
 for(auto x:eq){rem(x);if(!x.empty())basis[x.begin()->first]=x;}
 vector<Row> left;
 for(auto&x:ge){rem(x);}
 for(int it=0;it<100;it++){
    sort(ge.begin(),ge.end());ge.erase(unique(ge.begin(),ge.end()),ge.end());
    if(!ge.empty()&&ge[0].empty()){return true;}
    vector<int>P(nvar),M(nvar);
    for(auto&r:ge)for(auto p:r)if(p.second>0)P[p.first]++;else M[p.first]++;
    left.clear();
    for(auto&r:ge){bool ok=true;for(auto p:r)if(P[p.first]*M[p.first]==0)ok=false;if(ok)left.push_back(r);}
    if(left.size()!=ge.size()){ge.swap(left);continue;}
    return opt();
 }
 return false;
}
int main(){
#ifdef NDEBUG
#error Assertions must be enabled.
#endif
 for(int t=0;t<8115;t++){
  gen();
  if(!reduce()){
   cerr<<"No certificate at zero-based row "<<t<<endl;
   return 1;
  }
  cout<<"Test "<<t+1<<endl;
 }
 cin>>ws;
 if(!cin.eof())return 1;
 cout<<"Certified 8115"<<endl;
}

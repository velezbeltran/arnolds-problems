// Pipe the output of 03-chirotopes.py to this program compiled in C++17.
// See proofs/01-nine.md.  Only reduce() and verify() accept contradictions.
// Search using doubles may fail, but acceptance checks an integer identity.
#include <stdexcept>
#include <algorithm>
#include <vector>
#include <map>
#include <set>
#include <cassert>
#include <numeric>
#include <iostream>
#include <cstdlib>
using namespace std;
constexpr int n=33;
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
 for(int e=0;e<n;e++){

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
#include <queue>
// Try to repair a tentative positive dependence by solving for pivot
// variables over the integers. Recheck from scratch regardless of repair.
bool verify(vector<double> w,double cutoff){
 int M=ge.size();
 vector<Row> U=ge;
 vector<set<int>> cols(nvar);
 vector<pair<int,Row>> st;
 priority_queue<pair<double,int>> Q;
 auto insert=[&](int i){
   auto &r=U[i];if(r.empty())return;
   Q.push({-double(r.size())+min(.95,w[i]*.5),i});
   for(auto p:r)cols[p.first].insert(i);
 };
 for(int i=0;i<M;i++)if(w[i]>cutoff)insert(i);else w[i]=0;

 while(!Q.empty()){
   auto [key,i]=Q.top();Q.pop();auto&r=U[i];
   if(r.empty()||-double(r.size())+min(.95,w[i]*.5)!=key)continue;
   int j=-1;
   for(auto p:r)if(abs(p.second)==1&&(j<0||cols[p.first].size()<cols[j].size()))j=p.first;
   if(j<0)continue;
   for(auto p:r)cols[p.first].erase(i);
   Row v;
   while(!cols[j].empty()){
     int k=*cols[j].begin();
     int fac=-U[k][j]*r[j];
     v[k]=fac;
     for(auto p:U[k])cols[p.first].erase(k);
     for(auto p:r){
       long long z=U[k][p.first]+1LL*fac*p.second;
       if(abs(z)>1000000)return false;
       if(!z)U[k].erase(p.first);else U[k][p.first]=z;
     }
     insert(k);
   }
   r.clear(); st.push_back({i,v});
 }
 vector<long long> z(M);
 for(int i=0;i<M;i++){if(!isfinite(w[i])||w[i]<0||w[i]>1e6)return false;z[i]=llround(w[i]*1.e9);}
 reverse(st.begin(),st.end());
 int total=0;
 for(auto &p:st){
    __int128 s=0;for(auto u:p.second)s+=(__int128)u.second*z[u.first];
    if(s<0||s>1000000000000000LL)return false;
    z[p.first]=s;
 }
 vector<__int128> chk(nvar);
 for(int i=0;i<M;i++)if(z[i]){
   total++;for(auto p:ge[i])chk[p.first]+=(__int128)z[i]*p.second;
 }
 int rem=nvar-count(chk.begin(),chk.end(),0LL);

 if(!rem&&total)cout<<"Support "<<total<<", ";
 return !rem&&total;
}


// Project approximately onto the null space on a candidate support.
bool improve(vector<double> w){
 vector<double> r(nvar),d(nvar),s(nvar),a(ge.size());
 vector<int> ids;
 for(int i=0;i<(int)w.size();i++)if(w[i]>0.00005){
  ids.push_back(i);
  for(auto q:ge[i])r[q.first]+=q.second*w[i];
 }else w[i]=0;
 d=r;
 for(int it=0;it<6000;it++){
  double yy=0,rr=0;
  fill(s.begin(),s.end(),0);
  for(int i:ids){
   double t=0;
   for(auto q:ge[i])t+=q.second*d[q.first];
   a[i]=t;yy+=t*t;for(auto q:ge[i])s[q.first]+=t*q.second;
  }
  for(double t:r)rr+=t*t;
  if(rr<1e-22||yy<1e-30)break;
  double g=rr/yy;
  for(int i:ids)w[i]-=g*a[i];
  double r1=0;
  for(int i=0;i<nvar;i++){r[i]-=g*s[i];r1+=r[i]*r[i];}
  for(int i=0;i<nvar;i++)d[i]=r[i]+d[i]*r1/rr;
 }

 return verify(w,.00000001);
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
 for(int it=1;it<=140001;it++){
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

   if(it%5000==0){if(improve(weights))return true;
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
 int cases=0;
 for(;cases<25;){
  gen();
  if(!reduce()){cerr<<"No certificate at "<<cases<<endl;return 1;}
  cout<<"Certified "<<++cases<<endl;
 }
 cin>>ws;
 return cin.eof()?0:1;
}

// Enumerate the mirrored sweep candidates, then check strict Pluecker
// inequalities with nonzero nonnegative integer dependence certificates.
// See attempts/05-mirror.md. Requires C++17, __int128 and active assertions.
#ifdef NDEBUG
#error This check requires assertions.
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <vector>
using namespace std;

namespace sweep {
int L[32],R[32],w[32],q[32],z[32];
using Word = array<int,86>;
Word path;
vector<Word> words;
long long visits;

// Remaining left/right crossings for an even/odd slot pair.
bool viable(int a,int b) {
    if(!L[a]&&!R[a]) return !L[b]&&!R[b];
    if(!L[b]&&!R[b]) return false;
    if(!R[a]&&(L[a]&1)) return false;
    if(!L[b]&&(R[b]&1)) return false;
    if(!L[a]&&!(R[a]&1)) return false;
    if(!R[b]&&!(L[b]&1)) return false;
    return (L[a]>=2&&L[b])||(R[a]&&R[b]>=2);
}
void dfs(int low,int depth) {
    ++visits;
    if(depth==86) {
        if(equal(w,w+16,q)) words.push_back(path);
        return;
    }
    for(int i=low;i<16;i+=2) {
        int a=w[i-1], b=w[i], c=i==15?31-b:w[i+1], d=i==15?31-a:w[i+2];
        if(z[b]<z[c]||z[a]<z[c]||z[b]<z[d]) continue;
        if((z[b]^z[c])==1) continue;
        if((z[a]^z[c])==1&&z[c]!=i-1) continue;
        if((z[b]^z[d])==1&&z[d]!=i+1) continue;
        auto update=[&](int s) {
            R[b]+=2*s; L[c]+=2*s; R[a]+=s; L[d]+=s;
            if(i!=15) { L[31-b]+=2*s; R[31-c]+=2*s; L[31-a]+=s; R[31-d]+=s; }
        };
        update(-1);
        if(viable(c,a)&&viable(d,b)) {
            w[i-1]=c; w[i]=a; w[i+1]=d; w[i+2]=b;
            path[depth]=i;
            dfs(max(1,i-2),depth+1);
            w[i-1]=a; w[i]=b; w[i+1]=c; w[i+2]=d;
        }
        update(1);
    }
}
void generate() {
    for(int mask: {43,45,53,85}) {
        for(int i=0;i<32;i++) { q[i]=31-i; w[i]=i^1; }
        swap(q[15],q[16]);
        for(int j=0;j<7;j++) if(mask>>j&1) {
            int i=2*j+1;
            swap(q[i],q[i+1]); swap(q[30-i],q[31-i]);
        }
        for(int i=0;i<32;i++) { z[q[i]]=i; L[i]=R[i]=0; }
        for(int i=0;i<32;i++) for(int j=i+1;j<32;j++)
            if(z[w[i]]>z[w[j]]) { L[w[j]]++; R[w[i]]++; }
        visits=0;
        auto before=words.size();
        dfs(1,0);
        cout<<"mask "<<mask<<", visits "<<visits<<", words "<<words.size()-before<<endl;
        assert(mask==85||words.empty());
    }
    assert(words.size()==3220);
}
}

constexpr int I=32,n=33;
int chi[n][n][n],id[n][n][n],nvar;
struct Rule {int a,b,c,d;};
vector<Rule> rules;
using Row=map<int,int>;
vector<Row> ge;
void put(int a,int b,int c,int s,int var) {
    for(int j=0;j<3;j++) {
        chi[a][b][c]=s; chi[b][a][c]=-s; id[a][b][c]=id[b][a][c]=var;
        swap(a,b); swap(b,c);
    }
}
void generate_rules(const sweep::Word &word) {
    rules.clear(); ge.clear(); nvar=0;
    int o[32][32]={},p[32],g[32],time=0;
    iota(p,p+32,0);
    auto cross=[&](int i) {
        assert(p[i]<p[i+1]);
        o[p[i]][p[i+1]]=++time; swap(p[i],p[i+1]);
    };
    for(int i=0;i<32;i+=2) cross(i);
    for(int i:word) {
        cross(i); cross(i-1); cross(i+1);
        if(i!=15) { i=30-i; cross(i); cross(i-1); cross(i+1); }
    }
    assert(time==487&&equal(p,p+32,sweep::q));
    g[0]=0;
    for(int i=1;i<32;i++) g[i]=g[i-1]+(o[i-1][i]!=0);
    for(int i=0;i<32;i++) assert(g[i]+g[31-i]==22);

    // For a parallel pair a,b use representative vectors with
    // b-a equal to the infinity vector up to sign.
    map<array<int,3>,int> codes;
    auto code=[&](int a,int b,int c) {
        array<int,3> key{a,b,c}, reflected{31-c,31-b,31-a};
        if(c==I||g[a]==g[b]||g[b]==g[c]) {
            int x=g[a],y=c==I?g[b]:g[c];
            key={x,y,I}; reflected={22-y,22-x,I};
        }
        return codes.emplace(min(key,reflected),codes.size()).first->second;
    };
    for(int a=0;a<32;a++) for(int b=a+1;b<32;b++) {
        for(int c=b+1;c<32;c++) {
            assert(o[a][c]);
            int s=(o[a][b]&&o[a][b]<o[a][c])?1:-1;
            put(a,b,c,s,code(a,b,c));
        }
        put(a,b,I,g[a]<g[b]?1:0,code(a,b,I));
    }
    nvar=codes.size();
    for(int e=0;e<n;e++) {
        if(e>=16&&e!=I) continue;
        vector<int> order;
        int sign[n];
        for(int a=0;a<n;a++) if(a!=e) {
            bool duplicate=false;
            for(int b:order) if(!chi[e][a][b]) duplicate=true;
            if(!duplicate) {
                sign[a]=order.empty()?1:chi[e][order.front()][a];
                order.push_back(a);
            }
        }
        auto precedes=[&](int a,int b) { return chi[e][a][b]*sign[a]*sign[b]>0; };
        // Insertion avoids relying on the comparator to certify an order.
        int l=order.size();
        for(int i=2;i<l;i++)
            for(int j=i;j>1&&precedes(order[j],order[j-1]);j--)
                swap(order[j],order[j-1]);
        for(int i=0;i<l;i++) for(int j=i+2;j<l;j++) {
            if(i==0&&j==l-1) continue;
            int a=order[i],b=order[(i+1)%l],c=order[j],d=order[(j+1)%l];
            auto check=[](int e,int a,int b,int c,int d) {
                int s=chi[e][a][c]*chi[e][b][d];
                assert(s&&s==chi[e][a][d]*chi[e][b][c]&&s==chi[e][a][b]*chi[e][c][d]);
                return Rule{id[e][a][c],id[e][b][d],id[e][a][d],id[e][b][c]};
            };
            auto rev=[](int x) { return x==I?I:31-x; };
            Rule r=check(e,a,b,c,d),t=check(rev(e),rev(a),rev(b),rev(c),rev(d));
            assert(r.a==t.a&&r.b==t.b&&r.c==t.c&&r.d==t.d);
            rules.push_back(r);
            Row u;
            u[r.a]++; u[r.b]++; u[r.c]--; u[r.d]--;
            for(auto it=u.begin();it!=u.end();)
                if(!it->second) it=u.erase(it); else ++it;
            ge.push_back(u);
        }
    }
}

// Seek a sparse integral dependence by elimination and back substitution.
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
 for(int i=0;i<M;i++){if(!(w[i]>=0&&w[i]<1000))return false;z[i]=llround(w[i]*1.e9);}
 reverse(st.begin(),st.end());
 int total=0;
 for(auto &p:st){
    __int128 s=0;for(auto u:p.second)s+=(__int128)u.second*z[u.first]; if(s<0||s>10000000000000LL)return false;

    z[p.first]=s;
 }
 // Only the following exact test accepts a word. Each coefficient
 // gets at most 4*M contributions bounded by 10^13 in magnitude.
 assert(M<10000);
 vector<long long> chk(nvar);
 for(int i=0;i<M;i++)if(z[i]){
   assert(z[i]>0&&z[i]<=10000000000000LL);
   total++;
   auto [a,b,c,d]=rules[i];
   chk[a]+=z[i];chk[b]+=z[i];chk[c]-=z[i];chk[d]-=z[i];
 }
 int rem=nvar-count(chk.begin(),chk.end(),0LL);

 return !rem&&total;
}
// Refine an approximate certificate on a proposed support.
bool refit(vector<double> w){
 int m=w.size();
 vector<double> b(nvar),p(nvar),r(nvar),ap(nvar),sol(nvar);
 vector<int> live;
 for(int j=0;j<m;j++)if(w[j]>1.e-4)live.push_back(j);else w[j]=0;
 auto dot=[](auto &u,auto&v){return inner_product(u.begin(),u.end(),v.begin(),0.);};
 for(int round=0;round<12;round++){
   fill(r.begin(),r.end(),0.);
   for(int j:live){auto [a,b,c,d]=rules[j];r[a]+=w[j];r[b]+=w[j];r[c]-=w[j];r[d]-=w[j];}
   fill(sol.begin(),sol.end(),0.);p=r;
   double norm=dot(r,r);
   for(int it=1;it<=400&&norm>1e-20;it++){
     fill(ap.begin(),ap.end(),0.);
     for(int j:live){auto [a,b,c,d]=rules[j];double t=p[a]+p[b]-p[c]-p[d];
       ap[a]+=t;ap[b]+=t;ap[c]-=t;ap[d]-=t;
     }
     double a=norm/dot(p,ap);
     for(int k=0;k<nvar;k++){sol[k]+=a*p[k];r[k]-=a*ap[k];}
     double e=dot(r,r),beta=e/norm;
     for(int k=0;k<nvar;k++)p[k]=r[k]+beta*p[k];
     norm=e;
   }
   int rem=0;
   for(int j:live){
     auto [a,b,c,d]=rules[j];w[j]-=sol[a]+sol[b]-sol[c]-sol[d];
     if(w[j]>1.e-6)live[rem++]=j;else w[j]=0;
   }
   if(rem==int(live.size())) break;
   live.resize(rem);
 }
 return verify(w,1.e-6);
}

// Accelerated gradient on the squared hinge loss.
bool opt(int lim){
 while(1){
 vector<int> P(nvar),M(nvar);
 for(auto [a,b,c,d]:rules){P[a]++;P[b]++;M[c]++;M[d]++;}
 int j=0;
 for(int i=0;i<int(rules.size());i++){
   auto [a,b,c,d]=rules[i];if(!M[a]||!M[b]||!P[c]||!P[d])continue;
   rules[j]=rules[i];ge[j]=ge[i];j++;
 }
 if(j==int(rules.size())) break;
 rules.resize(j);ge.resize(j);
 }
 vector<double> x(nvar),y(nvar),grad(nvar),weights(ge.size()),S(nvar);
 for(auto [a,b,c,d]:rules){S[a]+=4;S[b]+=4;S[c]+=4;S[d]+=4;}
 for(auto&s:S)s=1/max(1.,s);
 for(int it=1;it<=lim;it++){
   double loss=0;int i=0;
   fill(grad.begin(),grad.end(),0.);
   for(auto [a,b,c,d]:rules){
      double v=1-y[a]-y[b]+y[c]+y[d];
      v=max(0.,v);weights[i++]=v;

      loss+=v*v;
      grad[a]+=v;grad[b]+=v;grad[c]-=v;grad[d]-=v;
   }
   if(it==lim){
      return refit(weights);
   }
   if(loss<.1)return false;
   int sub=it-1;
   double momentum=double(sub)/(sub+4);
   for(int k=0;k<nvar;k++){
      double t=y[k]+grad[k]*S[k];
      y[k]=t+(t-x[k])*momentum;x[k]=t;
   }
 }
 return 0;
}

int main() {
    sweep::generate();
    int index=0,bad=0;
    for(auto &word:sweep::words) {
        generate_rules(word);
        ++index;
        if(!opt(700)&&!opt(3000)&&!opt(8000)) {
            cout<<"unchecked "<<index<<endl;
            ++bad;
        }
        if(index%100==0) cout<<"tested "<<index<<endl;
    }
    cout<<"verified "<<index-bad<<" of "<<index<<endl;
    return bad?1:0;
}

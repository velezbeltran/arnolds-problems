// Reproduce the bounded-memory run on 27-wire perfect diagrams.
// c++ -std=c++17 -O3 02-grid27.cpp -o grid27
// zstdcat 27.uniq-p.txt.zst | ./grid27
// See ../attempts/02-grid.md for the direct uncached checker.
#ifdef NDEBUG
#error Verification requires assertions
#endif
#include <algorithm>
#include <cassert>
#include <cmath>
#include <iostream>
#include <numeric>
#include <set>
#include <sstream>
#include <string>
using namespace std;

constexpr int N=28, MAXROWS=N*N;
int n,m,chi[N][N][N],a[N];
int rows[MAXROWS][N],scale[MAXROWS];
double tab[MAXROWS+1][N];
long long minimum_radius=1000000;

void record(int i,int j,int k,int s){
    chi[i][j][k]=chi[j][k][i]=chi[k][i][j]=s;
    chi[j][i][k]=chi[i][k][j]=chi[k][j][i]=-s;
}

void parse(istringstream& stream){
    int wire[N];
    iota(wire,wire+n,0);
    for(int i=0;i<n-2;i++)
        for(int j=i+1;j<n-1;j++)record(i,j,n-1,-1);
    int gap;
    while(stream>>gap){
        assert(0<=gap && gap<n-2);
        int i=wire[gap],j=wire[gap+1];
        assert(i<j);
        for(int k=0;k<n-1;k++)
            if(wire[k]>j)record(i,j,wire[k],k>gap?1:-1);
        swap(wire[gap],wire[gap+1]);
    }
    for(int i=0;i<n-1;i++)assert(wire[i]==n-2-i);
}


// For fixed H the different reference lines W rotate the same order.
// Each half-list starts with W and is duplicated to permit wraparound.
int circle[N][2*N],where[N][N];
void index_chart(){
 for(int H=0;H<n;H++){
   int W=H==0?1:0;
   int *s=circle[H];s[0]=W;
   auto e=[&](int i){return chi[i][H][W];};
   int t=1;for(int i=0;i<n;i++)if(i!=W&&i!=H)s[t++]=i;
   sort(s+1,s+t,[&](int i,int j){return chi[i][j][H]*e(i)*e(j)>0;});
   for(int i=0;i<t;i++){
      where[H][s[i]]=i;
      s[i+t]=s[i];
   }
 }
}
struct Term{int x,y,z,sgn;};
struct Proof{
 Term triples[N];
 int rank[N],numTriples,numUsed;
};
Term current[MAXROWS];
constexpr int C=128;
Proof cache[N][N][C];int ncache[N][N],pcache[N][N];
long long tested,used;
int matrix(int H,int W){

    int *ids=circle[H]+where[H][W]+1;
    int *order=circle[W]+where[W][H]+1;
    int rank[N],irank[N];
    auto e=[&](int i){return chi[i][H][W];};
    for(int i=0;i<m;i++)irank[order[i]]=i;
    for(int i=0;i<m;i++)rank[i]=irank[ids[i]];
    // A positive certificate only involves active triples. If their signs
    // and their labels in decreasing slope order match, the same weights
    // give the same separation on the active gaps (possibly subdivided).
    // Indices in the cache are intercept positions, independent of labels.
    for(int k=0;k<ncache[H][W];k++){
       Proof& p=cache[H][W][k];
       int j=1;
       while(j<p.numUsed&&rank[p.rank[j-1]]<rank[p.rank[j]])j++;
       if(j<p.numUsed)continue;
       j=0;
       for(;j<p.numTriples;j++){
           auto [x,y,z,sgn]=p.triples[j];
           int u=ids[x],v=ids[y],w=ids[z];
           if(-chi[u][v][w]*e(u)*e(v)*e(w)!=sgn)break;
       }
       if(j==p.numTriples){
         used++;
         if(k)swap(p,cache[H][W][k-1]);
         return -1;
       }
    }
    for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){
       assert(chi[ids[i]][ids[j]][H]*e(ids[i])*e(ids[j])>0);
       assert(chi[order[i]][order[j]][W]*e(order[i])*e(order[j])>0);
    }
    // Retain only triples with two consecutive crossings on some line.
    bool chosen[N][N][N]={};
    for(int i=0;i<m;i++){
        int idx[N],u=ids[i],z=0;
        for(int j=0;j<m;j++)if(j!=i)idx[z++]=j;
        sort(idx,idx+z,[&](int j,int k){
            int v=ids[j],w=ids[k];
            return chi[u][v][w]*chi[u][v][W]*chi[u][w][W]>0;
        });
        for(int t=0;t<z-1;t++){
            int key[3]={i,idx[t],idx[t+1]};
            sort(key,key+3);
            chosen[key[0]][key[1]][key[2]]=true;
        }
    }
    int r=0;
    for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++){
        if(!chosen[i][j][k])continue;
        int u=ids[i],v=ids[j],w=ids[k];
        int s=-chi[u][v][w]*e(u)*e(v)*e(w);
        current[r]={i,j,k,s};
        int dx[N]={},acc=0;
        dx[rank[i]]=(a[j]-a[k])*s;
        dx[rank[j]]=(a[k]-a[i])*s;
        dx[rank[k]]=(a[i]-a[j])*s;
        scale[r]=a[k]-a[i];
        assert(scale[r]>0);
        for(int l=0;l<m-1;l++){
            acc+=dx[l];
            assert(abs(acc)<17000000);
            rows[r][l]=acc;
        }
        r++;
    }
    return r;
}

bool check(int r,unsigned seed,int H,int W){
    // Floating simplex proposes a sparse combination. All arithmetic
    // determining whether the combination is accepted is integral.
    int d=m-1,basis[MAXROWS],cols[N];
    for(int i=0;i<r;i++){
        for(int j=0;j<d;j++)tab[i][j]=double(rows[i][j])/scale[i];
        seed=1664525u*seed+1013904223u;
        tab[i][d]=1.+(seed%65536)/262144.;
        basis[i]=i+d;
    }
    fill(tab[r],tab[r]+d,-1.);
    tab[r][d]=0.;
    iota(cols,cols+d,0);
    for(int step=0;step<300;step++){
        int j=-1;
        for(int l=0;l<d;l++)
            if(tab[r][l]<-1e-9 && (j<0||cols[l]<cols[j]))j=l;
        if(j<0)break;
        int i=-1;
        for(int k=0;k<r;k++)if(tab[k][j]>1e-9)
            if(i<0||tab[k][d]/tab[k][j]<tab[i][d]/tab[i][j])i=k;
        if(i<0)return false;
        swap(basis[i],cols[j]);
        double pivot=tab[i][j];
        tab[i][j]=1;
        for(int l=0;l<=d;l++)tab[i][l]/=pivot;
        for(int k=0;k<=r;k++)if(k!=i&&tab[k][j]!=0){
            double factor=tab[k][j];
            tab[k][j]=0;
            for(int l=0;l<=d;l++)tab[k][l]-=factor*tab[i][l];
        }
    }
    Proof p={};bool active[N]={};
    long long mass=0,total[N]={};
    for(int j=0;j<d;j++)if(cols[j]>=d && tab[r][j]>0){
        int i=cols[j]-d;
        double proposed=1e11*tab[r][j]/scale[i];
        if(!(proposed>=0&&proposed<=1e9))return false;
        long long weight=llround(proposed);
        if(weight>0){
           auto [x,y,z,sgn]=current[i];
           active[x]=active[y]=active[z]=true;
           p.triples[p.numTriples++]=current[i];
        }
        mass+=weight;
        for(int l=0;l<d;l++)total[l]+=weight*rows[i][l];
    }
    // At most 25 terms, each bounded by 10^9 times 17*10^6.
    if(!mass)return false;
    long long radius=*min_element(total,total+d)/(2*mass);
    if(radius<11)return false;
    int *ids=circle[H]+where[H][W]+1;
    int *order=circle[W]+where[W][H]+1;
    for(int j=0;j<m;j++){
       int t=find(ids,ids+m,order[j])-ids;
       if(active[t])p.rank[p.numUsed++]=t;
    }
    int t=pcache[H][W]++%C;
    ncache[H][W]=min(C,ncache[H][W]+1);
    cache[H][W][t]=p;
    minimum_radius=min(minimum_radius,radius);
    return true;
}

int main(){
    const int grid26[]={121422,246478,379250,524840,690250,885923,1128767,1448750,1905341,2636783,4057159,8235741};
    string line,id,other,sep;
    set<string> seen;
    while(getline(cin,line)){
        if(line.empty())continue;
        istringstream stream(line);
        stream>>id>>other>>sep;
        assert(sep==")" && seen.insert(id).second);
        if(!n)n=stoi(id.substr(1))+1;
        assert(n==28 && n==stoi(id.substr(1))+1);
        m=n-2;
        parse(stream);index_chart(); if(seen.size()%2000==0)cerr<<seen.size()<<" "<<minimum_radius<<" "<<used<<endl;
        for(int i=0;i<m/2-1;i++){
            a[m/2+1+i]=grid26[i];
            a[m/2-2-i]=-a[m/2+1+i];
        }
        for(int H=0;H<n;H++)for(int W=0;W<n;W++)if(W!=H){
            int r=matrix(H,W);
            tested++;if(r==-1)continue;
            bool pass=false;
            for(unsigned seed=1;seed<=5&&!pass;seed++)pass=check(r,seed,H,W);
            if(!pass){cerr<<"no certificate "<<id<<" "<<H<<" "<<W<<endl;return 1;}
        }
    }
    cerr<<tested<<" "<<used<<endl;
    assert(n==28 && seen.size()==56646);
    cout<<n<<" "<<seen.size()<<" "<<seen.size()*n*(n-1)<<" "<<minimum_radius<<"\n";
}

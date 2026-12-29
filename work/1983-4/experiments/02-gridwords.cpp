// Optional extension of 02-grid.py to published wiring diagrams.
// c++ -std=c++17 -O3 02-gridwords.cpp -o gridwords
// ./gridwords < 21.uniq-p.txt ; ./gridwords < 23.uniq-p.txt ; ./gridwords < 25-b5.skip5.uniq-p.txt
// zstdcat 27.uniq-p.txt.zst | ./gridwords
// Add --sample to check only the rows supplied, omitting the count check.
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
int rows[MAXROWS][N],scale[MAXROWS],r1[MAXROWS][N],r2[MAXROWS][N];
double tab[MAXROWS+1][N];
long long minimum_radius=1000000, box_radius=1000000;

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

int matrix(int H,int W){
    int ids[N],order[N],rank[N],size=0;
    for(int i=0;i<n;i++)if(i!=H && i!=W)ids[size++]=i;
    auto e=[&](int i){return chi[i][H][W];};
    auto earlier=[&](int i,int j){return chi[i][j][H]*e(i)*e(j)>0;};
    sort(ids,ids+m,earlier);
    iota(order,order+m,0);
    auto higher=[&](int i,int j){
        return chi[ids[i]][ids[j]][W]*e(ids[i])*e(ids[j])>0;
    };
    sort(order,order+m,higher);
    for(int i=0;i<m;i++){
        rank[order[i]]=i;
        for(int j=i+1;j<m;j++){
            assert(earlier(ids[i],ids[j]));
            assert(higher(order[i],order[j]));
        }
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
        int dx[N]={},acc=0;
        // Row derivatives in the two varying central intercepts.
        for(int l=0;l<2;l++){
            int b[N]={};
            b[m/2+l-1]=1;
            int dy[N]={},auc=0;
            dy[rank[i]]=(b[j]-b[k])*s;
            dy[rank[j]]=(b[k]-b[i])*s;
            dy[rank[k]]=(b[i]-b[j])*s;
            for(int t=0;t<m-1;t++){
                auc+=dy[t];
                (l?r2:r1)[r][t]=auc;
            }
        }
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

bool check(int r,unsigned seed,int x,int y,int z,int w,bool box){
    // Floating simplex proposes a sparse combination. All arithmetic
    // determining whether the combination is accepted is integral.
    int d=m-1,basis[MAXROWS],cols[N];
    for(int i=0;i<r;i++){
        for(int j=0;j<d;j++)tab[i][j]=(double(rows[i][j])+r1[i][j]*(x+y)*.5+r2[i][j]*(z+w)*.5)/scale[i];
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
    long long mass=0,total[N]={},u[N]={},v[N]={};
    for(int j=0;j<d;j++)if(cols[j]>=d && tab[r][j]>0){
        int i=cols[j]-d;
        double proposed=1e11*tab[r][j]/scale[i];
        if(!(proposed>=0&&proposed<=1e9))return false;
        long long weight=llround(proposed);
        mass+=weight;
        for(int l=0;l<d;l++){
            total[l]+=weight*rows[i][l];
            u[l]+=weight*r1[i][l];
            v[l]+=weight*r2[i][l];
        }
    }
    // At most 25 terms, each bounded by 10^9 times 17*10^6
    // including the affine correction. Take the exact componentwise
    // minimum on [x,y] times [z,w].
    if(!mass)return false;
    for(int l=0;l<d;l++) total[l]+=min(u[l]*x,u[l]*y)+min(v[l]*z,v[l]*w);
    long long radius=*min_element(total,total+d)/(2*mass);

    if(box){
        if(radius<2)return false;
        box_radius=min(box_radius,radius);
    }else{
        if(radius<(n==28?11:1001))return false;
        minimum_radius=min(minimum_radius,radius);
    }
    return true;
}

int calls=0;
bool certify(int r,int x,int y,int z,int w,int depth){
    if(x>=w)return true;  // No strictly increasing pair in this box.
    calls++;
    if(check(r,1,x,y,z,w,true))return true;
    if(depth==0)return false;
    if(y-x>=w-z)
        return certify(r,x,(x+y)/2,z,w,depth-1)
            && certify(r,(x+y)/2,y,z,w,depth-1);
    return certify(r,x,y,z,(z+w)/2,depth-1)
        && certify(r,x,y,(z+w)/2,w,depth-1);
}
int main(int argc,char**argv){
    bool sample=argc==2 && string(argv[1])=="--sample";
    assert(sample || argc==1);
    const int grid20[]={158384,324920,509525,726543,1000000,1376382,1962611,3077684,6313752};
    const int grid22[]={143778,293626,456685,642661,866505,1154062,1556030,2189695,3405687,6955153};
    const int grid24[]={131652,267949,414214,577350,767327,1000000,1303225,1732051,2414214,3732051,7595754};
    const int grid26[]={121422,246478,379250,524840,690250,885923,1128767,1448750,1905341,2636783,4057159,8235741};
    string line,id,other,sep;
    set<string> seen;
    while(getline(cin,line)){
        if(line.empty())continue;
        istringstream stream(line);
        stream>>id>>other>>sep;
        assert(sep==")" && seen.insert(id).second);
        if(!n)n=stoi(id.substr(1))+1;
        assert((n==22||n==24||n==26||n==28) && n==stoi(id.substr(1))+1);
        m=n-2;
        parse(stream);
        for(int i=0;i<m/2-1;i++){
            a[m/2+1+i]=(m==20?grid20:m==22?grid22:m==24?grid24:grid26)[i];
            a[m/2-2-i]=-a[m/2+1+i];
        }
        for(int H=0;H<n;H++)for(int W=0;W<n;W++)if(W!=H){
            int r=matrix(H,W);
            bool pass=false;
            for(unsigned seed=1;seed<=5&&!pass;seed++)
                pass=check(r,seed,0,0,0,0,false);
            if(pass && n<26){
                int lim=a[m/2+1]+1;
                pass=certify(r,-lim,lim,-lim,lim,18);
            }
            if(!pass){cerr<<"no certificate "<<id<<" "<<H<<" "<<W<<endl;return 1;}
        }
    }
    if(sample){assert(!seen.empty());cout<<"sample ";}
    else assert(seen.size()==(n==22?18:n==24?112:n==26?2324:56646));
    if(calls)cout<<"boxes "<<calls<<" "<<box_radius<<"\n";
    cout<<n<<" "<<seen.size()<<" "<<seen.size()*n*(n-1)<<" "<<minimum_radius<<"\n";
}

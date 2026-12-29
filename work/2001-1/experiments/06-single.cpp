// Integer Bernstein checks for 06-single.py, adapted from 10-upper.cpp.
// Floating point only proposes cuts and weights. No proposal is trusted.
#include <cmath>
#ifdef NDEBUG
#error Keep assertions enabled
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using I = __int128;

int n,d[6]={9,9,2,3,4,2},stride[6];

using T = long long;
struct Box {
    int id; vector<T> a=vector<T>(n);
    // Normalized Bernstein coefficients, lower bounds.
    void change(int j, int mode) {
        const int k=stride[j],m=d[j];
        for(int c=0;c<n;c+=k*(m+1)){
            auto b=a.data()+c;
            if(mode==1) {
                for(int h=0;h<m;h++)
                    for(int i=(m+1)*k-1;i>=(h+1)*k;i--) b[i]=(b[i]+b[i-k])>>1;
            } else {
                for(int h=m;h>0;h--)
                    for(int i=0;i<h*k;i++) b[i]=(b[i]+b[i+k])>>1;
            }
        }
    }
    int signs() const {
        int result=0;
        for (T x:a) {
            result |= x<0 ? 1 : x>0 ? 2 : 0;
            if (result==3) break;
        }
        return result;
    }

    // This heuristic only chooses a subdivision coordinate.
    int score(int j) const {
        int k=stride[j], m=d[j], changes=0;
        for (int c=0; c<n; c+=k*(m+1)) for (int t=c; t<c+k; t++) {
            T x=a[t], y=a[t+m*k];
            changes += (x<0 && y>0) || (x>0 && y<0);
        }
        return changes*(m+1);
    }
};
using Boxes=vector<Box>;
// A positive combination of two lower bounds excludes the cell.
// Floating point proposes weights only.
bool pair_test(const Boxes &p) {
    for(int k=0;k<int(p.size());k++)for(int l=0;l<k;l++){

        double lo=0,hi=1e60;
        const auto &x=p[k].a,&y=p[l].a;
        for(int ii=0;ii<n;ii++){
            int i=ii&1?n-1-ii/2:ii/2;
            if(x[i]<0){
                if(y[i]<=0){hi=-1;break;}
                lo=max(lo,-double(x[i])/double(y[i]));
            }else if(y[i]<0)hi=min(hi,-double(x[i])/double(y[i]));
            if(hi<lo)break;
        }
        if(hi<lo)continue;
        double r=min(hi,max(1.,lo));
        if(hi>lo && hi<1e50)r=(hi+lo)*.5;
        T a=llround((1LL<<35)/max(1.,r)),b=llround((1LL<<35)*min(1.,r));
        assert(a>=0&&b>=0&&a<=(1LL<<35)&&b<=(1LL<<35)&&a+b>0);
        bool ok=true;
        for(int i=0;i<n;i++)if(I(a)*x[i]+I(b)*y[i]<0){ok=false;break;}
        if(ok)return true;
    }
    return false;
}

// Try weights via a bounded simplex calculation, then test with integers.
bool combination(const Boxes& p) {
    int m=int(p.size());
    double norm[18]{},A[18][18]{},y[18]{},B[18]{},u[18]{};
    for(int j=0;j<m;j++){
        double top=1e-40;
        for(T x:p[j].a)top=max(top,abs(double(x)));
        norm[j]=1/top;
        A[j][j]=1;
        B[j]=1;
    }
    for(int step=0;step<40;step++){
        double v=0,eps=1e-10;
        for(int j=0;j<m;j++)v+=y[j];
        if(v>=.5-1e-10)break;
        int pivot=-1;
        for(int j=0;j<m;j++)if(y[j]<-eps){eps=-y[j];pivot=n+j;}
        if(pivot<0){
            for(int i=0;i<n;i++){
                double sum=1-2*v;
                for(int j=0;j<m;j++)sum-=y[j]*double(p[j].a[i])*norm[j];
                if(sum>eps){eps=sum;pivot=i;}
            }
        }
        if(pivot<0){
            double top=0;
            for(int j=0;j<m;j++)top=max(top,y[j]*norm[j]);
            if(!(top>0 && isfinite(top)))return false;
            T w[18]{};
            bool nonzero=false;
            for(int j=0;j<m;j++){
                double ratio=y[j]*norm[j]/top;
                if(!isfinite(ratio)||ratio>1)return false;
                w[j]=llround((1LL<<35)*max(0.,ratio));
                assert(0<=w[j]&&w[j]<=(1LL<<35));
                nonzero|=w[j]>0;
            }
            for(int i=0;i<n;i++){
                I sum=0;
                for(int j=0;j<m;j++)sum+=I(w[j])*p[j].a[i];
                if(sum<0)return false;
            }
            return nonzero;
        }
        for(int j=0;j<m;j++)u[j]=pivot<n ? 2+double(p[j].a[pivot])*norm[j] : int(pivot==j+n);
        double cost=1e40,c[18]{};
        int r=-1;
        for(int j=0;j<m;j++){
            for(int k=0;k<m;k++)c[j]+=A[j][k]*u[k];
            if(c[j]>1e-9&&B[j]/c[j]<cost){r=j;cost=B[j]/c[j];}
        }
        if(r<0)break;
        for(int j=0;j<m;j++)A[r][j]/=c[r];
        B[r]/=c[r];
        for(int j=0;j<m;j++)if(j!=r){
            B[j]-=c[j]*B[r];
            for(int k=0;k<m;k++)A[j][k]-=c[j]*A[r][k];
        }
        for(int j=0;j<m;j++)y[j]+=A[r][j]*eps;
    }
    return false;
}

int leaves,depth;
void verify(const Boxes& p,array<int,6> widths={},int level=0){
    assert(level<=70 && !p.empty() && leaves<50000);
    depth=max(depth,level);
    if((level>3 && pair_test(p)) ||
       (level>=8 && level%3==2 && p.size()>=3 && combination(p))){
        ++leaves;
        return;
    }
    double score[6];
    for(int i=0;i<6;i++){
        score[i]=80;
        for(auto& f:p)score[i]+=f.score(i);
        score[i]/=1+widths[i]*widths[i];
    }
    int j=max_element(score,score+6)-score;
    ++widths[j];
    for(int side:{1,0}){
        Boxes child;
        bool done=false;
        for(auto& f:p){
            auto g=f;
            g.change(j,side);
            int mask=g.signs();
            if(!(mask&1)){done=true;break;}
            if(mask==3)child.push_back(std::move(g));
        }
        if(done){++leaves;depth=max(depth,level+1);}
        else verify(child,widths,level+1);
    }
}

int main(){
    n=1;
    for(int i=5;i>=0;i--){stride[i]=n;n*=d[i]+1;}
    for(int chart=0;chart<5;chart++){
        Boxes p;
        int rows=17+(chart==2||chart==4);
        for(int j=0;j<rows;j++){
            Box f{j};
            for(auto& x:f.a){
                assert(cin>>x);
                assert(-(1LL<<60)<=x && x<=(1LL<<60));
            }
            p.push_back(std::move(f));
        }
        leaves=depth=0;
        verify(p);
        cout<<chart<<" "<<leaves<<" "<<depth<<endl;
    }
    cin>>ws;
    assert(cin.eof());
}

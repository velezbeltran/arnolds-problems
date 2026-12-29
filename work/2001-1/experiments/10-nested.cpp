#include <cmath>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using I = __int128;

int n,d[6]={6,3,3,2,4,2},stride[6],choose[10][10]{};
struct Box {
    vector<I> a=vector<I>(n);

    // Each coordinate uses the basis t^i (1-t)^(m-i) on [0,1].
    // Modes 1 and 2 select lower and upper halves.
    void change(int j, int mode) {
        const int k = stride[j], m = d[j];
        int M[10][10]{};
        for (int b=0; b<=m; b++) for (int i=0; i<=m; i++) {
            if (mode==1 && i<=b) M[b][i]=choose[m-i][b-i]*(1<<(m-b));
            else if (mode==2 && i>=b) M[b][i]=choose[i][b]*(1<<b);
            assert(0<=M[b][i] && M[b][i]<65536);
        }
        for (int c=0; c<n; c+=k*(m+1)) for (int t=c; t<c+k; t++) {
            I z[10]{};
            for (int i=0; i<=m; i++) {
                I x=a[t+i*k];
                assert(-(I(1)<<89)<x && x<(I(1)<<89));
                for (int b=0; b<=m; b++) z[b]+=x*M[b][i];
            }
            for (int i=0; i<=m; i++) a[t+i*k]=z[i]>>m;
        }
    }

    int signs() const {
        int result=0;
        for (I x:a) {
            result |= x<0 ? 1 : x>0 ? 2 : 0;
            if (result==3) break;
        }
        return result;
    }

    // This heuristic only chooses a subdivision coordinate.
    int score(int j) const {
        int k=stride[j], m=d[j], changes=0;
        for (int c=0; c<n; c+=k*(m+1)) for (int t=c; t<c+k; t++) {
            I x=a[t], y=a[t+m*k];
            changes += (x<0 && y>0) || (x>0 && y<0);
        }
        return changes*(m+1);
    }
};
int leaves=0, depth=0, guards=0, chart;
void prove(const vector<Box>& p, array<int,6> lengths={}, int lev=0, array<I,6> lo={}) {
    depth=max(depth,lev);

    assert(!p.empty() && lev<100);
    if (chart==3) {
        auto unit=[&](int i){return I(1)<<lengths[i];};
        if (2048*(lo[0]+1)<=unit(0) && 2048*(lo[5]+1)<=unit(5)
            && 1000*lo[3]>=599*unit(3) && 1000*(lo[3]+1)<=601*unit(3)
            && 1024*lo[4]>=1023*unit(4)) {
            ++guards;
            return;
        }
    }
    if (lev>3) for (size_t k=0;k<p.size();k++) for (size_t l=0;l<k;l++) {
        // Only propose weights in floating point, then verify every entry exactly.
        double lo=0, hi=1e60;
        auto &x=p[k].a, &y=p[l].a;
        for (int ii=0;ii<n;ii++) {
            int i=ii&1 ? n-1-ii/2 : ii/2;
            if (x[i]<0) {
                if (y[i]<=0) {hi=-1;break;}
                lo=max(lo,-double(x[i])/double(y[i]));
            } else if (y[i]<0) hi=min(hi,-double(x[i])/double(y[i]));
            if (hi<lo) break;
        }
        if (hi>=lo) {
            double r=min(hi,max(1.,lo));
            if (hi>lo && hi<1e50) r=(hi+lo)*.5;
            long long a=llround((1LL<<35)/max(1.,r)), b=llround((1LL<<35)*min(1.,r));
            assert(a>=0 && b>=0 && a+b>0 && max(a,b)<=(1LL<<35));
            bool ok=true;
            for (int i=0;i<n;i++) {
                assert(-(I(1)<<89)<x[i] && x[i]<(I(1)<<89));
                assert(-(I(1)<<89)<y[i] && y[i]<(I(1)<<89));
                if (a*x[i]+b*y[i]<0) {ok=false;break;}
            }
            if (ok) {++leaves;return;}
        }
    }
    int s[6]{};
    for (int i=0;i<6;i++) {
        for (auto& f:p) s[i]+=f.score(i);
        s[i]=(s[i]+25)*1000/(1+lengths[i]*lengths[i]);
    }
    int j=max_element(s,s+6)-s;
    ++lengths[j];
    for (int child=1;child<=2;child++) {
        vector<Box> q;
        bool done=false;
        for (auto t:p) {
            t.change(j,child);
            int z=t.signs();
            if (!(z&1)) {done=true;break;} // nonnegative lower bound throughout
            if (z==3) q.push_back(t);
        }
        if (done) ++leaves;
        else {
            auto next=lo;
            next[j]=2*lo[j]+child-1;
            prove(q,lengths,lev+1,next);
        }
    }
}

int main() {
    n=1;
    for(int i=5;i>=0;--i){stride[i]=n;n*=d[i]+1;}
    choose[0][0]=1;
    for(int i=1;i<10;i++)for(int j=0;j<=i;j++)
        choose[i][j]=choose[i-1][j]+(j?choose[i-1][j-1]:0);
    vector<Box> p(54);
    int i,j;
    long long c;
    while(cin>>i>>j>>c) {
        assert(i>=0 && i<54 && j>=0 && j<n && -(1LL<<45)<c && c<(1LL<<45));
        p[i].a[j]=-I(c)*(I(1)<<40);
    }
    assert(cin.eof());
    for (chart=0;chart<4;chart++){
        vector<Box> q=p;
        if (chart==3) q.erase(q.begin()+14,q.begin()+38);
        else q.resize(chart==2 ? 14 : chart==1 ? 30 : 38);
        for(auto& t:q){
            t.change(0,chart==2?2:1);
            if(chart==3)t.change(4,2);
            if(chart<2){t.change(4,1);t.change(4,1+chart);}
        }
        leaves=depth=guards=0;
        prove(q);
        cout<<"Chart "<<chart<<", "<<leaves<<" leaves, depth "<<depth<<", guards "<<guards<<endl;
    }
}

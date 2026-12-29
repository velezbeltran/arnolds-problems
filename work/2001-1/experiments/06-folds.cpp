// Prove that the nine coefficients of Z(-X) cannot all be negative.
// Read the output of 06-folds.py. Use C++20 with signed __int128.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using I = __int128;
constexpr int n = 1620, d[] = {3,2,2,2,2,4}, stride[] = {405,135,45,15,5,1};
constexpr int choose[5][5] = {{1},{1,1},{1,2,1},{1,3,3,1},{1,4,6,4,1}};
constexpr int power(int x, int r) {return r ? x*power(x,r-1) : 1;}

struct Box {
    I a[n]{};

    // Each coordinate uses the basis t^i (1-t)^(m-i) on [0,1].
    // Mode 0 initializes this basis, 1 and 2 select lower and upper halves.
    void change(int j, int mode) {
        const int k = stride[j], m = d[j];
        int M[5][5]{};
        for (int b=0; b<=m; b++) for (int i=0; i<=m; i++) {
            if (!mode) {
                if (j<=2) M[b][i] = (b==i); // t/(1-t), clearing denominator
                else {
                    int u = j==5 ? 0 : 1, v = j==5 ? 9 : 2, w = j==5 ? 4 : 1;
                    // u + v*t/w, clearing w^m
                    for (int r=0; r<=min(i,b); r++)
                        M[b][i] += choose[i][r]*power(u,i-r)*power(v,r)
                                  *choose[m-r][b-r]*power(w,m-r);
                }
            } else if (mode==1 && i<=b) M[b][i]=choose[m-i][b-i]*(1<<(m-b));
            else if (mode==2 && i>=b) M[b][i]=choose[i][b]*(1<<b);
            assert(0<=M[b][i] && M[b][i]<65536);
        }
        for (int c=0; c<n; c+=k*(m+1)) for (int t=c; t<c+k; t++) {
            I z[5]{};
            for (int i=0; i<=m; i++) {
                I x=a[t+i*k];
                assert(-(I(1)<<105)<x && x<(I(1)<<105));
                for (int b=0; b<=m; b++) z[b]+=x*M[b][i];
            }
            for (int i=0; i<=m; i++) a[t+i*k]=mode ? z[i]>>m : z[i];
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
int splits=0, depth=0;
void prove(const vector<Box>& p, array<int,6> lengths={}, int lev=0) {
    ++splits;
    depth=max(depth,lev);
    assert(!p.empty() && lev<60 && splits<=30000);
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
        if (!done) prove(q,lengths,lev+1);
    }
}

int main() {
    vector<Box> p(9);
    for (int row=0;row<1127;row++) {
        int r=0, index=0;
        cin>>r; assert(0<=r && r<=8);
        for (int j=0;j<6;j++) {
            int v=0; cin>>v; assert(0<=v && v<=d[j]);
            index+=v*stride[j];
        }
        int c=0; cin>>c;
        assert(cin && c!=0 && p[8-r].a[index]==0);
        p[8-r].a[index]=c;
    }
    int tail=0; cin>>tail; assert(cin.eof() && cin.fail());
    for (auto& f:p) {
        for (int j=0;j<6;j++) f.change(j,0);
        for (I& x:f.a) {
            assert(-(I(1)<<59)<x && x<(I(1)<<59));
            x*=I(1)<<45;
        }
    }
    prove(p);
    cout<<splits<<" splits, depth "<<depth<<", "<<splits+1<<" leaves\n";
}

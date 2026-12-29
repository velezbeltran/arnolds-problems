// Certificate for upper loops in attempts/10-upper.md. Read both
// tensors from 10-upper.py. C++20 signed shifts implement floors.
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

int n,d[6]={6,3,3,2,5,2},stride[6],choose[10][10]{};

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
vector<int> norm;
using V6=array<I,7>;


V6 half(V6 a, bool right) {
    if(right)reverse(a.begin(),a.end());
    for(int j=0;j<6;j++)for(int t=6;t>j;t--)a[t]=(a[t]+a[t-1])>>1;
    if(right)reverse(a.begin(),a.end());
    return a;
}

bool no_ending(V6 f,V6 g,int dep=0) {
    if(*min_element(f.begin(),f.end())>=0 || *min_element(g.begin(),g.end())>=0)
        return true;
    if((f[0]<0&&g[0]<0)||(f[6]<0&&g[6]<0)||dep==6)return false;
    return no_ending(half(f,false),half(g,false),dep+1) &&
           no_ending(half(f,true),half(g,true),dep+1);
}

using Boxes=vector<Box>;

// No point with both V>0 and W>0 on -1 <= z <= 0.
bool terminal(const Boxes &p) {
    int start=int(p.size())-20;
    bool need=false;
    for(int j=start;j<start+8;j++)if(!(p[j].signs()&1))need=true;
    if(!need)return false;
    V6 f,g;
    f.fill(I(1)<<96);
    g=f;
    for(int j=0;j<n;j++){
        int ix=j%2?n-1-j/2:j/2;
        for(int offset:{0,5}){
            V6 temp{};
            for(int l=0;l<=(offset?6:4);l++)
                temp[l]=I(p[start+8+l+offset].a[ix])*(60/choose[6][l]);
            for(int i=1;i<=6;i++)for(int l=6;l>=i;l--)temp[l]+=temp[l-1];
            auto &v=offset?g:f;
            for(int l=0;l<=6;l++)v[l]=min(v[l],temp[l]);
        }
        if((j%64==0||j==n-1)&&!no_ending(f,g))return false;
    }
    return true;
}

// A positive combination of two lower bounds excludes the cell.
// Floating point proposes weights only.
bool pair_test(const Boxes &p) {
    for(int k=0;k<int(p.size());k++)for(int l=0;l<k;l++){
        if(p[k].id>=14||p[l].id>=14)continue;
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

// Taylor shift by -shift/32. Test a strict reverse Newton inequality
// with the same sign for the two outer coefficients throughout.
bool newton(const Boxes &p,int lev) {
    for(int shift:{0,-4,-8,-16,-32,-2,16,8,4,12,24,20,6,10,14,18,
                   2,28,22,26,3,5,7,9,11,13,15,17,19,21,23,25,1,32,40,48,56,64})
    for(int i=1;i<=(shift?3:5);i++){
        // Floating point filters candidates. Only the integer test can succeed.
        int sg=0;
        bool ok=true;
        for(int jj=0;jj<n&&ok;jj++){
            int j=jj%2?n-1-jj/2:jj/2;
            double y[3]={};
            for(int k=0;k<3;k++)for(int b=(shift?8:i-1+k);b>=i-1+k;b--)
                y[k]=-shift/32.*y[k]-double(p[b].a[j])*choose[b][i-1+k];
            if(!sg)sg=y[0]>0?1:-1;
            if(sg*y[0]<=0||y[1]*y[1]*i*(8-i)>=y[0]*y[2]*(i+1)*(9-i))ok=false;
        }
        for(int j=0;j<n&&ok;j++){
            I y[3]={},err[3]={};
            for(int k=0;k<3;k++)for(int b=(shift?8:i-1+k);b>=i-1+k;b--){
                int f=choose[b][i-1+k];
                y[k]=((-shift*y[k])>>5)-I(p[b].a[j])*f;
                err[k]=((abs(shift)*err[k])>>5)+2+(7+6*lev)*f;
            }
            I A=sg*y[0]-err[0],B=(y[1]<0?-y[1]:y[1])+err[1],C=sg*y[2]-err[2];
            if(A<=0||C<=0){ok=false;break;}
            while(max({A,B,C})>=(I(1)<<58)){A>>=1;B=(B+1)>>1;C>>=1;}
            if(B*B*i*(8-i)>=A*C*(i+1)*(9-i))ok=false;
        }
        if(ok)return true;
    }
    return false;
}

bool high;
int splits,depth,leaves[6]{};
using Lower=array<I,6>;
constexpr I unit=I(1)<<32;

// Round the box outwards to a dyadic grid for the tiny corner.
bool corner(const Lower &low,const array<int,6> &lengths){
    auto hi=[&](int j){return low[j]+(unit>>min(32,lengths[j]));};
    if(hi(0)>unit/1024 || low[4]<unit-unit/512)return false;
    if(high){
        return 1000*low[3]>=599*unit && 1000*hi(3)<=601*unit &&
            2048*unit*unit*(3*unit-2*hi(5))<=
            5121*(unit-hi(5))*low[3]*(unit+low[4]);
    }
    return 5120*unit<=5121*low[3] &&
        6000*low[3]*low[5]>=599*5*unit*(unit+hi(4)) &&
        6000*hi(3)*hi(5)<=601*5*unit*(unit+low[4]);
}

void prove(const vector<Box>& p, array<int,6> lengths={}, int lev=0,Lower low={}) {
    ++splits;
    assert(lev<=135 && splits<=250000);
    depth=max(depth,lev);
    if(corner(low,lengths)){++leaves[4];return;}
    if(low[1]+(unit>>min(32,lengths[1]))<=low[2]){++leaves[5];return;}

    if(lev>=2 && newton(p,lev)){++leaves[2];return;}
    if(lev>=5 && terminal(p)){++leaves[3];return;}
    if(lev>3 && pair_test(p)){++leaves[1];return;}
    int s[6]{};
    for(int i=0;i<6;i++){
        for(auto &f:p)s[i]+=f.score(i);
        s[i]=(s[i]+2000)*1000/(1+lengths[i]*lengths[i]);
    }
    int j=max_element(s,s+6)-s;
    if(lengths[j]>14&&(lengths[3]<15||lengths[4]<15))
        j=lengths[3]<lengths[4]?3:4;
    ++lengths[j];
    for(int child=1;child<=2;child++){
        Boxes q;
        bool done=false;
        for(auto t:p){
            t.change(j,child);
            if(t.id>=14){q.push_back(std::move(t));continue;}
            int z=t.signs();
            if(!(z&1)){done=true;break;}
            if(z==3||t.id<9)q.push_back(std::move(t));
        }
        if(done){++leaves[0];continue;}
        auto r=low;
        if(child==2&&lengths[j]<=32)r[j]+=unit>>lengths[j];
        prove(q,lengths,lev+1,r);
    }
}

void run(int chart) {
    splits=depth=0;
    for(int &v:leaves)v=0;
    high=chart==1;
    Boxes p(34);
    int index;
    cin>>index;
    assert(cin && index==chart);
    for(;;){
        int i,j;
        T c;
        cin>>i>>j>>c;
        assert(cin);
        if(i==-1)break;
        assert(i>=0&&i<34&&j>=0&&j<n);
        int scale=i<9?(high?41:36):i<14?43:i<22?31:42;
        I r=-I(c)*(I(1)<<scale);
        I v=r/norm[j]-(r%norm[j]<0);
        assert(-(I(1)<<62)<v&&v<(I(1)<<62));
        p[i].a[j]=T(v);
    }
    int id=0;
    for(auto &t:p){t.id=id++;t.change(4,2);}
    prove(p);
    cout<<"chart "<<chart<<" depth "<<depth<<" leaves";
    for(int v:leaves)cout<<" "<<v;
    cout<<endl;
}

int main() {
    n=1;
    for(int i=5;i>=0;i--){stride[i]=n;n*=d[i]+1;}
    choose[0][0]=1;
    for(int i=1;i<10;i++)for(int j=0;j<=i;j++)
        choose[i][j]=choose[i-1][j]+(j?choose[i-1][j-1]:0);
    for(int j=0;j<n;j++){
        int v=1;
        for(int i=0;i<6;i++)v*=choose[d[i]][j/stride[i]%(1+d[i])];
        norm.push_back(v);
    }
    run(0);
    run(1);
}

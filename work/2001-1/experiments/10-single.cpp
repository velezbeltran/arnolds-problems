// Lower-loop exclusions in attempts/10-single.md. Read the four tensors
// from 10-single.py. All test decisions are integer inequalities.
#ifdef NDEBUG
#error Keep assertions enabled
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <iostream>
#include <vector>
using namespace std;
using I = __int128;

int n,d[6]={4,5,2,4,2,4},stride[6],choose[10][10]{};

using T = I;
struct Box {
    vector<T> a=vector<T>(n);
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

int depth,leaves[3]{};
using Lower=array<I,6>;
constexpr I unit=I(1)<<32;

// Upper bound num/den for every root X/g, using the bound 3e, the
// stationary-point inequality and X<g. Coordinates are rounded out.
bool ratio_test(const Boxes &p, const array<int,6> &lengths,const Lower &low) {
    auto hi=[&](int i){return low[i]+(unit>>min(32,lengths[i]));};
    I E=hi(0), S=hi(5);
    I num=min(3*unit,8*E),den=3*unit;
    if(d[1]==9) {
        // Large g. Use the cubic in z=X/g, with 1/g and s rounded up.
        I u=unit>>16;
        I ee=(8*E+9*u-1)/(9*u), gg=(hi(1)+u-1)/u, ss=(9*S+4*u-1)/(4*u);
        I lo=ee,h=1<<18;
        while(h-lo>1){
            I z=(lo+h)>>1;
            if(3*(z-ee)*(3*z*z*u+6*gg*z*u+ss*gg*gg)>2*z*(z*z*u+3*z*gg*u+ss*gg*gg))h=z;
            else lo=z;
        }
        if(h*den<num*u){num=h;den=u;}
    } else if(S<unit) {
        // Small g. Use 3e/2+s/12.
        I wp=unit-S;
        I a=(16*E*wp+unit-1)/unit+S,b=12*wp;
        if(a*den<num*b){num=a;den=b;}
    }
    for(int i=0;i<2;i++)for(int k=0;k<8;k++){
        if(i==1 && num==den)continue;
        bool ok=true;
        for(int j=0;j<n&&ok;j++){
            if(i==0){
                I a=-p[k].a[j]*(8-k),b=-p[k+1].a[j]*(k+1);
                if((a-10000)*den < b*num)ok=false;
            }else{
                I a=-p[9+k].a[j]*(8-k),b=-p[k==7?0:10+k].a[j]*(k+1);
                if((b-10000)*(den-num)<a*num)ok=false;
            }
        }
        if(ok)return true;
    }
    return false;
}

void prove(const Boxes& p, array<int,6> lengths={}, int lev=0,Lower low={}) {
    assert(lev<80);
    depth=max(depth,lev);
    if(ratio_test(p,lengths,low)){++leaves[2];return;}
    if(lev>3&&pair_test(p)){++leaves[1];return;}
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

            int z=t.signs();
            if(!(z&1)){done=true;break;}
            q.push_back(std::move(t));
        }
        if(done){++leaves[0];continue;}
        auto r=low;
        if(child==2&&lengths[j]<=32)r[j]+=unit>>lengths[j];
        prove(q,lengths,lev+1,r);
    }
}


int main() {
    choose[0][0]=1;
    for(int i=1;i<10;i++)for(int j=0;j<=i;j++)
        choose[i][j]=choose[i-1][j]+(j?choose[i-1][j-1]:0);
    for(int chart=0;chart<4;chart++){
        depth=0;
        for(int &v:leaves)v=0;
        d[1]=(chart%2)?9:5;
        n=1;
        for(int i=5;i>=0;i--){stride[i]=n;n*=d[i]+1;}
        norm.clear();
        for(int j=0;j<n;j++){
            int v=1;
            for(int i=0;i<6;i++)v*=choose[d[i]][j/stride[i]%(1+d[i])];
            norm.push_back(v);
        }
        Boxes p(19);
        int total;
        assert(cin>>total);
        for(int r=0;r<total;r++){
            int i,j;
            long long c;
            assert(cin>>i>>j>>c);
            assert(0<=i && i<19 && 0<=j && j<n);
            I a=I(c)*(I(1)<<33);
            I v=a/norm[j]-(a%norm[j]<0);
            assert(-(I(1)<<88)<v&&v<(I(1)<<88));
            p[i].a[j]=v;
        }
        prove(p);
        cout<<"chart "<<chart<<" depth "<<depth<<" leaves";
        for(int v:leaves)cout<<" "<<v;
        cout<<endl;
    }
}

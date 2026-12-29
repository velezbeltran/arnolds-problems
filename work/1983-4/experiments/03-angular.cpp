// Angular sweep obstruction. Compile with C++17.
// No floating point. All indices below start at zero.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <set>
using namespace std;

constexpr int H = 4, N = 2*H;
struct Ray {
    int branch, lift;
};
struct State {
    int used;                 // active corner excess already charged
    int m;                    // active branches
    Ray x[N];
    int gap[N];               // following gap, -1 means white
    int corners[N];           // per active black face orbit
};
enum Mode {WHITE, BLACK, QUAD};
Mode mode;
int phase[H], best[H+1], orders;
long long states;
using Key = array<int, 2+5*N>;
set<Key> seen;

int velocity(Ray x) {
    return (x.branch%2 ? 1 : -1)*(1+x.branch/2);
}
// Final angular key used for same-sign comparisons or in QUAD mode.
// Each phase is in 0..3. A tie is broken by the reverse velocity order.
int finish(Ray x) {
    int shift=(mode==QUAD && x.branch%2) ? 14 : 0;
    return 10*(4*x.lift + phase[x.branch/2]+shift)-velocity(x);
}
// Extend periodically by increasing all lifts by one in the next period.
Ray at(const State& z, int i) {
    int k = (i+z.m)/z.m-1; // -m <= i <= 2m-1
    Ray x = z.x[i-k*z.m];
    x.lift += k;
    return x;
}
// Start the period at branch zero with lift zero.
State normalize(const State& z) {
    State w=z;
    int i=0;
    while(z.x[i].branch!=0) ++i;
    for(int a=0; a<z.m; ++a) {
        w.x[a]=at(z,i+a);
        w.x[a].lift-=z.x[i].lift;
        w.gap[a]=z.gap[(i+a)%z.m];
    }
    return w;
}
int unused(const State& z) {
    for(int g=0; g<N; ++g)
        if(count(z.gap,z.gap+z.m,g)==0) return g;
    abort();
}
// Canonical names for classes. The key includes the depth.
Key encode(const State& z, int depth) {
    Key k{z.m+16*z.used,depth};
    int name[N]={}, id=0;
    for(int a=0; a<z.m; ++a) {
        int t=2+5*a, g=z.gap[a];
        k[t]=z.x[a].branch;
        k[t+1]=z.x[a].lift;
        if(g>=0) {
            if(!name[g]) name[g]=++id;
            k[t+2]=name[g];
            k[t+3]=z.corners[g];
            k[t+4]=(g==7);
        }
    }
    return k;
}
// Special name 7 denotes only the central black face, if present.
// Every other new name comes from unused(), always at most 4.
bool add_corner(State& z, int g) {
    int c=++z.corners[g];
    if(g==7) return c<=4;
    if(c<=2) return true;
    return mode==QUAD && ++z.used==1;
}
void visit(const State& z, int depth) {
    if(depth>=(mode==QUAD ? 55 : 50)) { cerr<<"Depth bound failed\n"; exit(1); }
    if(!seen.insert(encode(z,depth)).second) return;
    ++states;
    int m=z.m;
    best[m/2]=max(best[m/2],depth);
    for(int i=0;i<m;++i) {
        int j=(i+1)%m, h=(i+m-1)%m;
        Ray a=z.x[i], b=at(z,i+1);
        if(velocity(a)<=velocity(b)) continue;
        if((mode==QUAD || velocity(a)*velocity(b)>0) && finish(a)<=finish(b)) continue;
        State w=z;
        int g=z.gap[i];
        if(g<0) {
            if(!add_corner(w,w.gap[h])) continue;
            if(!add_corner(w,w.gap[j])) continue;
        } else {
            if(count(z.gap,z.gap+m,g)==1) {
                if(g==7) w.gap[i]=g=unused(z);
                else if(z.corners[g]<2) continue;
            } else {
                if(!add_corner(w,g)) continue;
                g=unused(z);
                w.gap[i]=g;
            }
            w.corners[g]=1;
        }
        w.x[i]=b;
        w.x[j]=a;
        if(j==0) --w.x[j].lift;
        visit(normalize(w),depth+1);
    }
    if(m==N) return;
    // Insert the next orbit in each gap. For each old branch x take
    // its last occurrence before insertion, hence x+one period follows.
    for(int i=0;i<m;++i) {
        int low=0, high=0;
        for(int j=i-m+1;j<=i;++j) {
            Ray x=at(z,j);
            if(x.branch==1)
                low=x.lift+(finish({m+1,x.lift})<finish(x));
            if(x.branch==0)
                high=x.lift+(finish({m,x.lift})<finish(x));
        }
        // The first orbit bounds the range. Check every orbit explicitly.
        for(int t=low;t<=high;++t) {
            bool ok=true;
            for(int j=i-m+1;j<=i;++j) {
                Ray x=at(z,j);
                if((mode==QUAD || x.branch%2) && finish({m+1,t})<=finish(x))
                    ok=false;
                ++x.lift;
                if((mode==QUAD || x.branch%2==0) && finish({m,t})>=finish(x))
                    ok=false;
            }
            if(!ok) continue;
            State w=z;
            w.m+=2;
            for(int l=m-1;l>i;--l) {
                w.x[l+2]=z.x[l];
                w.gap[l+2]=z.gap[l];
            }
            w.x[i+1]={m,t};
            w.x[i+2]={m+1,t};
            w.gap[i+2]=z.gap[i];
            w.gap[i+1]=-1;
            if(z.gap[i]<0) {
                int g=unused(z);
                w.gap[i+1]=g;
                w.corners[g]=0;
            }
            visit(w,depth+1);
        }
    }
}
void run(Mode test) {
    mode=test;
    states=orders=0;
    fill(best,best+H+1,0);
    for(int code=0;code<256;++code) {
        int mask=0;
        for(int i=0;i<H;++i) {
            phase[i]=(code>>(2*i))&3;
            mask|=1<<phase[i];
        }
        if(mode==QUAD) {
            if(count(phase,phase+4,0)!=2 || count(phase,phase+4,1)!=1 ||
               count(phase,phase+4,3)!=1) continue;
        } else if(mask&(mask+1)) continue; // occupied ranks must be an initial segment
        ++orders;
        seen.clear();
        State z{};
        z.m=2;
        z.x[0]={0,0};
        z.x[1]={1,0};
        z.gap[0]=(mode==BLACK ? -1 : 0);
        z.gap[1]=(mode==BLACK ? 7 : -1);
        visit(z,0);
    }
    cout<<orders<<" phase lists, "<<states<<" states. Maximum depths";
    for(int i=1;i<=H;++i) cout<<" "<<best[i];
    cout<<"\n";
}
int main() {
    run(WHITE);
    run(BLACK);
    run(QUAD);
}

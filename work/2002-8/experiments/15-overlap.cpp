// Two-layer transitivity stress test for Arnold 2002-8, one thread.
// clang++ -std=c++17 -O2 15-overlap.cpp -o /tmp/check-overlap
// Same seed and standard library needed for identical random samples.
#include <algorithm>
#include <array>
#include <iostream>
#include <random>
#include <string>
using namespace std;
using L = long long;
using Vec = array<L,10>;
using Row = array<int,10>;

// First returns. When a whole rotation of the losing suffix is possible
// without a tie, do all such full rotations at once by division.
bool transitive(int k, Row top, Row bottom, Vec a) {
    while (k>1) {
        if (top[k-1] == bottom[k-1]) return false;
        Row& u = a[top[k-1]] >= a[bottom[k-1]] ? top : bottom;
        Row& v = &u == &top ? bottom : top;
        int w=u[k-1], l=v[k-1], p=k-1;
        L total=0;
        while (v[p]!=w) total+=a[v[p--]];
        if (a[w]>total) {
            a[w]=(a[w]-1)%total+1;
            continue;
        }
        a[w]-=a[l];
        if (a[w]) {
            for (int i=k-1; i>p+1; --i) v[i]=v[i-1];
            v[p+1]=l;
        } else {
            // At equality the winner vanishes and the loser takes its place.
            v[p]=l;
            k--;
        }
    }
    return a[top[0]]==1;
}

// Direct orbit check with input labels 0,...,k-1, for the small totals.
bool direct(int k, Row v, Vec a) {
    Vec pref={}, dp={};
    L n=0;
    for (int i=0; i<k; i++) {
        pref[i]=n;
        n+=a[i];
    }
    L t=0;
    for (int i=0; i<k; i++) {
        dp[v[i]]=t-pref[v[i]];
        t+=a[v[i]];
    }
    L j=0,count=0;
    do {
        int m=0;
        while (pref[m]+a[m]<=j) m++;
        j+=dp[m];
        count++;
    } while (j);
    return count==n;
}

int main() {
    mt19937_64 gen(20261231);
    for (auto w: {string("24158376"),string("241587693"),string("2473615")}) {
        Row u={},v={};
        int k=w.size();
        for (int j=0; j<k; j++) {
            u[j]=j;
            v[j]=w[j]-'1';
        }
        // Named classes of consecutive top vertices, with P=0 and Q=1.
        string marks = k==8 ? "001102121" : k==9 ? "0011023231" : "00110101";
        const int masks = k==8 ? 4 : k==9 ? 8 : 2;
        for (L n: {401LL,4001LL,1000003LL,1000000000039LL,1000000000040LL}) {
            Vec hits={};
            for (int rep=0; rep<40000;) {
                Vec cuts={},a={};
                cuts[k]=n;
                for (int i=1; i<k; i++) cuts[i]=uniform_int_distribution<L>(1,n-1)(gen);
                sort(cuts.begin()+1,cuts.begin()+k);
                bool ok=true;
                for (int j=0; j<k; j++) {
                    a[j]=cuts[j+1]-cuts[j];
                    if (!a[j]) ok=false;
                }
                if (!ok) continue;
                ++rep;
                bool t=transitive(k,u,v,a);
                if (n==401 && t!=direct(k,v,a)) return 1;
                if (!t) continue;
                ++hits[0];
                for (int mask=1; mask<masks; mask++) {
                    Vec b=a;
                    bool good=true;
                    auto val=[&](char c){return ((mask*2)>>(c-'0'))&1;};
                    for (int j=0; j<k; j++) {
                        b[j]+=val(marks[j+1])-val(marks[j]);
                        if (b[j]<=0) good=false;
                    }
                    if (!good) continue;
                    bool t2=transitive(k,u,v,b);
                    if (n==401 && t2!=direct(k,v,b)) return 2;
                    if (t2) ++hits[mask];
                }
            }
            cout<<w<<" "<<n<<" "<<hits[0];
            for (int j=1; j<masks; j++) cout<<" "<<(double)hits[j]/hits[0];
            cout<<endl;
        }
    }
}

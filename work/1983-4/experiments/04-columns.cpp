// Exhaustive search for the column obstruction in ../attempts/04-columns.md.
// c++ -std=c++17 -O3 04-columns.cpp -o columns && ./columns
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>

template<int m> class Test {
    static_assert(m % 6 == 4);
    static constexpr int n=m+1, budget=(m+2)/3;
    using Row=std::array<int,n>;
    Row regular[m-1][m+1], target, wire;
    long long nodes=0, solutions=0;

    // Distance in arbitrary transpositions of the remaining correction.
    bool possible(int col, int step, int extra, int holes) const {
        Row p;
        for(int i=0;i<n;++i) p[regular[col][std::min(step,m)][i]]=target[wire[i]];
        std::array<bool,n> seen{};
        int distance=n;
        for(int i=0;i<n;++i) if(!seen[i]){
            --distance;
            for(int j=i; !seen[j]; j=p[j]) seen[j]=true;
        }
        return distance<=3*(budget-extra)+2-holes;
    }
    void visit(int col, int step, int extra, int holes) {
        ++nodes;
        if(col==m-1) {
            if(extra==budget && holes==2){
                for(int i=0;i<n;++i) assert(wire[i]==m-i);
                ++solutions;
            }
            return;
        }
        if(step<m) {
            if(wire[step]<wire[step+1]){
                std::swap(wire[step],wire[step+1]);
                visit(col,step+2,extra,holes);
                std::swap(wire[step],wire[step+1]);
            }
            if(holes<2 && possible(col,step+2,extra,holes+1))
                visit(col,step+2,extra,holes+1);
            return;
        }
        visit(col+1,(col+1)%2,extra,holes);
        if(extra==budget) return;
        for(int i=1-col%2;i<m;i+=2){
            if(wire[i]>wire[i+1]) continue;
            std::swap(wire[i],wire[i+1]);
            for(int left=0;left<=1;++left){
                if(left && (!i || wire[i-1]>wire[i])) continue;
                if(left) std::swap(wire[i-1],wire[i]);
                for(int right=0;right<=1;++right){
                    int next=holes+2-left-right;
                    if(next>2 || (right && (i==m-1 || wire[i+1]>wire[i+2]))) continue;
                    if(right) std::swap(wire[i+1],wire[i+2]);
                    if(possible(col,m,extra+1,next)) visit(col,m,extra+1,next);
                    if(right) std::swap(wire[i+1],wire[i+2]);
                }
                if(left) std::swap(wire[i-1],wire[i]);
            }
            std::swap(wire[i],wire[i+1]);
        }
    }
public:
    void run() {
        std::iota(wire.begin(),wire.end(),0);
        for(int c=0;c<m-1;++c){
            for(int i=0;i<=m;++i){
                regular[c][i]=wire;
                if(i<m && i%2==c%2) std::swap(wire[i],wire[i+1]);
            }
        }
        for(int i=0;i<n;++i) target[i]=wire[m-i];
        std::iota(wire.begin(),wire.end(),0);
        visit(0,0,0,0);
        std::cout << m << " " << nodes << " " << solutions << '\n';
    }
};
int main(){ Test<4>().run(); Test<10>().run(); Test<16>().run(); }

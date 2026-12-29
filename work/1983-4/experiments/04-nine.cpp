// See ../attempts/04-nine.md. Build with c++ -O3 -std=c++17 04-nine.cpp -o nine
#include <algorithm>
#include <array>
#include <cstdlib>
#include <iostream>
#include <numeric>

struct Search {
    std::array<int,13> row;
    std::array<int,9> fixed;
    int prefix[9]={},ranks[9]={}; long long calls=0, solutions=0;

    void run(int free) {
        std::iota(row.begin(),row.end(),0);
        visit(0,0,9,free);
    }

    bool blocked(int col,int i) {
        return std::abs(i-fixed[col]) <= 1;
    }

    void visit(int col,int step,int blocks,int free) {
        ++calls;
        if(col<=6 && ranks[0] && step<2){
           int p=0;
           for(int i=0;i<ranks[col]-1;++i)p |= 1<<row[i];
           if(col && (p&prefix[col-1])!=prefix[col-1])return;
           prefix[col]=p|(1<<row[ranks[col]-1]);
        }
        if(col==9) {
            if(!blocks && !free) {
                for(int i=0;i<13;++i) if(row[i]!=12-i) std::abort();
                ++solutions;
            }
            return;
        }
        if(step<12) {
            if(step==fixed[col]) {
                visit(col,step+2,blocks,free);
                return;
            }
            if(row[step]<row[step+1]) {
                std::swap(row[step],row[step+1]);
                visit(col,step+2,blocks,free);
                std::swap(row[step],row[step+1]);
            }
            if(free) visit(col,step+2,blocks,free-1);
            return;
        }
        visit(col+1,(col+1)%2,blocks,free);
        if(!blocks) return;
        for(int i=1-col%2;i<12;i+=2) {
            if(blocked(col,i) || row[i]>row[i+1]) continue;
            std::swap(row[i],row[i+1]);
            for(int l=0;l<=1;++l) {
                if(l && (!i || row[i-1]>row[i])) continue;
                if(l) std::swap(row[i-1],row[i]);
                for(int r=0;r<=1;++r) {
                    int cost=2-l-r;
                    if(cost>free || (r && (i==11 || row[i+1]>row[i+2]))) continue;
                    if(r) std::swap(row[i+1],row[i+2]);
                    visit(col,step,blocks-1,free-cost);
                    if(r) std::swap(row[i+1],row[i+2]);
                }
                if(l) std::swap(row[i-1],row[i]);
            }
            std::swap(row[i],row[i+1]);
        }
    }
};

int main() {
    Search outside, inside;
    outside.fixed.fill(-10);
    for(int i=2;i<=8;i+=2) for(int j : {i-1,i+1}) {
        if(j<2 || j>9) continue;
        outside.fixed[0]=i;
        outside.fixed[1]=j;
        outside.run(1);
    }
    for(int mask=0;mask<64;++mask) {
        inside.fixed.fill(-10);
        int rank=0;
        for(int i=0;i<6;++i) {
            inside.ranks[i]=rank+1;
            if(mask & (1<<i)) inside.fixed[i]=rank++;
            else rank+=3;
        }
        inside.ranks[6]=13;
        if(rank==12) inside.run(0);
    }
    for(auto* search : {&outside, &inside})
        std::cout << search->calls << " " << search->solutions << '\n';
    return outside.solutions || inside.solutions;
}

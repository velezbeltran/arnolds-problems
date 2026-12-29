// Local census of perfect 106-line projective sign tables.
// See ../attempts/05-radius.md. Input: 106 integer rows a b c.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#ifdef NDEBUG
#error Compile with assertions enabled
#endif

namespace {
using Mask = __uint128_t;
using Exact = __int128_t;
constexpr int n = 105;
constexpr int radius = 85;
constexpr int blocks = 1803;
std::array<std::array<long long, 3>, n+1> input;

int sign(int i, int j, int k) {
    auto [a,b,c] = input[i];
    auto [d,e,f] = input[j];
    auto [g,h,l] = input[k];
    Exact z = Exact(a)*(Exact(e)*l-Exact(f)*h)
            + Exact(b)*(Exact(f)*g-Exact(d)*l)
            + Exact(c)*(Exact(d)*h-Exact(e)*g);
    assert(z != 0);
    return z > 0 ? 1 : -1;
}

int ones(Mask a) {
    return __builtin_popcountll(a) + __builtin_popcountll(a>>64);
}

struct Search {
    int seq[n]{}, rank[n][n]{};
    Mask wrong_left[n][n]{}, wrong_right[n][n]{}, prefix[n+1]{};
    Mask left[n]{}, right[n]{}, bit[n][n]{};
    int counts[radius+1]{};
    Mask touched = 0, required = 0;
    int path[blocks]{};

    bool missing(int a) const {
        return !(left[a]|right[a]) && ((required & ~touched) & (Mask(1)<<a));
    }

    // Cost is the number of target disagreements decided for
    // the first time by this swap. Ignore the cost on undo.
    int interchange(int p) {
        int a = seq[p-1], b = seq[p];
        int x = std::min(a,b), y = std::max(a,b);
        right[x] ^= bit[x][y];
        left[y] ^= bit[y][x];
        Mask z = (wrong_left[a][b] & prefix[p-1]) |
                 (wrong_right[a][b] & ~prefix[p+1]);
        if (a<b && z) touched |= z | (Mask(1)<<a) | (Mask(1)<<b);
        int cost = ones(z);
        if (a<b && (missing(a) || missing(b))) cost += radius+1;
        prefix[p] = prefix[p-1] | (Mask(1)<<b);
        std::swap(seq[p-1],seq[p]);
        return cost;
    }

    // r is a nonempty set of pending larger labels in target order.
    int earlier(int x, Mask r) const {
        return ones(left[x] & (r ^ (r-1)));
    }

    int lower_bound(int i) const {
        int a = seq[i], b = seq[i+1];
        if (!(left[a]|right[a]|left[b]|right[b])) return 0;
        if (!right[a] || !right[b]) return radius+1;
        Mask rest = right[b] & (right[b]-1);
        if (!rest) return radius+1;
        return earlier(a,right[a]) + earlier(b,right[b]) + earlier(b,rest);
    }

    void visit(int remaining, int lo, int budget, bool last_used, int forced=0) {
        if (!remaining) {
            assert(last_used);
            for (int i=0; i<n; ++i) assert(seq[i] == n-1-i);
            assert((required & ~touched) == 0);
            ++counts[radius-budget];
            std::cout << radius-budget;
            for (int j: path) std::cout << " " << j;
            std::cout << std::endl;
            assert(counts[radius-budget] <= 2);
            return;
        }
        if (ones(required & ~touched)>budget || ones(required|touched)>radius) return;
        // Before trying j we need exactly the contributions from i<j-2.
        // On descent the previous sum covered i<lo, except at lo=2.
        forced = lo==2 ? 0 : forced-lower_bound(lo-2);
        for (int j=lo; j<n; j+=2) {
            if (j>lo) {
                forced += lower_bound(j-4);
                if (forced>budget) break;
            }
            bool last = j == n-1;
            if (last && last_used) continue;
            int a = seq[j-2], b = seq[j-1], c = seq[j];
            if (a>c || b>c || (!last && b>seq[j+1])) continue;
            Mask saved = touched;
            int cost = interchange(j);
            cost += interchange(j-1);
            if (!last) cost += interchange(j+1);
            path[blocks-remaining] = j;
            if (cost+forced <= budget)
                visit(remaining-1, std::max(2,j-2), budget-cost, last_used || last, forced);
            if (!last) interchange(j+1);
            interchange(j-1);
            interchange(j);
            touched = saved;
        }
    }

    void run(int cut) {
        // Reorient the rows so brackets (i,j,cut) are positive
        // for i preceding j and the color product is unchanged.
        int order[n], eps[n+1]{}, prod = 1;
        order[0] = 0;
        eps[0] = 1;
        for (int k=1; k<n; ++k) {
            int m = k + (k>=cut);
            eps[m] = sign(0,m,cut);
            prod *= eps[m];
            int p = k;
            while (p && sign(order[p-1],m,cut)*eps[order[p-1]]*eps[m]<0) {
                order[p] = order[p-1];
                --p;
            }
            order[p] = m;
        }
        for (int v: order) eps[v] *= prod;
        for (int i=0; i<n; ++i) if (order[i]>cut)
            required |= Mask(1)<<i;
        for (int a=0; a<n; ++a) for (int b=a+1; b<n; ++b) {
            int i = order[a], j = order[b];
            assert(sign(i,j,cut)*eps[i]*eps[j] > 0);
            for (int c=b+1; c<n; ++c) {
                int k = order[c];
                if (sign(i,j,k)*eps[i]*eps[j]*eps[k] > 0) {
                    // In the reference order bc precedes ac, then ab.
                    ++rank[a][b]; ++rank[b][a]; ++rank[c][a];
                    wrong_right[a][b] |= Mask(1)<<c;
                } else {
                    ++rank[a][c]; ++rank[b][c]; ++rank[c][b];
                    wrong_left[b][c] |= Mask(1)<<a;
                }
            }
        }
        for (int a=0; a<n; ++a) for (int b=0; b<n; ++b) if (a!=b) {
            bit[a][b] = Mask(1)<<rank[a][b];
            if (a<b) right[a] |= bit[a][b];
            else left[a] |= bit[a][b];
        }
        for (int a=0; a<n; ++a)
            assert((right[a]|left[a]) == (Mask(1)<<(n-1))-1);
        std::iota(seq,seq+n,0);
        for (int i=0; i<=n; ++i) prefix[i] = (Mask(1)<<i)-1;
        for (int j=1; j<n; j+=2) {
            int cost = interchange(j);
            assert(cost == 0);
        }
        visit(blocks,2,radius,false);
        int expected[radius+1]{};
        if (cut==105)
            for (int i: {0,18,18,50,52,52,56,58,70,70}) ++expected[i];
        for (int i=0; i<=radius; ++i) assert(counts[i] == expected[i]);
        std::cerr << "Verified cut " << cut << std::endl;
    }
};
} // namespace

int main() {
    for (auto& row: input) {
        for (auto& v: row) {
            std::cin >> v;
            assert(std::cin);
        }
        assert(-3000000 < row[0] && row[0] < 3000000);
        assert(-3000000 < row[1] && row[1] < 3000000);
        assert(-30000000000000000LL < row[2] && row[2] < 30000000000000000LL);
    }
    for (int cut=105; cut>=20; --cut)
        Search{}.run(cut);
}

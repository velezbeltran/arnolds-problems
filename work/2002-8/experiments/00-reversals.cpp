// Finite exhaustive checks on reversal permutations, written independently
// of the induction and geometry arguments. See proofs/00-verdict.md.
// Compile with c++ -std=c++17 -O3. No arguments runs a small smoke test.
// --long includes larger exact totals, with a 45-minute budget.
#include <algorithm>
#include <array>
#include <chrono>
#include <cmath>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

using count_t = unsigned long long;
using clock_type = std::chrono::steady_clock;
static auto start = clock_type::now();

struct Totals {
    count_t number = 0, transitive = 0, rotation = 0, other = 0;
};

// If a site lies in [a,b) its image in a reversed list of blocks
// is n-b+(site-a). This preserves the order inside each block.
struct Check {
    int k, n;
    std::array<int, 8> cuts{};
    std::array<int, 512> image{};
    std::array<bool, 512> seen{};
    Totals answer;

    void observe() {
        int common = 0, block_gcd = 0, odd = 0;
        for (int i=0; i<k; ++i) {
            int a=cuts[i], b=cuts[i+1], step=n-b-a;
            common = std::gcd(common, step);
            block_gcd = std::gcd(block_gcd, b-a);
            odd += (b-a)%2;
            std::iota(image.begin()+a, image.begin()+b, n-b);
        }
        int height = 0, shortest = n, longest = 0;
        std::fill_n(seen.begin(), n, false);
        for (int i=0; i<n; ++i) {
            if (seen[i]) continue;
            ++height;
            int pos = i, length = 0;
            do {
                seen[pos] = true;
                pos = image[pos];
                ++length;
            } while (pos != i);
            shortest = std::min(shortest, length);
            longest = std::max(longest, length);
        }
        if (common < 1 || height < common || (height == common && longest-shortest > 1))
            throw std::runtime_error("residue splitting");
        if (height == 1 && (odd < 1 || odd > 2))
            throw std::runtime_error("transitive parity");
        if (k == 3 && (height != common || longest-shortest > 1))
            throw std::runtime_error("three-block formula");
        if (!(k%2) && common != block_gcd)
            throw std::runtime_error("even kernel");
        const bool exact = height == common && n%height == 0;
        if (exact && (shortest != longest || block_gcd != height))
            throw std::runtime_error("dilation not detected");
        ++answer.number;
        answer.transitive += (height == 1);
        answer.rotation += (shortest == longest);
        answer.other += (shortest == longest && !exact);
        if ((answer.number & 65535) == 0 && clock_type::now()-start > std::chrono::minutes(45))
            throw std::runtime_error("time budget, incomplete");
    }

    void enumerate(int at) {
        if (at==k) {
            cuts[k]=n;
            observe();
            return;
        }
        for (int i=cuts[at-1]+1; i<=n-(k-at); ++i) {
            cuts[at]=i;
            enumerate(at+1);
        }
    }

    void run() {
        enumerate(1);
        count_t count = 1;
        for (int i=1; i<k; ++i) count = count*(n-i)/i;
        if (count != answer.number) throw std::runtime_error("composition count");
        std::cout << k << ' ' << n << ' ' << count << ' ' << answer.transitive
                  << ' ' << answer.rotation << ' ' << answer.other << std::endl;
    }
};

int main(int argc, char *argv[]) {
    bool large = argc==2 && std::string(argv[1])=="--long";
    if (argc>1 && !large) return 2;
    std::cout << "blocks n compositions transitive cyclic outside_dilations" << std::endl;
    for (int k=3; k<=7; ++k)
        for (int n=k; n<=21; ++n)
            Check{k,n,{}, {}, {}, {}}.run();
    if (large) {
        for (int n: {59,60,61,119,120,121,239,240,241,479,480,481})
            Check{4,n,{}, {}, {}, {}}.run();
        for (int n: {59,60,61,119,120,121,149,150,151})
            Check{5,n,{}, {}, {}, {}}.run();
        for (int n: {59,60,61,89,90,91})
            Check{6,n,{}, {}, {}, {}}.run();
    }
}

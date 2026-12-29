// Integer witness for the basic three- and four-term logarithmic tests.
// Read 02-ranks36.py output on stdin. Pass 04-log36.txt as the argument.
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>

#ifdef NDEBUG
#error Compile with assertions enabled.
#endif

constexpr int n = 37;
int sign[n][n][n], weight[n][n][n];

struct Check {
    int count[2]{}, greatest[2]{-5000000, -5000000};

    void add(int s, int w) {
        if (!s) return;
        int i = (s > 0);
        ++count[i];
        greatest[i] = std::max(greatest[i], w);
    }
    void product(int s, int a, int b, int c, int d, int e, int f) {
        add(s * sign[a][b][c] * sign[d][e][f],
            weight[a][b][c] + weight[d][e][f]);
    }
    void tally(std::array<int, 3> &result) const {
        assert(count[0] && count[1]);
        if (count[0] == 1 && count[1] == 1) {
            assert(greatest[0] == greatest[1]);
            ++result[0];
        } else if (count[0] == 1 || count[1] == 1) {
            int i = (count[1] == 1);
            assert(greatest[i] > greatest[1-i]);
            ++result[1];
        } else {
            ++result[2]; // no single-product side
        }
    }
};

int main(int argc, char **argv) {
    assert(argc == 2);
    std::ifstream input(argv[1]);
    int zeros = 0;
    for (int row = 1; row <= 112; ++row)
        for (int i = 0; i < n; ++i)
            for (int j = i+1; j < n; ++j)
                for (int k = j+1; k < n; ++k) {
                    int s, w;
                    assert(std::cin >> s);
                    if (row != 34) continue;
                    assert(input >> w);
                    assert(-1000000 <= w && w <= 1000000);
                    assert(-1 <= s && s <= 1);
                    zeros += (s == 0);
                    int a = i, b = j, c = k;
                    for (int r = 0; r < 3; ++r) {
                        sign[a][b][c] = s;
                        sign[b][a][c] = -s;
                        weight[a][b][c] = weight[b][a][c] = w;
                        int t = a; a = b; b = c; c = t;
                    }
                }
    assert(zeros == 9);
    std::cin >> std::ws;
    input >> std::ws;
    assert(std::cin.eof() && input.eof());
    std::array<int, 3> three{}, four{};
    for (int a = 0; a < n; ++a)
        for (int b = a+1; b < n; ++b)
            for (int c = b+1; c < n; ++c)
                for (int d = c+1; d < n; ++d)
                    for (int e = 0; e < n; ++e) {
                        if (e == a || e == b || e == c || e == d) continue;
                        Check p;
                        p.product( 1, e,a,b, e,c,d);
                        p.product(-1, e,a,c, e,b,d);
                        p.product( 1, e,a,d, e,b,c);
                        p.tally(three);
                        for (int f = e+1; f < n; ++f) {
                            if (f == a || f == b || f == c || f == d) continue;
                            Check q;
                            q.product( 1, e,f,a, b,c,d);
                            q.product(-1, e,f,b, a,c,d);
                            q.product( 1, e,f,c, a,b,d);
                            q.product(-1, e,f,d, a,b,c);
                            q.tally(four);
                        }
                    }
    for (auto v : {three, four})
        std::cout << v[0] << ' ' << v[1] << ' ' << v[2] << '\n';
}

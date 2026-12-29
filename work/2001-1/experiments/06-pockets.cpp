// Exact replay of 06-pockets.txt or 06-nested.txt. Requires C++20 and signed __int128.
#include <algorithm>
#include <array>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <memory>
#include <string>
#include <vector>
using namespace std;
using I = __int128;
using Poly = vector<I>;
using Polys = array<Poly,9>;
using Coords = array<I,6>;

void require(bool ok) {
    if (!ok) {
        cerr << "Invalid certificate\n";
        exit(1);
    }
}

int degree[6], stride[6], size0;
int nodes, leaves, guards, depth;
struct Node {
    int axis=-1, mask=0;
    array<long long,9> weights{};
    unique_ptr<Node> child[2];
};

int read_int(istream& in) {
    int i;
    require(bool(in >> i));
    return i;
}

void parse(Node& n, istream& in, int d) {
    require(++nodes<=10000 && d<=110);
    depth=max(depth,d);
    char c;
    require(bool(in >> c));
    if (c>='0' && c<='5') {
        n.axis=c-'0';
        for (auto& child:n.child) {
            child=make_unique<Node>();
            parse(*child,in,d+1);
            n.mask |= child->mask;
        }
        return;
    }
    ++leaves;
    if (c=='G') {
        ++guards;
        return;
    }
    require(c=='L' || c=='F');
    do {
        int j=read_int(in);
        if (j==-1 && c=='L') break;
        require(j>=0 && j<9 && !n.weights[j]);
        auto& x=n.weights[j];
        if (c=='L') require(bool(in >> x));
        else x=1;
        require(0<x && x<=(1LL<<35));
        n.mask |= 1<<j;
    } while (c=='L');
    require(n.mask!=0);
}

// In-place half-interval restriction in the normalized Bernstein basis.
// Each signed shift rounds the average down, preserving lower bounds.
void cut(Poly& v,int j,int side) {
    int d=degree[j], k=stride[j];
    for (int a=0;a<size0;a+=k*(d+1)) for (int b=a;b<a+k;++b)
        for (int level=0;level<d;++level) for (int t=d;t>level;--t) {
            int i=b+(side ? d-t : t)*k;
            v[i]=(v[i]+v[i+(side ? k : -k)])>>1;
        }
}

void verify(int chart,const Node& n,const Polys& p,Coords lo,Coords unit) {
    if (n.axis>=0) {
        int j=n.axis;
        for (int side=0;side<2;++side) {
            const Node& child=*n.child[side];
            Polys q;
            for (int i=0;i<9;++i) if (child.mask & (1<<i)) {
                q[i]=p[i];
                cut(q[i],j,side);
            }
            auto a=lo, b=unit;
            a[j]=2*a[j]+side;
            b[j]*=2;
            verify(chart,child,q,a,b);
        }
    } else if (n.mask==0) {
        if (chart==3) {
            for (int j:{0,3,4,5}) require(10000*lo[j]>=9999*unit[j]);
            require(10000*lo[1]>=5999*unit[1] && 10000*(lo[1]+1)<=6001*unit[1]);
            require(10000*(lo[2]+1)<=unit[2]);
            return;
        }
        require(chart==0);
        require(32*lo[0]>=7*unit[0] && 32*(lo[0]+1)<=9*unit[0]);
        for (int j:{1,2}) require(16384*(lo[j]+1)<=unit[j]);
        for (int j:{3,4}) require(4*(lo[j]+1)<=3*unit[j]);
        require(64*lo[5]>=unit[5]);
    } else {
        Poly sums(size0);
        for (int j=0;j<9;++j) if (n.weights[j])
            for (int i=0;i<size0;++i) sums[i]+=n.weights[j]*p[j][i];
        require(*min_element(sums.begin(),sums.end())>=0);
    }
}

int main(int argc,char** argv) {
    require(argc==2 || (argc==3 && string(argv[2])=="nested"));
    const bool nested=argc==3;
    ifstream in(argv[1]);
    for (int chart=nested ? 3 : 0;chart<(nested ? 4 : 3);++chart) {
        require(read_int(cin)==chart);
        for (auto& d:degree) {
            d=read_int(cin);
            require(1<=d && d<=14);
        }
        size0=1;
        for (int i=5;i>=0;--i) {
            stride[i]=size0;
            size0*=degree[i]+1;
        }
        require(size0<=16200);
        Polys p;
        for (auto& f:p) {
            f.resize(size0);
            for (auto& v:f) {
                string num;
                require(bool(cin >> num));
                bool neg=num[0]=='-';
                require(num.size()>size_t(neg));
                for (size_t i=neg;i<num.size();++i) {
                    require('0'<=num[i] && num[i]<='9');
                    v=10*v+(num[i]-'0');
                    require(v<=(I(1)<<87));
                }
                if (neg) v=-v;
            }
            if (chart==2) { cut(f,3,1); cut(f,3,1); }
        }
        nodes=leaves=guards=depth=0;
        Node root;
        parse(root,in,0);
        verify(chart,root,p,{},Coords{1,1,1,1,1,1});
        cout << chart << " leaves " << leaves << " depth " << depth
             << " analytic " << guards << endl;
    }
    string extra;
    require(!(in >> extra) && !(cin >> extra));
}

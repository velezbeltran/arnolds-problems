// Second reflection case. Uses the same exact certificate test as 05-mirror.
// The first-half sweep adapts the symmetry search of reviewer 01.
#define main mirror_without_fixed_lines
#include "05-mirror.cpp"
#undef main

int rev(int i) {
    if(i==32) return i;
    if(i%4==2 || i==16) return 32-i;
    if(i%4==1 || i==15) return 30-i;
    return 31-i;
}
namespace fixed_sweep {
using Word=array<int,78>;
Word path;
vector<Word> words;
long long visits=0;
int p[32],pos[32],group[32];
bool legal(int a,int b) {
    return group[a]<group[b]&&pos[rev(b)]<pos[rev(a)];
}
void put_slot(int i,int a) { p[i]=a; pos[a]=i; }
void dfs(int low,int depth) {
    ++visits;
    if(depth==78) {
        int c=pos[0];
        if(c<1||c>=30||p[c-1]!=15||p[c+1]!=31||p[c+2]!=16) return;
        for(int i=0;i<32;i+=2)
            if(i!=c-1&&i!=c+1&&rev(p[i])!=p[i+1]) return;
        words.push_back(path);
        return;
    }
    for(int i=low;i<30;i+=2) {
        int a=p[i-1],b=p[i],c=p[i+1],d=p[i+2];
        if(!legal(a,c)||!legal(b,c)||!legal(b,d)) continue;
        if(rev(b)==c) continue;
        if((b==0)!=(rev(a)==c)||(c==31)!=(rev(b)==d)) continue;
        if(b==0&&c==31) continue;
        bool bad=false;
        if(b==0) {
            for(int j=0;j<i-1;j++) if(pos[rev(p[j])]>=i-1) bad=true;
            if((pos[15]<i-1)!=(pos[16]<i-1)) bad=true;
        }
        if(c==31) {
            for(int j=i+3;j<32;j++) if(pos[rev(p[j])]<i+3) bad=true;
            if((pos[15]>=i+3)!=(pos[16]>=i+3)) bad=true;
        }
        if(bad) continue;
        put_slot(i-1,c); put_slot(i,a); put_slot(i+1,d); put_slot(i+2,b);
        path[depth]=i;
        dfs(max(1,i-2),depth+1);
        put_slot(i-1,a); put_slot(i,b); put_slot(i+1,c); put_slot(i+2,d);
    }
}
void generate() {
    for(int i=0;i<32;i++) {
        group[i]=i-(i%4==2||i==16);
        put_slot(i,i^1);
    }
    dfs(1,0);
    cout<<"visits "<<visits<<", words "<<words.size()<<endl;
    assert(words.size()==3220);
}
}
void fixed_rules(const fixed_sweep::Word &word) {
    rules.clear(); ge.clear(); nvar=0;
    int o[32][32]={},p[32],g[32],time=0;
    iota(p,p+32,0);
    auto cross=[&](int i) {
        assert(p[i]<p[i+1]);
        o[p[i]][p[i+1]]=++time; swap(p[i],p[i+1]);
    };
    for(int i=0;i<32;i+=2) cross(i);
    auto K=[&](int i){cross(i);cross(i-1);cross(i+1);};
    for(int i:word)K(i);
    int c=find(p,p+32,0)-p;
    assert(c>=1&&c<30&&p[c-1]==15&&p[c+1]==31&&p[c+2]==16);
    K(c);
    for(auto it=word.rbegin();it!=word.rend();++it)K(*it);
    assert(time==487);
    for(int i=0;i<32;i++)assert(p[i]==rev(i));
    g[0]=0;
    for(int i=1;i<32;i++) g[i]=g[i-1]+(o[i-1][i]!=0);
    for(int i=0;i<32;i++) assert(g[i]+g[31-i]==22);

    // For a parallel pair a,b use representative vectors with
    // b-a equal to the infinity vector up to sign.
    map<array<int,3>,int> codes;
    auto code=[&](int a,int b,int c) {
        array<int,3> key{a,b,c}, reflected{rev(c),rev(b),rev(a)};
        sort(reflected.begin(),reflected.end());
        if(c==I||g[a]==g[b]||g[b]==g[c]) {
            int x=g[a],y=c==I?g[b]:g[c];
            key={x,y,I}; reflected={22-y,22-x,I};
        }
        return codes.emplace(min(key,reflected),codes.size()).first->second;
    };
    for(int a=0;a<32;a++) for(int b=a+1;b<32;b++) {
        for(int c=b+1;c<32;c++) {
            assert(o[a][c]);
            int s=(o[a][b]&&o[a][b]<o[a][c])?1:-1;
            put(a,b,c,s,code(a,b,c));
        }
        put(a,b,I,g[a]<g[b]?1:0,code(a,b,I));
    }
    nvar=codes.size();
    for(int e=0;e<n;e++) {
        if(e>rev(e)) continue;
        vector<int> order;
        int sign[n];
        for(int a=0;a<n;a++) if(a!=e) {
            bool duplicate=false;
            for(int b:order) if(!chi[e][a][b]) duplicate=true;
            if(!duplicate) {
                sign[a]=order.empty()?1:chi[e][order.front()][a];
                order.push_back(a);
            }
        }
        auto precedes=[&](int a,int b) { return chi[e][a][b]*sign[a]*sign[b]>0; };
        // Insertion avoids relying on the comparator to certify an order.
        int l=order.size();
        for(int i=2;i<l;i++)
            for(int j=i;j>1&&precedes(order[j],order[j-1]);j--)
                swap(order[j],order[j-1]);
        for(int i=0;i<l;i++) for(int j=i+2;j<l;j++) {
            if(i==0&&j==l-1) continue;
            int a=order[i],b=order[(i+1)%l],c=order[j],d=order[(j+1)%l];
            auto check=[](int e,int a,int b,int c,int d) {
                int s=chi[e][a][c]*chi[e][b][d];
                assert(s&&s==chi[e][a][d]*chi[e][b][c]&&s==chi[e][a][b]*chi[e][c][d]);
                return Rule{id[e][a][c],id[e][b][d],id[e][a][d],id[e][b][c]};
            };

            Rule r=check(e,a,b,c,d),t=check(rev(e),rev(a),rev(b),rev(c),rev(d));
            assert(r.a==t.a&&r.b==t.b&&r.c==t.c&&r.d==t.d);
            rules.push_back(r);
            Row u;
            u[r.a]++; u[r.b]++; u[r.c]--; u[r.d]--;
            for(auto it=u.begin();it!=u.end();)
                if(!it->second) it=u.erase(it); else ++it;
            ge.push_back(u);
        }
    }
}

int main() {
    fixed_sweep::generate();
    int index=0,bad=0;
    for(auto &word:fixed_sweep::words) {
        fixed_rules(word);
        ++index;
        if(!opt(700)&&!opt(3000)&&!opt(8000)) {
            cout<<"unchecked "<<index<<endl;
            ++bad;
        }
        if(index%100==0) cout<<"tested "<<index<<endl;
    }
    cout<<"verified "<<index-bad<<" of "<<index<<endl;
    return bad?1:0;
}

// Independent re-enumeration for the angular proof. C++17.
// Rebase before each operation; face names are birth times or zero for center.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <string>
#include <unordered_set>
using namespace std;

struct Entry {
    int label, lift, face, count;
};
struct Period {
    int n=2, charged=0;
    Entry p[8]{};
    Period rotate(int i) const {
        Period w=*this;
        for(int j=0;j<n;j++){
            w.p[j]=p[(j+i)%n];
            w.p[j].lift+=(j+i>=n)-p[i].lift;
        }
        return w;
    }
};
int velocity(int a){return (a%2?1:-1)*(a/2+1);}
struct Check {
    int kind; // 0 white, 1 black, 2 exceptional quadrilateral
    array<int,4> phase{},depths{};
    unordered_set<string> seen;
    long long states=0;
    int lists=0;
    bool ordered(Entry a,Entry b) const {
        if(kind!=2&&a.label%2!=b.label%2)return true;
        int d=4*(a.lift-b.lift)+phase[a.label/2]-phase[b.label/2];
        if(kind==2)d+=14*((a.label%2)-(b.label%2));
        return d<0||(d==0&&velocity(a.label)>velocity(b.label));
    }
    string key(const Period &s,int depth) const {
        int k=0;
        while(s.p[k].label!=0)++k;
        Period w=s.rotate(k);
        string a;
        a.push_back(char(depth));a.push_back(char(w.charged));
        for(int i=0;i<w.n;i++){
            auto x=w.p[i];
            int mask=0;
            if(x.face>=0)for(int j=0;j<w.n;j++)if(w.p[j].face==x.face)mask|=1<<j;
            assert(x.lift>=-120&&x.lift<=120);
            a.push_back(char(x.label));a.push_back(char(x.lift));
            a.push_back(char(mask));a.push_back(char(x.count+16*(x.face==0)));
        }
        return a;
    }
    bool corner(Period &w,int face){
        assert(face>=0);
        int count=0;
        for(int i=0;i<w.n;i++)if(w.p[i].face==face)count=++w.p[i].count;
        if(face==0)return count<=4;
        if(count<=2)return true;
        return kind==2&&++w.charged<=1;
    }
    void cross(Period w,int depth){
        auto a=w.p[0],b=w.p[1];
        if(velocity(a.label)<=velocity(b.label)||!ordered(b,a))return;
        if(a.face<0){
            if(!corner(w,w.p[w.n-1].face)||!corner(w,b.face))return;
        }else{
            bool last=true;
            for(int i=1;i<w.n;i++)if(w.p[i].face==a.face)last=false;
            if(last&&a.face!=0&&a.count<2)return;
            if(!last&&!corner(w,a.face))return;
            w.p[0].face=depth+2;w.p[0].count=1;
        }
        swap(w.p[0].label,w.p[1].label);
        swap(w.p[0].lift,w.p[1].lift);
        visit(w,depth+1);
    }
    void insert(const Period &w,int depth){
        // New branches go after this entire period. The old minus and
        // plus labels 0 and 1 give a deliberately loose range of lifts.
        int low=0,high=0;
        for(int i=0;i<w.n;i++){
            if(w.p[i].label==1)low=w.p[i].lift;
            if(w.p[i].label==0)high=w.p[i].lift+1;
        }
        for(int k=low;k<=high;k++){
            int n=w.n;
            Entry l={n,k,w.p[n-1].face<0?depth+2:-1,0};
            Entry r={n+1,k,w.p[n-1].face,w.p[n-1].count};
            bool ok=true;
            for(int i=0;i<n;i++){
                Entry a=w.p[i];
                if(!ordered(a,r))ok=false;
                a.lift++;
                if(!ordered(l,a))ok=false;
            }
            if(!ok)continue;
            Period v=w;
            v.p[v.n++]=l;v.p[v.n++]=r;
            visit(v,depth+1);
        }
    }
    void visit(const Period &s,int depth){
        if(depth>=60)abort();
        if(!seen.insert(key(s,depth)).second)return;
        states++;
        int &d=depths[s.n/2-1];d=max(d,depth);
        for(int k=0;k<s.n;k++){
            Period t=s.rotate(k);
            cross(t,depth);
            if(t.n<8)insert(t,depth);
        }
    }
    void run(int mode){
        kind=mode;
        for(int a=0;a<4;a++)for(int b=0;b<4;b++)
        for(int c=0;c<4;c++)for(int d=0;d<4;d++){
            phase={a,b,c,d};
            auto p=phase;sort(p.begin(),p.end());
            if(kind==2){
                if(p!=array<int,4>{0,0,1,3})continue;
            }else if(p[0]||p[1]>1||p[2]>p[1]+1||p[3]>p[2]+1)continue;
            lists++;seen.clear();
            Period s;
            s.p[0]={0,0,mode==1?-1:1,0};
            s.p[1]={1,0,mode==1?0:-1,0};
            visit(s,0);
        }
        cout<<lists<<" "<<states;
        for(int n:depths)cout<<" "<<n;
        cout<<"\n";
    }
};
int main(){for(int i=0;i<3;i++){Check test;test.run(i);}}

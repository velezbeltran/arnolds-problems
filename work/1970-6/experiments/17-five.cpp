// Five-row dual test. C++20, signed arithmetic right shift, assertions enabled.
// clang++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all 17-five.cpp -o five
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
using Z = int64_t;
using Wide = __int128;
constexpr Z D=Z(1)<<32;
Z small(Wide x){assert(x>=-1024*D && x<=1024*D); return Z(x);}
struct I{
    Z l,h;
    I(int a=0):l(D*a),h(D*a){}
    I(Z a,Z b):l(a),h(b){assert(a<=b);}
};
I operator+(I a,I b){return {small(a.l+b.l),small(a.h+b.h)};}
I operator-(I a,I b){return {small(a.l-b.h),small(a.h-b.l)};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){
    auto [m,M]=std::minmax({Wide(a.l)*b.l,Wide(a.l)*b.h,Wide(a.h)*b.l,Wide(a.h)*b.h});
    return {small(m>>32),small(-((-M)>>32))};
}
I sq(I a){I b=a*a;return {std::max(Z(0),b.l),b.h};}
I inv(I a){
    assert(a.l>0);
    return {small(Wide(D)*D/a.h),small((Wide(D)*D+a.l-1)/a.l)};
}
Z rt(Z x){
    Z lo=0,hi=4*D;
    assert(0<=x && x<16*D);
    while(lo+1<hi){
        Z y=(lo+hi)/2;
        if(Wide(y)*y<=Wide(x)*D) lo=y; else hi=y;
    }
    return lo;
}
I root(I a){return {rt(a.l),rt(a.h)+1};}
struct V{I x,y;};
V operator+(V p,V q){return {p.x+q.x,p.y+q.y};}
V operator*(I d,V q){return {d*q.x,d*q.y};}
I cross(V p,V q){return p.x*q.y-p.y*q.x;}
I norm(V p){return sq(p.x)+sq(p.y);}
I entry(V p,V q,bool same,V k,V dir){
    I a=cross(p,dir),b=cross(q,dir);
    I M=(1-norm(k))*sq(a)*sq(b);
    for(int i:{-1,1}) for(int j:{-1,1}){
        if(same && i!=j)continue;
        V r=I(i)*p,t=I(j)*q;
        I len=norm(k+r+t);
        I mul=inv({std::max(D/5,len.l),std::max(D/5,len.h)})-1;
        I u=cross(r,k+t)*I(j)*b+cross(t,k+r)*I(i)*a;
        M=M+mul*sq(u)*inv(same?I(16):I(8));
    }
    return M;
}
Z count=0,minPivot=D;
bool check(I r,I s,I t){
    I b=root(1-sq(t))*inv(2),x=root(1-sq(b));
    V p[]={{1,0},{x,b},{-x,b},{t,2*b},{-t,2*b}};
    V k={s,b},dir=inv(root(norm(k)))*k;
    Z A[5][5];
    for(int i=0;i<5;i++) for(int j=i;j<5;j++){
        I z=entry(p[i],p[j],i==j,{r,0},{1,0})+entry(p[i],p[j],i==j,k,dir);
        A[i][j]=i==j?z.l:std::min(Z(0),z.l);
    }
    Z m=D;
    for(int i=0;i<5;i++){
        m=std::min(m,A[i][i]);
        if(m<=D/1000)return false;
        for(int j=i+1;j<5;j++) for(int h=j;h<5;h++){
            Wide loss=(Wide(A[i][j])*A[i][h]+A[i][i]-1)/A[i][i];
            if(loss>10*D)return false;
            A[j][h]-=Z(loss);
        }
    }
    minPivot=std::min(m,minPivot);
    return true;
}
void certify(I r,I s,I t,int depth=0){
    if(check(r,s,t)){count++;return;}
    assert(depth<60);
    I a[]={r,s,t};
    int j=0;
    for(int i=1;i<=2;i++) if(a[i].h-a[i].l>a[j].h-a[j].l)j=i;
    Z h=a[j].h,mid=(a[j].l+h)/2;
    a[j].h=mid; certify(a[0],a[1],a[2],depth+1);
    a[j]={mid,h}; certify(a[0],a[1],a[2],depth+1);
}
int main(){
    certify({0,D/5+1},{0,D/10+1},{0,51*D/100+1});
    std::printf("%lld boxes, min pivot %lld / 2^32\n",(long long)count,(long long)minPivot);
}

#include "05-nome.h"
#include <random>
int main(){
 std::mt19937_64 r(0);
 long long q,w;
 for(int i=0;i<100000;i++){
    long long p=r()%(25LL<<58), f=static_cast<long long>(r()%((1LL<<59)/5))-(1LL<<58)/5;
    nome05::compute(i%3-1,p,f,q,w);
 }
}

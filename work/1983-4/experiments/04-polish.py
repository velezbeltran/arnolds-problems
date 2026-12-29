"""Generate a trial integer dependency recovery tool, using 01-eight-build.py."""
from pathlib import Path
import subprocess
import sys

base = Path(__file__).with_name('01-eight-build.py')
source = subprocess.check_output([sys.executable,base,'retry'],text=True).split('bool opt')[0]
source = source.replace('1.e9','1.e13').replace('w[i]>1e6','w[i]>100')
source = source.replace('if(!rem&&total)cout<<"Support "<<total<<", ";',
                        'if(!rem&&total){for(auto a:z)cout<<a<<" ";cout<<endl;}')
print(source)
print("""
int main(){
 int m; cin>>nvar>>m; ge.resize(m); vector<double>w(m);
 for(int i=0;i<m;i++){
  int n;cin>>n>>w[i];
  for(int j=0;j<n;j++){int k,c;cin>>k>>c;ge[i][k]=c;}
 }
 assert(cin);
 for(double scale:{10.,1.,50.,.05}){
  vector<double>v=w;for(auto&x:v)x*=scale;
  for(double tol:{1e-6,1e-5,1e-7,1e-8,1e-9,1e-10,.0001,.0005,.001})
   if(verify(v,tol))return 0;
  if(improve(v,12))return 0;
 }
 return 1;
}
""")

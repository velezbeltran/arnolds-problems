"""Build a specialized copy of 01-nine.cpp for the eight-pair sign groups."""
from pathlib import Path
import sys

assert sys.argv[1:] in (["first"], ["retry"])
retry = sys.argv[1]=="retry"

source = Path(__file__).with_name('01-nine.cpp').read_text()

def change(old, new):
    global source
    assert source.count(old) == 1, old
    source = source.replace(old, new)

change('03-chirotopes.py', '01-eight.py')
change('proofs/01-nine.md.', 'proofs/01-eight.md.')
change('n=33;', 'n=37;')
change('cases<25;', 'cases<319;' if retry else 'cases<1071;')
change('v>1)throw', 'v>2)throw')
change('put(i,j,k,v,nvar++);', 'assert(v!=2 || k==n-1); put(i,j,k,v,nvar++);')
anchor = 'for(int a=0;a<n;a++)if(a!=e){'
change(anchor, anchor + """
    // 2 denotes an unknown determinant at H. At an old pivot, drop H
    // if any unknown occurs. At H, drop every label with an unknown.
    if(a==n-1 || e==n-1){
      bool omit=false;
      for(int j=0;j<n;j++)if(abs(chi[e][a][j])==2)omit=true;
      if(omit)continue;
    }""")
start = source.index('bool improve')
end = source.index('// Accelerated descent')
source = source[:start] + """bool improve(vector<double> w,int remaining=0){
 vector<double>r(nvar),d(nvar),s(nvar),diag(nvar),a(ge.size());
 vector<int> ix,p,e,v;
 for(int i=0;i<w.size();i++)if(w[i]>(remaining==12||!remaining?.0001:.0000001)){
  ix.push_back(i);p.push_back(e.size());
  for(auto z:ge[i]){int j=z.first;double u=z.second;r[j]+=w[i]*u;diag[j]+=u*u;
   e.push_back(j);v.push_back(z.second);}
 }else w[i]=0;
 p.push_back(e.size());double rr=0;
 for(int j=0;j<nvar;j++){diag[j]=1/max(1.,diag[j]);d[j]=diag[j]*r[j];rr+=r[j]*d[j];}
 for(int t=0;t<1600;t++){
  fill(s.begin(),s.end(),0.);
  double yy=0;
  for(int i=0;i<ix.size();i++){
   double z=0;for(int k=p[i];k<p[i+1];k++)z+=d[e[k]]*v[k];
   a[i]=z;yy+=z*z;
   for(int k=p[i];k<p[i+1];k++)s[e[k]]+=z*v[k];
  }
  if(rr<1.e-20||yy<1.e-30)break;
  double g=rr/yy,h=0;
  for(int i=0;i<ix.size();i++)w[ix[i]]-=g*a[i];
  for(int j=0;j<nvar;j++){r[j]-=g*s[j];h+=diag[j]*r[j]*r[j];}
  for(int j=0;j<nvar;j++)d[j]=diag[j]*r[j]+d[j]*(h/rr);
  rr=h;
 }
 // A negative coordinate cannot be used in the final certificate.
 // Drop it and reproject when the first two attempts have failed.
 if(remaining>1&&*min_element(w.begin(),w.end())< -1.e-7)
    return improve(w,remaining-1);
 return verify(w,.00000001);
}

""" + source[end:]
change('it<=140001', 'it<=100000' if retry else 'it<=6401')
change('if(it%5000==0){if(improve(weights))return true;', """
   if(it==3000 || it==6400){
      if(improve(weights))return true;
   }
   if(it==1280 || it==3000 || it==6400 || it%15000==0){
      if(improve(weights,12))return true;""")
if not retry:
    change('if(it==1280 || it==3000 || it==6400 || it%15000==0)', 'if(false)')
print(source)

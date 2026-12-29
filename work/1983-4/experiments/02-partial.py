"""Run 01-nine.cpp with incomplete input. See 02-fourteen44.md.

A row consists of (sign, known) pairs over increasing triples. In particular
an unknown sign has a NONZERO placeholder and known=0. No constraint may use
one. Candidate sorting uses an anchor in the second half of the arrangement.
"""
import subprocess
import sys
import tempfile
from pathlib import Path

if not __debug__:
    raise RuntimeError("Keep assertions enabled")
q, cases = map(int, sys.argv[1:3])
expanded = set(map(int, sys.argv[3:]))
n = 2*q+1
assert 3 <= q <= 22 and cases >= 1
source = Path(__file__).with_name('01-nine.cpp').read_text()


def change(old, new):
    global source
    assert source.count(old) == 1
    source = source.replace(old, new)


change('n=33;', f'n={n}; bool known[n*n*n];')
change('cases<25;', f'cases<{cases};')
change('put(i,j,k,v,nvar++);', '''int kflag;
   if(!(cin>>kflag) || (kflag!=0 && kflag!=1) || (!kflag && !v))
     throw runtime_error("bad knowledge flag");
   known[nvar]=kflag;
   put(i,j,k,v,nvar++);''')
change('assert(chi[e][a][j]&&chi[e][a][k]);', '''
        assert(known[id[e][a][b]] && known[id[e][a][j]] &&
               known[id[e][b][j]] && known[id[e][a][k]] &&
               known[id[e][b][k]]);
        assert(chi[e][a][j] && chi[e][a][k]);''')
change('assert(p.size()>1);', '''assert(p.size()>1);
  if(e<n/2){
    for(int i=0;i<p.size();i++)if(p[i]==n/2){swap(p[0],p[i]);break;}
    for(int i=1;i<p.size();i++)sign[p[i]]=chi[e][p[0]][p[i]];
  }''')
change('if(chi[e][a][b]*sign', 'if(!known[id[e][a][b]] || chi[e][a][b]*sign')
start = source.index('    assert(chi[e][a][c]&&')
end = source.index('    Row u;', start)
change(source[start:end], '''    if(!known[id[e][a][b]] || !known[id[e][c][d]] ||
       !known[id[e][a][c]] || !known[id[e][a][d]] ||
       !known[id[e][b][c]] || !known[id[e][b][d]])continue;
    int t=chi[e][a][c]*chi[e][b][d];
    if(!t || t!=chi[e][a][d]*chi[e][b][c] ||
             t!=chi[e][a][b]*chi[e][c][d])continue;
''')
# Optional larger collection of consequences at old projections.
# Each trial uses a four-clique of known nonzero brackets. Filtering
# out long arcs reduces work but is not needed for soundness.
change('void gen(){','void gen(bool expanded){')
change('  gen();','  bool expanded; cin >> expanded; gen(expanded);')
change('P[p.first]*M[p.first]==0','!P[p.first] || !M[p.first]')
change('  int l=p.size();', '''
  if(expanded && e<22){
   int l=p.size();
   using U=unsigned long long;
   U km[n]={},between[n][n]={};
   for(int a:p)for(int b:p)if(a!=b&&known[id[e][a][b]])km[a]|=1ULL<<b;
   for(int a:p)for(int b:p)if((km[a]>>b)&1)for(int k:p)
    if((km[a]&km[b])&(1ULL<<k))
     if(chi[e][a][k]*chi[e][b][k]<0)between[a][b]|=1ULL<<k;
   auto edge=[&](int a,int b,int c,int d){
    U good=km[a]&km[b]&km[c]&km[d];
    auto emptyarc=[&](int i,int j,int k){U z=between[i][j];if(z&(1ULL<<k))z=~z;return !(z&good);};
    return emptyarc(a,b,c)&&emptyarc(c,d,a);
   };
   auto consider=[&](int a,int b,int c,int d){
    int t=chi[e][a][c]*chi[e][b][d];
    if(!t||t!=chi[e][a][d]*chi[e][b][c]||t!=chi[e][a][b]*chi[e][c][d]||!edge(a,b,c,d))return;
    Row u;u[id[e][a][c]]++;u[id[e][b][d]]++;u[id[e][a][d]]--;u[id[e][b][c]]--;
    norm(u);ge.push_back(u);
   };
   for(int i=0;i<l;i++)for(int j=i+1;j<l;j++)if((km[p[i]]>>p[j])&1)
   for(int k=j+1;k<l;k++)if(((km[p[i]]&km[p[j]])>>p[k])&1)
   for(int u=k+1;u<l;u++)if(((km[p[i]]&km[p[j]]&km[p[k]])>>p[u])&1){
      int a=p[i],b=p[j],c=p[k],d=p[u];for(int r=0;r<3;r++){
       consider(a,b,c,d); consider(a,d,c,b);
       swap(b,c);swap(c,d);
      }
   }
   continue;
  }
  int l=p.size();''')
payload = sys.stdin.buffer.read().splitlines()
assert len(payload) == cases
rows = b''.join((b'1 ' if j in expanded else b'0 ')+row+b'\n'
                for j,row in enumerate(payload, 1))
with tempfile.TemporaryDirectory() as tmp:
    code = Path(tmp, "checker.cpp")
    binary = Path(tmp, "checker")
    code.write_text(source)
    subprocess.run(['c++', '-std=c++17', '-O3', '-ftrapv', str(code), '-o', str(binary)], check=True)
    subprocess.run([str(binary)], check=True, input=rows)

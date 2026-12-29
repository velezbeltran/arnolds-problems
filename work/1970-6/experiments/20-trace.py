"""Finite physical matrix certificate. See attempts/20-trace.md.
Run without -O using IEEE binary64 (including the BLAS).
"""
from pathlib import Path
import runpy
import os
for name in ['OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OPENBLAS_NUM_THREADS','MKL_NUM_THREADS']:
 os.environ[name]='1'
import numpy as np,time
p=np.pi/2
N=20
M=40
G=84
L=-59
H=65
P=H-L
s0=time.time()
def stamp(*args):
 print(round(time.time()-s0,2),*args,flush=True)
def exp(x):
 x=np.asarray(x);assert np.max(abs(x))<85
 z=x/128
 y=1.
 for j in range(18,0,-1):y=1+z*y/j
 for j in range(7):y=y*y
 return y
def sc(x):
 x=np.asarray(x)
 q=np.rint(x/p)
 r=x-p*q
 z=-r*r
 y=s=1.
 for j in range(10,0,-1):
  y=1+z*y/(2*j*(2*j-1))
  s=1+z*s/(2*j*(2*j+1))
 s=r*s
 o=q.astype(int)
 return np.where(o&2,-1,1)*np.where(o&1,y,s),np.where((o+1)&2,-1,1)*np.where(o&1,s,y)
def radial(u):
 t=exp(u)
 a=np.ones_like(t)
 b=a.copy()
 for j in range(1,17):
  x=2*exp(-np.minimum(78,2*j*j*t))
  a+=x
  b+=(-1)**j*x
 return p*a*a,t/p*b**2*(a**4-b**4)
def phi(m):
 return (np.arange(m)+.5)*(2*p/m)
def profiles(uu):
 t=exp(uu)
 n=int(np.ceil(130/min(t)))
 q=np.arange(1,int(42/min(t))+2,2)
 theta=phi(n)/2
 x=exp(-np.minimum(78,t[:,None]*q))
 d=4*x/((1+x*x)*q)
 # angles may be large, use identity sampled sine from 4n table
 i,j=sc((q[:,None]*(2*np.arange(n)+1)%(8*n))*(p/(2*n)))
 a=d@((1-2*((q//2)%2))[:,None]*j)
 b=d@i
 W=np.array([sc(h*theta) for h in (1,3)])/n
 j=2*np.arange(N)
 A=sc(a[:,None,:]*(j+1)[:,None])[1]
 B=sc(b[:,None,:]*(j+1)[:,None])[0]
 C=sc(a[:,None,:]*(j+2)[:,None])[0]
 D=sc(b[:,None,:]*j[:,None])[1]
 D[:,0,:]/=np.sqrt(2)
 return np.array([np.concatenate([(2*A*w[0])@B.swapaxes(1,2),(2*C*w[1])@D.swapaxes(1,2)],1).reshape(len(t),2,-1) for w in W])
def grid(n):
 return (np.arange(L,H)[:,None]+.5+.5*sc(phi(n))[1])/25
def basis():
 j=2*np.arange(N)
 eig=np.array([((j[:,None]+1)**2+(j+1)**2)/2,((j[:,None]+2)**2+j**2)/2]).reshape(2,-1)
 U=np.stack([profiles(x) for x in grid(M)],axis=1)
 stamp('profiles',U.shape)
 cols=[];reduced=[]
 for i in range(2):
  X=U[:,:,:,i]/np.sqrt(eig[i])
  Y=X.reshape(-1,N*N)[:,1:]
  # compression
  Q=np.linalg.svd(Y[::3],full_matrices=False)[2][:98]
  err=np.max(np.linalg.norm(Y-(Y@Q.T)@Q,axis=1))
  stamp('projection residual',err)
  assert err<1e-10
  assert np.linalg.norm(Q@Q.T-np.eye(len(Q)))<1e-10
  Z=np.eye(len(Q)+1,N*N);Z[1:,1:]=Q
  cols.append(Z)
  reduced.append(X@Z.T)
 return eig,np.array(cols),np.stack(reduced,axis=3)

upper=runpy.run_path(str(Path(__file__).with_name("19-damped.py")))['upper']
eig,B,T=basis()
assert np.sum(1/eig)<16
Y=110.
size=B.shape[1]
J=2*size
Id=np.eye(J)
cm=sc(np.arange(M)[:,None]*phi(M))[1]*2/M
cm[0]*=.5
def cheb(x):
 y=[np.ones_like(x),x]
 for j in range(2,M):y.append(2*x*y[-1]-y[-2])
 return np.array(y).T
xg=sc(phi(G))[1]
jg=np.arange(2,G,2)
wg=(1+2*(1/(1-jg*jg))@sc(jg[:,None]*phi(G))[1])/G
assert min(wg)>0
F=cm@T.reshape(2,P,M,J)
nodes=grid(G)
TG=cheb(xg)@F
K0,m0=radial(nodes)
m0*=wg/25
def invert(r):
 a=np.full_like(r,-2.36);b=np.full_like(r,2.60)
 for it in range(32):
  c=(a+b)/2
  mask=radial(c)[0]>r
  a=np.where(mask,c,a);b=np.where(mask,b,c)
 return (a+b)/2
def f(x):
 return Y*x/(Y-x)
def integral(r,s,cut):
 # cut v=K^{-1}(R), sorted in u; near singular transitions assign favorable-side stub by bounding
 ix=np.floor(cut*25).astype(int)-L
 active=np.unique(ix)
 m=m0.copy()
 m[active]=0
 x=[];w=[];q=[]
 for j in active:
  a=(j+L)/25; b=(j+L+1)/25
  for d in np.r_[np.sort(cut[ix==j]),b]:
   t=(d+a)/2+(d-a)/2*xg
   x.append(t)
   w.append((d-a)*wg)
   q.append(cheb(50*t-2*(j+L)-1)@F[:,j,:,:])
   a=d
 u=np.r_[nodes.ravel(),np.repeat([v.mean() for v in x],G)]
 KS,ms=radial(np.concatenate(x))
 k=np.r_[K0.ravel(),KS]
 mass=np.r_[m.ravel(),np.concatenate(w)*ms]
 c=f(3.55/r)
 d1=np.where(u>cut[0],f(k/np.maximum(1e-3,r-k)),np.where(u>cut[1],0,np.where(u>cut[2],f(-39.99),f(-k/np.maximum(1e-3,k-r)))))
 d3=np.where(u>cut[3],f(k/np.maximum(1,3*r-k)),c)
 dm1=f(-k/(s+k))
 dm3=f(-k/(3*s+k))
 assert abs(sum(mass)-1)<1e-5
 assert np.sum(abs(mass)*(abs(d1-c)+abs(dm1-c)+abs(d3-c)+abs(dm3-c)))<12
 Mx=np.zeros((J,J))
 for i,(dp,dm) in enumerate([(d1,dm1),(d3,dm3)]):
  X=np.vstack([TG[i].reshape(-1,J),*(v[i] for v in q)])
  assert np.max(np.linalg.norm(X,axis=1))<4
  a=X[:,:size];b=X[:,size:]
  plus=mass*(dp+dm-2*c);minus=mass*(dp-dm)
  Mx[:size,:size]+=(a.T*plus)@a
  Mx[size:,size:]+=(b.T*plus)@b
  Mx[:size,size:]+=(a.T*minus)@b
 Mx[size:,:size]=Mx[:size,size:].T
 return Mx
def resonance(lo,hi):
 # chebyshev interval derivative bound via actual local derivative plus 2nd
 mid=(lo+hi)/2
 j=int(np.floor(mid*25))-L
 def val(t,j):
  x=50*t-2*(j+L)-1
  return cheb(np.array([x]))[0]@F[0,j]
 A=val(mid,j)
 # piecewise approx remainder from second derivative
 err=0.
 for q in range(int(np.floor(lo*25))-L,int(np.floor(hi*25))-L+1):
  x=max(lo,(q+L)/25); y=min(hi,(q+L+1)/25)
  Z=np.linalg.norm(F[0,q],axis=1)
  d2=(np.arange(M)**4-np.arange(M)**2)@Z/3
  Z0=max(np.linalg.norm(A-val(t,q)) for t in [x,y])
  err=max(err,Z0+d2*(50*(y-x))**2/8)
 return A,err+3.e-6
def calc(r,s,k):
 t=invert(np.array([.95*s,s,r*40/39,4,r],float))
 cut=t[:4]+np.array([-1,-1,-1,1])*1.e-8
 assert cut[0]>cut[1]>cut[2] and s/r<1.016
 assert np.min(np.diff(np.unique(np.sort(np.r_[cut,np.arange(L,H+1)/25]))))>1e-10
 A=integral(r,s,cut)
 c=f(3.55/r)
 al,err=resonance(t[1]-1e-8,t[4]+1e-8)
 assert np.linalg.norm(al)<4 and err<.025
 eta=err*.75
 loss=.002+err**2/eta
 D=np.zeros_like(A)
 for i in [0,1]:
  C=B[i,1:,1:]
  sl=slice(size*i+1,size*(i+1))
  Mx=(C/(.85-loss-(1+c)/eig[i,1:]))@C.T
  Yx=np.linalg.inv(Mx)
  assert np.linalg.norm(Yx)<11 and np.linalg.norm(Mx@Yx-np.eye(size-1))<1e-10
  D[sl,sl]=Yx
  D[size*i,size*i]=.85-loss+([.144,.284][i]-1-c)/eig[i,0]
 full=np.array([al[:size]@B[0],al[size:]@B[1]])
 norm=np.sqrt(np.sum(full**2*eig/(eig+k*k/2)))
 V=upper(r,s,k)-max(0,norm-err)**2+1e-7
 b=(.85-(1+Y)/(2*N*N))/(1+k*k/(4*N*N))
 assert b>.5 and V>.01
 Z=D-A+np.outer(al,al)/(V/b+eta)
 Z=(Z+Z.T)/2
 try:
  R=np.linalg.cholesky(Z-.0002*Id)
 except np.linalg.LinAlgError:
  return False
 return np.linalg.norm(R)<30 and np.linalg.norm(Z-.0002*Id-R@R.T)<1e-9

def band(r,s,k):
 if calc(r,s,k):
  return 1
 assert s-r>1.e-5,(r,s)
 m=(r+s)/2
 return band(r,m,k)+band(m,s,k)

r=3.9269
total=0
for target,step,k in [(4.25,.005,15),(5.,.01,15),(6.,.025,15),(8.,.05,16),(10.,.1,16),(12.,.125,12),(16.,.16,8),(20.,.22,6),(24.,.30,5)]:
 count=0
 while r<target:
  s=min(r+step,target)
  if target-s<1e-8:s=target
  count+=band(r,s,k)
  r=s
 stamp("through",r,count)
 total+=count
stamp("passed",total)

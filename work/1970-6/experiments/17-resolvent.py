"""Compressed output test. Exploratory only. Requires Python 3 and NumPy.
See ../attempts/17-resolvent.md for normalizations and limitations.
"""
import os
for variable in ("OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS",
                 "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[variable] = "1"

import numpy as np
K0=np.pi/2


def invert(K):
    """Solve AGM(1,a) = K0/K by bisection."""
    lo=np.zeros_like(K)
    hi=np.ones_like(K)
    for _ in range(52):
        a=(hi+lo)/2
        A=np.ones_like(a)
        b=a
        for j in range(8): A,b=(A+b)/2,np.sqrt(A*b)
        cond=K*A< K0
        lo,hi=np.where(cond,a,lo),np.where(cond,hi,a)
    return (lo+hi)/2


def orbit(K,M):
    """Quarter-orbit grid and one-cell measure in K."""
    a=invert(K)
    A=np.ones_like(a)
    b=a
    u=np.zeros_like(a)
    v=np.ones_like(a)
    cs=[]
    for _ in range(8):
        cs.append((A-b)/(A+b))
        u,v=(u+v)/2, (u*b+v*A)/(2*np.sqrt(A*b))
        A,b=(A+b)/2,np.sqrt(A*b)
    w=A/(K0*np.pi*u)
    j=np.arange(-M//8,M//8)
    theta=j*2*np.pi/M
    phi=2**len(cs)*np.broadcast_to(theta,(len(K),len(j)))
    for d in cs[::-1]:
        phi=(phi+np.arcsin(d[:,None]*np.sin(phi)))/2
    t=np.arcsin(np.sqrt(1-a[:,None]**2)*np.sin(phi))
    s=np.arccos(a[:,None]/np.cos(t))
    return j,s+t,s-t,w


def quad(omega,eps,B,J,Q):
    """Gauss quadrature split at every multiplier transition."""
    kr=np.arange(int(omega*J/K0)+3)*K0/omega
    edges=np.unique(np.clip(np.r_[np.arange(2,J,1),kr,kr-np.minimum(.5,eps*(kr-K0)),kr*(1+1/B),K0,J], K0,J))
    # Geometric refinement on the two sides of each pole.
    for center in kr[(kr>K0)&(kr<=J+1)]:
        spread=center*2.**(-np.arange(1,14))
        edges=np.unique(np.clip(np.r_[edges,center-spread,center+spread],K0,J))
    edges=edges[np.r_[True,np.diff(edges)>1e-10]]
    z,w=np.polynomial.legendre.leggauss(Q)
    return ((edges[:-1,None]+edges[1:,None]+np.diff(edges)[:,None]*z)/2).flatten(),(np.diff(edges)[:,None]*w/2).flatten()


def calc(omega=.5,eps=.002,B=1500.,J=13.5,Q=6,N=16,M=256,R=24,rhos=(0,.25,.5,.75,1.,5.,100.),ms=(1,2),gram=True):
    """Unshifted gaps. If gram=True, use the diagonal trace approximation."""
    assert M % 8 == 0 and 2*R < M
    K,v=quad(omega,eps,B,J,Q)
    j,x,y,w=orbit(K,M)
    w*=v
    out=[]
    for m in ms:
        pq=np.array([(p,q) for p in range(1,N+1) for q in range(N) if p*p+q*q<=N*N])
        p,q=pq.T
        D=p*p+q*q
        n=np.arange(-R,R+1)
        n=n[(n-m)%4==0]
        kr=n[:,None]*K0/omega
        C=np.zeros((2,len(p),len(p)),dtype=complex)
        for sign in [1,-1]:
            u=sign*kr
            d=np.minimum(eps*(u-K0),.5)
            mask=(u>K0)&(K<u)&(u-K<d)
            V=np.maximum(u/(u-K),-B)
            V0=(w*(np.where(mask,0,V)-1)).flatten()
            V1=(w*np.where(mask,-u/np.where(d==0,1,d),0)).flatten()
            if sign==1:
                # Complex angular moments of the normalized orbit sums.
                Z=np.empty((len(n),len(K),len(p)),dtype=complex)
                for i in range(0,len(p),16):
                    sel=slice(i,i+16)
                    row=np.zeros((len(K),len(p[sel]),M//4),dtype=complex)
                    for l in range(4):
                        row[:,:,j]=row[:,:,j]+1j**(m*l)*np.exp(1j*(x[:,None,:]*p[None,sel,None]+y[:,None,:]*q[None,sel,None]+m*j*(2*np.pi/M)))
                        x,y=y,-x
                    Z[:,:,sel]=np.fft.ifft(row,axis=2)[:,:,(n-m)//4].transpose(2,0,1)/2
                Z=Z.reshape(-1,len(p))/np.sqrt(D)
            else:
                # In the other cell the translation changes phase and reverses time.
                Z=Z*((-1)**(p+q))
            for c,val in zip(C,[V0,V1]):
                c+=Z.T.conj()@(Z*val[:,None])
        H=np.diag(1-1/D)-C[0]
        if not gram:
            out.append([np.linalg.eigvalsh(H-r*C[1])[0] for r in rhos])
            continue
        U=np.zeros_like(H)
        for mode in [m,m-4]:
            if omega < abs(mode) and K0*abs(mode)/omega < 13.5:
                vec,c=trace_row(mode,omega,N)
                f=vec[p,q]/np.sqrt(D)
                U+=N/c*np.outer(f.conj(),f)
        out.append([np.linalg.eigvalsh(H+r*U)[0] for r in rhos])
    return np.round(out,6)


def trace_row(n,omega,N,M=2048):
    """Trace row and heuristic leading diagonal constant for the Gram tail."""
    K=np.array([K0*abs(n)/omega])
    j,x,y,_=orbit(K,M)
    k=np.arange(N+1)[:,None]
    out=np.zeros((N+1,N+1),complex)
    for l in range(4):
        out+=2*(1j**(n*l))/M*(np.exp(1j*k*x+1j*n*j*2*np.pi/M)@np.exp(1j*k*y).T)
        x,y=y,-x
    if n<0:
        out*=(-1)**(k+k.T)
    return out,2*(omega/abs(n))*np.mean(1/np.hypot(np.sin(x),np.sin(y)))
def checkG(n,omega,N=256):
    """Print diagonal constant, and estimates of N G_N at powers of two."""
    v,c=trace_row(n,omega,N,4096)
    p,q=np.ogrid[:N+1,:N+1]
    D=p**2+q**2
    print(n,omega,round(c,4),end=' ')
    for a in [8,16,32,64,128]:
        mask=(p>0)&(q<N)&(D>a*a)&(D<=N*N)
        print(round(a*(np.sum(abs(v[mask])**2/D[mask])+c/N),4),end=' ')
    print()


if __name__ == "__main__":
    for w in [.5,.75,.9]:
        checkG(1,w)
        print("Frequency", w)
        print("Estimated trace penalties",calc(w))
        print("Collar penalties",calc(w,rhos=(0,5,10,20,100,1000),gram=False))

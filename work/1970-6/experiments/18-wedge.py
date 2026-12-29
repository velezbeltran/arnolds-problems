"""1970-6, second angular character. See ../attempts/18-wedge.md.
Only Python 3 and NumPy. Run this file without arguments.
"""
import os
for name in ("VECLIB_MAXIMUM_THREADS", "OPENBLAS_NUM_THREADS",
             "OMP_NUM_THREADS", "MKL_NUM_THREADS"):
    os.environ[name] = "1"
import numpy as np

PI = 3.141592653589793
HALF = PI/2

# Elementary approximations on the ranges in the accompanying note.
def exponential(x):
    assert np.min(x) >= -82 and np.max(x) <= 82
    u = 1.
    for j in range(18,0,-1):
        u = 1 + x*u/(128*j)
    for _ in range(7):
        u = u*u
    return u

def sinc(x):
    y = x*x
    u = 1.
    for j in range(12,0,-1):
        u = 1 - y*u/(2*j*(2*j+1))
    return u

def sin(x):
    return x*sinc(x)

def asin(x):
    y = x/np.sqrt(2+2*np.sqrt(1-x*x))
    u = 1.
    for j in range(48,0,-1):
        u = 1 + y*y*u*(2*j-1)**2/(2*j*(2*j+1))
    return 2*y*u

def sinh_lower(x):
    y = x*x
    u = 1.
    for j in range(32,0,-1):
        u = 1 + y*u/(2*j*(2*j+1))
    return x*u

def agm(a):
    x = np.ones_like(a)
    y = a
    dx = 0*x
    dy = x.copy()
    for _ in range(12):
        r = np.sqrt(x*y)
        dx, dy = .5*(dx+dy), .5*(x*dy+y*dx)/r
        x, y = .5*(x+y), r
    return x, y, np.maximum(x/dx,y/dy)

def orbit(K):
    low = exponential(-K)
    high = np.minimum(1.,low*8)
    for _ in range(50):
        mid = (low+high)/2
        mask = agm(mid)[0]*K < HALF
        low,high = np.where(mask,mid,low),np.where(mask,high,mid)
    a = (low+high)/2
    assert np.all(agm(a*(1-1.e-9))[0]*K < HALF-1.e-12)
    assert np.all(agm(a*(1+1.e-9))[1]*K > HALF+1.e-12)
    assert np.max(a)<.999
    _,_,md = agm(a*(1+1.e-9))
    density = md*(4/PI**2)*(1+1.e-9)
    # Endpoint enclosures for t(K) using K' at both ends of the a interval.
    g = HALF/K
    al = agm(np.sqrt(1-(a*(1+1.e-9))**2))[1]*(1-1.e-11)
    ah = agm(np.sqrt(1-(a*(1-1.e-9))**2))[0]*(1+1.e-11)
    assert np.max(PI*g/al)<12
    tl = 4*g/sinh_lower(PI*g/al)*(1-1.e-9)
    th = 4*g/sinh_lower(PI*g/ah)*(1+1.e-9)
    return a,density,tl,th

def mul(a,b,c,d):
    return np.minimum.reduce([a*c,a*d,b*c,b*d]),np.maximum.reduce([a*c,a*d,b*c,b*d])

def grams(K,a,h):
    # All pairs of grid intervals at once, split longitudinal variable
    # into short panels to bound memory. x = log((pi/2)/z).
    m = len(K)-1
    DL,DH,VL,VH = (np.zeros((m,m)) for _ in range(4))
    T = np.zeros((len(a),2))
    j0 = 0
    while True:
        ii = np.arange(j0,j0+193)
        z = HALF*exponential(-h*ii)
        sz = sin(z)
        if sz[0]**2 < np.min(a)*.99:
            break
        j0 += len(ii)-1
        A = a[:,None]
        # extend L past the end of the curve by clipping the inner factor.
        # L decreases with K on this extension.
        u = np.minimum(A/sz,np.sqrt(A))
        L = 1/(sinc(z)*np.sqrt(1-u*u))
        q = np.minimum(1,asin(u)/z)
        lo0 = L[:,:-1]*(sinc(z[:-1])/sinc(z[1:]))
        hi0 = L[:,1:]*(sinc(z[1:])/sinc(z[:-1]))
        # The full time enclosures are accumulated for grid endpoints.
        tl = T[:,None,0] + (lo0.cumsum(1)-lo0)*h
        th = T[:,None,1] + hi0.cumsum(1)*h
        T = np.column_stack([tl[:,-1]+h*lo0[:,-1],th[:,-1]])
        lo=lo0[1:,:]*(1-2.e-6)
        hi=hi0[:-1,:]*(1+2.e-6)
        on=sz[1:]**2 >= A[:-1]*(1+2.e-9)
        maybe=sz[:-1]**2 >= A[1:]*(1-2.e-9)
        xlo=np.clip(tl[1:,:]*(1-2.e-6)*PI/K[1:,None],0,HALF)
        xhi=np.clip(th[:-1,:]*(1+2.e-6)*PI/K[:-1,None],0,HALF)
        Fl=np.maximum(0,sin(HALF-xhi)-1.e-10)*on
        Fh=(sin(HALF-xlo)+1.e-10)*maybe
        Wl=lo*PI/K[1:,None]*np.maximum(0,sin(xlo)-1.e-10)*on
        Wh=hi*PI/K[:-1,None]*(sin(xhi)+1.e-10)*maybe
        Vl=lo*PI/K[1:,None]*Fl
        Vh=hi*PI/K[:-1,None]*Fh
        rl=q[1:,:-1]*(1-2.e-6)
        rh=np.minimum(1,q[:-1,1:]*(1+2.e-6))
        pl,ph=mul(Wl,Wh,1/6-rh**2/2,1/6-rl**2/2)
        al,ah=mul(Wl,Wh,1/3-rh+rh**2/2,1/3-rl+rl**2/2)
        L1,H1=4/3*Fl+pl,4/3*Fh+ph
        # upper triangle i <= j. Terms with indefinite first factors use
        # their negative parts for the product with the opposite endpoint.
        DL += (L1@Fl.T+np.minimum(0,L1)@(Fh-Fl).T
               +al@Wl.T+np.minimum(0,al)@(Wh-Wl).T
               +Fl@pl.T+(Fh-Fl)@np.minimum(0,pl).T+Wl@(.5*Wl*rl**2).T)*h
        DH += (H1@Fh.T-np.minimum(0,H1)@(Fh-Fl).T
               +ah@Wh.T-np.minimum(0,ah)@(Wh-Wl).T
               +Fh@ph.T-(Fh-Fl)@np.minimum(0,ph).T+Wh@(.5*Wh*rh**2).T)*h
        VL += ((1-rh)*Vl)@Vl.T*h
        VH += ((1-rl)*Vh)@Vh.T*h
    def sym(B):
        return np.triu(B)+np.triu(B,1).T
    return [sym(B)+d for B,d in [(DL,-1.e-6),(DH,1.e-6),(VL,-1.e-6),(VH,1.e-6)]]

def certify(grid,h,start,stop):
    K=np.unique(np.concatenate(grid))
    assert len(K)<2500
    a,m,t,u=orbit(K)
    assert a[0]>.998
    D,E,V,U=grams(K,a,h)
    print("grid",start,stop,len(K),flush=True)
    tl=t[:-1]
    th=u[1:]
    k=K[1:]
    k0=K[:-1]
    for label,c,d,e in [('N',1.25,1.2,.4),('D',4/3,4/3,0.)]:
        A=c*D+d*V
        B=c*E+d*U
        outputs=[]
        for j in range(np.searchsorted(K,start),np.searchsorted(K,stop)):
            r,s=K[j:j+2]
            i=min(j+1,np.searchsorted(k0,min(s-.025+1.e-9,40.)))
            mass=m[:i]*np.diff(K)[:i]*k[:i]/np.maximum(r-k[:i],.025)
            ll=tl[:i]/th[j]
            hh=th[:i]/tl[j]
            lq=np.maximum(0,PI*tl[:i]*(1/k[:i]-1/r))
            hq=PI*th[:i]*(1/k0[:i]-1/s)
            L,H=A[:i,j],B[:i,j]
            zl=np.minimum(np.outer(L,ll),np.outer(L,hh))
            zh=np.maximum(np.outer(H,ll),np.outer(H,hh))
            assert A[j,j]>0
            X=A[:i,:i]-zh-zh.T+A[j,j]*np.outer(ll,ll)+e*np.outer(lq,lq)
            Y=B[:i,:i]-zl-zl.T+B[j,j]*np.outer(hh,hh)+e*np.outer(hq,hq)
            assert np.max(np.abs(X))<1.e4 and np.max(np.abs(Y))<1.e4 and sum(mass)<1.e4
            hs=np.sqrt(mass@np.maximum(X*X,Y*Y)@mass)
            outputs.append((float(hs),float(r)))
        print(label,max(outputs),flush=True)
        assert max(outputs)[0]<.70

def tails():
    # Upper Darboux sums up to K=40; see note for the analytic tails.
    K=np.r_[1.5707963267948,np.arange(1.572,40.,.002),40.]
    a,m,_,_=orbit(K[1:])
    mass=np.diff(K)*np.r_[.82,m[:-1]]
    right=K[1:]
    gl=HALF/right
    gh=HALF/K[:-1]
    assert orbit(np.array([7.85]))[2][0]>1.19
    W=np.where(right<22.549,right/(23.55-right),right*(1+right)/2.355)
    vals=[np.sqrt(mass@np.maximum(0,W-.19)**2),mass@(right**4)]
    # Sum only positive n=2j, j odd, and bound the rest geometrically.
    for d in [0,1]:
        y=right*0
        for j in range(3,104,2):
            yj=(4*gl*(2*j*gh)**d/sinh_lower(PI*gl*j))**2
            y+=yj
        assert (105/103)**2*exponential(-4*PI*HALF/40)<.65
        vals.append(mass@(W*(y+2*yj)))
    # Fourth moment of K times p is not needed; K^2 p^2 uses the
    # full angular mass. Enclose the positive-order tail above j=1.
    p2=2*(4*gl/sinh_lower(PI*gl))**2
    for j in range(3,104,2):
        yj=2*(4*gl/sinh_lower(PI*gl*j))**2
        p2+=yj
    vals.append(mass@(right**2*(p2+2*yj)))
    assert np.all(np.array(vals)<[.0575,198,.00135,.0039,17.4])
    print("tail sums",list(map(float,vals)),flush=True)
    p,q=np.ogrid[-64:65,-64:65]
    D=p*p+q*q
    for d,b in [(2,2.35),(4,1.23),(5,1.03)]:
        assert np.sum(1./(D[D>=d]-1)**2)+5/64**2 < b*b-1.e-5

def main():
    tails()
    corners=HALF+np.geomspace(1.572-HALF,.3,70)
    certify([corners,np.arange(HALF+.3,10,.01),[7.85,10]],.003,7.85,10)
    certify([corners,np.arange(HALF+.3,16,.016),[10.,16]],.006,10.,16.)
    certify([corners,np.arange(HALF+.3,12,.025),np.arange(12,20,.065),
             np.arange(20,40,.2),np.arange(40,80,.6),[16.,40.,80.]],.012,16.,80.)
if __name__=="__main__":
    main()

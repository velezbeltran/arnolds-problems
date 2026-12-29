"""Exact coefficient comparison for 08-double.md, exceptional fibers."""
if not __debug__:
    raise RuntimeError("Enable assertions.")


class P(dict):
 def __mul__(p,q):
    if type(q)==int:q=P({(0,0):q})
    r=P()
    for (i,j),a in p.items():
      for (k,l),b in q.items():
        r[i+k,j+l]=r.get((i+k,j+l),0)+a*b
    return r
 __rmul__=__mul__
 def __add__(p,q):
    if type(q)==int:q=P({(0,0):q})
    r=P(p)
    for k,v in q.items():r[k]=r.get(k,0)+v
    return r
 __radd__=__add__
 def __sub__(p,q):return p+q*(-1)
 def __pow__(p,n):
    return p*(p**(n-1)) if n else P({(0,0):1})
t=P({(1,0):1})
b=P({(0,1):1})  # parameter beta
u=1+2*t
q=12*b*u+6*t+u
m=(1+12*b)*u**2+4*t*u-12*t*t
g=12*b*u+3*t-u
x=(11+9*t)*q+3*g
y=(16+24*t)*q-12*g
J=4*q*x*y-25*27*(m**2+800*t*b**3*u**3)
Z=J**2-4*(25*27)**2*m**2*800*t*b**3*u**3

for f,size,constant in ((J,24,221),(Z,77,48841)):
    assert len(f)==size and f[0,0]==constant and min(f.values())>0
    print(size,"positive coefficients, constant",constant)

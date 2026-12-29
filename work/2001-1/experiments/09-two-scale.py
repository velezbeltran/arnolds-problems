"""Independent check of the weights of 07-two-scale. Python 3, assertions on."""
from math import comb
from pathlib import Path
from runpy import run_path

W=run_path(str(Path(__file__).with_name('07-two-scale.py')))['WEIGHTS']

def det(M):
    A=[list(row) for row in M]
    s=prev=1
    for i in range(len(A)-1):
        if not A[i][i]:
            j=next((j for j in range(i+1,len(A)) if A[j][i]),None)
            if j is None: return 0
            A[i],A[j]=A[j],A[i]
            s=-s
        p=A[i][i]
        for j in range(i+1,len(A)):
            for k in range(i+1,len(A)):
                A[j][k]=(A[j][k]*p-A[j][i]*A[i][k])//prev
        prev=p
    return s*A[-1][-1]

def resultant(F,G):
    n,m=len(F)-1,len(G)-1
    return det([[0]*i+P+[0]*(d-i-1) for P,d in [(F,m),(G,n)] for i in range(d)])

def product(F,G):
    a=[0]*(len(F)+len(G)-1)
    for j,u in enumerate(F):
        for k,v in enumerate(G):
            a[j+k]+=u*v
    return a

def bases(n):
    # Lagrange basis for 0,...,n multiplied by n!
    for i in range(n+1):
        p=[(-1)**(n-i)*comb(n,i)]
        for j in range(n+1):
            if i!=j: p=product(p,[-j,1])
        yield p

B=list(bases(10))
def forms(y,z):
    b,c,d,e,f,g=z
    a=y*y-1
    J,E=[],[]
    for x in range(11):
        J.append(resultant([3*x*x+a,4*a*x,3+a*x*x],
            [b*x**3+3*c*x*x+3*d*x+e,2*(c*x**3+3*d*x*x+3*e*x+f),d*x**3+3*e*x*x+3*f*x+g]))
        E.append(resultant([3+a*x*x,4*a*x,a+3*x*x],
            [b+2*c*x+d*x*x,3*(c+2*d*x+e*x*x),3*(d+2*e*x+f*x*x),e+2*f*x+g*x*x]))
    for T in (J,E):
        out=[0]*11
        for j in range(0,11,2):
            t=sum(u*p[j] for u,p in zip(T,B))*(10-9*y)**(j//2)*10**(5-j//2)
            v=[t]
            for k in range(10):
                v=product(v,[1,1 if k<j else -1])
            out=[x+y for x,y in zip(out,v)]
        yield from out[1:6]

def gram(y):
    M={}
    for i in range(6):
        for j in range(i,6):
            a,b=[list(forms(y,[int(k==i)+s*int(k==j) for k in range(6)])) for s in (1,-1)]
            M[i,j]=M[j,i]=[x-y for x,y in zip(a,b)]
    return M

def check():
    assert all(min(w)>=0 and max(w)>0 for w in W.values())
    G=list(map(gram,range(12)))
    # Interpolate directly after y=(l+r*z)/(128*(1+z)).
    # Coefficients of (1+z)^12 times the weighted Gram matrix
    # are Bernstein controls times positive binomial factors.
    count=0
    knots=sorted(W)
    assert knots[0]==0 and knots[-1]==128
    for l,r in zip(knots,knots[1:]):
        L=[]
        for i in range(12):
            p=[(-1)**(11-i)*comb(11,i)]
            for j in range(12):
                if i!=j: p=product(p,[l-128*j,r-128*j])
            L.append([product(p,[a,b]) for a,b in zip(W[l],W[r])])
        for k in range(13):
            A=[[sum(G[y][i,j][m]*L[y][m][k] for m in range(10) for y in range(12)) for j in range(6)] for i in range(6)]
            if k==l==0:
                assert not any(map(any,A))
            else:
                for i in range(1,7):
                    assert (-1)**i*det([row[:i] for row in A[:i]])>0
                count+=1
    print(count,'negative definite controls, one zero')

if __name__=='__main__':
    check()

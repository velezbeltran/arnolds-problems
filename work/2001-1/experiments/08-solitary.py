"""Test quintic Hessians with three rank-zero and two rank-one nodes."""
from fractions import Fraction as F
from math import comb, factorial
from pathlib import Path
import runpy
import sys

lib=runpy.run_path(str(Path(__file__).with_name('09-certify.py')))
monomials=[(i,d-i) for d in range(2,6) for i in range(d+1)]


def derivative(p, i, j, x, y):
    return sum(c*comb(a,i)*comb(b,j)*factorial(i)*factorial(j)*x**(a-i)*y**(b-j)
               for (a,b),c in p.items() if a>=i and b>=j)


def build(p, q, cramer=False):
    conditions=[]
    for x,y,t in [(0,0,None),(1,0,None),(0,1,None),p,q]:
        def row(i,j):
            return [derivative({m:1},i,j,x,y) for m in monomials]
        if t is None:
            conditions.extend([row(2,0),row(1,1),row(0,2)])
        else:
            for i,j in [(1,0),(0,1)]:
                conditions.append([a+t*b for a,b in zip(row(i+1,j),row(i,j+1))])
                conditions.append([a+2*t*b+t*t*c for a,b,c in
                                   zip(row(i+2,j),row(i+1,j+1),row(i,j+2))])
    # Full row rank gives a one-dimensional rational nullspace.
    determinant=1
    cols=[]
    rows=[[F(c) for c in r] for r in conditions]
    for j in range(18):
        k=len(cols)
        r=next((i for i in range(k,17) if rows[i][j]),None)
        if r is None:
            continue
        determinant*=rows[r][j]*(1 if k==r else -1)
        cols.append(j)
        rows[r],rows[k]=rows[k],rows[r]
        rows[k]=[c/rows[k][j] for c in rows[k]]
        for i in range(17):
            if i!=k and rows[i][j]:
                rows[i]=[a-b*rows[i][j] for a,b in zip(rows[i],rows[k])]
    assert len(cols)==17
    free,=set(range(18))-set(cols)
    v=[F(1)]*18
    for j,row in zip(cols,rows):
        v[j]=-row[free]
    assert all(sum(a*b for a,b in zip(row,v))==0 for row in conditions)
    if cramer:
        assert free==17
        return dict(zip(monomials,[z*determinant for z in v]))
    return lib['primitive'](dict(zip(monomials,v)))


def check_nodes(f, h, p, q):
    for index,(x,y) in enumerate([(0,0),(1,0),(0,1),p[:2],q[:2]]):
        def d(i,j):
            return derivative(h,i,j,x,y)
        assert d(0,0)==d(1,0)==d(0,1)==0
        assert d(2,0)<0 and d(2,0)*d(0,2)>d(1,1)**2
        assert bool(derivative(f,2,0,x,y)+derivative(f,0,2,x,y))==(index>=3)


def concave(net):
    tr=lib['transpose'](net)
    def upper(m):
        return 30*max(a-2*b+c for row in m for a,b,c in zip(row,row[1:],row[2:]))
    a,b=upper(net),upper(tr)
    c=36*max(abs(net[i][j]+net[i+1][j+1]-net[i+1][j]-net[i][j+1])
             for i in range(6) for j in range(6))
    return a<0 and b<0 and a*b>c*c


class Checker(lib['Census']):
    def rectangle(self,net,level=0):
        # Only the central chart has points, each strictly in its cell.
        points=next(self.children)
        if len(points)==1 and concave(net):
            self.cells['solitary']+=1
            face=self.tree.add()
            self.faces[face]=-1
            return [[face]]*4
        children=[[],[]]
        if points:
            axis=level%2
            left,_=lib['divide'](net,axis)
            if 0 in (left[0][-1],left[-1][0],left[-1][-1]):
                axis=1-axis
            for point in points:
                t=2*point[axis]
                assert 0<t<2 and t!=1
                k=int(t)
                moved=list(point)
                moved[axis]=t-k
                children[k].append(moved)
        old,self.children=self.children,iter(children)
        result=super().rectangle(net,level)
        self.children=old
        return result


def verify(params):
    p,q=params[:3],params[3:]
    f=build(p,q)
    h=lib['hessian'](f)
    check_nodes(f,h,p,q)
    # Shift to keep the known points away from dyadic subdivision lines.
    a,b=F(1,101),F(1,103)
    shifted={(i,j):F(derivative(h,i,j,a,b),factorial(i)*factorial(j))
             for i in range(7) for j in range(7-i)}
    shifted=lib['primitive'](shifted)
    census=Checker(128,100000)
    points=[((x-a+4)/8,(y-b+4)/8) for x,y in [(0,0),(1,0),(0,1),p[:2],q[:2]]]
    assert all(0<x<1 and 0<y<1 for x,y in points)
    census.children=iter([points,[],[],[],[]])
    result=census.run(shifted,4,4)
    assert census.cells['solitary']==5
    return result,census.cells,census.nesting,[f.get(m,0) for m in monomials]


if __name__=='__main__':
    data='2 -2/5 -4/5 3/4 -1/20 4/5' if '--short' in sys.argv else '2 -2/5 -7/8 4/5 -1/20 4/5'
    result,cells,nesting,coefficients=verify(list(map(F,data.split())))
    assert result==(4,0,4)
    assert nesting==((-1,((1,()),)*4),)
    print('quintic:',*coefficients)
    print('cells:',dict(cells))
    print('5 isolated points and 4 disjoint unnested ovals')

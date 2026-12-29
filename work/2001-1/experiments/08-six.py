"""Six isolated real points and three regular ovals. Exact interval homotopy."""
from collections import defaultdict
from fractions import Fraction as F
from math import comb, factorial
from pathlib import Path
import runpy

nodes=runpy.run_path(str(Path(__file__).with_name('08-solitary.py')))
lib=nodes['lib']
derivative=nodes['derivative']
l=F('-0.87603469582')
r=F('-0.87603469580')
p=(F(2),F(-2,5))
q=(F(4,5),F(-1,20))
fixed=[(0,0),(1,0),(0,1),p,q]
extra=(F('0.5385178734'),F('0.7872234163'))
a,b=F(1,101),F(1,103)


def raw(t, leading=False):
    f=nodes['build']((*p,t),(*q,F(4,5)),cramer=True)
    h=defaultdict(int)
    for (i,j),u in f.items():
        for (k,m),v in f.items():
            c=i*(i-1)*m*(m-1)-i*j*k*m
            if c:
                h[i+k-2,j+m-2]+=c*u*v
    return (h,f[5,0]) if leading else h


def bernstein():
    # Recover polynomial control nets in the slope parameter (degree <=12).
    n=12
    mons=[(i,j) for i in range(7) for j in range(7-i)]
    rows=[]
    for i in range(n+1):
        u=F(i,n)
        h,x5=raw(l+(r-l)*u,True)
        rows.append([comb(n,k)*u**k*(1-u)**(n-k) for k in range(n+1)]
                    + [h[m] for m in mons] + [x5])
    for i in range(n+1):
        rows[i]=[z/rows[i][i] for z in rows[i]]
        for j in range(n+1):
            if i!=j:
                rows[j]=[x-rows[j][i]*y for x,y in zip(rows[j],rows[i])]
    assert all(row[-1]*rows[0][-1]>0 for row in rows)
    # Redundant off-grid check of the scale used in interpolation.
    u=F(2,7)
    h,x5=raw(l+(r-l)*u,True)
    for j,value in enumerate([h[m] for m in mons]+[x5]):
        assert sum(comb(n,k)*u**k*(1-u)**(n-k)*row[n+1+j]
                   for k,row in enumerate(rows))==value
    controls=[]
    for row in rows:
        h=dict(zip(mons,row[n+1:]))
        for x,y in fixed:
            assert all(derivative(h,i,j,x,y)==0 for i,j in [(0,0),(1,0),(0,1)])
        controls.append(lib['primitive']({(i,j):derivative(h,i,j,a,b)/(factorial(i)*factorial(j))
                                         for i,j in mons}))
    return controls


def below(net, level=0):
    if max(map(max,net))<0:
        return True
    if level>80 or net[0][0]>=0:
        return False
    return all(below(t,level+1) for t in lib['divide'](net,level%2))


def negative(v,depth=0):
    if max(v)<0:
        return True
    if v[0]>=0 or v[-1]>=0 or depth>36:
        return False
    return all(negative(w,depth+1) for w in lib['halve'](v))


def edges(net):
    t=lib['transpose'](net)
    return net[0],net[-1],t[0],t[-1]


def signs(net):
    return [(x>0)-(x<0) for edge in edges(net) for x in edge]


def uniform_arc(nets):
    assert all(signs(net)==signs(nets[0]) for net in nets)
    for transpose in [False,True]:
        ds=[v-u for net in nets for row in (lib['transpose'](net) if transpose else net)
            for u,v in zip(row,row[1:])]
        if min(ds)>0 or max(ds)<0:
            return
    raise AssertionError('no common monotone direction')


class Uniform(lib['Census']):
    fixed_count=5

    def extra_leaf(self, controls, index, level):
        if all(negative(e) for c in controls for e in edges(c)):
            assert below(controls[0])
            return True
        return False

    def rectangle(self,net,level=0):
        points,controls=next(self.children)
        assert net==controls[0]
        if len(points)==1 and all(nodes['concave'](c) for c in controls):
            extra=points[0][2]-self.fixed_count
            if extra<0 or self.extra_leaf(controls,extra,level):
                self.cells['extra' if extra>=0 else 'fixed']+=1
                face=self.tree.add()
                self.faces[face]=-1
                return [[face]]*4
        axis=level%2
        left,_=lib['divide'](net,axis)
        if 0 in (left[0][-1],left[-1][0],left[-1][-1]):
            axis=1-axis
        assert not points or axis==level%2
        children=[[],[]]
        for point in points:
            x=2*point[axis]
            assert 0<x<2 and x!=1
            k=int(x)
            z=list(point)
            z[axis]=x-k
            children[k].append(z)
        old,self.children=self.children,iter(zip(children,zip(*(lib['divide'](c,axis) for c in controls))))
        before=self.cells['split']
        result=super().rectangle(net,level)
        self.children=old
        if self.cells['split']==before:
            assert not points
            if min(map(min,net))>0:
                assert all(min(map(min,c))>0 for c in controls)
            elif max(map(max,net))<0:
                assert all(max(map(max,c))<0 for c in controls)
            else:
                uniform_arc(controls)
        return result


def main():
    controls=bernstein()
    assert derivative(raw(r),0,0,*extra)>0
    census=Uniform(128,100000)
    points=[((x-a+4)/8,(y-b+4)/8,i) for i,(x,y) in enumerate(fixed+[extra])]
    assert all(0<x<1 and 0<y<1 for x,y,_ in points)
    charts=['center','left','right','bottom','top']
    census.children=iter([(points if k==0 else [],[lib['chart'](c,name,4,4) for c in controls])
                          for k,name in enumerate(charts)])
    result=census.run(controls[0],4,4)
    assert census.cells['fixed']==5 and census.cells['extra']==1
    assert result==(3,0,3) and census.nesting==((-1,((1,()),)*3),)
    print(dict(census.cells))
    print('6 isolated points and 3 unnested regular ovals for an intermediate slope')


if __name__=='__main__':
    main()

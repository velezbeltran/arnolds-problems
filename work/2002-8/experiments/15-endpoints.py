"""Hostile checks of the distinct-endpoint layer calculation, Python 3.11+."""
from itertools import permutations, accumulate
from random import Random


def vertices(order):
    k = len(order)
    if any(max(order[:i]) < i for i in range(1,k)):
        return None
    a = list(range(k+1))
    def merge(i,j):
        old = a[i]
        for v in range(k+1):
            if a[v] == old:
                a[v] = a[j]
    merge(0,order[0])
    merge(k,order[-1]+1)
    for i,j in zip(order, order[1:]):
        merge(i+1,j)
    if a[0]==a[-1] or any(a[1:-1].count(i)<2 for i in (a[0],a[-1])):
        return None
    return a


def orbit(order):
    k=len(order)
    adj=[sum(1<<j for j in range(k) if (i-j)*(order.index(i)-order.index(j))<0)
         for i in range(k)]
    queue=[1]
    seen={1}
    while queue:
        a=queue.pop()
        for i,b in enumerate(adj):
            if (a&b).bit_count()%2:
                z=a^(1<<i)
                if z not in seen:
                    seen.add(z)
                    queue.append(z)
    return seen


def image(order, sizes):
    ends=list(accumulate(sizes,initial=0))
    p=[0]*ends[-1]
    t=0
    for i in order:
        p[ends[i]:ends[i+1]]=range(t,t+sizes[i])
        t+=sizes[i]
    return p


def transitive(order,x):
    if min(x)<1:
        return False
    p=image(order,x)
    j,count=p[0],1
    while j:
        j=p[j]
        count+=1
    return count==len(p)


def check_orders():
    rng=Random(20261229)
    count=unbiased=layers=pairs=0
    for k in range(5,9):
        for order in permutations(range(k)):
            v=vertices(order)
            if v is None:
                continue
            count+=1
            s=orbit(order)
            unbiased+=sum((-1)**x.bit_count() for x in s)==0
            for d in (2,3,4,6):
                colors={i:rng.randrange(d) for i in sorted(set(v))}
                colors[v[0]]=0
                z=colors[v[-1]]
                b=[rng.randrange(2,7) for _ in order]
                a=[d*x+colors[j]-colors[i] for x,i,j in zip(b,v,v[1:])]
                p=image(order,a)
                states=[]
                for l in range(d):
                    x=[w+(colors[j]>l)-(colors[i]>l) for w,i,j in zip(b,v,v[1:])]
                    assert sum(x)==sum(b)+(l<z)
                    assert all(y%d==l for y in p[l::d])
                    assert image(order,x)==[y//d for y in p[l::d]]
                    states.append(x)
                    layers+=1
                for l in range(d):
                    for u in range(1,d):
                        t=(l+u)%d
                        def hit(i):
                            return 0<(colors[i]-l)%d<=u
                        e=[int(hit(j))-int(hit(i)) for i,j in zip(v,v[1:])]
                        assert states[l]==[x+y for x,y in zip(states[t],e)]
                        pairs+=1
    print("orders, unbiased, layers, directed pairs:",count,unbiased,layers,pairs)


def sample():
    rng=Random(20261230)
    for word in ("2473615","23584716","24158376","241587693"):
        order=tuple(int(t)-1 for t in word)
        v=vertices(order)
        assert v is not None
        z=[v[-1]]+sorted(set(v)-{v[0],v[-1]})
        color=lambda i,mask: i!=v[0] and (mask>>z.index(i))&1
        shifts=[[int(color(j,mask))-int(color(i,mask)) for i,j in zip(v,v[1:])]
                for mask in range(1,1<<len(z))]
        print(word,"P then bit order cone multiplicities:",
              [v[1:-1].count(i) for i in [v[0]]+z])
        for n in (401,402,4001,4002):
            hits=[0]*len(shifts)
            good=0
            for _ in range(8192 if n<1000 else 2048):
                ends=[0]+sorted(rng.sample(range(1,n),len(order)-1))+[n]
                a=[j-i for i,j in zip(ends,ends[1:])]
                if not transitive(order,a):
                    continue
                good+=1
                for i,e in enumerate(shifts):
                    hits[i]+=transitive(order,[x+y for x,y in zip(a,e)])
            print(n,good,hits)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled.")
    check_orders()
    sample()

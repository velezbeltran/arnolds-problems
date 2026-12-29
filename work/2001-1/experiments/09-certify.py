"""Certify the real topology of a polynomial zero set in two variables.
Run python3 09-certify.py --help. Uses exact integers throughout, no dependencies.
See ../proofs/09-certify.md for the proof, scope and input conventions.
"""
from argparse import ArgumentParser
from collections import Counter, defaultdict
from fractions import Fraction
from math import comb, gcd, lcm


class Inconclusive(Exception):
    pass


# Ortiz-Rodriguez & Sottile, arXiv:math/0504040, pp. 3, 5, 6.
# Rows in increasing degree, with increasing x-exponent within each row.
ORS = {
    "thm2": ([[-2,2,12], [10,3,-10,-13], [-11,6,9,-2,-1]], (4,0,4)),
    "2a": ([[24,36,22], [39,71,-10,-80], [-17,-21,-3,4,15]], (3,2,4)),
    "2b": ([[-2,-35,-70], [-70,41,-14,-93], [91,37,-30,7,31]], (2,4,4)),
    "3a": ([[4,1,-6], [-25,24,15,-33], [1,-3,15,-19,-26],
            [33,-2,-23,-30,-26,31]], (8,0,8)),
    "3b": ([[-54,-103,-26], [-88,45,91,-96], [-12,43,6,11,49],
            [22,-20,-38,-14,45,76]], (7,2,8)),
    "4-print": ([[60,21,76], [95,-18,-79,88], [-25,-22,50,-9,-5],
           [-57,-50,21,87,35,-56]], (3,4,5)),
    # Companion page 6o4u.maple, POLYS[1] (different y^2 coefficient).
    "4-web": ([[-60,21,76], [95,-18,-79,88], [-25,-22,50,-9,-5],
              [-57,-50,21,87,35,-56]], (6,4,8))
}


def primitive(p):
    p = {m: Fraction(c) for m,c in p.items() if c}
    if not p:
        raise Inconclusive('zero polynomial')
    den = lcm(*(c.denominator for c in p.values()))
    g = gcd(*(int(c*den) for c in p.values()))
    return {m: int(c*den)//g for m,c in p.items()}


def rows_to_poly(rows, start=2):
    p = {}
    for k,row in enumerate(rows,start):
        if len(row) != k+1:
            raise ValueError(f'degree {k} requires {k+1} coefficients')
        for i,c in enumerate(row):
            p[i,k-i] = c
    return primitive(p)


def hessian(p):
    h = defaultdict(int)
    for (a,b),v in p.items():
        for (i,j),w in p.items():
            r = a*(a-1)*j*(j-1) - a*b*i*j
            if r:
                h[a+i-2,b+j-2] += v*w*r
    return primitive(h)


def chart(p, patch, a, b):
    # Degree-n Bernstein coefficients of (2u-1)^k or u^k, scaled by the binomial LCM.
    n = max(i+j for i,j in p)
    scale = lcm(*(comb(n,i) for i in range(n+1)))
    powers = [[(scale*comb(i,k))//comb(n,k) for i in range(n+1)]
              for k in range(n+1)]
    shifted = [[sum((-1)**(k-j)*2**j*comb(k,j)*powers[j][i]
                    for j in range(k+1)) for i in range(n+1)]
               for k in range(n+1)]
    net = [[0]*(n+1) for _ in range(n+1)]
    for (i,j),c in p.items():
        c *= a**i * b**j
        if patch == 'center':
            r,s = shifted[i], shifted[j]
        elif patch in ('left','right'):
            c *= (-1 if patch == 'left' else 1)**i
            r,s = shifted[j], powers[n-i-j]
        elif patch in ('bottom','top'):
            c *= (-1 if patch == 'bottom' else 1)**j
            r,s = shifted[i], powers[n-i-j]
        else:
            raise ValueError(patch)
        for k,x in enumerate(r):
            for l,y in enumerate(s):
                net[k][l] += c*x*y
    return net


def halve(v):
    # De Casteljau at 1/2. Each output row has the same positive scale 2^n.
    lo,hi = [],[]
    while v:
        lo.append(v[0] << (len(v)-1))
        hi.append(v[-1] << (len(v)-1))
        v = [x+y for x,y in zip(v,v[1:])]
    return lo,hi[::-1]


def transpose(net):
    return list(zip(*net))


def divide(net, axis):
    if axis == 0:
        net = transpose(net)
    a,b = zip(*(halve(row) for row in net))
    if axis == 0:
        return transpose(a),transpose(b)
    return a,b


def variations(v):
    last = v[0]
    if not last or not v[-1]:
        raise Inconclusive('zero at a grid vertex, change box')
    n = 0
    for x in v[1:]:
        if x:
            n += (last>0) != (x>0)
            last = x
    return n


def monotone(net):
    delta = [v-u for row in net for u,v in zip(row,row[1:])]
    return min(delta) > 0 or max(delta) < 0


class Forest:
    def __init__(self):
        self.parent = []

    def add(self):
        i = len(self.parent)
        self.parent.append(i)
        return i

    def root(self,i):
        while self.parent[i] != i:
            self.parent[i] = self.parent[self.parent[i]]
            i = self.parent[i]
        return i

    def join(self,a,b):
        self.parent[self.root(a)] = self.root(b)


class Census:
    def __init__(self, depth, budget):
        self.tree = Forest()
        self.depth = depth
        self.budget = budget
        self.cells = Counter()
        self.faces = {}
        self.arcs = {}

    # Edge lists alternate face, arc, face, ... in increasing coordinate order.
    def glue(self,a,b):
        if len(a) != len(b):
            raise AssertionError('edge counts disagree')
        for x,y in zip(a,b):
            self.tree.join(x,y)

    def split_axis(self, net, level):
        return level%2

    def rectangle(self,net,level=0):
        if level > self.depth or sum(self.cells.values()) >= self.budget:
            raise Inconclusive('depth or node limit')
        corners = (net[0][0], net[0][-1], net[-1][0], net[-1][-1])
        if 0 in corners:
            raise Inconclusive('zero at a grid vertex, change box')
        if min(map(min,net)) > 0 or max(map(max,net)) < 0:
            self.cells['empty'] += 1
            face = self.tree.add()
            self.faces[face] = 1 if corners[0]>0 else -1
            return [[face]]*4
        t = transpose(net)
        edges = [net[0],net[-1],t[0],t[-1]]
        counts = [variations(e) for e in edges]
        if (max(counts)<=1 and sum(counts)<=2 and
                (monotone(net) or monotone(t))):
            if sum(counts) != 2:
                raise AssertionError('unexpected monotone sign pattern')
            self.cells['arc'] += 1
            neg,pos,arc = self.tree.add(),self.tree.add(),self.tree.add()
            self.faces[neg],self.faces[pos] = -1,1
            self.arcs[arc] = neg,pos
            def face(x):
                return pos if x>0 else neg
            return [[face(e[0])] if not count else [face(e[0]),arc,face(e[-1])]
                    for e,count in zip(edges,counts)]
        self.cells['split'] += 1
        # Prefer alternating bisections, avoiding a zero at a midpoint if possible.
        axis = self.split_axis(net,level)
        a,b = divide(net,axis)
        if 0 in (a[0][-1],a[-1][0],a[-1][-1]):
            axis = 1-axis
            a,b = divide(net,axis)
        x,y = self.rectangle(a,level+1), self.rectangle(b,level+1)
        self.glue(x[2*axis+1],y[2*axis])
        z = x[:]
        z[2*axis+1] = y[2*axis+1]
        for i in [2-2*axis,3-2*axis]:
            z[i] = x[i][:-1]+y[i]
        return z

    def run(self,p,a,b):
        if a <= 0 or b <= 0:
            raise ValueError('positive integer box widths required')
        center,left,right,bottom,top = [self.rectangle(chart(p,s,a,b)) for s in
                                        ('center','left','right','bottom','top')]
        for side,patch in zip(center,[left,right,bottom,top]):
            self.glue(side,patch[3])
        for i,x in enumerate([left,right]):
            for j,y in enumerate([bottom,top]):
                self.glue(x[j],y[i])
        root = self.tree.root
        ends = [root(node) for patch in [left,right,bottom,top]
                for node in patch[2][1::2]]
        if any(count != 2 for count in Counter(ends).values()):
            raise AssertionError('an open curve must have two ends')
        outside = {root(node) for patch in [left,right,bottom,top]
                   for node in patch[2][::2]}
        pieces = {root(i) for i in self.arcs}
        ovals = pieces - set(ends)
        signs = {root(i):s for i,s in self.faces.items()}
        if not all(signs[root(i)] == s for i,s in self.faces.items()):
            raise AssertionError('incompatible signs')
        neighbors = defaultdict(set)
        adjacency = {}
        for i,(x,y) in self.arcs.items():
            xy = root(x),root(y)
            if root(i) in adjacency and adjacency[root(i)] != xy:
                raise AssertionError('incompatible adjacent faces')
            adjacency[root(i)] = xy
            if root(i) in ovals:
                neighbors[xy[0]].add(xy[1])
                neighbors[xy[1]].add(xy[0])
        if len(signs) != len(pieces)+1 or len(outside) != len(set(ends))+1:
            raise AssertionError('affine region count')
        reached = set()
        def nesting(i,parent=None):
            if i in reached:
                raise AssertionError('invalid nesting')
            reached.add(i)
            children = tuple(sorted(nesting(j,i) for j in neighbors[i] if j!=parent))
            return signs[i],children
        self.nesting = tuple(sorted(nesting(i) for i in outside))
        if reached != set(signs):
            raise AssertionError('missing region')
        # Glue antipodal ends in projective space only after the affine count.
        for u,v in [(left,right),(bottom,top)]:
            self.glue(u[2][1::2],v[2][1::2][::-1])
        return len(ovals),len(set(ends)),len({root(i) for i in pieces})


def certify(p,a=1,b=1,depth=128,budget=50000):
    run = Census(depth,budget)
    answer = run.run(primitive(p),a,b)
    return answer,run.cells,run.nesting


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--rows', help='semicolon-separated rows of space-separated rational '
                        'coefficients, degrees 2 upwards, y^k to x^k. Default tests ORS examples.')
    parser.add_argument('--box', type=int, nargs=2, default=[1,1], metavar=('A','B'))
    parser.add_argument('--depth', type=int, default=128)
    parser.add_argument('--budget', type=int, default=50000)
    opts = parser.parse_args()
    examples = ORS if not opts.rows else {
        'input': ([row.split() for row in opts.rows.split(';')],None)}
    print('case (affine compact, affine unbounded, projective) cells and affine nesting')
    for name,(rows,expected) in examples.items():
        try:
            ans,cells,tree = certify(hessian(rows_to_poly(rows)), *opts.box,
                                     opts.depth,opts.budget)
        except Inconclusive as err:
            raise SystemExit(f"{name} inconclusive: {err}")
        print(name,ans,dict(cells),tree)
        if expected and ans != expected:
            raise AssertionError((name,ans,expected))


if __name__ == '__main__':
    main()

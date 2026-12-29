"""Local isolation of two 36-line tables. See ../proofs/01-local36.md."""
import subprocess
import sys
from collections import Counter, defaultdict
from functools import cmp_to_key
from itertools import combinations, permutations
from pathlib import Path
from runpy import run_path
from tempfile import TemporaryDirectory

if not __debug__:
    raise RuntimeError('Use assertions')

here = Path(__file__).resolve().parent
det = run_path(str(here/'04-thirtysix.py'))['det']
N = 36
labels = range(N)


def degree_check(lines):
    # Components of inversion degrees partition into consecutive blocks.
    cases = []
    for n in [3,4,5,6]:
        for v in permutations(range(n)):
            edges = [(x,y) for x,y in combinations(range(n),2)
                     if v.index(x)>v.index(y)]
            if len(edges) not in (3,4,5):
                continue
            counts = Counter(x for p in edges for x in p)
            if len(counts)<n or any(abs(x-y)==1 and counts[x]%2
                                    for x,y in zip(v,v[1:])):
                continue
            cases.append((v, edges))
    assert len(cases)==27

    def order(i):
        j = int(i==0)
        eps = {a: 1 if det(lines[i],lines[j],lines[a])>0 else -1
               for a in labels if a not in (i,j)}

        def compare(a,b):
            return -eps[a]*eps[b]*det(lines[i],lines[a],lines[b])
        p = sorted(eps,key=cmp_to_key(compare))
        assert all(compare(a,b)<0 for a,b in combinations(p,2))
        return [j] + p

    # Nodes are choices of a label i, placement, and permutation.
    # A key records the pair, changes there and its two triangle partners.
    index = defaultdict(list)
    keys = []
    for i in labels:
        seq = order(i)
        for start in range(N-1):
            p = seq[start:] + seq[:start]
            for perm, edges in cases:
                new = [p[a] for a in perm] + p[len(perm):]
                node = len(keys)
                key = {}
                for j in p[:len(perm)]:
                    changed = frozenset(p[a]+p[b]-j for a,b in edges
                                        if j in (p[a],p[b]))
                    l = new.index(j)
                    neighbors = frozenset([new[l-1],new[(l+1)%(N-1)]])
                    key[j] = (i,j,changed,neighbors)
                    index[key[j]].append(node)
                keys.append(key)

    degrees = [sum(len(v[2]) for v in key.values())//2 for key in keys]
    assert Counter(degrees) == {3:3780, 4:8820, 5:21420}
    for deg,key in zip(degrees,keys):
        possible = []
        for i,j,changed,neighbors in key.values():
            matches = index[j,i,changed,neighbors]
            if matches:
                possible.append((j,changed,matches))

        # Each prospective contact can be absent. When present it
        # requires one matching node, also compatible at common triples.
        def visit(start, selected, penalty):
            assert penalty <= 3*deg - 7
            for pos in range(start,len(possible)):
                j,changed,matches = possible[pos]
                for a in matches:
                    if all(k not in changed or b in index[k,j,*keys[a][k][2:]]
                           for k,b in selected.items()):
                        w = 2 if degrees[a]<deg else int(degrees[a]==deg)
                        visit(pos+1,{**selected,j:a},penalty+w*len(changed))

        visit(0,{},0)


def build(folder):
    # Keep the reviewed K-word search of 05-radius. Handle a cut at zero
    # as well, using label one as the first of the other 35 directions.
    code = (here/'05-radius.cpp').read_text()
    code = code.replace('n = 105','n = 35').replace('radius = 85','radius = 47')
    code = code.replace('blocks = 1803','blocks = 193')
    code = code.replace('order[0] = 0;', 'order[0] = int(cut==0);')
    code = code.replace('eps[0] = 1;', 'eps[order[0]] = 1;')
    code = code.replace('sign(0,m,cut)', 'sign(order[0],m,cut)')
    code = code[:code.index('        int expected')] + code[code.index('        std::cerr << "Verified cut'):]
    code = code[:code.index('        assert(-3000000')] + """    }
    for (int cut=35; cut>=0; --cut) Search{}.run(cut);
}
"""
    src, exe = folder/'search.cpp', folder/'search'
    src.write_text(code)
    subprocess.run(['clang++','-std=c++17','-O3','-ftrapv',str(src),'-o',str(exe)],check=True)
    return exe


def table(centers):
    assert len(centers)==193
    seq = list(range(35))
    pairs = {}

    def step(p):
        i,j = seq[p-1:p+1]
        assert i<j
        pairs[i,j] = len(pairs)
        seq[p-1:p+1] = j,i

    for j in range(1,35,2):
        step(j)
    for j in centers:
        assert j%2==0 and 2<=j<=34
        step(j)
        step(j-1)
        if j<34:
            step(j+1)
    assert seq==list(reversed(range(35)))
    for i,j,k in combinations(labels,3):
        if k==35:
            yield 1
        else:
            yield -1 if pairs[i,j]<pairs[j,k] else 1


def chart_rows(signs):
    # Negate E to make the black masks odd as in 01-cuts36.py.
    old = {}
    for (i,j,k), value in zip(combinations(labels,3),signs):
        for a,b,c in permutations((i,j,k)):
            old[a,b,c] = value*(-1)**((a>b)+(a>c)+(b>c)+(k==35))
    masks = defaultdict(list)
    for i,j in combinations(labels,2):
        v = sum(1<<k for k in labels if k not in (i,j) and old[i,j,k]>0)
        pair = (1<<i)|(1<<j)
        for q in (0,1<<i,1<<j,pair):
            masks[v^q].append(pair)
            masks[v^q^((1<<N)-1)].append(pair)
    # Reuse the full chart enumeration with formal signs as input.
    generate = run_path(str(here/'01-cuts36.py'))['generate']
    generate.__globals__['diagonals'] = lambda _: masks
    generate.__globals__['det'] = lambda i,j,k: old[i,j,k]
    extensions = list(generate(labels))
    assert len(extensions)==4
    return extensions


if __name__=='__main__':
    assert sys.argv[1:] in ([],['--cuts'])
    with TemporaryDirectory() as d:
        search = build(Path(d))
        for name in ('02-projective36.py','04-thirtysix.py'):
            lines = list(run_path(str(here/name))['LINES'])
            assert len(lines)==N and all(det(*t) for t in combinations(lines,3))
            degree_check(lines)
            lines[0] = tuple(-x for x in lines[0])
            data = ''.join('%d %d %d\n'%tuple(x) for x in lines)
            z = subprocess.run([str(search)], input=data, text=True,
                               capture_output=True,check=True)
            rows = [list(map(int,row.split())) for row in z.stdout.splitlines()]
            assert sorted(r[0] for r in rows)==[0,24,24,40,42]
            for dist,*word in rows:
                if dist==42 and sys.argv[1:]:
                    for extension in chart_rows(table(word)):
                        print(*extension)
                if 0<dist<42 and not sys.argv[1:]:
                    print(*table(word))

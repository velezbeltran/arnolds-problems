"""Exact sign-vector census. Input A B C triples, one per line, for Ax+By+C=0."""
from fractions import Fraction as Q
from itertools import combinations
import sys


def normal(line):
    a, b, c = map(Q, line)
    if not (a or b):
        raise ValueError("invalid normal")
    d = a or b
    return a/d, b/d, c/d


def census(lines):
    lines = list(map(normal, lines))
    if len(set(lines)) != len(lines):
        raise ValueError("coincident lines")
    if not lines:
        return (1, 0)
    cells = set()
    for i, (a, b, c) in enumerate(lines):
        # Restrict each form to (x,y) = initial + t(-b,a).
        x, y = (-c, Q(0)) if a else (Q(0), -c)
        forms = [(A*x + B*y + C, B*a - A*b) for A,B,C in lines]
        crossings = sorted(set(-h/v for h,v in forms if v))
        samples = ([crossings[0]-1] +
                   [(u+v)/2 for u,v in zip(crossings,crossings[1:])] +
                   [crossings[-1]+1]) if crossings else [Q(0)]
        for t in samples:
            mask = sum(1 << j for j,(h,v) in enumerate(forms) if h+t*v>0)
            cells.update((mask,mask | (1<<i)))
    odd = sum(bin(m).count("1") % 2 for m in cells)
    return len(cells)-odd, odd


def sweep(lines):
    # Test oracle: shear x to x+h*y, then count the leftmost vertices.
    lines = list(map(normal, lines))
    n = len(lines)
    h = next(h for h in range(n+1) if all(b!=a*h for a,b,c in lines))
    graphs = [(-a/(b-a*h), -c/(b-a*h)) for a,b,c in lines]
    pts = set()
    for (a,b),(c,d) in combinations(graphs,2):
        if a!=c:
            x = (d-b)/(a-c)
            pts.add((x,a*x+b))
    counts = [1+n//2,(1+n)//2]
    for x,y in pts:
        vals = [a*x+b-y for a,b in graphs]
        below = sum(z<0 for z in vals)
        for j in range(1,vals.count(0)):
            counts[(below+j)%2] += 1
    return sorted(counts)


# Witnesses y = a*x+b, specified by (a,b) in arbitrary order.
witnesses = {
    12: [(3,-9),(3,11),(14,-19),(14,6),(6,-2),(6,18),
         (-5,16),(-5,-8),(10,0),(7,3),(-25,7),(16,-13)],
    22: [(-62,0),(-56,-8),(-75,-4),(-57,-15),(-88,-20),(-61,-18),
         (-73,-22),(-52,-20),(92,83),(-93,-102),(-34,-7),(-35,77),
         (-46,7),(-93,77),(-52,12),(-61,24),(-50,7),(-73,34),
         (-53,2),(-70,11),(-60,-1),(-35,-14)],
    26: [(-1857,-476),(-8403,4410),(-3593,-205),(-4284,444),(-2326,-1431),
         (-8403,-1129),(6515,-955),(1943,-1265),(5270,495),(2692,-517),
         (6515,3274),(859,-850),(1926,39),(114,-1239),(980,25),
         (609,-417),(1943,1447),(127,-161),(859,2052),(-127,-130),
         (114,430),(-340,-562),(-1163,708),(-1383,-235),(-2326,957),
         (-1163,-2532)],
    28: [(-315,-202),(385,-1724),(-12851,15092),(1606,-3073),(-762,-445),
         (-12832,7211),(-879,-807),(23680,451),(-311,-1426),(2027,-497),
         (-779,-1882),(1069,-706),(-12851,-20615),(490,-201),(1606,9297),
         (366,13),(385,311),(282,-461),(213,443),(132,-468),
         (-17,904),(2,-297),(-110,132),(-17,-587),(-311,307),
         (-250,-304),(-779,918),(213,-1385)],
    30: [(-334,-341),(-334,421),(-132,-126),(26,-120),(-75,-75),
         (-7,-86),(-52,-70),(-32,-68),(-156,-28),(154,-33),
         (-84,-9),(-55,-9),(-101,-7),(-19,-8),(-39,-7),
         (25,-8),(-49,-5),(-29,-5),(-69,-4),(57,-2),
         (0,-1),(641,10),(-32,46),(-7,58),(-52,52),
         (26,86),(-75,65),(155,213),(-132,132),(-254,-3)],
    34: [(-755,-467),(-755,585),(-324,-199),(91,-209),(-191,-128),
         (-11,-137),(-132,-106),(-54,-111),(-95,-104),(2148,-89),
         (-41,-34),(127,-32),(9,-32),(361,-22),(-13,-25),
         (56,-22),(-83,-25),(-73,-24),(-169,-26),(-127,-24),
         (-269,-26),(-142,-19),(-193,-20),(-106,-16),(-338,-17),
         (-54,53),(-95,49),(-11,64),(-132,61),(91,121),
         (-191,93),(403,313),(-324,199),(-596,-37)],
    42: [(13,9),(-7300,9842),(-124,-30),(3074,-4675),(-278,16),
         (1121,-2231),(-403,-45),(468,-1457),(-516,9),(34,-1183),
         (-634,-38),(-192,-1113),(-742,-18),(-414,-1197),(-964,-137),
         (-722,-1367),(-1396,32),(-1123,-1736),(-1747,-76),(-2111,-2847),
         (-2830,256),(-7300,-9823),(-4919,-212),(3074,4457),(12112,-191),
         (1121,2014),(4218,561),(468,1288),(1870,52),(233,1096),
         (1272,78),(34,997),(1033,-5),(-192,982),(691,80),
         (-414,1042),(431,-11),(-722,1223),(243,47),(-1123,1595),
         (75,1),(-2111,2717)],
    46: [(426,220),(-29976,48878),(113,107),(11137,-19252),(-186,151),
         (4547,-8647),(-586,50),(2485,-6001),(-948,204),(1191,-4531),
         (-1309,-52),(260,-3858),(-1810,40),(-411,-3651),(-2274,-267),
         (-1168,-3718),(-2695,132),(-1977,-4160),(-3461,63),(-4409,368),
         (-5467,-7684),(-6306,-76),(-9616,-13160),(-9576,1007),(-29976,-41893),
         (-29936,-865),(11137,16782),(53691,934),(4547,8174),(15591,1515),
         (2485,5680),(10772,15),(1191,4509),(6395,475),(260,4161),
         (3390,-147),(-411,4051),(2523,144),(-1168,4269),(2147,21),
         (-1977,4866),(1357,281),(-3154,6203),(766,121),(-5467,9650),
         (-3154,-5109)]
}


def verify():
    for n, points in witnesses.items():
        lines = [(a,-1,b) for a,b in points]
        assert len(lines)==n
        counts = sorted(census(lines))
        assert sweep(lines)==counts
        parallel = sum(a==b for (a,_),(b,_) in combinations(points,2))
        assert sum(counts)==1+n*(n+1)//2-parallel
        print(n, parallel, counts[1], counts[0], counts[1]-counts[0])


def test():
    pool = [(a,b,c) for a,b in [(0,1),(1,0),(1,-1),(1,1)] for c in [-1,0,1]]
    for n in range(9):
        for lines in combinations(pool,n):
            assert sorted(census(lines))==sweep(lines), lines
    print("All subsets through size 8 passed.")


if __name__=="__main__":
    if sys.argv[1:]==["--test"]:
        test()
    elif sys.argv[1:]==["--verify"]:
        verify()
    else:
        counts = census([s.split() for s in sys.stdin if s.strip()])
        print(*sorted(counts,reverse=True),max(counts)-min(counts))

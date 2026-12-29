"""Candidate local obstruction to the triangle change in 01-106.py.

All tests are exact. Bit k of a mask selects a signed triple inequality
from TRIPLES, indexed from zero. The two masks per free offset give
nonnegative combinations with unperturbed coefficient vectors -e_i, e_i.
"""
from itertools import combinations
from fractions import Fraction as F
from pathlib import Path
from runpy import run_path

LINES = run_path(str(Path(__file__).with_name("01-106.py")))["LINES"]
FLIP = (18, 41, 49)
T = F(1, 250)
ANCHORS = (24, 49)
TRIPLES = (
    (0, 40, 43), (0, 32, 45), (0, 20, 34), (0, 20, 28),
    (0, 16, 28), (0, 16, 30), (0, 24, 30), (0, 24, 41),
    (0, 14, 22), (0, 8, 18), (2, 8, 36), (2, 16, 32),
    (2, 12, 40), (2, 20, 40), (2, 20, 51), (2, 14, 38),
    (2, 6, 30), (4, 40, 49), (4, 34, 41), (4, 28, 30),
    (4, 12, 22), (6, 28, 43), (6, 22, 41), (8, 16, 40),
    (8, 14, 22), (10, 18, 32), (10, 24, 32), (10, 24, 36),
    (10, 26, 45), (12, 40, 51), (12, 20, 51), (12, 24, 38),
    (14, 24, 40), (14, 28, 51), (14, 34, 45), (16, 38, 45),
    (16, 20, 34), (16, 28, 34), (16, 30, 41), (16, 24, 41),
    (16, 22, 26), (18, 32, 36), (18, 24, 36), (18, 38, 43),
    (18, 41, 49), (20, 45, 49), (20, 28, 41), (20, 30, 41),
    (22, 28, 36), (22, 34, 43), (24, 28, 34), (24, 30, 34),
    (26, 34, 40), (26, 41, 51), (32, 43, 49),
)
PIVOT = 10
SHEAR = (
    -275, 282, -292, 336, 50, 1000, 110, 329, -168, 549, -93, 619,
    951, 50, 95, -484, 142, -680, -76, -329, 213, -194, -19, -302,
)
MASKS = (
    0x40b585658fa906, 0x2015a7d7e4c0a8, 0x503d965307a0aa, 0x28150d85e45e96,
    0x191c3a45f32a84, 0x42350de6642ea8, 0x4075a65646c3a2, 0x183d0d84a55e86,
    0x5074a7508789a3, 0x483519e5242b96, 0x503d074685c6a6, 0x2095b7d7e4c004,
    0x40359e772620aa, 0x51342ca615aaa6, 0x44358c77b620a2, 0x183c3344e4ab86,
    0x403596c507a9aa, 0x58351d73852294, 0x2095b7d7e4c004, 0x68351d65ae2882,
    0x41359a663622aa, 0x50750de6052ea4, 0x4075a65607c3a2, 0x18340d65ed2a86,
    0x403c075685c7a6, 0x18350d65ed2a82, 0x45359a663622a2, 0x48352de5a42a86,
    0x2015a7d7e4c0c8, 0x58350d64ac2aa6, 0x2095b7d7e4c004, 0x58350d73ac2886,
    0x3195ba57f48004, 0x50350d64ac2ea6, 0x68351d65ae2882, 0x5033076a85a6a6,
    0x21158c4774dca2, 0x503d06d1e628aa, 0x29153be5e42a80, 0x583527520592a7,
    0x2095b7d7e4c004, 0x68350de5a62892, 0xa1d18459dce83, 0x40b50573e5a88a,
    0x311526c7e484aa, 0x50750de6052ea4, 0x31350cc4e58ea8, 0x583d267207c286,
)
INNER = (
    (-139139323, -990272815, -307981), (-90349767, -995910096, 932524526),
    (-33806625, -999428393, 22989), (16523941, -999863470, 882120875),
    (77237460, -997012725, -336735), (126842311, -991922894, 851446919),
    (215074524, -976597639, 39743), (261095754, -965312906, 830340571),
    (300373211, -953821752, -138599), (390213560, -920724377, 825851565),
    (451954136, -892041176, 439948), (520787376, -853686423, 829652908),
    (578351877, -815787415, -102895), (635724067, -771916388, 839209533),
    (706376692, -707836118, 37717), (760965673, -648792143, 855044867),
    (804612196, -593800652, -256477), (857594376, -514326634, 866871512),
    (876020196, -482274420, 193384), (929690116, -368342624, 876172099),
    (955509620, -294959939, -177158), (977167414, -212470808, 892445367),
    (989902867, -141747362, 278899), (997761618, -66871165, 906911423),
    (999925657, 12193493, -76837), (998100085, 61613467, 941746722),
    (995805160, 91499089, 516951), (983979975, 178279021, 989844543),
    (977487123, 210995082, -14228), (956953359, 290241741, 1063794870),
    (935551870, 353189325, 38224), (917664725, 397355574, 1185547348),
    (895332080, 445399221, -298580), (861865599, 507136756, 1413863065),
    (837984291, 545694355, 104146), (816262077, 577681765, 1745318858),
    (784898420, 619624460, -382943), (759962574, 649966835, 2447338093),
    (714300589, 699839030, 4171), (697161688, 716913929, 4237110781),
    (664567260, 747228451, -139398), (634657466, 772793569, 197852),
    (595992550, 802989963, -4529843377), (559120834, 829086180, -36240),
    (518891954, 854839833, -2407139574), (482126299, 876101725, 84021),
    (441271379, 897373707, -1736013371), (388766310, 921336397, -306201),
    (354841544, 934926456, -1348826159), (294335212, 955702246, 122497),
    (267313072, 963609735, -1153027243), (232096629, 972692734, -54836),
    (186046101, 982541016, -1007986393),
)

ALL = sorted(set().union(*TRIPLES))
FREE = [i for i in ALL if i not in ANCHORS]


assert len(SHEAR) == len(FREE)
B = dict(zip(FREE, [F(x, 1000) for x in SHEAR]))
assert B[PIVOT] == 1


def cross(i, j):
    a, b, _ = LINES[i]
    u, v, _ = LINES[j]
    return a*v-b*u


def dot(i, j):
    a, b, _ = LINES[i]
    u, v, _ = LINES[j]
    return a*u+b*v


def terms(triple):
    """Constant and two angular coefficients for the offset at k."""
    triples = [triple[i:]+triple[:i] for i in range(3)]
    value = sum(cross(i, j)*LINES[k][2] for i, j, k in triples)
    assert value
    sign = (1 if value > 0 else -1)*(-1 if triple == FLIP else 1)
    for i, j, k in triples:
        yield i, j, k, sign*cross(i, j), sign*dot(i, j)


def transformed(k, row):
    # Variables x_k = y_k + B[k]*y_pivot for k != pivot.
    if k != PIVOT:
        return row.get(k, 0)
    return sum(B[i]*row.get(i, 0) for i in FREE)


def weights(mask, target, sign):
    basis = [t for p, t in enumerate(TRIPLES) if mask & (1 << p)]
    assert len(basis) == len(FREE)
    columns = [dict((k, a) for _, _, k, a, _ in terms(t)) for t in basis]
    matrix = [[F(transformed(i, c)) for c in columns]+[F(sign*(i == target))]
              for i in FREE]
    for p in range(len(basis)):
        q = next(q for q in range(p, len(basis)) if matrix[q][p])
        matrix[p], matrix[q] = matrix[q], matrix[p]
        matrix[p] = [x/matrix[p][p] for x in matrix[p]]
        for j, row in enumerate(matrix):
            if j != p and row[p]:
                matrix[j] = [x-row[p]*y for x, y in zip(row, matrix[p])]
    return [(t, row[-1]) for t, row in zip(basis, matrix)]


def error(mask, target, sign):
    constant = dict.fromkeys(ALL, F())
    linear = {k: dict.fromkeys(ALL, F()) for k in ALL}
    quadratic = dict.fromkeys(ALL, F())
    for triple, w in weights(mask, target, sign):
        assert w >= 0
        for i, j, k, a, b in terms(triple):
            constant[k] += w*a
            linear[k][i] -= w*b
            linear[k][j] += w*b
            quadratic[k] += w*abs(a)
    constant[PIVOT] = transformed(PIVOT, constant)
    for i in ALL:
        linear[PIVOT][i] = transformed(PIVOT, {k: linear[k][i] for k in FREE})
    quadratic[PIVOT] = sum(abs(B[k])*quadratic[k] for k in FREE)
    assert all(constant[k] == sign*(k == target) for k in FREE)
    return [T*sum(map(abs, linear[k].values())) + T*T*quadratic[k]
            for k in FREE]


def check_inner():
    """The 53-row subproblem admits the desired signs at radius 1/205."""
    assert len(INNER) == 53
    for (a, b, _), (u, v, _) in zip(LINES, INNER):
        assert 205*abs(a*v-b*u) < a*u+b*v
    for i, j in combinations(range(53), 2):
        a, b, _ = INNER[i]
        u, v, _ = INNER[j]
        assert (a*v-b*u)*cross(i, j) > 0

    def determinant(lines, t):
        (a, b, c), (d, e, f), (g, h, i) = (lines[k] for k in t)
        return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)

    for t in combinations(range(53), 3):
        product = determinant(INNER, t)*determinant(LINES, t)
        assert (product < 0 if t == FLIP else product > 0)
    print("Verified 53 inner rows, slope radius 1/205")


def check():
    check_inner()
    assert FLIP in TRIPLES and len(MASKS) == 2*len(FREE)
    assert (1-T*T)*abs(cross(*ANCHORS)) > 2*T*abs(dot(*ANCHORS))
    bounds = [error(mask, FREE[p//2], 2*(p % 2)-1)
              for p, mask in enumerate(MASKS)]
    # Look for a weighted sup norm in which both signs contract.
    d = [10**10]*len(FREE)
    for _ in range(30):
        b = [sum(x*y for x, y in zip(row, d)) for row in bounds]
        if all(c < d[p//2] for p, c in enumerate(b)):
            print("Verified", len(ALL), "normal intervals, slope radius", T)
            return
        d = [1+int(max(x, y)) for x, y in zip(b[::2], b[1::2])]
    raise AssertionError("No contraction found")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    check()

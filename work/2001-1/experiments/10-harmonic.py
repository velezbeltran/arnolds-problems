"""2001-1. Exact supports for the disjoint case in 10-harmonic.md."""
from math import comb, factorial, prod


class Z:
    """Gaussian integers."""

    def __init__(self, x, y=0):
        self.x, self.y = x, y

    def bar(self):
        return Z(self.x, -self.y)

    def __add__(self, z):
        return Z(self.x + z.x, self.y + z.y)

    def __mul__(self, z):
        if type(z) is int:
            return Z(self.x * z, self.y * z)
        return Z(self.x * z.x - self.y * z.y, self.x * z.y + self.y * z.x)

    __rmul__ = __mul__


rows = [
    (500, 42000, 157500, -129000, 0, 367148, 543190, 89662, 0, 451264, 522682, 26054, 39884, 475292, 456766, 28059),
    (525, 44300, 161275, -132975, 0, 362567, 544671, 92761, 0, 448768, 523793, 27438, 41799, 474479, 454567, 29154),
    (550, 46600, 165050, -136950, 0, 358074, 546125, 95801, 0, 446281, 524895, 28823, 43751, 473676, 452321, 30252),
    (600, 51200, 172600, -144900, 0, 349359, 548944, 101697, 0, 441331, 527071, 31598, 47753, 472103, 447703, 32440),
    (650, 57700, 171888, -156238, 0, 344230, 550392, 105378, 0, 433886, 530233, 35882, 45798, 474112, 448818, 31272),
    (700, 64200, 171175, -167575, 0, 338626, 551951, 109423, 0, 426338, 533383, 40279, 45326, 475399, 448383, 30891),
    (750, 70700, 170462, -178912, 0, 332747, 553557, 113696, 0, 418679, 536525, 44795, 45571, 476356, 447191, 30882),
    (800, 77200, 169750, -190250, 0, 326724, 555170, 118106, 0, 410898, 539665, 49437, 46205, 477156, 445576, 31064),
    (850, 83700, 169038, -201588, 0, 320642, 556762, 122596, 0, 402986, 542804, 54209, 47066, 477889, 443703, 31342),
    (900, 90200, 168325, -212925, 0, 314560, 558315, 127125, 0, 394937, 545946, 59116, 48066, 478602, 441663, 31669),
    (950, 96700, 167612, -224262, 0, 308519, 559815, 131666, 0, 386748, 549092, 64161, 49154, 479323, 439508, 32014),
    (1000, 103200, 166900, -235600, 0, 302546, 561254, 136199, 0, 378415, 552241, 69344, 50303, 480067, 437269, 32360),
    (1125, 125900, 189100, -249225, 0, 301265, 562803, 135932, 0, 361328, 559889, 78783, 62663, 475024, 423404, 38909),
    (1250, 148600, 211300, -262850, 0, 296315, 565469, 138216, 0, 345292, 566929, 87779, 74256, 470590, 410359, 44794),
    (1375, 171300, 233500, -276475, 0, 289405, 568745, 141851, 0, 330289, 573369, 96342, 84943, 466514, 398411, 50132),
    (1500, 194000, 255700, -290100, 0, 281387, 572364, 146249, 0, 316318, 579211, 104471, 94543, 462646, 387831, 54980),
    (1750, 193850, 273300, -229450, 0, 252033, 585325, 162642, 0, 292402, 588189, 119410, 107205, 440167, 382008, 70619),
    (2000, 193700, 290900, -168800, 0, 220186, 598831, 180983, 0, 269683, 596585, 133732, 115563, 417359, 382336, 84742),
    (2250, 215400, 333350, -179900, 0, 196330, 608139, 195531, 0, 258956, 599213, 141832, 124195, 408625, 375579, 91601),
    (2500, 237100, 375800, -191000, 0, 174164, 616607, 209229, 0, 252061, 599791, 148148, 130543, 400959, 371097, 97401),
    (2750, 300100, 396900, -280350, 0, 178631, 610767, 210602, 0, 232062, 603933, 164005, 131145, 400599, 367636, 100620),
    (2875, 331600, 407450, -325025, 0, 179306, 608058, 212636, 0, 224113, 605056, 170831, 131468, 397356, 367407, 103770),
    (3000, 363100, 418000, -369700, 0, 179360, 605382, 215258, 0, 217325, 605659, 177016, 131637, 392441, 368130, 107793),
]


def values(row):
    a, c, p, q, *witnesses = row
    b, r = 10000, 10**6
    v = Z(p, q)
    h = a*b
    d = 2*(b*b-a*a)
    beta = Z(h, a*a+b*b)

    def polar(weights):
        x, y, w, z = weights
        X = -b*b*(x+z)+a*a*(y+w)
        U = -b*b*(x-z)+a*a*(y-w)
        return Z(X, h*(x+z-y-w)), Z(h*(x-z-y+w), (a*a+b*b)*(x-z-y+w)-U)

    def real(weights, t, u, j):
        A, B = polar(weights)
        return j*h*(u*A+t*B), j*(h*t*A+(-u)*beta*B)

    def pair(P, Q):
        f, g = P
        F, G = Q
        return (f.bar()*(r*F+v*G)+g.bar()*(v.bar()*F+c*G)).x

    def nonreal(weights, s):
        A, B = (z.bar() for z in polar(weights))
        # Modulo t^2+beta/h, multiply the bracket by h.
        g = [r*h*A+(-1)*v.bar()*beta.bar()*B,
             h*(r*B+v*A+v.bar()*A)+(-c)*beta.bar()*B,
             h*(v*B+c*A)]
        C = Z(0)
        for i in range(3):
            for j in range(3):
                if (i+j) % 2 == 0:
                    k = (i+j)//2
                    z = [Z(1), (-1)*beta, beta*beta][k]
                    C += s[i]*h**(4-k)*g[j]*z
        return 4*d*C.y

    for idx, (l, n) in enumerate([((-a, b), (-a, b)), ((-a, b), (-b, a)),
                                  ((-b, a), (-b, a))]):
        s = [-l[0]*n[0], -l[0]*n[1]-l[1]*n[0], -l[1]*n[1]]
        trial = witnesses[4*idx:4*idx+4]
        active = [[1, 2, 3], [2, 3], [0, 2, 3]][idx]
        marks = [(a, b, a), (b, a, b), (-b, a, b), (-a, b, a)]
        for k in range(4):
            basis = [int(i == k) for i in range(4)]
            result = nonreal(basis, s)*prod(trial[i]**2 for i in active)
            for i in active:
                t, u, j = marks[i]
                W = -(s[0]*u*u+s[1]*u*t+s[2]*t*t)
                H = real(trial, t, u, j)
                T = 2*trial[i]*pair(H, real(basis, t, u, j))-basis[i]*pair(H, H)
                result += W*T*prod(trial[m]**2 for m in active if m != i)
            yield result


def check(left, right):
    # Newton interpolation at 0,...,D in falling factorials, then
    # coefficients of (1+s)^D P(s/(1+s)), all multiplied by D!.
    D = 25
    table = [list(values([a+i*(b-a) for a, b in zip(left, right)]))
             for i in range(D+1)]
    for column in zip(*table):
        y = column
        w = [1]
        c = [0]*(D+1)
        for i in range(D+1):
            mul = y[0]*(factorial(D)//factorial(i))
            for j, z in enumerate(w):
                c[j] += mul*z
            y = [b-a for a, b in zip(y, y[1:])]
            w = [-i*a+b for a, b in zip(w+[0], [0]+w)]
        for i in range(D+1):
            assert sum(c[j]*comb(D-j, i-j) for j in range(i+1)) > 0, (left[0], i)


assert rows[0][0] == 500 and rows[-1][0] == 3000
for a, c, p, q, *x in rows:
    assert 10**6*c > p*p+q*q
    assert all(x[i] > 0 for i in [1, 2, 3, 6, 7, 8, 10, 11])
for l, r in zip(rows, rows[1:]):
    assert l[0] < r[0]
    check(l, r)
print(len(rows)-1, "panels")

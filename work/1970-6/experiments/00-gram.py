"""Rational Gram enumeration and exact dual energy on short lattice waves."""
from fractions import Fraction as R
from itertools import combinations
from collections import defaultdict


def symmetry(p):
    x, y = p
    return x*x, 2*x*y, y*y


def det3(x, y, z):
    i, j, k = x
    u, v, w = y
    a, b, c = z
    return i*(v*c-b*w) + j*(w*a-c*u) + k*(u*b-a*v)


def census():
    pairs = [(x, y) for y in (0,1,2) for x in range(-6,7)
             if y or x > 0]
    forms = sorted(pairs)
    result = set()
    for p, q, r in combinations(forms,3):
        P, Q, S = map(symmetry, (p,q,r))
        A0, B0, C0 = zip(P,Q,S)
        den = det3(A0,B0,C0)
        if not den:
            continue
        J = (1,1,1)
        a, b, c = (R(d,den) for d in
                  (det3(J,B0,C0),det3(A0,J,C0),det3(A0,B0,J)))
        if not (R(1,25) <= a <= c and 0 <= 2*b <= a):
            continue
        h = c-b*b/a
        if not (0 < h <= R(1,4)):
            continue
        shell = tuple(z for z in forms if sq(z,(a,b,c)) == 1)
        if {i[1] for i in shell} >= {2}:
            result.add(((a,b,c),shell))
    return sorted(result)


def sq(p, gram):
    return sum(a*b for a,b in zip(symmetry(p),gram))


def bracket(u,v):
    return u[0]*v[1]-u[1]*v[0]


def add(u,v):
    return (u[0]+v[0],u[1]+v[1])


def gain(gram,k,axes):
    # Ordered convolution on one or two unit directions with coefficients one.
    points = list(axes)+[(-x,-y) for x,y in axes]
    w = defaultdict(int)
    for p in points:
        for q in points:
            z = add(p,k)
            w[add(q,z)] += bracket(p,k)*bracket(q,z)
    assert not w.get((0,0),0)
    return sum(c*c*(1/sq(z,gram)-1) for z,c in w.items() if c)


def energy(gram,k,S):
    # Polarize the quadratic energy in the squared amplitudes.
    diag = [gain(gram,k,[p]) for p in S]
    return tuple(diag + [
        (gain(gram,k,[S[i], S[j]])-diag[i]-diag[j])/2
        for i,j in combinations(range(len(S)), 2)])


def matrices(gram,S):
    return [energy(gram,k,S) for k in ((1,0),(0,1),(-1,1))]


def exact_check(m,n):
    # Constrained minimum over each possible support of the amplitudes.
    if min(m[:n]) <= 0:
        return False
    if min(m) >= 0:
        return True
    A = [[m[i] if i==j else 0 for i in range(n)] for j in range(n)]
    for t,(i,j) in zip(m[n:],combinations(range(n),2)):
        A[i][j] = A[j][i] = t
    for r in range(2,n+1):
        for F in combinations(range(n),r):
            if r==2:
                i,j = F
                if A[i][j]<0 and A[i][i]*A[j][j]<=A[i][j]**2:
                    return False
                continue
            if any(all(A[i][j]>=0 for j in F) for i in F):
                continue
            # Solve A_F x = c 1, sum(x) = 1 by exact row operations.
            M = [[A[i][j] for j in F]+[-1,0] for i in F]
            M.append([1]*r+[0,1])
            for k in range(r+1):
                l = next((j for j in range(k,r+1) if M[j][k]),None)
                if l is None:
                    break
                M[l], M[k] = M[k], M[l]
                M[k] = [R(x,M[k][k]) for x in M[k]]
                for j in range(r+1):
                    if j != k:
                        M[j] = [x-M[j][k]*y for x,y in zip(M[j],M[k])]
            else:
                if M[-1][-1]<=0 and min(z[-1] for z in M[:-1])>0:
                    return False
    return True


def certify(M, n, weights):
    comb = tuple(sum(a*b for a,b in zip(weights,row))
                 for row in zip(*M))
    return exact_check(comb,n)


if __name__ == "__main__":
    if not __debug__:
        raise ValueError("leave assertions enabled")
    weights = (2, 2, 1)
    forms = census()
    assert len(forms) == 81
    for G, shell in forms:
        assert 3 <= len(shell) <= 5
        assert certify(matrices(G,shell),len(shell),weights), G
    print("81 exact Gram forms, same positive dual combination for every form")

"""Time harmonic Fourier test for cos x + c cos y on the square torus.

Run with Python 3.10+ and NumPy. Only the candidate selection uses floats.
See attempts/17-fundamental.md for the exact integer check and conventions.
"""
import os
for variable in ("OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS", "OMP_NUM_THREADS",
                 "MKL_NUM_THREADS"):
    os.environ[variable] = "1"

from collections import defaultdict
from fractions import Fraction as F
from math import lcm
import numpy as np


def modes(r, ex, ey):
    """First-quadrant p on |p|+|q|=r in a joint reflection sector."""
    return np.arange(int(ex != (-1)**r), r + 1 - int(ey != (-1)**r))


def shells(n, ex, ey, c):
    """Blocks of S(D-1)S and (DS+SD-S), including the output halo."""
    data = []
    d_prev = d_old = np.empty(0)
    up_prev = np.zeros((0, 0))
    prev = np.zeros(0, dtype=int)
    for r in range(1, n+2):
        p = modes(r, ex, ey)
        d = p*p + (r-p)**2
        up = np.zeros((len(p), len(prev)))
        for i, a in enumerate(prev):
            b = r - 1 - a
            if b:
                up[a+1-p[0], i] = b * np.sqrt(1 + int(a == 0)) / 2
            if a:
                up[a-p[0], i] = -c * a * np.sqrt(1 + int(b == 0)) / 2
        if r > 1:
            on = (up.T*(d-1)) @ up + (up_prev*(d_old-1)) @ up_prev.T
            one = (d_prev[:, None] + d_old-1)*up_prev
            two = (up*(d_prev-1)) @ up_prev
            data.append((on, d_prev, one, two))
        up_prev, d_old, d_prev, prev = up, d_prev, d, p
    return data


def search(data, omega, shift=0, save=False):
    """Block Schur elimination. Negative pivots require direct rechecking."""
    history = []
    for r, (on, d, one, two) in enumerate(data, 1):
        pivot = on + np.diag((omega**2 + shift)*d)
        link = omega*one
        if r > 1:
            pivot -= less
            link -= cross
        solve = None
        if link.shape[1]:
            right = np.hstack((link.T, two.T))
            solve = np.linalg.solve(previous, right)
            delta = right.T @ solve
            delta = (delta + delta.T)/2
            pivot -= delta[:len(d), :len(d)]
            less = delta[len(d):, len(d):]
            cross = delta[len(d):, :len(d)]
        else:
            less = np.zeros((len(two), len(two)))
            cross = np.zeros((len(two), len(d)))
        if save:
            history.append(solve)
        if len(d):
            try:
                np.linalg.cholesky(pivot)
            except np.linalg.LinAlgError:
                if not save:
                    return r
                vals, basis = np.linalg.eigh(pivot)
                if vals[0] >= 0:
                    raise ValueError("spurious numerical pivot")
                z = [basis[:, 0], np.zeros(len(two))]
                for step in history[:0:-1]:
                    restored = (-step @ np.r_[z[0], z[1]]
                                if step is not None else np.empty(0))
                    z.insert(0, restored)
                return z[:-1]
        previous = pivot
    return None


def integer_modes(z, ex, ey):
    """Reflect back and round. Convention f_pq = i**(p+q) * coeff[p,q]."""
    coeff = {}
    scale = 10**11/max(np.max(abs(v), initial=0.) for v in z)
    for r, layer in enumerate(z, 1):
        for p, val in zip(modes(r, ex, ey), layer):
            p = int(p)
            q = r - p
            a = round(float(scale*val/(2 if p*q else np.sqrt(2))))
            for i, eps in [(p, 1), (-p, ex*(-1)**q)]:
                for j, eta in [(q, 1), (-q, ey*(-1)**p)]:
                    coeff[i, j] = eps*eta*a
    return coeff


def exact(coeff, c, omega):
    """Return exact harmonic index and field norm by full complex convolution."""
    den = 2*lcm(c.denominator, omega.denominator)
    cy, wy = int(c*den/2), int(omega*den)
    L = defaultdict(int)
    for (p, q), a in coeff.items():
        for step in (-1, 1):
            L[p+step, q] += q*a*(den//2)
            L[p, q+step] -= p*a*cy
    I = D = 0
    for pq in set(coeff) | set(L):
        p, q = pq
        a = coeff.get(pq, 0)
        h = wy*a + L[pq]
        D += (p*p+q*q)*a*a
        I += (p*p+q*q)*h*h - h*L[pq]
    return F(I, den**2), D


def grid():
    """Exploration only. No conclusion about the unsampled modes."""
    for ex, ey in [(1, 1), (-1, -1), (1, -1)]:
        blocks = shells(128, ex, ey, 1.)
        for w in np.r_[np.arange(.01, 1.6, .01), np.arange(1.6, 4., .075),
                       np.arange(.91, 1., .004)]:
            hit = search(blocks, w)
            if hit:
                print("Candidate only", ex, ey, w, hit)
        print("Finished sector", ex, ey)


def main():
    ex, ey = -1, 1
    blocks = shells(192, ex, ey, .5)
    z = search(blocks, .24, 1/75**2, save=True)
    coeff = integer_modes(z, ex, ey)
    print("Maximum shell", len(z))
    for c in (F(2499, 5000), F(2501, 5000)):
        I, D = exact(coeff, c, F(6, 25))
        print("c =", c, "index/norm =", float(I/D))
        if I*80**2+D >= 0:
            raise ValueError("failed integer sign check")


if __name__ == "__main__":
    import sys
    if "--grid" in sys.argv:
        grid()
    else:
        main()

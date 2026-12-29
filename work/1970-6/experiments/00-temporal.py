"""Floating-point tests of a time-harmonic Euler index in a Fourier diamond.

Requires NumPy and Python 3.10+. See ../attempts/00-temporal.md.
Positive finite tests do not imply a sign in the untruncated problem.
"""
import os
for key in ("VECLIB_MAXIMUM_THREADS", "OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS",
            "MKL_NUM_THREADS"):
    os.environ[key] = "1"

import argparse
import math
import time

import numpy as np


def pack(matrix):
    rows, cols = np.nonzero(matrix)
    return (matrix.shape, rows.astype(np.int32), cols.astype(np.int32), matrix[rows, cols])


def evaluate(fixed, linear, omega):
    shape, i, j, values = fixed
    result = np.zeros(shape)
    result[i, j] = values
    _, i, j, slopes = linear
    result[i, j] += omega * slopes
    return result


def pencil(radius, amplitude):
    """Restrict inputs to |m|+|n| <= radius, retaining every output."""
    previous = []
    for first in range(-radius, radius + 1, 2):
        current = []
        for s in range(first, min(radius, first + 1) + 1):
            for t in range(-radius + ((s + radius) % 2), radius + 1, 2):
                if s or t:
                    current.append(((s + t) // 2, (s - t) // 2))
        size = len(current)
        points = current + previous
        location = {p: i for i, p in enumerate(points)}
        entries = []
        for j, (m, n) in enumerate(points):
            for u, v, w in ((m+1, n, n), (m-1, n, n),
                            (m, n+1, -amplitude*m), (m, n-1, -amplitude*m)):
                if w:
                    entries.append((location.setdefault((u, v), len(location)), j, w/2))
        transport = np.zeros((len(location), len(points)))
        for i, j, w in entries:
            transport[i, j] = w
        d = np.array([m*m + n*n - 1 for m, n in location], dtype=float)
        fixed = transport[:, :size].T @ (d[:, None] * transport)
        linear = transport[:size] * (d[:len(points)] + d[:size, None] + 1)
        yield (d[:size] + 1, pack(fixed[:, :size]), pack(linear[:, :size]),
               pack(fixed[:, size:]), pack(linear[:, size:]))
        previous = current


def test(blocks, omega, shift=0.0):
    """Return first failed block, or None on numerical positive definiteness."""
    last = None
    for j, (weight, fixed, linear, cross, slope) in enumerate(blocks):
        diagonal = evaluate(fixed, linear, omega)
        diagonal[np.diag_indices(len(weight))] += (omega**2 - shift)*weight
        try:
            if last is not None:
                link = evaluate(cross, slope, omega)
                diagonal -= link @ np.linalg.solve(last, link.T)
            last = (diagonal + diagonal.T) / 2
            if not np.isfinite(last).all():
                raise ArithmeticError("nonfinite pivot")
            np.linalg.cholesky(last)
        except np.linalg.LinAlgError:
            return j
    return None


def direct_check(radius, amplitude, omega):
    """Compare a few small assembled matrices with direct convolution."""
    if radius > 10:
        raise ValueError("direct checks are intended for radii <= 10")
    blocks = list(pencil(radius, amplitude))
    points = sorted(((i, j) for i in range(-radius, radius+1)
                     for j in range(-radius, radius+1) if 0 < abs(i)+abs(j) <= radius),
                    key=lambda k: (sum(k), k[0]-k[1]))
    rng = np.random.default_rng(20129)
    for _ in range(4):
        x = rng.standard_normal(len(points))
        dx = {}
        for (m, n), value in zip(points, x):
            for step in (-1, 1):
                dx[m+step, n] = dx.get((m+step, n), 0) + n * value / 2
                dx[m, n+step] = dx.get((m, n+step), 0) - amplitude*m*value/2
        coeff = dict(zip(points, x))
        total = 0.
        for m, n in set(dx).union(coeff):
            u = dx.get((m, n), 0)
            h = omega*coeff.get((m, n), 0) + u
            total += (m*m+n*n)*h*h - u*h
        value, offset, prev = 0., 0, np.empty(0)
        for weight, fixed, linear, cross, slope in blocks:
            cur = x[offset:offset+len(weight)]
            value += cur @ evaluate(fixed, linear, omega) @ cur
            value += omega**2 * cur @ (weight*cur)
            value += 2 * cur @ evaluate(cross, slope, omega) @ prev
            offset += len(weight)
            prev = cur
        if offset != len(points) or not math.isclose(total, value, rel_tol=1e-11, abs_tol=1e-11):
            raise ArithmeticError((total, value))
    print("Four independent direct convolution tests passed.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("radius", type=int)
    parser.add_argument("amplitude", type=float)
    parser.add_argument("low", type=float)
    parser.add_argument("high", type=float, nargs="?")
    parser.add_argument("--seconds", type=float, default=1800.)
    parser.add_argument("--direct", action="store_true")
    args = parser.parse_args()
    if not 1 <= args.radius <= 384 or not 0 <= args.amplitude <= 1:
        parser.error("require 1 <= radius <= 384 and 0 <= amplitude <= 1")
    if (not 0 < args.low <= 100 or not 0 < args.seconds <= 7200 or
            (args.high is not None and not args.low < args.high <= 100)):
        parser.error("require 0 < low < high <= 100 and 0 < seconds <= 7200")
    if args.direct:
        direct_check(args.radius, args.amplitude, args.low)
    start = time.monotonic()
    blocks = list(pencil(args.radius, args.amplitude))
    print("radius", args.radius, "amplitude", args.amplitude, "modes",
          sum(len(block[0]) for block in blocks), "numpy", np.__version__, flush=True)
    if args.high is None:
        print("frequency", args.low, "first failed block", test(blocks, args.low))
        return
    pending = [(args.low, args.high)]
    calls = covered = 0
    while pending and time.monotonic() - start < args.seconds:
        a, b = pending.pop()
        eps = ((b-a)/2)**2 + 1.e-11
        for w in (a, b):
            calls += 1
            if test(blocks, w, eps) is not None:
                break
        else:
            covered += 1
            if covered % 50 == 1:
                print("through", b, "after", round(time.monotonic()-start, 2), "seconds", flush=True)
            continue
        mid = (a+b)/2
        calls += 1
        failure = test(blocks, mid)
        if failure is not None or b-a < 1.e-6:
            print("unresolved", a, b, "midpoint failed block", failure)
            pending.append((a, b))
            break
        pending.extend([(mid, b), (a, mid)])
    print("range", args.low, args.high, "tests", calls, "intervals", covered,
          "seconds", round(time.monotonic()-start, 2), "unresolved", len(pending))
    if pending:
        print("pending", pending)
        raise SystemExit(1)


if __name__ == "__main__":
    main()

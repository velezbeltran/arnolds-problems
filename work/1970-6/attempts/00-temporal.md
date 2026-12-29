# [1970-6](../../../catalog/1970/1970-6.json) · Searching the equal first modes · 29 December 2026 UTC

**Finite numerical experiment.** On the square torus of period $2\pi$ consider $\cos x+c\cos y$. I sought a negative time-harmonic index at $c=1$. The first unresolved step is to prove a sign uniformly in the spatial cutoff and temporal frequency, or to find an exact negative test. A finite floating-point run gives neither conclusion.

Use the time-harmonic reduction in [17-fundamental](17-fundamental.md) and [16-symmetric](16-symmetric.md). In staggered Fourier coordinates write $D_{mn}=m^2+n^2$ and let $S$ send $(m,n)$ to $(m\pm1,n)$ with weight $n/2$, and to $(m,n\pm1)$ with weight $-cm/2$. The mean mode decouples. Restrict the input to $0<|m|+|n|\le R$, while keeping all output modes. The real symmetric matrix of the index is
$$
 J(w)=S(D-I)S+w(DS+SD-S)+w^2D.
$$
The implementation uses neither reflections nor parity restrictions. The diamond is a box in $s=m+n,t=m-n$ on the common-parity sublattice. Group consecutive pairs of $s$ levels. Since $S$ changes $s$ by one, the pencil is block tridiagonal. Test its successive Schur complements by Cholesky factorization. Store the nonzero entries of the fixed blocks only until each dense elimination.

For $a\le w\le b$ the difference between the linear interpolant of $J(a),J(b)$ and $J(w)$ is $(w-a)(b-w)D$. In exact arithmetic positivity at both endpoints after subtracting $((b-a)^2/4+10^{-11})D$ would suffice on that interval. The code bisects when an endpoint fails. **The shifts do not certify the rounding error.** A failed midpoint or a time limit leaves part of the range unresolved.

With Python 3.10 or later and NumPy, run the [experiment](../experiments/00-temporal.py) from the repository root.

~~~sh
python3 work/1970-6/experiments/00-temporal.py 7 0.6875 0.42 --direct
python3 work/1970-6/experiments/00-temporal.py 192 0.5 0.24
python3 work/1970-6/experiments/00-temporal.py 192 1 0.005 6 --seconds 2100
~~~

With NumPy 2.3.5, direct convolution of four seeded inputs per radius agreed with the assembled forms at radii 1, 2, 3, 4, 7 and 10 for the first parameters. The unequal-amplitude control at radius 192 returned failed block 155, counted from zero. The sign in that case has a separate [integer witness](../experiments/17-harmonic.py). At equal amplitudes a preliminary version using dense storage found no failed midpoint and covered the displayed interval numerically at radii 30, 64, 104 and 144. The largest of those runs used 1,263 shifted or unshifted tests.

The sparse-storage run at radius 192 used 74,112 input modes. It covered the interval from 0.005 through 6 numerically with 399 subintervals and 1,627 tests, without a failed midpoint. The run took 577 seconds on the local machine. No sign outside this finite space follows.

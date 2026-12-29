# Independent sign and transport audit

[1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 UTC · Candidate proof audit

**Target.** On a flat torus of periods \(2\pi\), take independent integral
covectors \(p,q\) of equal squared length \(\lambda\), congruent modulo two.
The candidate claim is a negative Misiołek test for
\(\psi=A(\cos u+c\cos v)\) where \(u=pz,\ v=qz,\ A c\ne0\).
I checked the [density argument](../paper.tex), [finite construction](../attempts/17-skew.md)
and the passage to conjugate times. I found no obstruction under these
hypotheses. These claims concern a subfamily of the stationary Euler fields
on printed p. 9, with context on pp. 235–236. The first obstruction to the
same spatial proof for general waves is loss of descent when \(p\not\equiv q\)
modulo two. The \(c=0\) shear also fails the saddle hypotheses. No conclusion
about absence of conjugate times follows just from a failed test.

## Exact signs in physical coordinates

For a cosine stream and a sine trial, store signed frequencies of \(\psi\)
and \(if\) respectively. A cosine of amplitude \(a\) has coefficients
\(a/2,a/2\), and an \(i\)-times-sine of amplitude \(a\) has \(a/2,-a/2\).
The ordinary bracket sends the pair of frequencies \(r,s\) to \(r+s\)
with multiplier \(-\det(r,s)\). Sum coefficients before taking absolute
squares. Parseval gives the normalized index as the sum weighted by
\(|r+s|^2-\lambda\). This calculation includes frequencies beyond the
support of the trial. A cut made before taking the norm can silently discard
positive contributions.

Run [20-sign.py](../experiments/20-sign.py) from the repository root with
\(\texttt{python3 work/1970-6/experiments/20-sign.py}\).
I used only exact Python integer and fraction arithmetic.
For [Le Brigant and Preston v3, pp. 10–11](https://arxiv.org/pdf/2304.05674v3#page=10),
with \(\psi=-\cos(mx)\cos(ny)\), the normalized values for (17), (18)
and Theorem 4 were respectively
\(-23779/102884,-802799/15192904,-3/800\). The latter times
\(4\pi^2\) agrees with their integral. Reusing their Theorem 4 trial for
\(\cos(x+y)+c\cos(x-y)\) at \(c=1/2\) yields **positive** \(23/800\).
At \(c=0\) it gives \(243/800\).

The independent search also produced the five coefficients
\[
 a_{00}=34,\quad a_{10}=-8,\quad a_{20}=1,\quad
 a_{01}=a_{11}=-1
\]
in the basis \(\cos((i+1/2)u)\sin((j+1/2)v)\). For
\(p=(m,n), q=(m,-n), A=1\), dividing the index by
\(m^2n^2\lambda\) gives \((4697c^2-4778c+1214)/16\),
equal to \(-3/64\) at \(1/2\). This small-margin example is a check,
not the preferred interval certificate. The script checks its quadratic
by exact interpolation and cross-checks 2448 direct and folded calculations,
including negative ratios, equal and unequal frequencies and a common divisor.

## The two explicit routes of reviewer 17

For a constant physical metric matrix \(G\) set \(d=\det(p,q)/\sqrt{\det G}\).
The physical bracket is \(-AdBf\) for \(B=\sin u\,\partial_v-c\sin v\,\partial_u\).
In either of the two parity spaces used by the explicit construction, the
cross integral \(\int f_u f_v\) vanishes by reflection of \(u\).
Pointwise the term need not vanish. In the gradient integral this removes
the mixed metric coefficient \(\langle p,q\rangle\), leaving the common
diagonal weight \(\lambda\). For the integer matrices of 17, the mean gradient
energy is \(\lambda D/16\) and the mean bracket index
\(A^2d^2\lambda H/256\). This yields \(T=10\pi/|Ad|\) when \(4D+25H<0\),
or \(5\pi/(mn)\) in 17's normalization.

Physical convolution in the script recovers \(D_V=23370,D_W=27072\)
and both asserted quadratics by interpolation at \(0,\pm1\). Their positive
leading coefficients imply the endpoint test suffices. The margins
\(-(4D+25H)\) at the endpoints of \([1/2,3/5]\) for \(W\) are
35937 and 43308, and those of \([3/5,1]\) for \(V\) are 64868 and 38020.
Both unshifted matrices fail at the negative of the left endpoint.
For \(c<0\) translate \(v\) by \(\pi\) before transporting the trial back.
For \(|c|>1\) swap the covectors and use the larger absolute amplitude in
the time denominator. No metric symmetry swapping the covectors is required.

For the all-amplitude polynomial construction I checked \(BX=cY F\),
\(BY=XF\), \(Bz=0\), \(Bw=2\sqrt c\,tF\) in 17's notation.
Thus differentiation gives exactly \(Fh(t)\), and oddness in both \(X,Y\)
forces the required half-integer frequencies. For the estimates, the
recurrence quotient \(2N/(2N+1)\) exceeds
\(\sqrt{(2N-1)/(2N+1)}\). The off-diagonal cutoff products contribute at
most \(2\sum_{l\ge1}3^{-l}=1\) per row, in addition to \(1/2\) on the
diagonal. The weighted area factor is
\(\sqrt{(1-X^2)(1-Y^2)}/\pi^2\). In the enclosing ellipse the angular mean
of \((X^2+c^2Y^2)/(1+c)^2\) is \(t/2\). Only the positive error integrals
are enlarged. The resulting error \(11/(60\pi)\) is below \(1/16\).
For the primitive, \(0\le-2t^2P'(t^2)\le P(t^2)\) controls the
\(z\)-derivative by the arctangent integral. The \(z=0\) derivative is
zero directly. These estimates justify 17's stated exponential upper
bound for a test duration, independently of the smooth route.

## Density, descent and the endpoint at zero

On the \(4\pi\)-square, regular positive outer orbits surround even
multiples of \(\pi\) in both coordinates. Negative outer orbits surround
odd multiples. Reflection about the latter centers toggles both prescribed
parities, since a shift by \(2\pi\) acts as minus one. Thus one reflection
on each component negates the function, preserving unsigned flow time.
Inside \(|h|<1-c\), with \(0<c<1\), each graph
\(u=2j\pi\pm\arccos(h-c\cos v)\) is itself invariant under \(v\mapsto v+2\pi\).
The argument would fail if this translation merely permuted components.
At \(h=1-c\) every branch meets a saddle at \(v=\pi\bmod 2\pi\).
The negative critical level follows by translating both coordinates.
At \(c=1\) the straight lines on the zero level all meet saddles.

Projecting an annihilator onto the desired symmetries before localization
is essential. This permits arbitrary small supported tests after obtaining
distributional invariance. Zero circle integrals give a smooth primitive
on annuli, excluding even transverse derivatives of invariant measures
there. On a regular critical arc, a test vanishing along the arc has
\(H^1\) norm \(O(\sqrt\epsilon)\) after cutoff to an \(\epsilon\)-strip.
Thus no transverse derivative survives and the annihilator is a multiple
of positive time measure on that arc. Disjoint scaled bumps on a single
half-axis exclude cancellation among the different separatrices. They
have bounded individual \(H^1\) norms and uniformly positive time integrals.
The logarithmic point cutoff in the draft has squared norm
\(O(1/|\log\epsilon|)\), which removes any remaining point support.

The physical torus need not itself map to the doubled square. The map
from the doubled physical torus is a finite cover, preserving normalized
integrals. The original periods act on the two antiperiodic factors
with net sign \((-1)^{(p+q)k}=1\) for every \(k\in\mathbb Z^2\).
This applies to both trial and output. The two targets after sum and
difference are sine modes with wave vectors \((p\pm q)/2\), orthogonal
in the dual metric, each nonzero and strictly shorter than \(\sqrt\lambda\).
One should check their joint quadratic form in physical coordinates,
since the mixed metric term need not vanish between different parity types.

The fixed-initial-time argument checks out using
[Ebin, Misiołek and Preston, Theorem 1 and §2, pp. 2–4](https://userhome.brooklyn.cuny.edu/Stephen.Preston/Singularities.pdf).
The compact surface hypotheses hold. On an interval without conjugacy,
the Jacobi operator \(F(t)\) has a bounded inverse on each fixed Sobolev
level under consideration by the Fredholm index-zero property.
Expanding the index of \(FZ\) and using the zero Wronskian leaves
\(\int\|FZ'\|^2\) after integration of the boundary derivative. The
Wronskian starts at time zero even for tests supported much later.
No inverse on \(L^2\) is invoked. For smoothness, nested nonempty closed
conjugate-time sets on a fixed compact interval have a common time, and
the nested kernels there stabilize inside the finite-dimensional lowest
Sobolev kernel. This justifies the smooth witness provided one uses the
same smoothly evolving initial flow at every Sobolev level.

See also the [near-shear lower bound](20-shear-scale.md) for the limitations
of all single separated tests, independently of the construction used.

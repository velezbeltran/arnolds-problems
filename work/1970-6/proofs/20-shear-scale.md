# Sharpness of the separated test scale near a shear

[1970-6](../../../catalog/1970/1970-6.json) · 2026-12-29 UTC · Independent candidate lower-bound proof

**Claim.** Fix two independent integral covectors \(p,q\) of equal squared length
\(\lambda\) on the flat \(2\pi\)-torus with a constant positive definite metric.
Let \(\psi(z)=A(\cos(pz)+c\cos(qz))\) with \(0<|c|\le1\), \(A\ne0\).
For every smooth real \(f\), using metric area to define the Poisson bracket
and normalized measure for integrals,
\[
 Q_\lambda(\{\psi,f\})\ \ge\
 -C(p,q,\mathrm{metric}) A^2 |c|^{3/2} K(f),\qquad
 Q_\lambda(b)=\int(|\nabla b|^2-\lambda |b|^2),\quad K(f)=\int|\nabla f|^2 .
\]
This direction needs no parity restriction. Phases may be removed by translation.
In particular a negative index from a single separated stream \(a(t)f(z)\)
requires an interval of length at least a constant times
\(|A|^{-1}|c|^{-3/4}\), with the constant independent of \(f,c,A\).
This matches the power sought in the team's saddle primitive construction
when the two covectors agree modulo two. It says nothing directly about
a lower bound for the actual first conjugate time. The first unresolved
extension is whether nonseparated variations improve this power.

## Proof

Write \(u=pz,\ v=qz\) with \(z\) a column and use the matrix \(P\) with
rows \(p,q\). Put \(N=|\det P|\). A general physical test becomes
\(f(P^{-1}(u,v)^{\mathsf T})\), which we still denote by \(f\).
It is periodic separately in \(u,v\) with period \(2\pi N\), since
\(NP^{-1}\) has integral entries. Normalized integrals agree by the
finite covering from this square to the physical torus. No symmetry
is assumed. Set \(\beta=\langle p,q\rangle/\lambda\) for the dual
metric, so \(|\beta|<1\). If \(d=\det P/\sqrt{\det g}\) with \(g\)
the metric matrix, the physical bracket is \(-Ad F\) with
\[
 F=\sin u\, f_v-c\sin v\, f_u .
\]
We have \(K(f)\ge \lambda(1-|\beta|)\|f_u\|_2^2\).
By Parseval in \(v\), writing \(F_k\) for the normalized coefficient
of \(e^{ikv}\), \(k\in N^{-1}\mathbb Z\),
\[
 \frac{Q_\lambda(\{\psi,f\})}{A^2 d^2\lambda}
 =\sum_k E_k(F_k),\qquad
 E_k(w)=\int\bigl(|w'+i\beta k w|^2+
 ((1-\beta^2)k^2-1)|w|^2\bigr)\,\frac{du}{2\pi N}.
\]
Frequencies with \((1-\beta^2)k^2\ge1\) are harmless. Also
\(F_0=-c(\sin v\, f_u)_0\), so \(E_0(F_0)\ge-c^2\|f_u\|_2^2\).
Only finitely many fixed nonzero frequencies remain.

For each such \(k\) there are \(\delta>0,\ C_0<\infty\) with
\[
 E_k(w)\ge \delta\|w\|_{H^1}^2-C_0\sum_{j=0}^{2N-1}|w(\pi j)|^2 .
 \tag{1}
\]
Indeed, on each interval \([\pi j,\pi(j+1)]\) where the endpoints
have value zero, the Dirichlet inequality applied to
\(e^{i\beta ku}w\) gives \(\|w\|_2^2\le\|w'+i\beta kw\|_2^2\).
The energy therefore bounds \((1-\beta^2)k^2\|w'+i\beta kw\|_2^2\)
from below, controlling the full \(H^1\) norm with a positive constant.
For arbitrary endpoints subtract their piecewise linear interpolant
\(b\). Its squared \(H^1\) norm is bounded by a constant times the
sum of squared traces. The polarized cross term between \(w-b\) and
\(b\) is bounded by \(C\|w-b\|_{H^1}\|b\|_{H^1}\). Absorbing half the
coercive term proves (1). The gauge was used separately on each interval
and need not be periodic.

For \(u_0=\pi j\), compare \(F_k(u_0)\) to its symmetric average over
\(u_0+[-r,r]\), \(0<r\le1\). The pointwise error is at most
\(C r^{1/2}\|F_k'\|_2\) by Cauchy–Schwarz. The second term of \(F\)
contributes at most \(C |c|r^{-1/2}\|f_u\|_2\) to the average.
The first term has coefficient \(ik\sin u\, f_k(u)\). Subtracting
\(f_k(u_0)\) from \(f_k(u)\) leaves its average unchanged by oddness
of \(\sin(u_0+t)\) in \(t\). The bounds
\[
 |\sin(u_0+t)|\le |t|,\qquad
 |f_k(u_0+t)-f_k(u_0)|\le C|t|^{1/2}\|f_u\|_2
\]
make that contribution at most \(C|k|r^{3/2}\|f_u\|_2\).
Because the set of frequencies and endpoints is fixed, (1) implies
\[
 E_k(F_k)\ge(\delta-C_1r)\|F_k\|_{H^1}^2
 -C_2(r^3+c^2/r)\|f_u\|_2^2 .
\]
Choose \(r=\rho\sqrt{|c|}\) for fixed \(\rho>0\) sufficiently small to
absorb \(C_1r\) for every such mode. Summing, and using \(c^2\le |c|^{3/2}\),
proves the claim.

For \(a\in H^1_0(0,T)\), the separated index equals
\(K(f)\int|a'|^2+Q_\lambda(\{\psi,f\})\int |a|^2\). This follows by
substitution in [Le Brigant and Preston, §2.3, equations (6)–(8)](https://arxiv.org/pdf/2304.05674v3#page=6)
and \(\int a'a=0\). Applying the Dirichlet inequality in time gives
the stated necessary duration. The proof uses no numerical input.

## Subsequent time-dependent construction

The [chain of alternating primitives](../attempts/17-dynamic.md) gives
a candidate affirmative answer to the extension above under the parity
hypothesis, with a sufficient time of order
\(c^{-1/2}(1+|\log c|)^2\) for fixed frequencies and amplitude. I
separately checked the induction, chart transitions, time expansion, and
sign and found no obstruction. For the global base term outside the
layer one uses \(cD^2\le1+c\), which suffices for the derivative estimate.
The [detailed audit](05-dynamic-audit.md) records the corresponding checks.
The higher time derivatives of the pulse multiply different spatial
functions. Thus the separated-test lower bound does not apply. Whether
this logarithmic loss can be removed remains unsettled here.

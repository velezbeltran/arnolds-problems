# [1970-6](../../../catalog/1970/1970-6.json) · Reduction to five rows

**29 December 2026. Candidate improvement.** Use the notation and hypotheses of [00-dual](00-dual.md). The sufficient bound on the eigenvalue improves to
\[
                         \lambda\ge \tfrac{27}{4}\,\sigma_2^2.
\]
Consequently on every flat torus any non-shear exception to the bounded-gap conclusion has **at most five unoriented directions**. The signed frequencies, including the inactive ones on the shell, then lie on the five rows of lattice indices \(0,\pm1,\pm2\) in a reduced basis as specified below. This leaves the lower shells for further study. This argument combines 17's [modulation test](17-square.md), my dual estimate, and the weighted-frame refinements suggested independently by 03 and 15. The key numerical cutoff is chosen to eliminate the third nonzero row.

## Using both tests

Assume there is no negative test. For every rescaled wave \(k=\rho e\), \(d=\rho^2\), the modulation argument gives
\(4v\le s(1+d)\).
Indeed \(\|u\|^2=s,\ \|\partial_e u\|^2=v\) and \(gu\) is orthogonal to the invariants. Substitute \(g(u+i\alpha\rho \partial_e u)\) in the relaxed form as in [17-square](17-square.md), dropping the nonpositive term \(-\alpha^2\|(1-P)(g\partial_e u)\|^2\) after division by \(d\). The resulting \(s-4\alpha v+\alpha^2(1+d)v\) must be nonnegative for all real \(\alpha\), which proves the estimate even when \(v=0\). Reversing the sign of \(u\) relative to that note has no effect.

Since \(v(1/4-v)\le1/64\), the proof of [00-dual](00-dual.md) gives \(4C\le 8sv+1/16\le 2s^2(1+d)+1/16\). Substituting in the failed test (2) there with \(B\le3s^2\) gives
\[
          (4-10d-4d^2)s^2
          \le \|\nabla a\|^2 + d(\|a\|^2+1/16).                    \tag{1}
\]

## Three frame directions

Suppose that \(M=\sigma_2^2/\lambda\le D=4/27\). With the same reciprocal vectors \(a_1,a_2\) and frame weights \(t_e\) as in [00-dual](00-dual.md), put
\[
 u_0=|a_1|^2/M\le1,\qquad b_0=(a_1\cdot a_2)/M\in[0,u_0/2],\qquad
 c_0=|a_1-a_2|^2/M=1+u_0-2b_0 .
\]
Hence \(1\le c_0\le2\). The third vector \(r=a_1-a_2\) is the only one that can have \(d>M\). Its unit direction \(\nu\) satisfies
\[
 E=t_\nu(c_0-1)=\frac{b_0(1+u_0-2b_0)(u_0-2b_0)}{u_0-b_0^2}
 \le\frac{2b_0(1-2b_0)}{1+b_0}\le\frac5{24}.
\]
For the first inequality both \(1+u_0-2b_0\) and \((u_0-2b_0)/(u_0-b_0^2)\) increase weakly up to \(u_0=1\). For the second use \(96b_0^2-43b_0+5>0\).

Write \(s_\nu=s_*\). Summing (1), keeping track of the possible excess only for \(r\) and bounding \(\|\nu\cdot A\|^2\le1/2\), yields
\[
 (4-10D-4D^2)S
 \le \|\nabla A\|^2+5D/8+ E\{(10D+12D^2)s_*^2+9D/16\}.
\]
Here \(S=\sum t_e s_e^2\ge1/2\), and \(c_0^2-1\le3(c_0-1)\). In the basis \((\nu,J\nu)\) the second moment matrix has diagonal \(1-s_*,s_*\), so
\[
 \|\nabla A\|^2\le 2(1-\mathbb E(p\cdot q)^2)\le 4s_*(1-s_*).
\]
Substitution of \(D=4/27\) and \(E\le5/24\) gives
\[
 0\ge \frac{2651}{729}s_*^2-4s_*+\frac{25787}{23328}.
\]
The minimum is \(336889/61842528>0\), a contradiction.

## Remaining shells

In the remaining range \(|a_2|>2/\sqrt{27}\). The vertical spacing relative to the shortest vector \(a_1\) is at least \(\sqrt3|a_2|/2>1/3\). Indeed \(a_1,a_2\) form a lattice basis. Otherwise take a lattice point in a different coset, adjust its second coefficient by an integer to modulus at most \(1/2\), then subtract a multiple of \(a_1\) to put its horizontal component within \(|a_1|/2\). A nonzero vertical component contradicts minimality of \(|a_2|\) and a zero vertical component contradicts minimality of \(|a_1|\). Thus the unit circle meets at most five rows. Each row contains at most two points, which gives the assertion.

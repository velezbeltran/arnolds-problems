# At most fourteen affine components, allowing singular Hessians

[2001-1(b)](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate partial upper bound, 2026-12-29 UTC.** If \(f\) is a real polynomial of degree five, its affine Hessian zero set has at most fourteen connected components, with isolated real points included. This does not require transversality, irreducibility or smoothness. The first unresolved step is to decide whether thirteen or fourteen can occur. A [companion construction](07-twelve.md) gives twelve.

## A restriction on the leading form

Let \(F\) be a real binary quintic with nonzero Hessian. Its Hessian has at most four **distinct** real projective zeros. If \(F\) has no simple real root, it still has some real root of odd multiplicity by the odd degree. Its multiplicity \(s\) is at least three. The Hessian is divisible by the corresponding linear factor to order at least \(2s-2\), by moving this root to a coordinate point and differentiating. This leaves at most three distinct roots.

Otherwise move a simple real root to infinity using a real linear substitution. A Hessian transforms by substitution and multiplication by the square of the determinant. After translation and constant rescaling put
\[
        F(X,Y)=Y^5g(X/Y),\quad g(x)=x^4+px^2+qx+r .
\]
The dehomogenized Hessian is \(-16S\), where
\[
 S=-\tfrac14(5gg''-4g'^2)
   =x^6-\tfrac32p x^4-7q x^3+
     (\tfrac32p^2-15r)x^2+\tfrac32pqx+q^2-\tfrac52pr .
\]
In particular, infinity is not a Hessian root in this chart. If there were at least five distinct real roots, all six roots counted with multiplicity would be real. Their sum is zero and their sum of squares is \(3p\). Hence \(p>0\), and a further positive scaling of \(x\) and renormalization of the leading term give \(p=1\). With \(D=15x^2+5/2\), direct expansion gives
\[
   D^2(S/D)'=\tfrac{15}4\big((1-2x^2)^2-8qx\big)(q+2x+4x^3).
\]
The second factor has one real root. The first has at most two distinct real roots. This is immediate if \(q=0\). If \(q>0\) all its roots must be positive, and \((1-2x^2)^2/(8x)\) decreases then increases there, with sole minimum at \(1/\sqrt2\). For \(q<0\) reflect the variable. Rolle's theorem for \(S/D\) now gives the contradiction.

The distinction between multiplicities and directions matters. [Katkova, Tyaglov and Vishnyakova, Proposition 2.1](https://arxiv.org/pdf/2406.00686#page=3) attain six roots counted with multiplicity for the corresponding degree-five differential polynomial. Their quintic \((X-Y)^5+(X+Y)^5\) has only two Hessian directions, each triple, as is clear after using \(X-Y,X+Y\) as coordinates.

## Normalization argument

Here are details of the singular case. Let \(C\) be a geometrically irreducible real projective plane curve of degree \(m\) other than the line at infinity, with \(k\) distinct real points at infinity. Let \(\nu:\widetilde C\to C\) be its normalization and \(g\) the genus of the normalization. Work over \(\mathbb C\) with the involution of conjugation. At each point \(P\) put \(\delta_P=\dim_{\mathbb C}(\nu_*\mathcal O_{\widetilde C}/\mathcal O_C)_P\). Then
\[
        g=(m-1)(m-2)/2-\sum_P\delta_P,
 \qquad \#\nu^{-1}(P)\le1+\delta_P.
\]
Indeed the first follows by taking the Euler characteristic in the exact sequence defining this finite-length quotient. The normalization is finite, and the plane arithmetic genus is \((m-1)(m-2)/2\). The second follows by taking independent residues at the points of the fiber, since functions from downstairs give only diagonal residues. See the Stacks Project on [normalization](https://stacks.math.columbia.edu/tag/0BY4), [plane curves, Lemma 53.9.3](https://stacks.math.columbia.edu/tag/0BYA) and [branches versus delta, Lemma 33.40.5](https://stacks.math.columbia.edu/tag/0C42).

The real normalization has at most \(g+1\) circles. For instance, its complex surface of genus \(g\) modulo conjugation has Euler characteristic \(1-g\) and one boundary circle per real component. Capping those circles gives Euler characteristic at most two. This is the classical Harnack inequality, also stated following §2.3.1 of [Degtyarev–Kharlamov](https://arxiv.org/pdf/math/0004134#page=9).

Write \(\delta_\infty\) for the sum of the delta invariants at infinity and \(\delta_{\rm aff}\) for the remaining sum. Deleting the real preimages at infinity removes at most \(k+\delta_\infty\) points and increases the number of connected components of those circles by at most \(\max(0,k+\delta_\infty-1)\). Mapping down cannot increase the count. Any missing affine real point has a fiber with no real point, hence at least two conjugate points, so at most \(\delta_{\rm aff}\) additional components are missing. We obtain
\[
 b_0(C(\mathbb R)\cap\mathbb A^2)\le
  (m-1)(m-2)/2+1+\max(0,k-1).
\]
In degree six the top homogeneous part of the affine Hessian is the binary Hessian of the degree-five part of \(f\). Thus \(k\le4\) by the first argument, giving fourteen.

For completeness, factor the actual affine Hessian over the reals, ignoring multiplicities. If it vanishes identically the entire plane is one component. A nonzero constant has empty zero set. A geometrically irreducible factor of degree \(m\le5\) gives at most \((m-1)(m-2)/2+m\) affine components since \(k\le m\). A real irreducible factor splitting over \(\mathbb C\) is a conjugate pair of degree \(m/2\) whose real zero set lies in their intersection, giving at most \(m^2/4\) points by Bézout. This applies also to such a factor of degree six. For degrees one through five the bounds per factor are \(1,2,4,7,11\), so any reducible splitting of total degree at most six contributes at most twelve by addition. This also covers a leading binary Hessian equal to zero, when the actual degree is below six.

**Checks and limits.** The team lead independently checked the expansion and derivative identity. The singular extension uses standard curve normalization facts and is a candidate argument awaiting independent review. The upper bound counts directions, not affine ends when multiple branches occur at infinity. No claim of priority is made.

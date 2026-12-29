# [1970-6](../../../catalog/1970/1970-6.json) · Arbitrary finite bands on moving regions

29 December 2026. Candidate extension of [19-region](19-region.md) using a local stream correction. For each \(N\ge1\) there exists \(\delta_N>0\) with the following property on the round unit sphere. Take any smooth stationary Euler field \(X\), and extend its restriction to any nonempty union of moving components by zero. Normalize this extension \(V\) to unit kinetic norm. **If**
\[
                       \|(1-\Pi_{\le N})V\|_{L^3}<\delta_N ,
\]
**positive times conjugate to zero have bounded gaps**. Here \(\Pi_{\le N}\) is spherical harmonic projection in velocity. If the enstrophy on the chosen region is bounded by \(C\) times its kinetic norm squared, one may instead use \(L^2\) with a threshold depending on \(N,C\). The gap length need not be uniform. No bound on the velocity in the complementary set is assumed.

## An additional slow term

Use the notation of 19-region, with \(\mathbb E\) normalized area. We can rescale \(X\) so that \(V=\mathbf1_U X\) has unit norm. Let \(S\) be the stream of \(V\), of class \(C^{1,1}\) by Lipschitz regularity of \(V\). Take any finite sum \(c\) of functions of \(S\) on chosen open sets, each extended by zero, each of the form \(g(S)\) there for a smooth real \(g\) and vanishing with its derivatives on a neighborhood of the boundary. For definiteness require that \(g\) vanish on an open neighborhood of the values attained on that boundary. Thus \(c\in C^{1,1}\). Write \(c_{SS}\) for the sum of the corresponding \(g''(S)\), including extension by zero. No regularity of the levels inside these sets is needed.

Let \(\ell\) be a degree-one scalar and \(f\) any smooth real function. Let \(Q_f(V)\) denote the first line of (1) in 19-region, omitting the moment subtraction. Failure of bounded gaps implies
\[
 0\le Q_f(V)+\mathbb E|d(\ell+c)|^2
    -4\,\mathbb E[\ell\,df(V)]
    +2\,\mathbb E[c_{SS}|V|^2 df(V)].                               \tag{1}
\]
To prove this, in the slow test of [19-local-spin](19-local-spin.md) use the streams \(\ell+c\) and \(y=\chi_\epsilon f\) with its cutoff of \(U\). Indeed \(Lc=Mc=0\), since \(dS=\mathbf1_U dH\) and \(M\) is tangent to the stream levels where \(X\ne0\). In particular \(M(\ell+c)=\Delta L(\ell+c)\). The slow calculation is valid by \(H^2\) smoothing of \(c\) at each **fixed duration** before dilation; hence
\[
  0\le \mathbb E[|dLy|^2+My\,Ly]+
                 \mathbb E|d(\ell+c)|^2-2\mathbb E[d(\ell+c)\cdot dLy].
\]
Here \(Ly\to df(V)\) in \(H^1\) by the uniform derivative collar bound of 19-region, with both derivatives vanishing almost everywhere on the stagnant set, and the first term tends to \(Q_f(V)\). Integration by parts gives the last two terms of (1) because
\[
         \Delta c=c_{SS}|V|^2+c_S\mathbf1_U\zeta,\qquad
                         \mathbb E[c_S\zeta\,df(V)]=0.
\]
The final equality follows by divergence freedom of \(V\), tangency to \(S\) and \(X\zeta=0\), with \(c_S\) defined using \(g'\). This removes derivatives of velocity but leaves a cubic term. In particular the right side of (1) depends continuously on \(V\) in **strong \(L^3\)** at fixed open sets and functions, provided the boundary condition is preserved. Indeed mean-zero streams converge uniformly by the \(W^{1,3}\) embedding and Poincaré, their differentials converge in \(L^3\), and the coefficients converge uniformly.

## Exclusion by passage to a limit

Suppose counterexamples with projected tails tending to zero exist. The normalized extensions converge strongly in \(L^3\) along a subsequence to a unit velocity \(W\) of degree at most \(N\). It solves stationary Euler: for every smooth divergence-free \(Y\),
\[
             \int\langle V,\nabla_V Y\rangle
                  =\int_U\langle\nabla P,Y\rangle .
\]
In fact \(\mathbf1_U\nabla P\) is an exact one-form after lowering the index. It is Lipschitz by vanishing on the boundary, with weak derivative equal to the restriction of the ordinary derivative extended by zero, by the same argument as for \(V\). Its corresponding one-form is therefore closed and the sphere is simply connected. The displayed integral is zero and passes to the limit by strong \(L^2\) convergence. Since \(W\) is smooth this proves classical steadiness.

The classification in [19-sphere](19-sphere.md) implies \(W\) is zonal or a single harmonic degree. The zonal case is impossible already by \(\mathcal B_f(W)\ge0\) for every smooth \(f\), as proved for zonal limits in 19-region. In the nonzonal case the critical set of the stream \(S_*\) of \(W\) is finite by the algebraic lemma in 19-sphere.

Choose a degree-one \(\ell\) with \(W\ell\not\equiv0\). By [17-essential, §2](17-essential.md), there are smooth \(f\) and a smooth first integral \(c_*\) of \(W\) with
\[
                \|\ell+c_*-df(W)\|_{H^1}
\]
as small as desired. Crucially one may choose \(c_*\) to be a finite sum of functions \(g(S_*)\) compactly supported in regular open annuli, using smooth \(g\) vanishing near their endpoint heights. Indeed the annihilator argument in §2 there uses the first integrals only to kill tests on such annuli by orbit averaging, including small annuli about regular circles on critical levels. The remaining tests on nonclosed regular arcs are removed by the shrinking-ball argument using derivatives along the flow alone, and finite sets have zero capacity. Take the annuli with boundaries regular circles, shortening them outside the support as needed.

At \(W\) the right side of (1) with \(c_*\) equals
\[
      \mathbb E|d(\ell+c_*-df(W))|^2
                   - n(n+1)\mathbb E|df(W)|^2
\]
for the degree \(n\) of this eigenfield, by reversing the integrations in (1) on the whole sphere. The second norm stays bounded away from zero as the approximation error tends to zero. In fact skewness gives
\(\|\ell+c_*\|_2\|W(W\ell)\|_2\ge\|W\ell\|_2^2\).
Freeze a choice making the right side strictly negative. Use the **same physical annuli and scalar functions** with the streams \(S\) of the sequence, normalized like \(S_*\) by zero mean. Uniform convergence preserves the vanishing near the boundaries, even if there are extra stagnant regions inside. Continuity of (1) now gives a contradiction. Under the stated enstrophy bound an \(L^2\) tail tending to zero gives the same strong \(L^3\) convergence by the uniform \(H^1\) bound and compact embedding. This finishes the proof.

This result also applies when arbitrary disjoint moving regions have wildly different magnitudes. It does not treat high spectral dispersion on every component.

## Removal of every extra integrability bound

In fact **the projected tail need only be small in \(L^2\), independently of enstrophy**. There are two changes.

First the apparently cubic term has a compensating identity. Write \(v=|V|\) and \(u=df(V)\). The calculation of (1) gives
\[
 \begin{split}
 A:=\mathbb E[c_{SS}v^2 u]
 &= -\mathbb E[c_S\,dS\cdot du]\\
 &= -\mathbb E[c_S \nabla^2 f(\nabla S,V)]
                  -\tfrac12\mathbb E[c_S\,df(J\nabla v^2)] .
 \end{split}
\]
Indeed \(V=J\nabla S\) and \(\nabla_{\nabla S}V=J\nabla(v^2/2)\) almost everywhere by parallelism of \(J\) and symmetry of the Hessian. The last term, with its sign and factor, equals
\[
   \tfrac12\mathbb E[c_S\,dv^2(J\nabla f)]
       =-\tfrac12\mathbb E[v^2 c_{SS}\,dS(J\nabla f)]=A/2
\]
by divergence freedom. Hence in (1) replace \(2A\) by
\[
               -4\,\mathbb E[c_S \nabla^2 f(\nabla S,V)] .          \tag{3}
\]
This involves only the quadratic velocity tensor, with a uniformly bounded coefficient. All integrations at this step concern individual Lipschitz velocities and require no uniform derivative estimate. If \(V\to W\) strongly in \(L^2\), then the mean-zero streams converge strongly in \(H^1\). After an almost everywhere convergent subsequence of streams, the bounded coefficients on any fixed open sets converge almost everywhere. Pairing with the strongly convergent \(L^1\) tensors, using dominated convergence for the limit tensor, is sufficient for (3) and for the term involving \(d(\ell+c)\).

Second, in the preceding compactness proof there need not be uniform convergence of streams on the sphere. Choose \(f,c_*\) at the limit exactly as before. On each of the finitely many annuli take two small compact collars of its boundary circles, just inside the annulus and still outside the height support of the scalar bump. Use smooth product coordinates given by height and angle on these compact collars. The squared \(H^1\) norms of the stream differences on individual height circles have integrals in height tending to zero, by strong \(H^1\) convergence on the sphere. Pass to a further subsequence so that those norms tend to zero on almost every such circle in every collar, for instance by summability. Choose one circle of convergence in the interior of each collar. On these finitely many fixed circles convergence is **uniform** by one-dimensional Sobolev embedding. Trim the annuli at those circles. The limit correction is unchanged and the perturbed corrections again vanish near each new boundary by continuity, with no requirement of uniform collar width. Thus (1) with (3) passes to the limit and gives exactly the same contradiction.

Consequently for every \(N\) there is a number \(\eta_N>0\) such that failure of bounded gaps forces the kinetic energy fraction in degrees \(>N\) to be at least \(\eta_N\) on **every nonempty union of moving components**, with projection after extension by zero. This is a quantitative exclusion at each fixed cutoff only. No lower bound uniform as \(N\to\infty\) has been shown.


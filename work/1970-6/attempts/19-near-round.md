# [1970-6](../../../catalog/1970/1970-6.json) · Both behaviors on one analytic metric, arbitrarily close to round in first derivatives

29 December 2026. Candidate extension of [19-positive](19-positive.md). On the very same metric (1) there, for all sufficiently small nonzero \(\epsilon\), there are **two** real analytic steady Euler velocities with the following properties:

* Both streams have exactly two critical points, both nondegenerate, and both velocities have speed varying along some trajectories.
* One has no positive time conjugate to zero. The other has conjugate times to zero with bounded gaps.
* The analytic metric has strictly positive Gaussian curvature and no local nonzero Killing field on any open set.

Moreover there is a sequence of such metrics tending to the round metric in \(C^{1,\alpha}\) for every \(\alpha<1\), and also in \(W^{2,p}\) for every finite \(p\ge1\). The convergence is **not** in \(C^2\), and no conclusion for the round metric follows by passage to the limit.

## A common family

Use the notation of 19-positive. For integers \(j\ge1\) prescribe the rotational curvature
\[
  K_0(s)=c_j[1-(1-s^2)^j],\qquad
  c_j=\left(\int_0^1 [1-(1-s^2)^j]\,ds\right)^{-1}.
\]
Take \(R\) even with \(R''=-2K_0,\ R(1)=0\). Then \(R'(\pm1)=\mp2\), \(R>0\) inside, \(|R'|<2\) there, and \(R\) is a polynomial. Thus \(g_0=ds^2/R+R\,d\theta^2\) extends analytically: \(R-(1-s^2)\) is divisible by \((1-s^2)^2\). Take either \(j=1\), giving the original \(R=(1-s^4)/2\), or \(j\) sufficiently large that \(c_j<3/2\).

Write \(a=R(0)\) and replace the other functions in 19-positive, (1), by
\[
 \begin{split}
    \Omega&=e^{-\lambda s^2},\\
    F&=s(1-s^2)^6\left(1+
          [6+(4\lambda+2/a^2)/3]s^2\right),\\
    G&=\frac{3}{4a}s^2(1-s^2)^6 .
 \end{split}
\]
In \(B\) replace \(8s\) by \(2\lambda s\). Use \(\lambda=4\) for \(j=1\), or a sufficiently large fixed \(\lambda=\lambda_j>0\) for the other choices. All constants in what follows may depend on the fixed \(j,\lambda\).

These formulas still give a steady velocity, analytic at the poles and with vorticity \(-(R\Omega)'\). The curvature expansion (4) of 19-positive becomes
\[
            K=c_j j\,s^2+\epsilon^2/(4a)+O((|s|+|\epsilon|)^3).
\]
Indeed in that computation \(D=3\cos4\theta/(2a)\), and the coefficient of \(\epsilon s\cos2\theta\) is \(F'''(0)/2-4\lambda-2/a^2=0\). Thus \(K>0\) for small nonzero \(\epsilon\).

## No conjugate times for the first velocity

For \(j=1\) this is exactly 19-positive. Here are the changes for large \(j\). In its integrated square replace \(D_0\) by
\[
           D_0=R\,b,\qquad b=K_0/(2\lambda s)
\]
with smooth extension at zero. Indeed \(RR''\Omega w=D_0(w^2)'\) for \(w=\Omega-\omega/m\). The coefficient outside the square becomes
\[
             m^2-R'^2/4+R K_0-(Rb)'-b^2
                =m^2-Q^2-R Q',\qquad Q=R'/2+b .
\]
For large fixed \(\lambda\) it is bounded below by \(\delta_j m^2\), \(\delta_j>0\), for all \(|m|\ge1\). On compact interior subintervals use \(|R'|<2\) and \(b=O(1/\lambda)\) in \(C^1\). On fixed small end collars one has \(Q'=-K_0+b'<0\) and \(|Q|\le\max(|Q(-1)|,|Q(1)|)<1\) there by the end signs of \(b\) and monotonicity. Thus the same energy (6) is controlled.

The derivative estimates (7) of that note use only boundedness of \(R,R'\), \(\Omega'\) a negative multiple of \(s\) with smooth positive bounded factor, and \(1-\Omega\asymp s^2\). In the proof one replaces \(d/4,d/8\) by \(c d,c d/2\) with \(c\) small depending on \(\lambda\) so \(|w|\ge3d^2/4\) on the smaller region \(|s|\le cd\). There is still at most one exceptional order, and the angular means and all perturbation bounds are unchanged up to constants. Thus the absorption and full index argument apply without any uniformity requirement as \(j\to\infty\).

## A second analytic velocity with conjugate times

For the same \(g_\epsilon\) solve
\[
                    \Delta_{g_\epsilon} h=R'(h),\qquad h\sim s.    \tag{1}
\]
The polynomial \(R'\) on the right is fixed. At \(\epsilon=0\), \(h=s\) solves (1). We check that \(\mathcal L=\Delta_{g_0}+2K_0\) has zero kernel.

For angular order \(|m|\ge1\), put \(u=\sqrt R\,v\) for the scalar coefficient. The form of \(-\mathcal L\) in this order is
\[
            \int R^2|v'|^2+
                   [m^2-R'^2/4-K_0 R]|v|^2\,ds .
\]
It follows by one integration by parts; for smooth \(u e^{im\theta}\) the boundary term vanishes since \(u=O(\sqrt R)\) at the poles. At \(m=1\) the bracket has derivative \(-K_0'R\), is even, and vanishes at the endpoints. Thus it is strictly positive inside. This excludes every nonzero angular order.

For the radial equation with \(j=1\) the Taylor coefficients \(b_n\) of \(u\) about zero solve
\[
  b_2=b_3=0,\qquad
  b_{n+4}=\frac{n(n+3)-12}{(n+4)(n+3)}\,b_n\qquad(n\ge0).
\]
Indeed the equation is \(((1-s^4)u')'+12s^2u=0\). No numerator vanishes at an integer \(n\ge0\). Each nonzero chain, beginning at \(0\) or \(1\), has a constant sign from its second term on, and \(|n b_n|\) tends to a positive limit along that chain: the successive ratio for \(n b_n\) is \(1-12/(n(n+3))\) for \(n>0\). The series converge on \(|s|<1\) and give the solutions by uniqueness at zero. A nonzero chain diverges at \(s=1\), by the harmonic series and monotone convergence of the fixed-sign tail. Even and odd parts of a smooth global solution must separately be bounded there. Hence both chains vanish.

For the other \(j\)'s we have \(R\ge(1-s^2)/2\). Indeed on \([0,1]\),
\[
 R(s)=2\int_s^1\int_0^t K_0(v)\,dv\,dt
\]
and since \(K_0\) is increasing on \([0,1]\), \(\int_0^t K_0\ge1-c_j(1-t)\), and integration gives
\(R(s)\ge2(1-s)-c_j(1-s)^2\ge (1-s^2)/2\)
when \(c_j<3/2\). This proves it by evenness. On radial functions orthogonal to \(1,s\) the standard sphere gap above degree one gives
\[
             \int R|u'|^2-2K_0|u|^2\,ds
                    \ge (3-2c_j)\int |u|^2\,ds .
\]
The same form is strictly negative on the span of \(1,s\). The cross term vanishes by parity. For \(s\) integrate twice to see
\[
             \int R-2K_0 s^2\,ds
                       =\int K_0(1-3s^2)\,ds<0
\]
by strict increase of \(K_0\) on \([0,1]\). A nonzero radial kernel would give a three-dimensional nonpositive subspace by adding it to the two negative directions, contradicting the codimension-two strict lower bound.

The usual self-adjoint elliptic Fredholm alternative and Schauder regularity therefore give invertibility \(C^{2,\alpha}\to C^{0,\alpha}\) for \(0<\alpha<1\). The implicit function theorem gives a solution of (1) for small \(\epsilon\), converging to \(s\) in \(C^{2,\alpha}\), smooth by elliptic bootstrap. For completeness one can verify real analyticity in space directly by the parameter trick. At each fixed point take a local analytic chart and use diffeomorphisms \(\Phi_t\) equal to coordinate translation by a small vector \(t\) near the point and equal to the identity off that chart, by multiplying the vector by a fixed smooth cutoff. The pulled-back metric is analytic in \(t\) in \(C^{1,\alpha}\): on the compact chart support use the convergent Taylor expansion of the analytic coefficients with uniform radius in a neighborhood of that support, then differentiate in the chart variables up to order two, with the cutoff fixed. The Laplacian is thus analytic as a family \(C^{2,\alpha}\to C^{0,\alpha}\). For small fixed \(\epsilon\) invertibility of the linearization persists by perturbation. The analytic implicit function theorem for the pulled-back equation implies analytic dependence of \(h\circ\Phi_t\) in \(C^{2,\alpha}\) by local uniqueness and smoothness of \(h\). Evaluation at the chart center proves spatial analyticity.

The new velocity \(J\nabla h\) is steady by (1) and simple connectivity. The two nondegenerate critical points persist, with no others by compactness and \(C^2\) convergence. At \(\epsilon=0\) it is the unit angular velocity \(X_0=\partial_\theta\), a Killing field with nonconstant vorticity \(R'\). It has a strictly negative smooth temporal index test by (5) of [19-storage](19-storage.md), since all transported norms are constant and the skew pairing is nonzero on suitable smooth tests. Equivalently take any compactly supported sine-cosine stream pair of common radial amplitude inside a regular band on which \(R''\ne0\) and use the circular time test there. The same smooth stream test has negative index for the second velocity for small \(\epsilon\) by the stream formula, using \(C^2\) convergence of \(h\) and smooth metric convergence. The fixed-initial-time argument gives bounded gaps.

## No local Killing field for the perturbed metric

Let \(K=K_0+\epsilon k(s)\cos 2\theta+O(\epsilon^2)\). Differentiating (3) of 19-positive gives, with \(u=-2\lambda s\),
\[
      k=\tfrac12 F''+(u+R'/(2R))F'
                         +(u'+uR'/(2R)-2/R^2)F .
\]
For example the linear term in \(d\) there is
\((-F'/2-uF-R'F/(4R))\cos 2\theta/\sqrt R\), giving this formula after cancellation of the \(R'' F\) and \(R'^2 F\) terms.

At \(t=1-s\downarrow0\), \(R=2t+O(t^2)\), \(F=f t^6+O(t^7)\) with \(f>0\), so \(k=(35/2)f t^4+O(t^5)\). Also \(K_0'\) is a positive constant times \(t^{j-1}(1+O(t))\). Consider \(dK\wedge d(|\nabla K|^2)\). At first order in \(\epsilon\) its coefficient in \(ds\wedge d\theta\) is
\[
 -2\sin(2\theta)K_0'
   \left[F(K_0')^2+2R K_0' k'-
                         \frac{(R(K_0')^2)'}{K_0'}k\right].
\]
The bracket divided by \(K_0' k\) tends to \(-16+2(2j-1)=4j-18\ne0\). Thus one can fix a point where the first-order coefficient is nonzero. For all sufficiently small nonzero \(\epsilon\) the two-form is nonzero there. By analyticity it cannot vanish on any open subset. A local Killing field would annihilate both scalars and thus vanish on a dense open set in its domain. Also if any nonzero steady velocity had constant speed along trajectories, the moving-component theorem of [19-curvature](19-curvature.md) would produce an open rotational patch. Hence both constructed fields have genuinely varying speed along some orbits.

## Proximity to the round metric

As \(j\to\infty\), \(c_j\to1\), and \(K_0\to1\) in every finite \(L^p\). Consequently \(R\to1-s^2\) in \(W^{2,p}\) on \([-1,1]\) and \(C^{1,\alpha}\) for \(\alpha<1\), using \(p\) sufficiently large. There is convergence in every smooth norm on fixed collars at both poles because there \(1-s^2\) is uniformly below one. The apparent pole divisions in the metric are harmless by the double zeros of \(R-(1-s^2)\) and Taylor division in the polar charts. Thus \(g_0\) has the claimed convergence on the usual smooth sphere. Choose each \(\epsilon_j\ne0\) small enough for all conclusions at that \(j\) and also \(\|g_{\epsilon_j}-g_0\|_{C^2}<1/j\) in a fixed smooth atlas. The resulting sequence has the stated convergence. Its equatorial curvatures tend to zero, so convergence to the round sphere in \(C^2\) fails. In particular this gives no contradiction to any uniform neighborhood result that also controls the profiles of the velocities.

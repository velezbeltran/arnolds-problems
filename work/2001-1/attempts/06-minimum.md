# [2001-1](../../../catalog/2001/2001-1.json) · The moving spatial minimum

Candidate partial theorem, 29 December 2026 UTC. In any affine coordinates let \(F,A,B,C\) be the layers of a potential in degrees five through two. If \(F\) is strictly split and \(D^2 A\) is positive definite off zero, **all sufficiently small cubic layers \(B\) give at most ten compact Hessian components, regardless of \(C\)**. This includes singular curves. Smallness is uniform for \(F,A\) in compact subsets of the indicated cones. Negating the potential permits negative definite quartic Hessian too.

Normalize spatial vectors \(X\) and directions \(v=(\cos(\theta/2),\sin(\theta/2))\) with the Euclidean metric, so \(\theta\) runs over an ordinary \(2\pi\)-circle. Use the cubic
\[
 G_\theta(X)=v^tD^2f(X)v=h_\theta(X)+Q_\theta(X)+L_\theta(X)+q_\theta .
\]
For split \(F\) each \(h_\theta\) has three distinct real roots by Rolle twice, and the leading determinant is strictly negative away from zero. For small \(B\), every \(G_\theta\) has a nondegenerate local minimum \(p_\theta\) near zero by uniform strict convexity there. It is independent of \(q_\theta\). Write
\[
   m(\theta)=G_\theta(p_\theta)=q_\theta+e_\theta .
\]
Every assertion so far persists in a neighborhood among arbitrary symmetric cubic matrices. By the implicit function theorem \(\|e\|_{C^2}\to0\) as the linear layer tends to zero, uniformly in the constant layer. Use the maximum of the three suprema in the norm.

Here is a quantitative sufficient condition. For some \(\lambda,H>0\) assume the quadratic part after translation by \(p_\theta\) is \(\ge\lambda |X|^2\), and \(|h_\theta(X)|\le H|X|^3\). Require
\[
             6\|e\|_{C^2}<4\lambda^3/(27 H^2).
\]
In particular this holds for all sufficiently small linear layers. The only definite stationary point is the indicated minimum. Indeed at any other critical point \(p_\theta+r u\) on a unit ray the translated univariate polynomial is
\(m+Rr^2+hr^3\), \(R\ge\lambda\). Hence \(h<0,\ r=-2R/(3h)\), and the second radial derivative is \(-2R<0\). The Hessian there is not negative definite, since \(D^2 h_\theta(ru)\) is indefinite by strict splitting and the translated quadratic part is positive definite. Thus a stationary zero other than the minimum requires
\[
                 m(\theta)=-4R^3/(27h^2)\le -4\lambda^3/(27H^2).
\]

Suppose there are eleven compact components. Make a generic small perturbation in symmetric matrices preserving all eleven as in Appendix B of [the paper](../paper.tex), including opening any solitary nodes. For this use the strict inequalities above. A smooth eleven-oval sextic must have a nest by the usual M-sextic classification. Each inner disk gives a sphere of the incidence surface. As in Appendix B, projection to directions on that sphere gives an interval with two distinct definite endpoints and no other critical points over its interior anywhere on the incidence surface. Indeed each regular fiber already uses both components of a real cubic there, one being exterior, so a simple nodal critical value changing their number is impossible. All critical values are distinct.

There must be at least one saddle. Indeed the number of inner ovals is one, five or nine by the classification cited on p. 2 below Table 1 of the paper's reference “sextic”. This leaves at least two outer ovals. The exterior lift therefore has strictly negative Euler characteristic and the angular map has a saddle there by the Euler count of Appendix B.

Put \(E=\|e\|_{C^2}\) and write \(q=q_0+t\cos(\theta-\phi)\), \(t\ge0\). At an inner sphere endpoint \(m=0\). If \(t\le 2E\) then \(\min m\ge -6E\), ruling out the saddle. If \(t>2E\), \(m'\) has exactly two zeros. Indeed off the two arcs \(|\sin(\theta-\phi)|\le1/2\) it has the sign of the sinusoidal derivative, and on each arc its derivative has a fixed strict sign. Thus \(m<0\) consists of one interval. This is exactly the sphere interval, since its two endpoints are simple zeros of \(m\) and a minimum creates an oval on the negative side. No saddle can occur in it.

## Reduction to a compact region for a harmonic leading form

For a strictly harmonic quintic, a radial quartic and arbitrary lower terms, translate to remove the linear part of the Laplacian. We consider the subfamily where the quartic remains radial in these coordinates, and normalize to
\[
 f=\Re(z^5)/20+|z|^4/8+\Re(bz^3)/6+a|z|^2/2+\Re(cz^2)/2,
 \qquad z=x+iy,\ a\in\mathbb R,\ b,c\in\mathbb C .
\]
**Necessary conditions for eleven compact components, including singular:**
\[
 1/100<|b|<10/3,\quad
 |c-\bar b/18|\le4|b|/9,\quad
 |a|\ge |b|/324,\quad
 |a-1/96-|b|^2/6|\le17|b|/36 .
\]
In particular a traceless quadratic after centering is impossible. For computations the two further bounds below on the first two power sums of the angular roots are generally much stronger.

For \(u=e^{i\theta}\), \(q=a+\Re(cu)\), take the cubic
\[
 G_\theta=|z|^2+q+\Re(u(z^3+bz)+\bar u z^2/2).
\]
The lower bound on \(|b|\) follows from the preceding minimum test. Indeed if \(|b|\le1/100\), in the closed disk of radius .011 the spatial Hessian is \(\ge (1-6\cdot .011)I\). The outward radial derivative is positive at the boundary since \(.011-3(.011)^2>.01\). Thus each minimum is inside and we can use \(\lambda=.46,\ H=1\).
On this disk the \(\theta\)-dependent part after removing \(q\) and its first two angular derivatives are bounded by \(.011^3+.011^2/2+.01\cdot .011<.00018\). Its mixed space-angle derivative has norm below .022. The first derivative of the minimum value is its partial derivative by stationarity. For the second derivative, differentiating the stationary equation adds at most \(.022^2/.93\). The minimum value itself after removing \(q\) lies between \(-.00018\) and zero. Hence \(E<.00071\), sufficient.

Use the invariants \(U=A/16,\ V=B/64\) from Appendix B of the paper, and \(W=2U\partial V-3V\partial U,\ \partial=u\,d/du\), using \(\bar u=u^{-1}\). This differs from the angular Wronskian only by a nonzero scalar. Translating out the harmonic quadratic by \(z\mapsto z-u^{-2}/6\) gives
\[
 L=ub-u^{-3}/12-u^2/3,\quad
 d=q+1/36+(u^5+u^{-5})/216-(b/u+\bar b u)/12,
\]
as the linear coefficient in \(\Re(Lz)\) and the constant. Substitution in the defining pencil, or rotation to make the cubic part \(\Re z^3\) first, gives
\[
 U=1+9|L|^2-54d,\qquad
 V=1-\tfrac{27}2(u^{-1}L^3+u\bar L^3)-\tfrac{81}2|L|^2-\tfrac{729}2d^2+135d .
\]
The nonnegative Fourier coefficients of \(U\) vanish except
\[
 U_0=9/16+9|b|^2-54a,\quad U_1=3\bar b/2-27c,\quad U_4=-3b/4.
\]
By Appendix B it has at least four circular roots counted with multiplicity. Necessarily \(|U_1|\le16|U_4|\). Indeed if this failed, the derivative in \(\theta\) would have only two zeros. Starting with the first harmonic and introducing the fourth with multiplier \(s\in[0,1]\), any multiple derivative zero would give
\[
   |U_1|^2=16s^2(\Im(U_4u^4))^2+256s^2(\Re(U_4u^4))^2.
\]
Together with \(|U_0|\le2(|U_1|+|U_4|)\) this proves the two upper bounds for the displacements of \(a,c\).

The top three Laurent coefficients of \(W\) are
\[
 W_9=-81ab/16,\qquad W_8=-81 b(b+2\bar c)/32,\qquad
 W_7=243 b^3/4-729\bar b c/32+6561c^2/16.
\]
Write \(B_0=|b|\). Since \(|b+2\bar c|\ge B_0/9\), \(W\) is nonzero. Appendix B therefore requires \(u^9W\) to have all eighteen roots on the unit circle. Indeed evaluating the homogeneous angular Wronskian on \((\cos(\theta/2),\sin(\theta/2))\) sends each real projective linear factor, after multiplication by \(e^{i\theta/2}\), to a degree-one polynomial with a root of modulus one. This forces \(W_9\ne0\).
By the first two power sums
\[
 \left|W_8/W_9\right|\le18,\qquad
 \left|(W_8/W_9)^2-2W_7/W_9\right|\le18.
\]
The first gives \(|a|\ge B_0/324\). Since \(|c|\le B_0/2\), the second implies
\[
             24B_0-45\le18|a|/B_0+B_0/|a|.
\]
For \(B_0\ge10/3\), the previous bound on \(U_0\) gives \(1/12\le a/B_0\le B_0/6+1/2\), hence \(24B_0-45\le3B_0+21\), impossible.

### Improving the upper cutoff

In fact \(B_0\le17/12\) is necessary, so the upper endpoint of the preceding search region can be replaced by \(17/12\). Take generic smoothings as above. At a definite angular endpoint the directional cubic has a local extremum. Along a convergent subsequence these points remain bounded, since the leading spatial gradients of the limiting cubics have norm \(3|z|^2\). The limiting spatial Hessian is semidefinite of trace four, hence positive semidefinite. Therefore
\[
 |3u z+\bar u/2|\le1,\qquad
 2\bar z+3u z^2+\bar u z+ub=0.
\]
Writing \(\xi=u^2 z\) gives \(|\xi+1/6|\le 1/3\). Thus
\[
 |b|\le 2|\xi|+|3\xi^2+\xi|
 \le1+3|\xi+1/6|^2+1/12\le 17/12 .
\]
This improves the bound by using the definiteness of an extremum in addition to the angular invariants.

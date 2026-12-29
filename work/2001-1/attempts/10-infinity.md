# 2001-1 · Directional roots lost at infinity

**29 December 2026.** Partial result for ten or eleven regular compact Hessian ovals of a real quintic. In the notation of [the directional test](10-fibration.md), translate so that the quartic term vanishes. Then
\[
 G_v=h_v(x,y)+z^2 L_v(x,y)+z^3 q_v
\]
where the three terms come from the second derivatives of the quintic, cubic and quadratic homogeneous parts in direction \(v\). Let \(\Delta(v)=\operatorname{disc}_{x,y} h_v\), of degree eight. The general obstruction to higher counts remains unresolved even for negative top Hessian with three real factors. This note distinguishes this case from the split case.

## Counting the unavailable directions

If \(\Delta\) has a root, the corresponding cubic is singular at infinity, since its \(z\)-derivative vanishes on \(z=0\). Thus if \(\Delta\) is squarefree it divides the degree-24 form \(R\). This divisibility persists for all \(\Delta\not\equiv0\) by taking limits. Indeed divisibility is a closed condition on pairs with nonzero divisor, by compactness of the projectivized spaces of factors, allowing a zero dividend separately. Squarefreeness is dense by the example below.

If the leading quintic has five distinct real factors, Rolle's theorem as in [the directional cubic argument](10-directional-cubics.md) gives no real root of \(\Delta\). Whenever \(R\not\equiv0\), it has at most sixteen real roots with multiplicities. This upper bound holds throughout a coefficient neighborhood, **including arbitrary quartic perturbations**, by compactness of the complex projective line and continuity of polynomial factorization into linear factors up to scale. By the root test this implies at most nine regular compact ovals in that neighborhood. At a split quintic with \(R\equiv0\) one still obtains at most nine regular compact ovals at that polynomial by perturbing within the zero-quartic class while preserving any selected regular ovals. Indeed \(R\not\equiv0\) on a dense subset there, by the example below. This limiting argument alone gives no neighborhood conclusion in the latter case.

## Real pairs for the other leading forms

Assume the top Hessian is strictly negative on real directions. The leading quintic has only simple real factors since a repeated root would have vanishing gradient and hence singular Hessian by Euler's identity. If there were just one real factor, send it to infinity. Up to sign the affine restriction would be a positive quartic. At its minimum the binary Hessian determinant is nonnegative by the univariate formula in [the directional cubic argument](10-directional-cubics.md). Thus the only remaining possibility is three real factors.

Suppose \(\Delta\) is squarefree. I get **zero, two or six real roots**. To see this, polarize the leading form to a symmetric five-linear form \(T\). A double root \(u\) of \(h_v\) means
\[
 T(u,u,v,v,\cdot)=0.
\]
For real \(v\) the double root is real, and the relation also holds with \(u,v\) exchanged. They cannot coincide by simplicity of the real factors. If any such pair exists, take its members as the coordinate axes. The middle two coefficients of the quintic vanish. The coefficients of \(x^4y,xy^4\) must both be nonzero by the strict Hessian inequality on the axes. Rescaling the axes and the polynomial over the reals puts the leading form in the shape
\[
 a x^5+5x^4 y+5xy^4+d y^5.
\]
Represent each unordered pair by \((u_x X+u_yY)(v_xX+v_yY)=mX^2+nXY+kY^2\). The two contraction equations become
\[
 a m^2+2mn+k^2=0,\qquad m^2+2nk+d k^2=0 .
\]
The axes give the only solution with \(m=0\). Otherwise set \(m=1,k=z\), obtaining
\[
 2n=-a-z^2,\qquad z^3-dz^2+az-1=0.
\]
Negative roots always yield real pairs. Positive roots never do. In fact for \(z=t^2>0\), set \(U=(a+z^2)/t\) and \(S=t^3+t^{-3}\). Using the cubic relation to replace \(d\), the Hessian determinants at \((1,t)\) and \((1,-t)\), divided by \(400t^3\), become respectively
\[
 (U+4)(U+2-S),\qquad -(U-4)(U-2-S).
\]
Both being negative forces \(-4<U<4\) since \(S\ge2\). Thus \(n^2-4z<0\). The cubic has at least one positive root. It must have distinct roots because the four unordered complex pairs must account for all eight distinct roots of \(\Delta\). Distinct pairs cannot share a direction as a nonzero cubic cannot have two double roots, and a zero cubic would violate squarefreeness. Hence there are zero or two negative roots, giving the asserted counts with the original axes.

For an exact witness take \(a=d=-2\). The cubic in \(z\) factors as \((z-1)(z^2+3z+1)\). The two negative roots give distinct real pairs and the positive root gives two distinct nonreal directions. No direction can give the identically zero cubic, since the coefficients of \(x^2 y,xy^2\) in \(D_v^2F_5\) are nonzero constants times the two squared components of \(v\). This proves squarefreeness of \(\Delta\) in this example. Add \(F_3=x^3-3x^2y-3xy^2+y^3\) and \(F_2=-x^2+xy+y^2\). Run

```sh
python3 work/2001-1/experiments/10-directions.py 1 1 -1 1 -3 -3 1 0 0 0 0 0 -2 5 0 0 5 -2
```

The script certifies a strictly negative top Hessian and squarefree \(R\) with ten real roots, all saddle nodes. In particular even all six infinity nodes can have the saddle sign. Divisibility alone gives at most 22 real directions in this class, too many to exclude ten ovals.

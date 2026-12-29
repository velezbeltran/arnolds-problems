# [2001-1](../../../catalog/2001/2001-1.json) · Residues of the spatial gradient

29 December 2026. Candidate necessary tests for eleven projective ovals with ten outer ovals and one inner oval. These tests are separate from the angular residue tests. They do not cover the other nesting schemes or resolve the maximum. Here is a useful feature. In the scaling of [07-limit](07-limit.md), now allowing nonzero limiting \(Y\), a matrix of order two computed from the leading and cubic layers alone must be positive semidefinite, independently of the quadratic layer. The obstruction comes from the signature of a real algebra of dimension twenty-five.

## The affine residue form

Suppose a real sextic \(H\) has squarefree leading form \(h\), with \(h(0,1)\ne0\), four transverse real marks, and a smooth real projective curve of the stated nesting scheme. Choose the sign negative on the exterior. Write
\[
            H=h+J+K+T+\cdots
\]
in degrees \(6,4,3,2,\ldots\), with degree five zero. This applies to determinants in [07-limit](07-limit.md). We also permit approximations to this hypothesis as explained below. For the moment take the 25 critical points simple, with nonzero critical values. For any polynomial \(P\) write
\[
  R(P)=\sum_{\nabla H(p)=0}\frac{P(p)}{\det H''(p)},\qquad
  B(L,M)=18 R(HLM).
\]
Sums include the nonreal points. On the real algebra of values the negative index of \(B\) is exactly **four**. Indeed conjugate pairs give one positive and one negative square. The signature is the positive-region sum of gradient indices minus the negative-region sum. Each sum is the Euler characteristic of the corresponding projective sign region minus the number of intervals of that sign on the infinity line. To check this, truncate by a large disk. Apply Morse theory by superlevels on the truncated disk. Above all finite critical values there is one component of Euler characteristic one per positive angular interval. Indeed at large radii on each positive ray away from the simple endpoints the radial derivative is positive, and in the two end collars the angular derivative is strictly signed. Thus the large superlevel retracts to its outer arcs. At intermediate positive levels the boundary has no critical point on descent for sufficiently large radius, since the angular critical values there diverge in modulus. Each finite crossing contributes its gradient index. Identifying opposite arcs to restore projective infinity subtracts the number of projective positive intervals. Apply this also to \(-H\). Both signs have two intervals. The projective positive region has characteristic nine, the negative minus eight. The signature is seventeen as claimed.

Here are elementary residue details. For degree below eight \(R=0\), and for a homogeneous form \(P\) of degree eight
\[
 6R(P)=L(P)=-\sum_{h(t)=0} P(t)/h'(t)^2 ,
 \qquad h(t)=h(1,t).
\]
Use the analogous convention for all binary forms. Indeed the coprime leading partials imply that the graded quotient by them has Hilbert series \((1+\cdots+z^4)^2\), by the single generating syzygy. Degree reduction by the affine partials gives the same filtered dimensions since there are 25 distinct intersection points by Bézout. The formula \(L/6\) on the degree-eight part vanishes on leading multiples of either partial by interpolation on the six roots, so defines a linear functional on this quotient. To see its normalization, use the determinant of the two divided-difference columns of \((H_x,H_y)\) from \(p\) to \((x,y)\), first changing \(y\), then \(x\). It vanishes at all other roots and gives \(\det H''(p)\) at \(p\) with columns ordered \(x,y\). Its top part in the chart is
\[
   t^4[(6h-th')h_y(0,1)-h'h_x(0,1)] .
\]
The functional is one there by \(\sum t^5/h'(t)=1/h(0,1)\). This proves the formulas.

## Consequences for homogeneous layers

At critical points one may replace \(H\) by \(H-(xH_x+yH_y)/6=J/3+K/2+2T/3+\cdots\). Hence affine linear polynomials are isotropic and perpendicular to all quadratics. They span three independent vectors. On their orthogonal complement \(B\) has negative index at most one by removing three hyperbolic planes. In particular on homogeneous quadratics
\[
                      B(Q,Q)=L(JQ^2).
\]
For a homogeneous cubic \(C\) satisfying \(L(JCx)=L(JCy)=0\), we have also
\[
 B(C,Q)=\tfrac32L(KCQ),\qquad
 B(C,C)=L(2TC^2-J_x U-J_y V),
 \qquad h_x U+h_y V=JC^2,
\]
where \(U,V\) are binary quintics. Such a division exists by the same Hilbert series. This follows by subtracting \(H_x U+H_y V\) from \(JC^2\) before taking residues. These formulas persist as tests when the critical points fail the generality conditions or when \(H\) is approached by smooth sextics of this scheme. Indeed the residue pairing on polynomials of bounded degree is continuous through the above degree reduction in a fixed choice of invertible minors, also allowing perturbed degree five. The full bilinear form on the 25-dimensional quotient always has index at most four in the limit. To subtract the three hyperbolic planes one must still have three independent pairings. Below we use this only when \(L(JQ^2)\) is nonsingular. Then \(x,y\) pair independently with cubics and the constant pairs nontrivially with quartics by the same formula, while its lower pairings vanish. More generally an already negative subspace can first be made orthogonal to affine linear polynomials without changing dimension in the limit if this rank condition holds. Generality for the approximating sextics follows by small linear perturbations (regular values for the gradient) and a small constant shift.

## Limiting form with a horizontal node

In the scale of 07-limit take \(V=1\), \(Y\to y_0,\ X/m\to-b,\ U/m\to y_0-\rho a\), and assume \(0<\rho<1/4,\ a>0\). The second spatial variable is now denoted \(s\). The limiting entries, apart from constants, are
\[
 x^3-bx+\rho y_0s,\qquad
 -\rho s^3+y_0 x+\rho as,\qquad
 -3xs^2-2s^3+ax+(a-1)s .
\]
We require the real curve to admit the above smooth approximations at each stage with ten outer and one inner oval. We also assume the scaled constant entries stay bounded. This follows for the nested marked sequences of 07-limit from the same unbounded-constant argument there, which only uses the scaled leading terms and the outer split interval restriction. In particular \(K\) stays bounded. Write \(t=s/x\). Then the limiting forms are
\[
\begin{split}
 h&=-t^2 g,\quad g=3+2t+\rho^2t^4,\\
 J&=a+(a-1)t+bt^2(3+2t)-\rho y_0t^3(3+2t)+2\rho t^3(y_0+a\rho t),\\
 T&=(-b+\rho y_0t)(a+(a-1)t)-(y_0+a\rho t)^2.
\end{split}
\]
Before taking limits, center the horizontal critical point of the leading polynomial at zero by a translation of \(t\) tending to zero. Its constant \(\epsilon>0\) tends to zero, since the two splitting marks there are real and the quadratic term tends to \(-3t^2\).

Use the functional
\[
 L_0(P)=-\sum_{g(t)=0}\frac{P(t)}{h'(t)^2}
             -\frac{P_2-5P_1/3}{18}
\]
with subscripts for coefficients in \(t\). For converging polynomials with constant terms \(\epsilon c+o(\epsilon)\), the prelimit \(L\) tends to \(L_0(P)-c/6\). In fact the two small roots are
\(\pm d-\beta d^2/(2\alpha)+O(d^3)\), where \(d^2=\epsilon/\alpha\) and the prelimit leading polynomial starts with \(\epsilon-\alpha t^2-\beta t^3\), \(\alpha\to3,\beta\to2\). Substitution in the two reciprocal derivative squares gives the formula. In particular \(L(J)\sim-a/(6\epsilon)\), so \(x^2\) supplies a negative square.

Set \(M_j=L_0(Jt^j)\) for \(1\le j\le4\). Assume \(M_4\ne0\), which also guarantees the rank condition in the preceding paragraph by the two columns belonging to \(x^3,s^3\). Then the following form on the two-dimensional space
\[
                   C=c_1t+c_2t^2+c_3t^3,\qquad
                   M_2c_1+M_3c_2+M_4c_3=0
\]
must be **positive semidefinite**. Set
\[
 \gamma=6L_0(JC)/a,\qquad
 h_x U+h_s V=JC^2,\quad U_0=0 .
\]
In particular \(V_0=0\) by comparing linear coefficients. The test form is
\[
 \mathcal B(C)=L_0(2TC^2-J_x U-J_s V)
          +\frac{4a(\gamma^2a/6)+J_1(U_1-\gamma c_1 a/3)}6 .
\]

To verify the assertion choose prelimit cubics tending to \(C\) with the two orthogonality equations exactly, adjusting coefficients of \(x^3,s^3\). The constant in the \(t\)-chart is then \(\epsilon\gamma+o(\epsilon)\). Thus \(B(C,x^2)\) remains bounded, so eliminating \(x^2\) changes the cubic self-pairing by \(o(1)\). It remains to compute that pairing. In the division by the leading partials the constant equation fixes prelimit \(U_0=\epsilon\gamma^2 a/6+o(\epsilon)\). The remaining linear system after that substitution has full row rank even at the limit. Indeed the two partials divided by \(s\) are coprime quartics, the first vanishing at \(s=0\) and the second nonzero there. Thus \(h_x\) times quintics vanishing at \(s=0\) plus \(h_s\) times arbitrary quintics fills the degree-ten forms divisible by \(s\), by the coprime degree-five and degree-four generators after taking out \(s\). We may choose divisions converging to any one limiting choice. Comparing linear coefficients now gives \(V_0=\epsilon(U_1-\gamma c_1a/3)+o(\epsilon)\). Taking the residue limit proves the displayed test. In particular there was no need to assume convergence rates of the other coefficients. This does not yet rule out the cases in which this form is positive semidefinite.


For instance, take \((\rho,a,b,y_0)=(1/10,2/5,7/10,\pm1/40)\). In order of increasing \(y_0\), the values of \(M_4\) are \(11765/504,11915/504\), and for \(c_1=1,c_2=0\) the test gives
\[
              -51347389/3145056000,\qquad
              -21049051327/1635462432000.
\]
This excludes the indicated scheme also on open neighborhoods of these normalized data. The [exact arithmetic](../experiments/07-polar.py) uses the moments \(R_j=-\sum_{g(t)=0}t^j/h'(t)^2\). They satisfy \(\rho^2 R_{j+4}+2R_{j+1}+3R_j=0\) and \(R_{j+4}+4R_{j+3}+4R_{j+2}=-\sum_{g(t)=0}t^j/36\) by \(h'(t)=6t(t+2)\) at the roots. The second recurrence uses the first four power sums \(4,0,0,-6/\rho^2\). The polynomial division in the script makes the additional choice \(U_1=0\).


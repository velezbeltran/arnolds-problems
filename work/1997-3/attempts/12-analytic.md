# [1997-3](../../../catalog/1997/1997-3.json) · Solving the boundary equation

29 December 2026. **Candidate counterexample and extension.** I read the
[printed question, p. 118](../../../book/arnolds-problems.pdf#page=133).
For smooth real one-forms on the closed disk the asserted vanishing is false,
even with a unique nondegenerate zero of $\alpha$. More strongly, for each
fixed smooth $\beta$ with $d\beta$ nowhere zero, and each smooth nowhere-zero
conormal specified on the boundary, there is such an $\alpha$ realizing it.
All constructions below are exact. The first remaining check is independent
review of the extension, especially the prescribed boundary data. No priority
claim or assumption on the dynamics of the zero set enters the computation.

## A polynomial disk

Write $s=x^2+y^2$, $\eta=x\,dy-y\,dx$ on the unit disk. For any real
$\lambda\ne0$ set
\[
 \beta_0=\lambda\eta,\qquad
 \alpha_0=(3s-2)\,ds+\lambda s(s-1)\eta .
\]
Since $d\eta=2\,dx\wedge dy$ and $ds\wedge\eta=s\,d\eta$, the two sides
$d\alpha_0$ and $\alpha_0\wedge\beta_0$ both equal
$\lambda s(3s-2)d\eta$. The boundary covector is $ds$, and
$d\beta_0=2\lambda\,dx\wedge dy$ everywhere. For $0<s<1$ the $\eta$
coefficient is nonzero. At the origin the derivative of the coefficient
pair is $-4I$. In particular there is no need to exploit low regularity or
a region of interior zeros.

The sign can be tested dynamically. Off the origin $\eta=s\,d\theta$.
With $\iota_X(ds\wedge d\theta)=\alpha_0$ one gets
$\dot s=\lambda s^2(s-1)$ and $\dot\theta=2-3s$. Thus
$\operatorname{div}X=\lambda s(3s-2)=-\beta_0(X)$. For positive
$\lambda$ the boundary repels forward orbits into the disk and the
center attracts at a polynomial rate. The angular velocity changes sign.
An interior periodic orbit is unnecessary. At $\lambda=0$ the curvature
vanishes and a whole circle of zeros appears, explaining why that
parameter is excluded.

## The area-adapted equation and arbitrary boundary values

In polar coordinates away from zero, write $\alpha=f\,ds+g\,d\theta$.
For $\beta_0=\lambda s\,d\theta$ the equation reads
\[
 \partial_s g=\partial_\theta f+\lambda s f .
\]
Taking $f=3s-2$ gives zero weighted moment $\int_0^1 sf(s)\,ds=0$
and primitive $g=\lambda s^2(s-1)$. This is the polynomial example.

For any prescribed smooth positive $F(\theta)$ replace $f$ by
$3s-2+u(s)(F(\theta)-1)$, where $u$ is supported in $s>3/4$,
equals one near $1$, and has both zeroth and first moments zero.
To achieve this start with a cutoff between zero and one supported in
$1-\delta<s\le1$ and equal to one near $1$. Add two fixed nonnegative
bumps of positive integral with separated supports in $(3/4,7/8)$,
each times a scalar. Their mean positions are distinct, so the moment
matrix is invertible and both scalars are $O(\delta)$. On the bump
supports $f>0$ for small enough $\delta$. On the end collar it is
at least $\min(1,\min F)-3\delta>0$. Define $g$ by integrating the
right hand side of the equation from zero. It agrees with the old
$g$ below $3/4$, and both zero moments imply $g(1,\theta)=0$.
This preserves the single simple zero. Negative boundary values follow
by negating the form, and every nonvanishing conormal is of one sign
relative to $ds$ on the connected circle.

For general $\beta$ put $\Omega=d\beta$, $2\pi\lambda=\int_D\Omega$,
$\Omega_0=d\beta_0$. The integral is nonzero by the fixed sign.
There is a boundary-preserving diffeomorphism $\Phi$ with
$\Phi^*\Omega=\Omega_0$. Here is the argument in this instance of
[Moser's method, Bruveris et al., Theorem 7, p. 6](https://arxiv.org/pdf/1604.07787#page=6).
The boundary restriction of $\beta-\beta_0$ has integral zero by
Stokes, so is the differential of a smooth function on the circle.
Extend that function by a collar cutoff to the disk and subtract its
differential from $\beta-\beta_0$, obtaining $\sigma$ with zero
tangential part. Solve
$\iota_{V_t}((1-t)\Omega_0+t\Omega)=-\sigma$ for $0\le t\le1$.
The area forms have the same sign, and $V_t$ is smooth tangent to
the boundary. Its flow exists on the compact disk through time one.
The derivative of the pulled-back interpolating form vanishes by
$d\sigma=\Omega-\Omega_0$, giving the claimed time-one map.

Now $\Phi^*\beta=\beta_0+dH$ by simple connectivity.
For the desired boundary conormal $\nu$ apply the previous construction
to $e^H\Phi^*\nu$, giving $\alpha_1$. Then
$\alpha=(\Phi^{-1})^*(e^{-H}\alpha_1)$ works, since
$-dH\wedge\alpha_1=\alpha_1\wedge dH$. Nonzero multiplication and
diffeomorphisms preserve the unique simple zero.

## Any compact connected surface with nonempty boundary

The nonorientable case cannot carry any nowhere-zero two-form. In the
orientable case choose an area form and a primitive $\beta$.
Top ordinary de Rham cohomology vanishes here, as in the bottom row of
[Bruveris et al., §8, p. 8](https://arxiv.org/pdf/1604.07787#page=8).
Alternatively, double the surface, extend the area form smoothly across
its boundary, and correct the integral by a bump in the opposite interior.
The corrected form is exact by top cohomology of the closed oriented double.

For any given $\beta$ with $d\beta$ an area form define
\[
 D\gamma=d\gamma-\gamma\wedge\beta,\quad
 h=\frac{D\gamma}{d\beta},\qquad
 P\gamma=\gamma-dh-h\beta .
\]
Indeed $D(dh+h\beta)=h\,d\beta$, so $P$ is a support-preserving linear
projection onto $\ker D$. On each disjoint collar with inward coordinate
$t$ write $d\beta=b\,dt\wedge d\theta$, prescribe conormal $F(\theta)dt$,
and take $\gamma=-\tfrac12 t^2\chi(t)F(\theta)b(0,\theta)\,d\theta$
with cutoff one near zero and zero near the inner edge. Extend by zero.
Then $h=-tF(\theta)+O(t^2)$ and $P\gamma$ has the prescribed covector.
Thus open zero sets are also permitted.

If desired one can achieve only isolated nondegenerate zeros even here.
At any interior point take centered smooth coordinates $x,y$ and a bump
one near the point. Apply $P$ to the bump times $x^2dy/2$ and $xy\,dy$.
At the point their values are $-dx/b$ and $-dy/b$ respectively, now
writing $d\beta=b\,dx\wedge dy$. Take finitely many such perturbations
spanning on the compact complement of a narrow boundary neighborhood
where the constructed solution is nonvanishing. They can all be supported
away from the boundary. For small coefficients the sum stays nonvanishing
on that neighborhood. Where zeros can occur, evaluation of the perturbed
section is a submersion in the coefficient directions in each trivialization.
Its zero set in the product of the interior and coefficient ball is a
smooth manifold of the dimension of that ball. A regular value of its
projection onto the ball gives an invertible spatial derivative at each
zero by the tangent-space equation. Such values exist by Sard's theorem.
Compactness makes the zero set finite. This last refinement is optional
for the printed question.

## Supplement · a related cycle on a compact Martinet surface

This addresses the separate conjecture in
[Zelenko–Zhitomirskii, p. 294 and n. 6](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=14).
Their [§2, p. 289](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=9)
requires regularity of all singular points and absence of parabolic
tangencies. The definitions are on [pp. 285–286](https://people.tamu.edu/~zelenkotamu/zelzhit.pdf#page=5).
The preceding planar example already gives a cycle on a plane via
$dz+\alpha_0+z\beta_0$. Here is an independent compact variant, with
two spheres in a closed three-manifold. The extra quadratic term below
is important. It permits regularity even where the exterior derivative
of the sphere's $\beta$ vanishes.

On the unit sphere use height $u$ and longitude $\theta$, and put
$r=1-u^2$. The forms $r\,d\theta=x\,dy-y\,dx$ and $du\wedge d\theta$
extend smoothly, the latter being a signed area form. Use
\[
 \alpha=a\,du+b\,d\theta,\quad
 \beta=c\,du+d\,d\theta,\quad
 \gamma=e\,du+f\,d\theta,
\]
where $d$ in a coefficient position denotes the scalar in the second row:
\[
\begin{array}{ll}
 a=1+2u,&b=ur^2,\\
 c=-2/3,&d=r(3-8u+u^2)/3,\\
 e=-104/9,&f=r(-36-26u+52u^2)/9 .
\end{array}
\]
The choices make $b'=ad-bc$ and the following $E$ strictly positive:
\[
 E=d'-2(af-be)=(16-8u)/3,\qquad
 G=f'-cf+de=(-154+436u+206u^2-468u^3)/9 .
\]
Consider a plane field on $S^2\times\mathbb{RP}^1$ defined by the kernels
of the following forms in the affine charts $z$ and $w=1/z$:
\[
 \xi=dz+\alpha+z\beta+z^2\gamma,\qquad
 \widetilde\xi=-dw+w^2\alpha+w\beta+\gamma.
\]
Both are nowhere zero and $\widetilde\xi=w^2\xi$ on the overlap.
Direct expansion gives
\[
 \xi\wedge d\xi=z(E+zG)\,dz\wedge du\wedge d\theta,\qquad
 \widetilde\xi\wedge d\widetilde\xi=-(wE+G)\,dw\wedge du\wedge d\theta .
\]
Thus the two singular spheres $z=0$ and $w=-G/E$ are disjoint
and regular everywhere, proving (G1).

On the first sphere the characteristic direction is annihilated by
$\alpha$. Its only zeros are the poles since $b\ne0$ off the poles
and equator, and $a(0)=1$. The equator is therefore an embedded
contractible characteristic circle, with no return point in the sense
of n. 6. At either pole $a\ne0$ and $b$ is divisible by $r^2$.
In the coordinates $x,y$ the linear part of $\alpha$ is a nonzero
multiple of $x\,dx+y\,dy$, using $du=-(x\,dx+y\,dy)/u$.
The characteristic linearizations are elliptic.

On the second sphere multiply the pullback of $\widetilde\xi$ by
$81E^2$ to obtain $A\,du+B\,d\theta$ where
\[
 A=81(G^2a-GEc+E^2e+G'E-GE'),\qquad
 B=81(G^2b-GEd+E^2f).
\]
Here $r^2$ divides $B$, and $A(-1)=-160272$, $A(1)=-18000$.
Both poles are elliptic just as before. There is no further tangency
since $A,B$ are relatively prime. For a short exact certificate,
reduce these integer polynomials modulo 11 and run ordinary polynomial
division, starting with $B,A$. The successive coefficient lists in
ascending order, including the inputs, are
\[
\begin{gathered}
 (2,2,5,7,1,4,0,10,0,7,3,3),\quad(2,6,5,2,3,7,9,6),\\
 (1,5,3,2,9,4,2),\quad(9,5,0,7,5,8),\quad(1,0,10,2,10),\\
 (8,2,1,8),\quad(3,7,5),\quad(4,4),\quad(1).
\end{gathered}
\]
Both degrees survive reduction, so a common nonconstant factor over
the rationals would give one modulo 11. This proves (G2). I checked the
displayed identities and remainders with rational polynomial arithmetic
in Python after exploratory numerical calculations. The formulas and
short division certificate suffice for verification by hand. This
supplement is a candidate argument for the related cycle question.
The polynomial disk alone answers the vanishing question.

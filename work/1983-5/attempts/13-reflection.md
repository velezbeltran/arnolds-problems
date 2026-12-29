# [1983-5](../../../catalog/1983/1983-5.json) · Reflection symmetry

**29 December 2026. Candidate proof for one subclass.** Among real plane quintics invariant under a nonidentity affine reflection, the largest number of strict local maxima is six. With square-free leading form having respectively one, three or five real projective zeros, the sharp counts are six, six and five. Each is attained with all sixteen critical points real, finite and simple. The upper argument depends on reflection symmetry. [12-eight](../proofs/12-eight.md) subsequently achieved eight without that symmetry. This addresses the local question on p. 50 and its all-real variant on p. 423. No priority claim is intended.

## Reduction

Choose affine coordinates making the reflection $(x,y)\mapsto(-x,y)$. We may perturb within this symmetry so that the coefficient of $x^4$ has degree one. An affine coordinate change then gives
$$
 f=h(y)+a(y)x^2-yx^4,\qquad \deg h=5,\quad\deg a=3 .
$$
Assume $a(0)\ne0$, $h'$ has four simple complex roots disjoint from those of $ya$, and
$$
 N=4y^2h'+2yaa'-a^2
$$
has degree six and only simple complex roots. The excluded conditions are algebraic and proper by the examples below. These perturbations preserve any prescribed finite number of strict maxima in disjoint small closed disks by the boundary value gap, since the perturbed critical points are all isolated. They preserve the number of real leading directions when the initial leading form is square-free.

On the axis $h'=0$, the Hessian is diagonal with entries $2a,h''$. There are at most two maxima there. Off the axis we have $x^2=a/(2y)$ and the reduced function
$$
 D=h+a^2/(4y),\qquad D'=N/(4y^2).
$$
At a real off-axis critical point $f_{xx}=-4a$, and $D''$ is the Schur complement. Thus maxima occur in pairs at downward crossings of $N$ with $y>0,a>0$. Since $N(0)<0$, three such crossings would force six distinct positive roots. But $N'(0)=0$, incompatible with $N'(0)/N(0)$ being minus the sum of six positive reciprocals. This proves six.

## Improvement for five real directions

Write the leading form as $y(-x^4+A x^2 y^2+C y^4)$. Five distinct real roots require $A>0,C<0$ and $A^2+4C>0$. In particular $a$ has positive leading coefficient, $h'$ negative, and $N$ positive. Six maxima require two axis maxima, so $h'$ has four real roots $t_1<\dots<t_4$ with $a(t_2),a(t_4)<0$. Moreover the four off-axis maxima require at least four positive roots of $N$. There must be five positive roots and one negative, by signs at infinity and zero.

All six roots must yield real off-axis pairs. Indeed consider the moving radial frame on a large circle. The leading gradient has components $(5F,F')$ after dropping a positive scalar, with $F$ the leading form on the unit circle. Its winding in this frame is $-5$ by the five increasing zeros of $F$ crossing the positive vertical axis clockwise. In the fixed frame the winding is $-4$. Consequently six maxima require at least ten saddles, exhausting the sixteen available critical points. In particular no minimum is possible. This also follows directly from the ordinary index bound. Thus $a(t_1),a(t_3)>0$, forcing one real root between each consecutive pair of $t_i$, and another above $t_4$ by the positive leading coefficient. This contradicts degree three and proves the improvement.

## Integer sign certificates

Take $a$ monic with roots in the second column and $h'$ with roots in the third column and leading coefficient $b$. A constant of integration is arbitrary.

| Real directions | Roots of $a$ | Roots of $h'$ | $b$ |
|---|---|---|---|
| 1 | 2, 100, 1000 | −1, 1, 900, 950 | −3/2 |
| 3 | −1, 1000, 1200 | −10, 400, 1001, 1002 | 3 |
| 5 | 10, 500, 10000 | −8500, −10, 490, 11000 | −4/5 |

Here $A=1,C=b/5$, verifying the leading types. The following signs are obtained by direct substitution with integer arithmetic after multiplying $N$ by the positive denominator of $b$.

| Real directions | Ordered samples | Signs |
|---|---|---|
| 1 | −1000, −10, 0, 2, 10, 100, 1000, 1200, 2000 | − + − − + − − + − |
| 3 | −2, −1, 0, 10, 200, 700, 995, 1000 | + − − + − + − + |
| 5 | −1000, 0, 10, 20, 200, 500, 10000, 15000, 40000 | + − − + − + + − + |

Each row gives six disjoint sign changes, hence all six roots simple. Every changing interval has $a/y>0$ throughout its interior. Exactly two positive crossings are downward in each row. Together with two, two and one axis maxima respectively, this gives the stated counts. The sign table was checked with exact rational arithmetic. Root isolation requires only continuity and degree.

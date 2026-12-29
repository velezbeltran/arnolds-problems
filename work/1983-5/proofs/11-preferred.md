# [1983-5](../../../catalog/1983/1983-5.json) · A single preferred sign

**Candidate improvement.** 29 December 2026. Use the appendix of the paper at badc2f8dab27, [11-signed](11-signed.md) and the local perturbation of [14-bias](14-bias.md). This replaces the sign-balanced recurrence. Retain the ordered translations, and use **negative** input scales in the projection square.

Write $M_n^{\rm real}(d)$ as in the paper. Then, for fixed $n$,
$$
 M_n^{\rm real}(d)\ \ge\ T_n d^n-O_n(d^{n-1}),\qquad
 T(z)=\frac{1+z^2/8}{1-D(z)},\quad
 D(2z)=D(z)+(1+z^2/8)\frac{D(z)}{1-D(z)},\quad D'(0)=1/2.
$$
The first values for $n=2,3,4,5$ are $1/2,35/96,65/224,37727/161280$. The exponential base of $T_n$ is about $0.80692745$.

## Polar data

For an affine suffix or last chart of dimension $r$ write $z$ for the first free coordinate as in the paper. Put $s_r=(-1)^r$. Retain every original simultaneous test and require the projection heights at all selected points to have sign $s_r$. Count only those where the product of the height and its Hessian is negative definite. For $r\ge2$ let the guaranteed leading fractions of these be

* $U_r$ in total,
* $a_r$ with negative numerator (the function Hessian restricted to the variables other than $z$).

For $r=1$ take $U_1=1$ and use $a_1=1/2$ to denote the roots with $zf_z<0$. Here the numerator has size zero and imposes no condition.

On the plane in [11-signed](11-signed.md) choose the $+e_i$ neighbors of [14-bias](14-bias.md), so all but $O(d)$ of them have $f_x<0$. The projected height has Hessian $-f_{yy}/f_x$, positive at the latter points. All but $O(d)$ of the $d^2/2+O(d)$ points with negative height Hessian therefore have negative numerator. The projected values have sign $s_2=+1$ after translation. We obtain
$$
 a_2=U_2=1/2.
$$

We check how these requirements pass to proper affine suffixes. The degree-$d$ top is a positive multiple of an independent positive dilation of a homogenized shifted input of dimension $N-1$. Use exactly [11-signed](11-signed.md), now tracking one sign. A proper affine suffix in dimension $N$ beginning at $i+1$ has free dimension $r=N-i$. Its limiting chart before its own shift has height proportional to $x_{i+1}/x_i$ in the old variables times the sign $-s_{r+1}=s_r$. The old suffix starting at $i$ in dimension $N-1$ has dimension $r$ with height $x_i$ of sign $s_r$. For $r>1$, $x_{i+1}$ is translated with sign $s_{r-1}=-s_r$ at a much larger scale than $x_i$. Thus up to positive scaling the new height tends locally to $-1/x_i$ with restored **ordinary** Hessian sign at all old critical points. The factor multiplying the defining function is positive, since $(-s_{r+1}/x_i)^d>0$. The numerator sign on the tangent plane is therefore unchanged by congruence. The new shift places the heights again on side $s_r$.
 For $r=1$ use root alternation directly. Last charts inherit the requirements by positive coordinate dilations. Other tests are unchanged.

## Square step

For $r\ge3$ consider the full affine projection in ambient dimension $r$, since proper suffixes and last charts have just been supplied from the lower-dimensional input. Use $R=-Q^2+\tau P(x_1/\delta_1,\ldots,x_{r-1}/\delta_{r-1})$ with all $\delta_i=-\lambda^{r-i}<0$. This does not upset the first-axis positivity at the sheets because $P$ has even degree. The nonexceptional charts involve only scale ratios and positive factors as before. In the exceptional affine chart $l=r$ all coordinates $x_i=\delta_i V_i$ with $i<r$ are reflected. Thus the ordinary stationary and nonzero-power tests are unaffected.

Consider the two sheet families. Both retain the old height Hessian with projected values of sign $s_r$. Hence each preferred old point supplies two preferred points, one in each numerator class. At intersections with $j\ge2$, $k=r-j\ge1$, choose preferred points in the suffix of $Q$ of dimension $j$ and the preferred negative-numerator points of the initial last chart of $P$ of dimension $k$. The signs of $b,\rho$ in the paper are $s_j,s_k$, respectively, so the old projected value before the full translation has sign $s_j s_k=s_r$. At either a negative numerator preferred point or a rank-one root counted by $a_1$ the sign of $\rho\partial_1 E$ is negative. Thus the sign equality in the paper holds and yields a definite projection with negative numerator, again preferred. At $j=1$ the projected value has sign $-s_{r-1}=s_r$ because of the reflection.
 It suffices to take the preferred negative-numerator affine points of $P$ with any of the inverse roots. Reflection negates both the height and its Hessian, and the extra curvature direction still agrees by the negative numerator condition. In all families the subsequent translation preserves the sign of the projected value on the counted points.

Set $D_j=2^{-j}U_j$ for $j\ge1$. We have proved for $r\ge3$
$$
 U_r=2^{1-r}U_r+\sum_{j=1}^{r-1}D_j a_{r-j},\qquad
 a_r=(1-2^{-r})U_r .
$$
The first relation also holds for $r=2$. The same uniform error bound as in the paper applies by induction from the separately handled plane case. Thus
$$
 a(z)=D(2z)-D(z)+z^2/8,\qquad
 D(2z)-2D(z)=D(z)a(z).
$$

## Terminal construction

In the last subsection of the proof in the paper require all counted maxima to be positive on the full affine polynomial and each initial last chart. Choose the first-axis top coefficient positive. In one variable the counted maxima among real split roots are positive, and in dimension two the fully split example permits this choice of axis, with positive maxima on its binary chart by interlacing. At every dimension one may add a positive constant avoiding zero critical values and making all full affine maxima positive after the final degree transfer. Initial last charts are inherited unchanged up to positive scaling from lower-dimensional inputs.

Now in the square step ordinary maxima arise over each positive maximum of $E$ (including the dimension-zero positive axis value) with every preferred projected point of the corresponding suffix of $Q$. The exceptional $j=1$ uses every root. Hence $T_n=\sum_{j=1}^n D_j T_{n-j}$ for $n\ge3$ with $T_0=1,T_1=T_2=1/2$. This gives the claimed series. All errors and convergence assertions follow as in the paper with the modified recurrence.


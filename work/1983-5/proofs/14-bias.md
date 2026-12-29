# [1983-5](../../../catalog/1983/1983-5.json) · Orienting all planar folds of one numerator class

29 December 2026. Candidate enhancement of [11-signed](11-signed.md), which passed my independent check at 6e48fbfa. In that construction one can put the entire leading positive numerator class $1/8$ on either prescribed sign of $f_x$. The negative numerator class $7/8$ then has $1/2$ on the same sign and $3/8$ on the opposite sign. Errors in counts remain $O(d)$ with all tests.

## Perturbation

Use the mesh construction there. Denote $e_1=u=(1,1),e_2=v=(1,2),e_3=-u-v$. The alternating triple at an even center $c$ consists of $c+e_i$, or of $c-e_i$. To favor a fixed orientation across all centers choose a linear functional $a$ nonzero on each direction. At each neighbor $c\pm e_i$ perturb its lifted height by
$$
 \epsilon\frac{\exp(a(c\pm e_i))}{\cosh(a(e_i))}.
$$
This is well-defined because the three directions have distinct nonzero classes modulo two, hence a common neighbor uses the same $i$. For each fixed degree take $\epsilon>0$ sufficiently small. Subtracting the same constant $\epsilon\exp(a(c))$ from these six heights locally, their changes become
$$
 \pm\epsilon\exp(a(c))\tanh(a(e_i)).
$$
Thus opposite perturbations sum to zero. Also $\sum_i\tanh(a(e_i))=-\prod_i\tanh(a(e_i))\ne0$ by the addition formula and $\sum_i e_i=0$. Whichever triple has negative total therefore spans a strict lower triangle by exactly the opposite-vertex check of 11-signed. This choice is the same at all centers and reversed by replacing $a$ by $-a$. Insert each center just below its triangle plane as before. All other tests in the mesh proof are unchanged. Exponential size variations do not matter on a fixed finite lattice.

## Signed counts

For the positive numerator triangle in the $+e_i$ choice, the three vertices are $c,c+u,c+v$. The three term values are proportional to $1,-2,1$ with positive multiplier as the center has positive sign and even coordinates. Thus $XY<0$, $XY^2>0$, so $X>0$ and $Xf_X$ has negative sign by the first moments $-2+1=-1$. Reversing the orientation gives $X>0$ and $f_X>0$. This accounts for all but $O(d)$ of the positive numerator class. Only these leading counts are claimed.

The signs of the ordinary height Hessian $-f_{yy}/f_x$ balance up to $O(d)$ on the whole curve by alternation, cutting only at the $d$ points at infinity as in [14-rate](14-rate.md). Hence if $f_x$ has preferred sign on the positive class, the negative class uses that same sign with fraction $1/2$ and the other with $3/8$. Translation of $x$ places the old projections all on either prescribed half-line. The final bounded raises affect only $O(d)$ projections. The ordinary derivative and numerator signs of the selected points persist.

## Conditional three-dimensional application

Use the projection square construction of [11-arbitrary](11-arbitrary.md) with the above planar height as its smaller polynomial $P$ and translate the first affine coordinate of the rank-three result far to make all projected heights have the same sign. For the full rank-three projections, count points with a fixed prescribed definite sign of the **ordinary** height Hessian. In the two sheets both lifts preserve the input sign. At the $j=1$ intersections (last coordinate solved) choose the sign of $P_x$ above so the negative numerator class contributes $1/2$ with the requested Hessian sign, times $1/2$ for inverse roots. The $j=2$ intersections contribute $1/16$ to either sign. Indeed use one half of the line roots, with derivative sign chosen after the sign of the solved coordinate, and one half of the plane folds by height alternation, taking the latter plane projections all on a single half-line. The negligible exceptions cost $O(d^2)$. Thus the leading fraction $\mu$ for a preferred sign solves
$$
 \mu=\mu/4+1/4+1/16,\qquad \mu=5/12.
$$
The recursive error contracts as in [14-rate](14-rate.md). This calculation uses only the full rank-three and the plane sign counts, conditional on retaining the auxiliary tests by ordered translations. In the final square the rank-three contribution becomes $(5/12)/8=5/96$ by choosing the favorable sign opposite to the terminal axis value. This gives $1/4+1/16+5/96=35/96$ as the proposed leading maximum coefficient. Higher ranks require separate bookkeeping.

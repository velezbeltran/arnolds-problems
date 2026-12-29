# [1983-5](../../../catalog/1983/1983-5.json) · Prescribing signs on the axes via two degree transfers

29 December 2026. Candidate proof for the missing ternary height in a four-coordinate iteration of [14-iteration](14-iteration.md). In each sufficiently large even degree we can impose **positive leading coefficients on all three axes** as well as positive value at the origin while retaining the affine and homogeneous chart counts of 14-iteration with the initial 11-block guarantees. The two-degree cost is lower order. Here the heights are used as inputs to a subsequent negative square.

## One step

Let $f(z,x,y)$ have degree $d$ with top $H$. Require the full affine flag counts of 14-iteration on the whole space and the sections $z=0$, $z=x=0$. At the top require

* $H(z,1,0),H(0,x,1)$ have $d$ real simple nonzero roots and full degree.
* $H(z,x,1)$ has $(d-1)^2$ real Morse points of nonzero value.
* $z H(z,x,1)$ has $d(d-1)$ real Morse points of **nonzero** value.

For a form $J$ of degree $d+1$ require $J(1,u,v)$ to have $d^2$ real Morse points of nonzero value, $J(0,1,v)$ to have $d+1$ simple nonzero real roots, and $J(0,0,1)\ne0$. Then
$$
 f_{\rm new}=f+\tau J_\eta,\qquad J_\eta(z,x,y)=J(\eta^2 z,\eta x,y)
$$
has all the affine flag counts in degree $d+1$ for sufficiently small positive $\eta$ then $\tau$. Every old selected point and sign persists.

Indeed, at scale $1/\tau$ after multiplying by $\tau^d$ the limit is $H+J_\eta$. In any directional chart write it as $r^d(H+rJ_\eta)$. Off zeros and poles, radial stationarity is simple at $r=-dH/((d+1)J_\eta)$ and elimination gives a nonzero multiple of $H^{d+1}/J_\eta^d$. On the zero surface solve instead for $r=-H/J_\eta$, again a regular equation. Thus stationary projections onto $z$ come from the directional ratio $zH/J_\eta$ up to a sign. Nonzero Morse points of these ratios give regular nonzero stationary projections or Morse points of nonzero value, respectively, by implicit elimination. These persist for small $\tau$.

For each ratio remove a nonzero overall scale in each of the following charts and take $\eta\to0$. We display factors in separate variables. In the stationary problem raise the first factor to power $d+1$ and the second to power $-d$. In the projection problem take the first factor divided by the second and multiply by the chart's $z$ coordinate.

| chart | first factor | second factor | stationary count | projection count |
| --- | --- | --- | --- | --- |
| $y=1$ | $H(z,x,1)$ | $J(0,0,1)$ | $(d-1)^2$ | $d(d-1)$ |
| $x=1,\ y=\eta v$ | $H(z,1,0)$ | $J(0,1,v)$ | $(d-1)d$ | $d^2$ |
| $z=1,\ x=\eta u,\ y=\eta^2 v$ | $H(1,0,0)$ | $J(1,u,v)$ | $d^2$ | $d^2$ |

Use interlacing also on $zH(z,1,0)$, whose roots include zero simply. Every limiting ratio has nonsingular Hessian at these points by separation and nonvanishing. The three scales are disjoint by their limiting last nonzero coordinate. These sums are $d^3-(d-1)^3$ and $(d+1)d^2-d(d-1)^2$, exactly the missing counts.

On $z=0$ use the first two charts in the table with $z$ fixed to zero and projection to $x$. The first gives $d-1$ and $d$ by interlacing on $H(0,x,1)$ and $xH(0,x,1)$. The second gives $d$ in each count. The last line gains one simple root at the outer scale by its nonzero extreme coefficients, with stationary count by interlacing. This proves the step.

## Starting top

Take the degree-$d=2b$ starting block of 14-iteration based on 11-block. The first two top conditions already hold. To check the third write, on the chart $y=1$,
$$
 H=-L^2+\nu P_d(x,1),
$$
where $L$ smooths the $b$ lines $z=t\lambda_i+t^2\lambda_i^2 x$ by the original pair and triple corrections. Take $t$ small, then the smoothing small, then $\nu$ small. The line $z=0$ meets each of the lines away from the pair crossings. The arrangement of all $b+1$ lines has $\binom b2$ bounded chambers, giving that many nonzero Morse points of $-zL^2$ by strict log concavity before smoothing and persistence. Each original pair crossing away from $z=0$ gives one more after smoothing. Indeed near it use $\sqrt{|z|}L$ as the function, which has an ordinary saddle before smoothing and nonzero saddle value afterwards by the nonzero leading pair correction. Squaring then gives a Morse point off $L=0$. These points persist for $zH$.

On the smoothed $L=0$ use the height $zP_d(x,1)$. On each original line it has $d+1$ simple real roots, the extra root being $-1/(t\lambda_i)$. The $d$ interlacing stationary points avoid the crossings. In fact at a crossing $x=-1/(t(\lambda_i+\lambda_j))$, $z=t\lambda_i\lambda_j/(\lambda_i+\lambda_j)$. The ratio of the derivative along line $i$ to the nonzero height is
$$
 t^2\lambda_i^2/z+d/x+O(t^2)
 = t(\lambda_i+\lambda_j)(\lambda_i/\lambda_j-d)+O(t^2)<0
$$
since the $\lambda$'s are close to 1. Hence in the two line coordinates the two partial derivatives have opposite signs, because the derivatives of $x$ along the two coordinate axes are opposite. The negative pair coefficient gives two real simple criticals by the hyperbola calculation, with nonzero values. All these restricted points have $z\ne0$, so normal elimination for $-zL^2+\nu zP_d$ applies. We get
$$
 2\binom b2+bd+2\binom b2=d(d-1)
$$
nonzero Morse points, as required. The same smallness choices preserve all earlier finite tests.

## Odd intermediate form and final form

For degree $d+1$ homogenize a polynomial $E(z,x)$ obtained from a product of $d+1$ affine lines in general position, also in general position with $z=0$. Take distinct finite nonzero slopes and no intersection with the origin. Smooth each crossing by adding $\rho^2$ times the product omitting its two factors and sum these corrections. For small $\rho$ the stationary points of $E$ are the persisting chamber points and crossing saddles of nonzero value. For $zE$ count the chambers of the arrangement with the additional line $z=0$ and the crossing saddles of the original lines, again away from $z=0$. These give $(d+1)d$ nonzero Morse points. The two split-root requirements are immediate by restriction. We also need $J(1,u,v)$ to have all real Morse points with nonzero value. Choose $z=0$ sufficiently distant before homogenizing, by translating the original arrangement. Indeed the weighted $E/z^{d+1}$ retains its stationary points by this shift, after multiplying by the shift to power $d+1$. Equivalently, first choose a distant shift for the unsmoothed arrangement so the ordinary weighted chamber points and crossing saddles persist, then take $\rho$ sufficiently small to ensure the nonzero crossing values and all the $zE$ tests. Projective inversion $(u,v)=(x/z,1/z)$ gives the required chart. All these properties persist under nonzero scalar multiplication and positive independent coordinate scalings. Thus the first transfer is available and the new top satisfies the hypotheses on $H$ for the next step.

For the last step in degree $d+2$ take as $J$ the homogenization of the planar height of [14-block](14-block.md) projecting to $z$. Use the shear centering the top at a positive intervening maximum at $(1,0)$, then the shifts of 14-nested. This gives $J(1,0,0),J(0,1,0),J(0,0,1)>0$. The roots of $J(0,1,v)$ are reciprocal to the simple positive roots of the affine height on $z=0$. The stationary points of $J(1,u,v)$ again follow by reciprocal weighting and the large shift. Moreover $J(z,x,1)$ has all the stationary and projection properties needed in (3) of 14-iteration, including positive maxima and negative minima in fractions $3/8,1/8$. Its polar numerator signs split $3/4,1/4$ and each has a balanced split by the projected value times curvature. These are exactly the planar sign checks in 15-pairs. The new top therefore meets all required chart conditions.

Finally ensure the starting affine value at zero is positive by selecting the last-coordinate origin close to a simple line root on its positive side. This does not affect any full or section tests in higher dimension or any homogeneous tests. The two added forms vanish at the origin. This proves the claimed signs and all affine counts.

# [1983-5](../../../catalog/1983/1983-5.json) · Simultaneous flags by raising degree and dimension

29 December 2026. Candidate proof. This extends [14-axis](14-axis.md) to arbitrary fixed dimension, including weighted tests. It supplies polynomial inputs with positive signs on all axes, and the projection counts needed to continue degree raising. It does not count maxima.

## Tests

Let $f$ have degree $d\ge1$ in $n$ variables, with $f(0)>0$ and top form $H$ positive at the positive unit coordinate vectors. Use each nonempty suffix after fixing all earlier variables at zero. In such a suffix write $r$ for the dimension and $z$ for its first variable. Impose the following affine tests.

* There are $(d-1)^r$ Morse points of nonzero value.
* On $f=0$ the projection to $z$ has $d(d-1)^{r-1}$ regular Morse points of nonzero projected value.
* For any prescribed finite lists of $a>0$, $s>d$, each of $|z|^a f$ and $f/|z|^s$ has $d(d-1)^{r-1}$ Morse points of nonzero value with $z\ne0$.
* The function $f/|z|^d$ has $(d-1)^r$ such points.

We use only real points and only need the indicated lower bounds. Use $0^0=1$, and count a point as Morse in zero dimensions.

For the top $H$ take each nonempty consecutive interval of variables, setting all others to zero. On the chart with the **last** variable set to 1 require the four affine tests above in the remaining dimension, using the first variable for $z$. More precisely the tests used in the proof on this chart are the first, second and positive powers only. We impose all four for convenience. In the chart with the **first** variable set to 1 require the stationary count with nonzero values. A chart on one variable just requires nonvanishing. All these properties are invariant under independent positive dilations of the variables, with the sign on the axes understood in the homogeneous coordinates.

**Claim.** For every $n,d$ and every finite list as above there is such a polynomial.

For $n=1$ take a polynomial with $d$ simple negative roots and positive leading coefficient. Interlacing gives the first two counts and the reciprocal polynomial gives the last count. The positive power test adds one extremum between the last root and zero. The $s>d$ test adds one between negative infinity and the first root. These and the intervening extrema are simple by the degree-$d$ derivative numerator, and nonzero. For $d=1$ in any dimension take $1+\sum x_i$. Tests involving positive counts occur only on a line or on a point, where the assertions follow as above.

## Anisotropic degree raising

Induct on $n+d$. For the new degree $d+1$ use an old degree-$d$ polynomial $f$ in the same dimension, and let $J$ be the degree-$(d+1)$ homogenization of a new-degree polynomial in dimension $n-1$, with the last coordinate as homogenizing variable. Lists needed from either lower case are finite and can be specified in advance as shown below. Set
$$
 J_\eta(x)=J(\eta^{n-1}x_1,\eta^{n-2}x_2,\ldots,x_n),
 \qquad f_{\rm new}=f+\tau J_\eta,
$$
taking $\eta>0$ small then $\tau>0$ small. The new top has the required tests. For intervals not reaching the last coordinate use the lower-dimensional top requirements. For intervals reaching it the last-variable chart gives the lower-dimensional affine polynomial on a suffix. In the first-variable chart use the reciprocal test of exponent $d+1$ on that same suffix, via $u_i=x_i/z$ for the later affine variables and $v=1/z$ for the homogenizing variable. The possible overall sign in each neighborhood does not matter. Positive coordinate scalings preserve these conclusions.

Fix an affine suffix and number its variables $1,\ldots,r$ afresh. First treat the ordinary stationary and projection tests, and both nonborderline power tests, i.e. $a>0$ and $s>d+1$. The old finite points persist. At scale $1/\tau$, multiplication of the value by $\tau^d$ gives limit $H+J_\eta$. In any directional chart with signed radial variable $b\ne0$, this is $b^d(H+bJ_\eta)$ with the forms now in chart coordinates. For the three stationary tests use $p=0,a,-s$ respectively as exponent of $|z|$. Radial elimination off the zero and pole sets uses the simple nonzero stationary value
$$
 b=-\frac{(d+p)H}{(d+p+1)J_\eta}.
$$
Thus up to constant and local sign the directional test is
$$
 |z|^p |H|^{d+1+p}/|J_\eta|^{d+p}
$$
where $z$ now means the chart's first coordinate and the power-zero factor is omitted. On the zero surface use $b=-H/J_\eta$ instead. Its regularity follows from the radial derivative, and the projected function is $-zH/J_\eta$.

For each $1\le j\le r$ set the $j$th coordinate to 1 in the chart, keep the earlier coordinates free and put $x_i=\eta^{i-j}u_i$ for $i>j$. Up to a nonzero factor the two forms tend smoothly to
$$
 H(x_1,\ldots,x_{j-1},1,0,\ldots,0),\qquad
 J(0,\ldots,0,1,u_{j+1},\ldots,u_r)
$$
in separate variables. Thus the second factor supplies $d^{r-j}$ points by its first-variable chart. For $j=1$ the other factor is constant and $z=1$. For $j>1$ the first factor supplies $(d-1)^{j-1}$ points when $p=0$ and $d(d-1)^{j-2}$ for every other case including the projection. Indeed the new positive exponent required on that chart is $p/(d+1+p)>0$ for either nonzero stationary exponent, or 1 for projection. These products have nonsingular Hessian by separation at nonzero values. For small $\eta$ they are disjoint by the last nonzero coordinate in the limiting direction. Persistence by radial elimination gives the stated types for small $\tau$.

The added counts are
$$
 \sum_{j=1}^r d^{r-j}(d-1)^{j-1}=d^r-(d-1)^r
$$
and
$$
 d^{r-1}+\sum_{j=2}^r d^{r-j}d(d-1)^{j-2}
 =(d+1)d^{r-1}-d(d-1)^{r-1},
$$
as required.

## The borderline test

For $f_{\rm new}/|z|^{d+1}$ we already have $d(d-1)^{r-1}$ points persisting from the old $s=d+1$ test, leaving
$$
 d^r-d(d-1)^{r-1}=\sum_{j=2}^r d^{r-j}d(d-1)^{j-2}.
$$
At infinity use homogeneous coordinates with direction $x$, scalar homogenizing coordinate $w$, and $z=x_1\ne0$. Up to local sign the test extends as
$$
 \frac{w f^{\rm hom}(x,w)+\tau J_\eta(x)}{z^{d+1}}.
$$
The limiting critical manifold $w=H=0$ has a nonsingular normal Hessian wherever $H=0$ is regular in the chosen chart. Indeed in normal coordinates $w,H$ the off-diagonal is $1/z^{d+1}$ and the $H,H$ entry zero. Eliminate the two normal variables. After dividing by $\tau$ the restricted height tends smoothly to $J_\eta/z^{d+1}$ on $H=0$.

Use the same directional charts with $2\le j\le r$. On their limiting first-factor hypersurface
$$
 H(x_1,\ldots,x_{j-1},1,0,\ldots,0)=0
$$
take the $d(d-1)^{j-2}$ regular Morse projections to $z$ with nonzero value. These are precisely the required selected criticals of $z^{-d-1}$ there. Multiply by the independent second factor from above and take its $d^{r-j}$ stationary points of nonzero value. Again the Hessian separates and is invertible. The hypersurface and constrained points persist for small $\eta$ by regularity. For fixed such $\eta$ and small $\tau$ these give actual Morse points with nonzero value by the normal elimination.

One must keep these points off $w=0$. After $\eta$ is fixed and before taking $\tau$ small, observe that the solved normal displacement satisfies
$$
 w=-\tau z^{d+1}\partial_H(J_\eta/z^{d+1})+O(\tau^2),
$$
so it is the **new form**, rather than the old subleading part, that must have nonzero normal derivative. Accordingly perturb $J_\eta$ in the space of homogeneous forms of degree $d+1$. At each of the finitely many selected points one can vary the normal derivative independently of the restriction by adding $H$ times a linear form nonzero there. Choose a linear form nonzero at all selected points in all suffixes and a sufficiently small coefficient avoiding the finitely many forbidden values. The perturbation preserves all the new top chart tests and other strict counts by openness. Thus $w\ne0$ at all the specified points and they escape the finite neighborhoods. This finishes the induction. The old input list only needs the original affine positive powers and exponents $s>d+1$, the extra $s=d+1$, and the finitely many directional powers displayed above. No uniform lower bound on the small parameters is needed.

## Reuse in the nested construction

To perform just the step from degree $d$ to $d+1$, the old top needs nonzero axis values of either sign, not positivity. The signed radial solutions in the proof work in both cases. The old affine exponent $-d$ is never used, nor are its top first-coordinate charts. In particular [11-arbitrary](11-arbitrary.md) may use the weaker input immediately after a nested square. For [15-terminal](15-terminal.md), when only stationary counts on the affine identity are to be continued, only the old last-coordinate charts on initial intervals and the new first-coordinate charts on suffixes are used.

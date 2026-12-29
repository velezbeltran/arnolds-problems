# [2001-1](../../../catalog/2001/2001-1.json) · Independent quartic check · 29 December 2026 UTC

**Candidate partial result.** For a degree-four real polynomial on the plane, include isolated points when counting compact components of the determinant-zero set. The proposed counts are $0\le U\le4$ unbounded components and $0\le C\le4-\lceil U/2\rceil$ compact components. This review concerns counts alone. Mutual placement and higher-degree bounds are separate questions.

I checked the [upper bound](../attempts/07-quartic.md), SHA-256 prefix `9b59f3cf6fb5`, and the [classification](09-quartic.md), `90e1feb5c7b0`, against the following objections.

* A real singularity could disappear under perturbation. Equality in the normalization bound with three compact and at least three unbounded components forces all lost genus to be spent on isolated affine points. Each costs one. Bézout excludes three collinear ones, so the Hessian prescription at the standard triangle applies. In the listed order the two mixed cubics fix the opposite diagonal entries and the four quartics adjust the other entries. None changes the assigned Hessian at the origin.
* A tangency could share the perturbation parameters. In the case of three marked preimages at infinity, the remaining intersection multiplicity must produce one double contact, since nonreal contacts come in pairs. For $L=x,y,x+y$ the Hessian of $L^3-L^4/2$ vanishes at all three specified finite sites by the factor $6L(1-L)$. The directions vanishing on either the contact point or the kernel occupy at most two projective directions. The third choice varies the determinant at the contact to first order with the required sign. Thus the finite sign choices and the split can be combined.
* In the generic exclusion I checked the definite normal form, the determinant of the spatial quadratic part, the sign of the angular critical points and the two endpoint squares. The exterior-positive case would give Euler characteristic eight for the incidence surface, exceeding six simple critical points. The opposite case requires all six critical points to be saddles. With $0<\alpha<1$, $B=(1+3a\alpha^2)/2$ and $\rho=2\alpha/(1+\alpha^2)$, the identities in the upper bound give $\alpha/B>\rho$ and $B/\alpha>1$. Thus the summed strict comparison at the reciprocal endpoints is impossible. A line from each of the two distinct saddle intervals separates the positive arcs on the line at infinity by the sign of the product of their defining forms. The same positive definite disk cannot meet both arcs while avoiding both lines.

## A different certificate for the lower bound

I used [00-sturm.py](../experiments/00-sturm.py) to test the six examples independently of the prescribed cuts and the polynomial routines in 09-quartic.py. Run from the repository root with Python 3.10 or later.

~~~sh
python3 work/2001-1/experiments/00-sturm.py
~~~

At each integer $x$ from 0 through 10 translate the potential into its Hessian determinant by evaluating the derivatives at $y=-1,0,1,2$. Write the resulting cubic as $ay^3+by^2+vy+u$. Use
$$
 P=b^2-3av,\qquad W=2b^3-9abv+27a^2u,\qquad D=4P^3-W^2.
$$
The discriminant is $D/(27a^2)$. The degrees in $x$ of $a,b,v,u$ are bounded by $0,2,2,4$, respectively. The usual discriminant expansion therefore bounds the degree of $D$ by ten. Interpolation at the eleven given sites suffices for both $D$ and $aW$.

For $Q=1$ and $Q=aW$ start the signed remainder sequence with $D$ and the remainder of $D'Q$ upon division by $D$. Iterate by negative remainders, dividing only by positive constants. In every case the last nonzero polynomial is constant. The difference of the sign variations at $-\infty$ and $+\infty$ equals the sum of the signs of $Q$ over the real roots of $D$. Indeed at each zero of an interior term the neighbors have opposite signs, and at a simple zero of $D$ the jump is the sign of $D'\cdot D'Q$. The constant gcd excludes multiple roots or a shared zero.

The two sums agree row by row and equal $2,4,6,2,4,6$. Thus every collision is on the upper pair of sheets, since $W=2a^3(y_0-y_1)^3$ for double root $y_0$ and simple root $y_1$. The signs on both tails are negative in the first three examples and positive in the last three. The lowest sheet runs over the whole axis. The bounded positive intervals give ovals, and each positive tail gives one more unbounded component. This reproduces $(1,1),(2,1),(3,1),(0,3),(1,3),(2,3)$. The projective tangency perturbation in the classification supplies the adjacent even counts, and the last four elementary examples check directly.

I found no blocking defect in the two specified drafts. This does not certify the whole article, priority, or any quintic claim.

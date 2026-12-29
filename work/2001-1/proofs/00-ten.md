# [2001-1](../../../catalog/2001/2001-1.json) · Ten ovals by rational walls

**Coordinator check, 29 December 2026.** This checks a single explicit quintic without recovering the order of branches at the projection folds. The [original construction](../attempts/07-triple.md) suggested the two scales, [09's local argument](../experiments/09-triple.py) suggested sign barriers and 06 chose these simplified parameters. The [check](../experiments/00-ten.py) differentiates the polynomial, tests 32 entire segments and ten interior points, and counts the real roots of a single resultant. I obtain exactly ten unnested compact ovals. I do not exclude eleven for a different polynomial.

Use \(t=.201,\ u=.2,\ v=.21,\ \delta=10^{-7},\ r=10^{-9}\). All decimals are exact. Take
\[
\begin{aligned}
 F={}&(x^3y+xy^3)/3-(u+t)xy^2/2+(tu-1/4)xy-tx^2/2\\
 &-(2u+t)y^4/12+(u^2+2tu-1-\delta)y^3/6\\
 &+((t+u)/2-tu^2+v\delta)y^2/2+\tfrac1{20}\prod_{j=1}^5(y+jrx).
\end{aligned}
\]
Write \(H=\det D^2F\). Its degree-six part is strictly negative away from zero. Indeed the leading quintic splits into distinct real lines. Off the lines use a basis with first vector radial and write \(a_j\) for the logarithmic derivatives of the five factors in the other direction. Dividing the leading Hessian determinant in this basis by the square of the leading quintic gives \(4((\sum a_j)^2-5\sum a_j^2)<0\), since the \(a_j\) cannot all coincide. At a nonzero point of a line the first diagonal entry vanishes and the mixed entry is four times the nonzero transverse derivative. Thus \(H\ge0\) is bounded.

## Ten separated components of the strict positive set

In each row the determinant is strictly negative on the entire rectangular boundary and strictly positive at the indicated point. The first five rows use \((x,y)\). The last three use \((s,z)\), with
\[
 x=1/(r^4 z),\qquad y=s/(r^3 z).
\]
In that chart check \((r^4z)^6 H\), still polynomial of degree at most six. The chart is invertible on each of those rectangles.

| Horizontal interval | Vertical interval | Positive point |
| --- | --- | --- |
| −5 to .25 | −1 to 0 | (−.5, −.5) |
| −5 to .25 | .2 to 2 | (−.5, .3) |
| .25 to .75 | .01454 to .14030 | (.49995, .1) |
| .25 to .75 | .14030 to .2009999 | (.50001, .18) |
| .25 to .75 | .2009999 to .24516 | (.49999, .22) |
| −4.15 to −2.9 | −500 to −.001 | (−3.5, −4) |
| −2.9 to −1.65 | .001 to 500 | (−2.5, 3) |
| −1.65 to 2.5 | −500 to −.001 | (0, −55) |

The last three rectangles have \(|x|\ge 1/(500r^4)>5\). All eight interiors are pairwise disjoint. Two more positive points lie outside them at \((s,z)=(-5,45),(4,405)\). The entry \(F_{yy}\) is negative at the first and positive at the second. It cannot vanish where \(H>0\), so these belong to different components. No path in the positive set can leave any of the eight rectangles from its interior.

## Smoothness and upper count

The polynomial \(R(y)=\operatorname{Res}_x(H,H_x)\) has degree at most 30. Homogenizing with one additional variable gives the resultant of two forms of degrees six and five with constant nonzero leading coefficients in \(x\), homogeneous of degree 30 in the other two coordinates. The exact check gives degree 30, squarefree, with 20 real roots.

To see why this suffices, specialize at any root of \(R\). The Sylvester matrix has corank one, since corank at least two would make every first derivative of its determinant vanish. Hence there is a single double root in \(x\), and every other root is simple. Near that fiber continue the simple roots analytically and divide out their factors, leaving a monic quadratic. Its discriminant has a simple zero because the remaining factors in the full discriminant are nonzero. Completing the square now gives a smooth curve with a simple projection fold. At other affine points smoothness follows from \(H_x\ne0\). The full degree excludes a multiple root at infinity as well.

Each real oval requires at least two distinct critical points of height, and different folds occur at distinct heights. Hence there are at most ten ovals. Each bounded positive component requires its own outer boundary oval. The ten positive components already found therefore give equality. Any nested pair would entail an oval bounding a negative component inside a positive one, which is impossible at equality.

Run from the repository root with Python 3.10 or later.

~~~sh
python3 -B work/2001-1/experiments/00-ten.py
~~~

Each wall uses seven rational samples to reconstruct its polynomial, then a Sturm count over the segment. The resultant uses 31 exact determinants of order eleven by fraction-free elimination and another Sturm count. The [shared routines](../experiments/00-sturm.py) use integer primitive parts with positive rescaling. The independent [subdivision check](../experiments/09-ten.py) uses a different topological test.

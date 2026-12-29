# 2026-12-29 · Nine compact components with prescribed isolated points

[2001-1](../../../catalog/2001/2001-1.json) · Computer-assisted candidate proof. For each \(0\le j\le7\) there is a real quintic whose affine Hessian curve has exactly \(j\) isolated ordinary double points and \(9-j\) unnested regular ovals, all the isolated points outside those ovals. The later [harmonic construction](08-nine.md) realizes also eight and nine isolated points by a different argument. Neither approach finds a tenth component.

## Four independent maxima

Use the notation \(H(f)=\det D^2f\). Start with the nine-dimensional linear space of quintics without constant or linear part satisfying \(D^2f=0\) at
\[
 (0,0),\quad (1,0),\quad (0,1).
\]
Prescribe the coefficients of
\[
 y^4,\ x^3y,\ x^4,\ y^5,\ xy^4,\ x^2y^3,\ x^3y^2,\ x^4y,\ x^5
\]
in that order. Together these eighteen equations are invertible by rational elimination in [08-seven.py](../experiments/08-seven.py), function `poly`. The nine-vector `coeff` and four rational markers \(p_i\) listed as `extra` there are certificate data. They were obtained by normalizing a trial from [moving nodes](08-nodes.md) to the displayed three sites, then solving \(H=H_x=H_y=0\) at four moving points by approximate Newton iteration. Only the final rationals enter the verification.

Let \(f_0\) have vector `coeff`. Use the four basis vectors for \(y^5,x^3y^2,x^4y,x^5\) and take the matrix of the linearization \(g\mapsto(DH(f_0)[g](p_i))_i\) on these vectors. Invert it, round its entries to the nearest multiple of \(10^{-12}\), and multiply by \(10^{-22}\). The columns determine four polynomials \(g_i\) in that basis. Consider
\[
 f_t=f_0+\sum_{i=1}^4t_i g_i,\qquad -1\le t_i\le1.
\]
The leading \(x^5\) coefficient stays nonzero. Write
\[
 H(f_t)=B+\sum_{j=1}^{14}m_j(t)V_j,
\]
where the \(m_j\) are the four coordinates, their squares and their six pairwise products. The coefficient polynomials come directly from the bilinear expression \(f_{xx}g_{yy}-f_{xy}g_{xy}\). Since \(|m_j|\le1\), this whole family lies in the convex hull of the 28 polynomials \(B\pm14V_j\). Use each polynomial up to positive scaling only for homogeneous sign and concavity tests.

## Global verification

Run from the repository root with assertions enabled.

```sh
python3 work/2001-1/experiments/08-seven.py
```

The checker extends [the subdivision proof](../proofs/09-certify.md) with the [strict concavity test](08-nodes.md). It translates the origin to \((1/101,1/103)\), uses central square \([-4,4]^2\) and four exterior charts, and tracks the three fixed sites and four extra markers. The recursion in [08-six.py](../experiments/08-six.py) makes the same cuts on all 28 control polynomials. An empty leaf has all coefficients of one strict sign shared across the family. For an arc leaf the signs on all edge control coefficients agree, including zeros, and the same direction is strictly monotone with the same derivative sign. Thus the arc counts and connections are identical throughout the cube.

A leaf containing a single designated point can be reserved if every control net is strictly concave there. Each fixed site is a zero of the determinant and its gradient, so this already isolates it with negative boundary. For the four extra leaves, strict boundary negativity is checked explicitly on every control polynomial by one-dimensional subdivision. Temporarily treat all seven reserved leaves as single negative faces. The exact counts are 593 splits, 487 empty leaves, 104 arcs, three fixed and four extra leaves. Gluing gives two regular ovals bounding disjoint positive interiors and no real ends at infinity. In particular all seven boxes lie in the exterior. These counts refer to the complement of the reserved boxes, with their negative boundaries filled.

## Simultaneous choices

Define the marker margin and derivative bound
\[
 L_i=V_i(p_i)-|B(p_i)|-\sum_{j\ne i}|V_j(p_i)|,
 \quad S_i=\|\nabla B(p_i)\|_1+\sum_j\|\nabla V_j(p_i)\|_1 .
\]
The checker confirms \(L_i>0\) and that the extra box containing \(p_i\) has sup-norm diameter below \(L_i/S_i\). Indeed all marker paths bisect alternating axes and the longest side at depth \(d\) has length \(8\cdot 2^{-\lfloor d/2\rfloor}\).

On the face \(t_i=1\) the maximum in this box is at least \(L_i\) by evaluation at the marker. On \(t_i=-1\) the value there is at most \(-L_i\). The tangent plane at the marker bounds the strictly concave function from above, so the maximum is strictly negative on the latter face. The four maxima \(F_i(t)\) are continuous by compactness. Thus they can be simultaneously prescribed as zero or a sufficiently small positive number, independently. Indeed for any such target vector \(b\), apply Brouwer's theorem to the map given by clipping \(t-F(t)+b\) coordinatewise to the cube. The strict face signs exclude boundary fixed points. An interior fixed point satisfies \(F=b\). This is the [Poincaré–Miranda argument, §4.2](https://publikationen.bibliothek.kit.edu/1000042944/3288564).

For any subset of the three fixed sites add \(\eta P\) to the entire quintic family, where the Hessian of \(P\) is the identity at selected sites and zero at the others. Such a \(P\) exists by the same eighteen-equation system. For sufficiently small nonzero \(\eta\), strict concavity, strict boundary negativity and the opposite face signs persist uniformly by compactness. The regular part outside the boxes persists as well, by the implicit function theorem on the compact projective complement, including the line at infinity. At a selected site the new determinant is \(\eta^2>0\), and each unselected site remains critical of value zero. Apply the fixed-point argument to the perturbed family. In any reserved box, maximum zero gives exactly one ordinary isolated point. A positive maximum gives exactly one regular oval, by strict concavity along every ray from the maximum to the negative boundary. These choices prove the assertion. No rank classification for the four moving points is needed.

Reviewer 09 independently reran the script and checked the convex hull, corner tracking, diameter and tangent-plane arguments.

## One-parameter check

The earlier [five-point construction](08-nodes.md) also admits a single extra zero maximum. In its second example replace the slope \(-7/8\) by \(s\in[-0.87603469582,-0.87603469580]\). The signed maximal-minor kernel vector is polynomial in \(s\) of degree at most six, since the four varying rows have degrees 1,2,1,2. The determinant is therefore of degree at most twelve in \(s\). The command `python3 work/2001-1/experiments/08-six.py` reconstructs the thirteen Bernstein controls from rational samples with the same Cramer scale and confirms the leading coefficient stays nonzero. The same uniform tests give 488 splits, 369 empty leaves, 118 arcs, five fixed points, one extra box and three regular ovals. At the left endpoint the extra box is strictly negative by further subdivision, and at the right endpoint its marker is positive. The intermediate value theorem gives six isolated points and three ovals. This separate calculation also passed reviewer 09's audit.

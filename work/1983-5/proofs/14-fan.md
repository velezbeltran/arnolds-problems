# [1983-5](../../../catalog/1983/1983-5.json) · A bound for simplex constructions

29 December 2026. A restriction on a possible alternative to [11-preferred](11-preferred.md). Suppose the leading count comes from strict lower simplices of a lifted support in the lattice degree simplex in $n$ variables. Require normalized volumes at most $m$, uniformly in degree. Count only isolated nondegenerate solutions off the coordinate planes of the limiting simplex problems, with nonzero signed coefficients. The resulting bounds for both ordinary extrema together and for all definite projections of one coordinate on the zero set are, respectively,
$$
 m\binom{d+n}n,\qquad 2m\binom{d+n}n.
$$
For ordinary extrema remove the constant term before the triangulation. One may add a constant freely afterwards. For projection, ordinary translation of any variable after the construction does not affect the bound. If any exceptional families have cardinality $O(d^{n-1})$, add that error. There is no claim of this kind for general constructions or for arbitrary small perturbations of nonsimple cells.

In particular ordinary stationary patching in three variables from simplices of volume at most two cannot yield the coefficient $35/96$. For patching the projections in the square construction from unimodular simplices one gets at most $1/3$ even allowing both definite signs, below $5/12$ for one preferred sign.

## Proof

Let the exponents be $a_0,\ldots,a_n$, and their term values $w_i$ at a candidate solution. At an ordinary stationary point $\sum w_i a_i=0$. At a regular critical point of the first coordinate on the zero set, $\sum w_i=0$, $\sum w_i a_i=\mu e_1$ with $\mu\ne0$. Use log absolute coordinates in each orthant. In either problem the equations fix the ratios of the term values by affine independence. Each simplex gives at most its normalized volume in points, since $n$ monomial ratios are fixed and their difference lattice has that index.

At an ordinary critical point $\sum w_i\ne0$, again by affine independence. Normalize this sum to one and consider the diagonal quadratic form with the normalized entries on $\mathbb R^{n+1}$. Its pullback by the matrix of columns $1,a^{(1)},\ldots,a^{(n)}$, where $a^{(j)}$ lists the $j$th coordinates, splits into one positive direction and a multiple of the log-coordinate Hessian. Hence definiteness requires all positive entries or just one positive entry. All positive is impossible since zero is outside the convex hull after deleting the constant. If the only positive entry is at $p=a_i$ then the ray from $p$ in the direction $p$ enters the interior of this simplex. Indeed $p=\sum_{j\ne i}(-w_j)(a_j-p)$ in normalized weights. There is at most one such simplex at any vertex because the simplex interiors are disjoint.

At a projection, use the diagonal quadratic form with entries $w_i$. The column $1$ is isotropic and its orthogonal space is spanned by $1,a^{(2)},\ldots,a^{(n)}$. On the quotient by the constant column the form represents the numerator Hessian, the Hessian in variables other than the first, up to invertible coordinate scaling. Passing to this quotient removes exactly one positive and one negative square by splitting off the hyperbolic plane through $1$. Thus definiteness requires a unique entry of one sign. If this entry is at $p$, the equation $\sum_{j\ne i}w_j(a_j-p)=\mu e_1$ shows that one of the rays from $p$ in directions $\pm e_1$ enters the simplex interior. Each ray is usable at most once. Summing the volume bound proves both assertions.

## An exception required in dimension three even with larger tetrahedra

For ordinary maxima one can allow arbitrary normalized volumes in three variables except a specific configuration. Say a maximal cell is exceptional if it has all the following properties.

1. Its normalized volume is four, and the simplex limit supplies four ordinary maxima.
2. The distinguished positive barycentric vertex $p$ has parity different from the three other vertices, which have a common parity.
3. Either $p$ is even in every coordinate with **positive** coefficient, or the other three vertices are all even in every coordinate with **negative** coefficients.

If there are $J$ such tetrahedra, then the ordinary maxima from simplex limits number at most
$$
 2\binom{d+3}3+2J+2L.
$$
Here $L$ is the total deficit between normalized volume and real stationary count over all simplices. In particular to beat $35/96$ by simplex limits with $L=O(d^2)$ and up to $O(d^2)$ other maxima one needs at least $d^3/64-O(d^2)$ exceptional tetrahedra.

Indeed charge to a selected tetrahedron not just $p$, but each lattice point $r$ of it with strictly positive barycentric coordinate at $p$. The ray from $r$ with direction $r$ enters the tetrahedron interior, since its barycentric velocity is the coordinate vector of $r$ minus that of the origin. Every zero coordinate of $r$ increases strictly. This charges each lattice point at most once.

If the affine dimension of the four vertices modulo two is $k$, the number of real solutions of the monomial ratios is at most $2^{3-k}$ by the orthant sign equations and uniqueness of the log absolute solution. For $k\ge2$ charging $p$ alone suffices. For $k=0$ one can charge all three incident midpoints too. For $k=1$ there are two classes and one may charge a midpoint unless $p$ is the only one in its class.

Suppose $p$ is the only vertex in its parity class and $k=1$. The four solutions then either all give maxima or at most two do. Indeed one can vary the signs by the subgroup annihilating all differences modulo two. If neither vertex parity is zero, this group has an element negating all term values, so at most two are maxima. Otherwise the term of any all-even vertex has fixed sign, which must be positive at $p$ and negative at other vertices for a maximum, by the normalized Hessian calculation. The volume is divisible by four by subtracting two independent pairs of congruent vertices (use a basepoint among the triple). If the volume exceeds four the resulting deficit suffices to cover the two extra maxima. This leaves only the stated exceptional case.

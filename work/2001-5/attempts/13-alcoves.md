# [2001-5](../../../catalog/2001/2001-5.json) · An affine alcove with marked faces

**29 December 2026 UTC · Candidate global model.** Under the multiplicity convention in [13-versal](13-versal.md), the following realizes the entire normalized slice and its real discriminant by a finite polyhedral gluing. The only angular polytope needed is a balanced section of the affine $A_{2m-1}$ alcove. Extra coordinates record moduli of conjugate root pairs. This particular isotopy is designed to preserve real **and** nonreal root multiplicities. It does not claim to preserve nonadjacent critical-value comparisons. For those, a separate critical-gap argument is needed. Arnold's known maximal model is the product of simplices of value increments in [*Topological classification of real trigonometric polynomials and cyclic serpents polyhedron*, Theorems 1–3, pp. 102–106](https://djvu.online/file/u83fFOgzJP5Hi), identified in [the Springer collection](https://link.springer.com/book/10.1007/978-1-4612-4122-5). The balanced gaps here are angular model coordinates. The remaining check is independent verification of the alternative isotopy and semialgebraic refinement. The latter uses the compatible recursion from a separate argument.

## The explicit quotient

Take the closed alcove
$$
 \phi_1\le\phi_2\le\cdots\le\phi_{2m}\le\phi_1+2\pi,\qquad
 \sum_{j=1}^{2m}\phi_j=\pi
$$
with cyclic angular gaps $g_j=\phi_{j+1}-\phi_j$, using $\phi_{2m+1}=\phi_1+2\pi$. Intersect it with
$$
 \sum_{j\ \mathrm{odd}}g_j=\sum_{j\ \mathrm{even}}g_j=\pi .
$$
This section is a product of two $(m-1)$-simplices. Think of the indices as $2m$ tokens on a circle. The angular walls are among the affine type $A$ mirrors $\phi_i-\phi_j=2\pi k$ in a translate of the trace-zero space.

For each matching $J$ of edges in the cyclic graph of the tokens, take the section face $g_j=0$ for $j\in J$ times a cube $[0,1]^J$. Each matched edge carries a height $t_j$. Identify height zero with erasing that matched edge. At any cluster of coincident angular tokens keep only the multiset of positive heights used in that cluster. Thus different placements of the same positive heights within a cluster are identified, including clusters across the seam. Retain the faces at height one temporarily.

These are finite face identifications by affine maps after subdividing each cube by the orders of its coordinates. Indeed at every face the cluster partition is determined by the specified zero gaps, and the allowed changes are permutations of heights within each cluster and deletion of zero coordinates. Restricting to finer faces composes these identifications. The cube cuts are affine type $A$ order walls, including the two endpoint walls after adjoining a reference coordinate fixed at zero and taking period one. This is a quotient model from Coxeter cells. It does not assert that the entire glued space is a single convex polytope.

Remove all height-one points to get the model for finite coefficients. In each cluster subtract two tokens per remaining positive height. The residue is the multiplicity of a real root at that angle, with zero indicating no real root. The discriminant is precisely the locus with some residue at least two. The chamber $G_{2q}$ has every residue at most one and $m-q$ positive heights. Equal positive heights at the same angle give coincident off-circle roots. A face-specialization procedure for incidences allows angular clusters to merge, heights to coincide or tend to zero, and matched edges of height zero to turn into two real tokens, with the stated identifications. To compute incidences take all representatives, their faces, and the quotient. Angular coincidence of unrelated projections alone need not be a discriminant singularity. Forget these auxiliary subdivisions after reading the multiplicities. A germ-level count in the original analytic coordinates is given in [13-versal](13-versal.md).

## Before balancing

First use the entire alcove without its balancing equation. Represent a real derivative root by a single angle $\phi$ and an inside root by a doubled angle $\psi$ with radius $\rho=1-t$. Use a list of $2r$ single angles and $m-r$ doubled ones, counting repetitions. Put $z=e^{i\theta}$ and set
$$
 F(\theta)= i z^{-m}
 \prod_{\rm single}(z-e^{i\phi})
 \prod_{\rm double}(z-\rho e^{i\psi})(\rho z-e^{i\psi}).
$$
The sum of all token angles is $\pi$ modulo $2\pi$, so $F$ is real. This follows also by writing the single factors as $2i e^{i(\theta+\phi)/2}\sin((\theta-\phi)/2)$ and the pair factors as $-z e^{i\psi}(1-2\rho\cos(\theta-\psi)+\rho^2)$. A radius-one pair is literally two single factors. The formula is continuous through all identifications, and $F$ is never identically zero even when a radius vanishes.

For positive radii the top harmonic of $F$ has coefficient $i\prod\rho$ on $z^m$. Thus multiplying by $m/(2\prod\rho)$ gives the exact top term of $G'$. The resulting function is the derivative in the printed slice iff $\int_0^{2\pi}F\,d\theta=0$. Conversely the nonzero leading term of a derivative in the slice gives a degree-$2m$ polynomial after multiplication by $z^m$, with reciprocal conjugate pairing and product of roots $-1$. This is precisely the angular sum condition. There is no additional rotation quotient. Every unordered list of $2m$ angular tokens with product $-1$ has a unique nondecreasing lift of span at most $2\pi$ with sum $\pi$. Indeed cycling one first entry to the end and adding $2\pi$ changes the sum by $2\pi$, and this operation and its inverse generate the possible ordered lifts. Equalities may change which named token occupies a slot but leave the sorted list unique. Inside a coincident cluster the matched edges can always be placed consecutively and disjointly since there are enough tokens. The equivalence precisely removes the ambiguity of their assignment.

These root descriptions give a homeomorphism of the positive-radius mean-zero locus with the slice. Continuity of the forward map is explicit. For the inverse, on any compact coefficient set no inside radius tends to zero since the leading and constant coefficients have fixed nonzero magnitudes. Extract convergent subsequences of the finitely many compact root charts, using polynomial root continuity and the quotient identifications. Every limit represents the unique recovered root data. This also explains the role of the boundary at zero radius. It is an angular compactification retaining directions of roots approaching zero, not an assertion identifying it with the usual radial compactification of coefficient space.

## A compatible deformation

Write
$$
 A=\int_0^{2\pi} F(\theta)\,d\theta,\qquad
 B=\int_0^{2\pi}\operatorname{sgn} F(\theta)\,d\theta,\qquad
 M_u=(1-u)A+uB,\quad 0\le u\le1 .
$$
On each angular alcove the signs between successive tokens alternate, with a pair of coincident tokens making a zero gap. Hence $B=0$ is precisely the balancing equation of the first section. All functions are continuous even on the compactified space. The sign integral is locally Lipschitz on any labeled angle chart, since moving a single-root angle by $\epsilon$ changes the sign only on an arc of length $|\epsilon|$ using local lifts and keeping the total angle fixed. Positive pair factors do not alter the sign almost everywhere. On $M_u=0$ there must be sign changes, because a nonzero constant-sign function has both integrals strictly of that sign.

Consider a smooth periodic real velocity $v(\theta,\rho)$ for the angle at radius $\rho$, using radius one for a single root. Give every token the value of its velocity minus the average of the velocities over all $2m$ tokens. Denote this vector field by $V_v$. It preserves the total angle, all radii, and equal-angle coincidences at the same radius. It is well-defined in every root chart and agrees when a radius-one pair is treated as two real factors. The derivative $V_v A$ is smooth there by the formula for $F$. For $B$ the derivative is
$$
 V_v B=\int_0^{2\pi}\operatorname{sgn}F(\theta)\,\partial_\theta v(\theta,1)\,d\theta .
$$
Indeed the real sign intervals are transported by the common circle velocity at radius one, and the subtracted constant has derivative zero in $\theta$. This expression is continuous and locally Lipschitz on the labeled charts, including when a pair approaches radius one. Only the real-root motions enter it. The $\rho=1$ double factor gives no sign change, agreeing with the limit from the interior. One need not regard the sign integral itself as differentiable in arbitrary splitting directions.

At **every** point of $M_u=0$ a field of this form makes both $V_v A$ and $V_v B$ strictly positive. Let $O$ be the distinct odd real root angles, with $|O|\ge2$ even, and set
$$
 R(\theta)=C\prod_{\phi\in O}\sin((\theta-\phi)/2)^{-1}
$$
with a real constant $C$ chosen so $FR$ is nonnegative. The product extends continuously, nonzero somewhere, because exactly one factor at each sign change has been canceled. There is an expansion
$$
 R(\theta)=\sum_{\phi\in O} b_\phi\cot((\theta-\phi)/2),
 \qquad \sum b_\phi=0 .
$$
Indeed match simple principal parts at each real pole. In $z$ the left side is a constant times $z^{|O|/2}/\prod_{\phi\in O}(z-e^{i\phi})$ and vanishes at both zero and infinity. The difference from the cotangent sum is constant by rationality. Evaluating at zero and infinity, where the cotangents have opposite constant values, gives the two assertions.

For a real root of multiplicity $k_\phi$ at $\phi\in O$, assign velocity $-2b_\phi/k_\phi$ to all its tokens. Set the velocities at every other distinct angle-radius point to zero. A smooth periodic $v$ taking the finitely many prescribed values exists by disjoint local bumps. Its token average at the specified configuration is zero. Differentiation of the half-sine product now gives $V_v F=FR$ away from the roots, hence everywhere by continuity. In particular $V_v A>0$. Near an odd root write $F\sim c_\phi(\theta-\phi)^{k_\phi}$. Nonnegativity implies $b_\phi c_\phi>0$. Thus the sign jump $2\operatorname{sgn} c_\phi$ times the negative of the assigned velocity is positive, and summing over all jumps gives $V_v B>0$.

Finally take finitely many such test velocities $v_j$ by compactness of the full zero locus in root space times $[0,1]$. With $D_j=V_{v_j}M_u$ the sum $D=\sum_j D_j^2$ has positive minimum there. Choose a smooth scalar function $h$ equal to $1/D$ as a function of its argument near this range and zero near zero. Integrate the time-dependent angular field
$$
 W_u=-(B-A)h(D)\sum_j D_j V_{v_j}.
$$
In labeled circular coordinates it is uniformly locally Lipschitz and bounded. It preserves each radius, the total product and equality of angles of tokens at a common radius. Existence and uniqueness in both time directions give a continuous flow on each compact chart before sorting. Permutations and replacement of a doubled radius-one factor by two single ones commute with it. Hence it descends to the quotient, where angular order changes between different radii simply use adjacent sorted representatives. Along solutions the chain rule for the transported sign intervals gives $dM_u/du=0$ whenever $D$ lies in the chosen neighborhood of the zero-locus range. A trajectory starting on the zero locus stays on it by continuation. Running backwards proves bijectivity. This identifies the mean-zero and balanced loci, preserving every real multiplicity, every complex coincidence and the zero-radius subset.

Together with the first section this gives a finite polyhedral model in the fixed slice, accounting for all boundaries under the multiplicity convention. The auxiliary angular walls describe the transported coordinates. The argument does not identify them with equal critical values of the original functions.

## Strengthening to actual affine alcoves and all comparisons

Apply the **target** construction of [12-roots](12-roots.md), using its compatible normalized integral homeomorphism in place of the isotopy above. Use the simultaneous sorted lift of all its output angles with doubled projected pairs as in the first section. This substitution is for positive radii. In the following the closed model with zero radii is a compactification by the **output** data, without asserting extension to the input data at zero radius.

On an open gap after token $i$ the sign is $s_i=(-1)^{m+1+i}$, by the half-sine expansion and $\sum\phi=\pi$. This formula survives splitting an angular cluster across the seam by using the specified lifts. Each pair of projected tokens has the same sign on both sides. Choose a cyclic list $w_i$ with
$$
 w_{i+1}-w_i=s_i g_i .
$$
The balance condition is exactly solvability. At the unmatched (real) tokens these give all critical values up to common positive scaling and translation, since inserting two projected tokens subdivides a monotone arc without changing the sum of its signed gaps. At other tokens this list merely gives auxiliary comparison coordinates. Normalize
$$
 v_i=\frac{w_i-\min w}{\max w-\min w}.
$$
The denominator is positive. Conversely the following conditions suffice:
$$
 0\le v_i\le1,\quad \min v=0,\quad\max v=1,\quad
 s_i(v_{i+1}-v_i)\ge0,\quad v_i=v_{i+1}\quad(i\in J).
$$
Indeed recover $g_i=\pi|v_{i+1}-v_i|/T$ where $T$ is the sum of the positive increases, then recover all angles by $\sum\phi=\pi$. This gives mutually inverse continuous changes. In particular equal projections are tested by a **chain of zero adjacent differences**, possibly around the seam. Nonadjacent equal heights $v_i=v_j$ alone do not identify angles.

For each matching $J$, merge the two symbols on each matched edge, then adjoin the $|J|$ height symbols $t_j$. There are again $2m$ symbols. Fix a minimum and maximum among the value symbols and sort all remaining symbols with them between zero and one. Retain only the orders satisfying the displayed inequalities, allowing ties. Every closed maximal sorting simplex with $2m-2$ freely ordered coordinates is
$$
 0\le x_1\le\cdots\le x_{2m-2}\le1 ,
$$
the closed affine $\widetilde A_{2m-2}$ alcove in differences from a reference coordinate $x_0=0$ (project to the trace-zero space by subtracting the common average). Its walls are affine mirrors $x_i-x_j\in\mathbb Z$. Ties and endpoints give faces. If the chosen extreme symbols impose extra forced equalities, retain the resulting faces. The height and value comparisons with each other are auxiliary cuts. They ensure a common affine arrangement.

The quotient operations respect this subdivision. Erasing a matched edge of height zero duplicates its value symbol on adjacent slots and drops a zero height symbol. Permuting the placement of matched edges at a zero-gap cluster changes only which tied symbols count as duplicates and permutes the associated height symbols. On the affected faces these maps keep all free ordered coordinates and are simplicial isomorphisms. Different choices of extreme symbols agree on their ties. Distinct closed cells may have several common faces. On any given sorting simplex the free levels are recovered from the normalized values and the sorted multiset of all heights, padding with zero heights to the original number of pairs. No distinct points of that closed simplex become identified. A flag subdivision can be used if an abstract simplicial complex is desired. Every real or complex multiplicity condition, all comparisons among the real critical values, and the deleted locus $t_j=1$ are unions of relative interiors of faces. This treats the affine Coxeter suggestion by concrete alcove gluing, without asserting a single global reflection-group action on coefficient space. The unnormalized angular-gap diagram also retains its natural affine $\widetilde A_{2m-1}$ ambient description.


## Semialgebraic version of the compatible model

A further refinement of the [compatible recursion](12-roots.md) works on the zero-mean set. Use the normalized gaps $g_i/(2\pi)$ as output coordinates, not the actual output points $e^{i\phi_i}$. Use depths $t=1-\rho$ for input inside moduli $\rho$, keeping them on the output. In these choices the homeomorphism to the finite face model is semialgebraic. Here and below this means that the graph in each closed face representative is semialgebraic, using each permitted placement of ties. The range-normalized value coordinates are equivalent by rational maps on each piece. No claim of semialgebraicity of an exponential of a varying real output angle is needed.

The following forward algorithm bypasses the transcendental change of angles. Work with labelled roots and keep every zero-depth pair selected as two real labels. With at least one unselected pair perform the following operation.

1. Replace all still unselected radii by $\rho_j/\max_l\rho_l$ over that list, keeping their angular projections. Temporarily leave the newly arrived pairs unselected.
2. Solve for a new list of the old selected angles of the same cyclic order, ties and same lifted sum, with zero mean for the derivative including the new pair factors. Require that
   $$
   \frac{|G(x_{i+1})-G(x_i)|}{\sum_j |G(x_{j+1})-G(x_j)|}
   $$
   for every old selected gap be unchanged, using the zero-constant primitive at each stage. All real circle points here are represented by their complex coordinates. These quotients are precisely the normalized absolute integrals, since the zero-depth unselected pairs do not change signs. The denominator stays positive since there is a sign change. Existence and uniqueness come from the fixed-weight lemma: unchanged normalized integrals and signs ensure the new derivative still has zero mean. It is important that the lifted sum be kept, not just the product for a named first slot.
3. Select all pairs just arrived at the circle. Repeat until all labels are selected.

At termination sort the final real roots by their unique lift of sum $\pi$. Output their normalized absolute critical differences as the normalized gaps, keeping the original pair names attached to the corresponding coincident slots with their original depths. This is the recursion because steps 1–2 are precisely the source projection to the first boundary, and on the target side reversing the projection changes only radii. At the final all-real stage the ordered gap transform keeps the lifted sum. Consequently the numerical output agrees with the angular-root model, including the projection of each paired label.

All circle-order conditions are semialgebraic by cutting at $1$ and testing upper and lower half circles and real parts. For the lifted-sum equality, use initial lifts in $[0,2\pi)$, increasing by one turn where needed to start at the same chosen label in cyclic order, and permit common shifts of the output list by an integral number of turns. Only finitely many shifts need be checked since both lists before this common shift are in $[0,4\pi)$. For partial products in sequence, adding an input principal argument produces a carry precisely if the new principal argument of the product is strictly below the previous one. Counting these carries, plus any prescribed whole turns, and comparing total products detects equality of the lifted sums exactly. The same test with target $-1$ and zero total turns detects sum $\pi$ after a suitable cyclic choice and common shift.

All remaining operations use algebraic real and imaginary parts, factor multiplication, positive moduli, the linear primitive on zero-mean polynomials, absolute values and finite comparisons. Thus after adjoining all intermediate data this is a finite family of semialgebraic graphs. Elimination of the auxiliary variables by the real projection theorem gives the assertion, and switching the graph factors gives the same conclusion for the inverse. The positive-radius assumption is retained throughout this algorithm. The face compactification is adjoined on the target side.


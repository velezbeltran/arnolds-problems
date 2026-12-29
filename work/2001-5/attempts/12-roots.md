# [2001-5](../../../catalog/2001/2001-5.json) · Interlacing and compatible root coordinates

29 December 2026. **Candidate all-degree construction.** I checked the
[printed question, pp. 140–141](../../../book/arnolds-problems.pdf#page=155).
Put $N=n+1$. The discriminant here means a multiple critical point.
Equal critical values among simple points are permitted, with their
comparisons recorded separately. This agrees with the distinction
between proper and generic in [Arnold, Topological classification of
real trigonometric polynomials and cyclic serpents polyhedron, §2,
pp. 103–104, Theorem 3](https://djvu.online/file/u83fFOgzJP5Hi).
There the normalized maximal space, including its frontier, has the
cyclic serpent model. Here I use the lead's suggested fixed-weight
inversion and give a direct compatible extension through all unit
root collisions. Independent checking of the simultaneous boundary
identifications is the first remaining verification step.

## The slice and its roots

For the derivative $D$ put $z=e^{it}$. Then $z^ND$ is a degree $2N$
polynomial with leading coefficient $iN/2$, constant $-iN/2$, and
zero middle coefficient. Reality pairs the roots not on the circle
by $w\leftrightarrow1/\bar w$. There must be at least two unit roots,
counted with multiplicity, since $D$ is nonzero with mean zero.
Use $2m$ real angles $x_i$ and $\ell=N-m$ pairs with inside root
$r_je^{iu_j}$, $0<r_j<1$. The product condition is
\[
 \sum_i x_i+2\sum_j u_j=\pi\pmod {2\pi}.
\]
Conversely, for any such data let
\[
 P(t)=\prod_{i=1}^{2m}2\sin((t-x_i)/2),\quad
 R(t)=\prod_{j=1}^{\ell}(1+r_j^2-2r_j\cos(t-u_j)).
\]
Then $D=\pm N P R/(2\prod r_j)$ with the unique sign giving the
stated top coefficient. Indeed the top coefficient of $PR$ is
$(-1)^N e^{-i(\sum x_i+2\sum u_j)/2}\prod r_j$. Changing angular lifts
only changes the compensating sign. The sole remaining condition is
zero mean. Its primitive with zero constant is precisely in the
required slice. Multiple inside roots are allowed.

We will first work without the mean condition. Allow $r_j=1$ as
well, with the convention of replacing that pair by two equal real
angles $u_j$ when desired. The identity
$2-2\cos(t-u)=4\sin^2((t-u)/2)$ makes this exact. Keep all labels
during the construction. Quotient by permutations and these insertions
afterwards. These are all the identifications, by polynomial
factorization. They give the coefficient topology. Indeed bounded
coefficients bound the root moduli above by the elementary monic
root bound, hence bound all $r_j$ away from zero by reciprocity.
Sequences above a compact coefficient set therefore have convergent
subsequences in one of finitely many labelled charts. This proves
properness of the presentation and in particular the quotient property.

## A fixed-weight map

Order the $2m$ slots cyclically, using lifts
$x_1\le\cdots\le x_{2m}\le x_1+2\pi=x_{2m+1}$. Fix the lifted sum
$\sum x_i$, the $r_j$ and $u_j$. The closed angular gap simplex
$g_i=x_{i+1}-x_i\ge0$, $\sum g_i=2\pi$, parametrizes the slots
uniquely. Define
\[
 I_i=\int_{x_i}^{x_{i+1}}R|P|\,dt,\qquad
 L_i=\frac{2\pi I_i}{\sum_h I_h}.
\]
Then $g\mapsto L$ is a homeomorphism of the simplex preserving each
face and a diffeomorphism on each relative interior. This holds with
arbitrary $r_j=1$ since $R$ is nonnegative with at most finitely many
zeros. In particular $I_i=0$ exactly for $g_i=0$.

To verify the derivative, take a tangent variation within a face.
If $\delta L=0$, then $\delta I_i=cI_i$ with a common real $c$.
The integrand has constant sign before absolute value on each open
gap apart from isolated weight zeros. Endpoint terms vanish. Thus
$H=\delta P-cP$ satisfies $\int R H=0$ on every positive gap.
If nonzero it has at least one zero strictly within each such gap.
At a point of multiplicity $d$ it has order at least $d-1$. The
combined lower bound is $2m$ roots, so $H$ must have full degree
$m$ with exactly these roots. But the top coefficient of $\delta P$
vanishes by fixed sum. Hence $c\ne0$ and $H$ has top coefficient
a real nonzero multiple of that of $P$. By reality the root products
of $z^mH$ and $z^mP$ must be equal. Replacing one copy at each
distinct node by a strict interior point of the following gap
advances their lifted sum strictly between zero and $2\pi$, a
contradiction. Thus $H=0$, and the leading coefficient gives $c=0$.
At a node of multiplicity $d$, the order $d-1$ term of $\delta P$
is a nonzero factor times the common velocity of that node. Every
velocity vanishes. This also works for clusters straddling the cut by
shifting the lifts there.

The map on each open face is a proper local diffeomorphism since
preimages cannot approach a smaller face. Its image is open and
closed, and connectedness and simple connectivity give degree one
as a covering. The vertices are immediate. Compactness yields the
closed homeomorphism and joint continuity of the inverse as the
parameters vary, including at unit radii. The labelled map replacing
$g$ by $L$ at the same lifted sum is independent of cyclic choice
and tied-slot order. Moving the first slot to the end increases both
sums by $2\pi$, and ties have zero output gaps. A common lift change
merely shifts the output by the same number of turns. Locally one
may cut away from the nodes, and use finitely many closed order
charts, so both map and inverse are continuous on labelled tuples.

## Compatibility across the unit circle

Merely changing the gaps while holding all $u_j$ fixed would not
place an arriving pair at its required transformed position. Instead
build homeomorphisms $H_\ell$ on the labelled charts, onto a second
copy with angular gaps in place of the $L_i$. They preserve each
radius, the phase relation, cyclic order and equality of the real
nodes. Each output gap equals the corresponding input $L_i$.
They commute with relabelling and with the insertion of a unit pair.
These properties include the inverse statements for equalities and
order. At $\ell=0$ use the fixed-weight map.

Assume the construction for fewer pairs. On $B_j=\{r_j=1\}$
insert the $j$th pair as two real slots, apply $H_{\ell-1}$, and
remove the two marked coincident slots, taking their transformed
angle for the output $u_j$. This is a homeomorphism of $B_j$ onto
itself, because the inverse preserves equality too. It remains
unambiguous at a coincidence with pre-existing real slots. On
$B_i\cap B_j$ both recipes amount to inserting both pairs, applying
$H_{\ell-2}$ and removing both marked pairs. Consequently the maps
and inverses paste on $B=\bigcup B_j$. Deleting inserted slots adds
their adjacent subgaps, exactly as it adds their normalized integrals
since the full $|PR|$ is unchanged. The required $L_i$ rule survives.

To extend to the whole chart put $q=\max_j r_j>0$. In the **source**
identify the chart with $(0,1]\times B$ by keeping $q$ and taking the
point on $B$ with radii $r_j/q$, the same $u_j$, the same lifted real
sum, and the same normalized integrals $L_i$ on the original real
slots. The fixed-weight inverse gives this point uniquely and
continuously, and gives the inverse identification by scaling back.
In the **target** use the same product but scale the radii keeping
all the angles fixed. Between these products use the identity on
$q$ and the already constructed homeomorphism of $B$. This proves
the induction. It also preserves all coincidences of inside roots in
both directions. Unequal radii cannot coincide. For equal maximal
radii insert both on $B$. For equal smaller radii use the induction
hypothesis after inserting one maximal pair.

The sign of $D$ on every positive gap is preserved in the model
when the target sign is read by the same leading coefficient rule.
For the fixed-weight replacements and radial lift the lifted sums
are unchanged, and the half-sine products have the same signs in
corresponding gaps. Insertion leaves the function unchanged and
deletion of a double slot never reverses the sign. Thus the induced
map on the finite glued quotient and its inverse are continuous and
preserve every real multiplicity, including at simultaneous collisions.

## Polyhedral slice and value comparisons

The mean is zero exactly when the total output lengths of each sign
are $\pi$. The target slice is therefore piecewise linear in angular
and radial coordinates. If $y_i$ are its cyclic real angles and
$y_{2m+1}=y_1+2\pi$, the additional constraint is simply
$\sum_i(y_{2i}-y_{2i-1})=\pi$. Real critical values, modulo positive
scaling and translation, are obtained by successive signed additions
of the output gaps, because the integrals are those of the derivative.
Thus equal-value tests are ordinary diagonal walls in these partial
sum coordinates, also on collision faces.

For a finite presentation, cut all angular variables into closed
turns, order them weakly, and order radii separately. Use linear
equations for the finitely many lifts of the product constraint and
the alternating length constraint. Omit zero radii. The identifications
are permutations, turn translations and insertion or deletion of a
double on a face $r_j=1$. They preserve both constraints. Angular
comparison walls in the simultaneous list, with each inside angle
duplicated, are restrictions of $t_a-t_b\in2\pi\mathbb Z$ on the
fixed-sum hyperplane, the affine type $A_{2N-1}$ mirrors. Radial
order and value comparisons add their own linear walls. Inserting
a pair duplicates one coordinate and adds zero subgaps, so comparisons
of all real values on each smaller chart are restrictions of those
on the enlarged real list. Extra comparisons on insertion faces
may be incorporated by subdivision. Equivalently work on the finite
family of closed angular/radial order polytopes, identifying faces
first at unit radii by insertion and then by relabelling, subdividing
on shared faces before extending over larger polytopes by coning.
The open condition on radii is deletion of corresponding faces.
This presents a polyhedral model with affine comparisons. It does
not assert that a single convex polytope describes a nonmaximal chamber.

There is also a two-list form. Write $U=\sum_j u_j$ in target angles.
The phase and mean constraints say that $\sum_i y_{2i}+U$ and
$\sum_i y_{2i-1}+U$ are $0$ and $\pi$ modulo $2\pi$ in some order.
Hence the two parity lists, each augmented by all inside angles, have
products $+1$ and $-1$. The products label the lists canonically,
since cyclic shift exchanges parities. A double insertion contributes
one slot to each list. Each fixed-product unordered list of $N$ points
is an affine type $A_{N-1}$ alcove by ordering lifts in one turn with
prescribed exact sum, using cyclic shifts to adjust that sum.
The two lists must be interlaced on deleting the matched inside
entries, and the matched entries retain their pairing and radius data.

## Smooth topology and monodromy before the radial change

The global homeomorphism is unnecessary for smooth statements on a
fixed real multiplicity locus. Use the original inside roots and
the fixed-weight integrals directly. Their unordered multiset has
the smooth coordinates of a monic polynomial $B$ with those roots.
Locally these coefficients are analytic in the coefficients of
$D$, by taking contour integrals of powers of $z$ times the logarithmic
derivative of $z^ND$ around the inside roots and applying Newton's
identities. This works through inside root collisions. Separate
contours around each distinct unit node recover the node itself by
dividing its first power sum by its multiplicity. Conversely $R$ is
$|B(e^{it})|^2$ and the leading scale involves $|B(0)|$. Thus the
maps on fixed multiplicity loci are analytic in these coordinates.

For $\ell>0$ there is a real analytic parametrization by
$\mathbb D^*\times\mathbb D^{\ell-1}$, where $\mathbb D$ is the
open unit disk. Here is a direct Schur recursion. Write
$B^*(z)=z^\ell\overline{B(1/\bar z)}$, $a=B(0)$. Then
\[
 Q=(B-aB^*)/[z(1-|a|^2)],\qquad B=zQ+aQ^*.
\]
The degree for $Q^*$ is $\ell-1$. The polynomial $Q$ is monic with
all roots inside by Rouché on the unit circle, where $|B|=|B^*|$
and $|a|<1$. The same argument works for the converse formula.
Iterate, allowing zero constants at subsequent steps. The first
parameter $a=(-1)^\ell\prod w_j$ is nonzero. This avoids applying
a nonholomorphic radial diffeomorphism individually to unordered
roots, which need not be smooth at repeated roots.

Choose a lift $U$ of the argument of $(-1)^\ell a$, or $U=0$ when
$\ell=0$. For each unordered real configuration there is a unique
weakly increasing list of lifts spanning at most one turn with
$\sum x_i+2U=\pi$ exactly. A forward cyclic shift increases the sum
by $2\pi$. At a repeated endpoint the required number of copies at
each end is thereby fixed. Increasing $U$ by $2\pi$ moves the list
back by two slots, shifting the gap array by two. Hence the exact
simple chamber for $\ell>0$ is a mapping torus over the argument
circle, times the open radial and remaining Schur parameters. Its
fiber is the product of the open odd and even gap simplices of
total $\pi$ each. The two $m$-cycles permuting their coordinates
have positive combined orientation. Logarithms of each gap minus
their parity-class average logarithm turn the action into a linear
one on two zero-sum spaces. Any positive-determinant linear map
is connected to the identity through such maps, trivializing the
mapping torus smoothly by a path constant near both endpoints.
The result is $S^1\times\mathbb R^{2N-3}$. For $\ell=0$ there is
no monodromy, giving the open simplex product directly.

The same computation works with zero gaps retained. Let $I$ be
the positive slots, meeting both parities, and put $q=|I|$.
For $\ell=0$ each $I$ gives a separate open cell of dimension $q-2$.
For $\ell>0$ take one component per orbit of $I$ under two-slot shift.
If this orbit has size $d$, set $h=m/d$. Returning after $d$ turns
permutes $I$ by cycles of length $h$. Its determinant on gap
coordinates is $(-1)^{(h-1)q/h}$ since the two discarded parity
directions are fixed. The component is the total space of the real
bundle of rank $2\ell+q-3$ over a circle with that orientation sign.
For example with $m=4$, $I=\{1,2,3,5,6,7\}$ and $\ell>0$ the sign
is negative. If all values at distinct simple points must be
different, subdivide the two open simplices by the strict orders of
the signed partial sums. Each feasible order cuts out a nonempty
open convex cell. The two-slot shift acts freely on these orders
until a full $m$ turns, since distinct ranks exclude a nontrivial
rotation. Thus each orbit for $\ell>0$ gives an untwisted product
with the argument circle. A full-dimensional open bounded polytope
is smoothly Euclidean, for example by the gradient of the strictly
convex sum of negative logarithms of its facet distances. The Hessian
is positive definite since the normals span, and subtracting any
linear functional leaves a minimum in the interior, proving surjectivity.

## A spherical homotopy type for the boundaries

Write $C_m=\overline{G_{2m}}$. For $m<N$ both $C_m$ and
$\partial G_{2m}$ have homotopy type $S^{2m-1}$. The same holds
for any nonempty family of closures whose smallest index is $m$.
The whole discriminant retracts to the boundary of the maximal
product of simplices, hence has homotopy type $S^{2N-3}$.

In the angular model membership in $C_m$ means that the total
multiplicity of unit roots is at least $2m$ and the number of odd
unit multiplicities at most $2m$. Necessity follows by taking
subsequences of labelled roots and inserting arriving pairs.
Conversely these two inequalities allow exactly $2m$ real slots,
keeping one for every odd multiplicity and then as many pairs
as needed. Regard the other copies as pairs at radius one.
Move these radii below one and open the real gaps by convex
interpolation with the uniform gaps at fixed lifted sum. Both
constraints remain satisfied and the resulting simple configurations
converge to the specified one.

In every chart deform $r_j$ to $(1-t)r_j+t$ with **angles fixed**.
This is done in the target model. It respects all insertions, since
unit radii stay one. The deformation is continuous on the quotient,
for instance by using the finite compact pieces with $r_j\ge\delta$
locally. The homeomorphism used above preserves these radial bounds.
The deformation preserves all the closed conditions simultaneously
and keeps every existing multiple unit root. At $t=1$ the only
operation on multiplicities was adding pairs. In particular for
$m<N$ it sends $C_m$ into its boundary and fixes all its all-real
points. It also retracts the entire discriminant onto the all-real
multiple-root locus.

The all-real slice has a unique lifted sum $\pi$ convention as above.
Divide its gaps by $\pi$, obtaining coordinates $x_i$, $1\le i\le2N$,
in $\Delta^{N-1}\times\Delta^{N-1}$ with each parity sum one.
A node between consecutive *positive* gap slots $i,j$ has multiplicity
equal to their forward cyclic index distance. It is odd exactly when
the slot parity changes. Thus the common retract for a family of
closures with minimum $m$ is the subcomplex $K_m$ of faces having
at most $2m$ cyclic changes of parity in the support. Deletion of
a slot cannot increase this count. In particular $K_{N-1}$ is
exactly the boundary of the whole product.

Here is an elementary homotopy equivalence for $1\le m<N$.
At $t_i=2\pi i/(2N)$ take samples $p_i$ of a real trigonometric
polynomial $p$ of degree at most $m$ with zero constant. Put
\[
 Y_m=\{(p,a):\min_{i\ {\rm even}}p_i<a<\max_{i\ {\rm odd}}p_i\}.
\]
Both parity averages vanish by the sums of roots of unity. Equality
of the extrema in the definition would force all samples to vanish
and hence $p=0$ by the degree bound. Projection onto $p$ therefore
has image $\mathbb R^{2m}\setminus\{0\}$ and a continuous midpoint
section with a straight-line deformation onto it. In particular
$Y_m\simeq S^{2m-1}$.

A subset meeting both parities can be strictly separated by such
a pair, with $p_i>a$ on the odd slots and $p_i<a$ on the even,
exactly when it has at most $2m$ parity changes. Necessity follows
from the zeros of $p-a$ between opposite signs. For sufficiency
choose a point strictly between consecutive demanded samples at
every sign change. Multiply the corresponding real half-sine
factors, choosing an overall sign. This even number of factors
gives a periodic polynomial of degree at most $m$ with precisely
the required signs. Its constant part can be absorbed in $-a$.

Define $F:Y_m\to K_m$ by taking $(p_i-a)_+$ on odd slots and
$(a-p_i)_+$ on even, normalizing each parity sum to one. The
separation criterion proves membership. In the opposite direction
fix $0<\epsilon<1/N$. Near each $x\in K_m$ a separator of its
support separates all slots of nearby $x'$ with $x'_i\ge\epsilon$,
since such slots belong to the support of $x$. Take a finite
partition of unity and interpolate the chosen pairs to obtain
$G(x)$ separating all slots of weight at least $\epsilon$. Each
parity has such a slot. Thus $G$ maps into $Y_m$. Let $T(x)$
normalize the two parity sums of $(x_i-\epsilon)_+$. Its support
is contained in both the support of $x$ and that of $FG(x)$, so
the straight segments $x\to T(x)\to FG(x)$ remain in $K_m$.
Finally $(p,a)$ and $GF(p,a)$ strictly separate the same demanded
large slots of $F(p,a)$, so their straight segment lies in $Y_m$.
This proves the equivalence. The argument also works equivariantly
for shifts by two slots, by averaging $G$ over that finite cyclic
group, acting on polynomials by the corresponding argument shifts.

An alternative proof uses the open sets $x_i,x_j>0$ on $K_m$ and
$p_i>a>p_j$ on $Y_m$ for odd $i$, even $j$. The former intersections
contract to barycenters of the demanded faces, the latter are convex,
and the separation test identifies the nerves. Both spaces are metric,
so [Bauer–Kerber–Roll–Rolle, Theorem 5.9(1a),(2a),
pp. 32–33](https://arxiv.org/pdf/2203.03571#page=32) applies.
The explicit proof above does not require this theorem.

## Layers of the incidence filtration

Let $o$ be half the number of odd unit multiplicities and $s$ half
the total unit multiplicity. For $1\le r\le s\le N$ the locus
$(o,s)=(r,s)$, writing symmetric powers of order zero as a point, is
homeomorphic to
\[
 \mathbb R^{2r-2}\times\operatorname{Sym}^{s-r}(S^1)
       \times\operatorname{Sym}^{N-s}(\mathbb D^*).
\]
Select a single copy at every odd unit node. This is a unique
decomposition, including at a unit node supporting additional pairs.
It is continuous on the indicated locus, since loss of any selected
node by merger would decrease $o$, and arrival of an inside pair
would increase $s$. Equivalently extract convergent subsequences,
whose limits must realize the same decomposition. Treat the unit
pairs and inside pairs as weights in the fixed-weight inversion.
The open product of the two gap simplices for the selected nodes
has trivialized monodromy as above, now pulled back by the argument
of the product of all pairs. This proves the formula.

Its closure is $C_r\cap C_s$. For sufficiency at a point with at
least $2s$ real slots and at most $2r$ odd nodes, keep one real
copy at each odd node and enough extra pairs to make $2r$ selected
slots. Keep another $s-r$ pairs at radius one. Push all remaining
pairs slightly inside and separate the selected slots by the
balanced linear interpolation above. Other unit pairs, including
ones lying over selected angles, do not change the odd count.
The two closure inequalities already proved establish necessity.

A useful global pair follows on allowing the unselected pairs to
range continuously through radius one. Put $C_0=\varnothing$.
For $1\le r<N$ we have
\[
 (C_r\setminus C_{r-1},G_{2r})\cong
 (S^1\times\mathbb R^{2N-4}\times[0,\infty),\
  S^1\times\mathbb R^{2N-4}\times(0,\infty)).
\]
Indeed this is exactly the condition $o=r$ with $s$ unrestricted,
and the selected slots still vary continuously for the same reason.
The weight for the remaining $N-r$ pairs can be normalized to top
coefficient of modulus one. It varies over all nonnegative
trigonometric polynomials of that exact degree and normalization.
Factorization proves bijectivity since real zeros have even order
and all other roots are reciprocal pairs. Bounded coefficients give
compact root bounds, hence continuity of the inverse. As in the
lead's positive-weight coordinates, write $W=b+V$ with $V$ having
zero constant coefficient. The independent parameters are the top
phase, all lower nonconstant coefficients, and $b+\min V\ge0$.
Strict positivity of the last parameter is exactly $s=r$. This
proves the asserted homeomorphism, including the whole closure
and boundary at $r=1$.

Finally, fix $r<s<N$. The locus $o\le r$ with total real
multiplicity exactly $2s$ is a mapping torus times free Euclidean
coordinates by the positive-weight description with all real slots
selected. Its fiber is the previous $K_r$ using $2s$ slots. The
two-step equivariant homotopy equivalence above descends to the
mapping torus, since the homotopies are equivariant as well. The
sphere action is an ordinary rotation on each harmonic plane, so
the mapping torus has homotopy type $S^1\times S^{2r-1}$.

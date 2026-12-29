# [2001-5](../../../catalog/2001/2001-5.json) · Links at infinity

29 December 2026. **Supplementary candidate proof.** This continues the
[balanced root model](12-roots.md) for degree $N$, fixed highest term
and simple critical points with equal critical values allowed.
Write $C_r=\overline{G_{2r}}$. The first step needing external audit is
the gluing by number of positive heights, particularly the final
attachment when looking at a single closure.

## Statement

In the angular coordinates of that model use actual heights
$h=-\log r_{\rm inside}\ge0$ for conjugate pairs, one height per
pair. Normalize $\sum h=1$ to define the link $L_{r,s}$ in
$C_r\cap C_s$, $1\le r\le s<N$. A closed tail in this intersection
is $L_{r,s}\times[1,\infty)$ by dividing all heights by their sum
and separately retaining the sum. Bounded sums are compact since
the sum bounds all heights, the circles are compact, and the root
model is a proper presentation. All-real points have sum zero.

For $r<s$ the proposed homotopy type is
\[
 L_{r,s}\simeq S^{2r-1}\times S^{2(N-s)-1}.
\]
For $r=s$, put $d=N-r$. Then
\[
 L_{r,r}\simeq
 \begin{cases}
 S^1,& r=1\ \text{or}\ d=1,\\
 S^{2r-1}\vee S^{2d-1}\vee S^{2N-4},&r,d\ge2 .
 \end{cases}
\]
The same intersection formula applies to any family with distinct
minimum and maximum indices $r,s<N$ since incidence is an interval.
Any intersection involving $C_N$ is compact.

## Insertion of fixed double angles

Let $K_r(k)$ denote the all-real subcomplex on $2k$ slots with at
most $2r$ cyclic parity changes among the nonzero gaps, as in the
previous note. For $k>r$ this is homotopy equivalent to $S^{2r-1}$.
The equivalence can be realized by the normalized moment vector
\[
 M(x)=\sum_{i=1}^{2k} (-1)^{i+1}x_i
  (\cos t_i,\sin t_i,\ldots,\cos(rt_i),\sin(rt_i)),
 \qquad t_i=2\pi i/(2k)
\]
with odd and even coordinates each summing to one. Indeed a strict
separator $p-a$ of the positive support pairs positively with this
moment vector, since the constant term cancels. Thus $M\ne0$.
Composing its normalization with the map $F$ of the previous note
gives a map from $Y_r$ to the sphere homotopic to the normalized
coefficient vector of $p$ by the positive dot product. Both $F$
and the latter projection are homotopy equivalences, proving the
claim. The nonvanishing holds just as well for any cyclically ordered
distinct samples $t_i$ by the half-sine construction. Moving samples
in this cyclic order thus preserves the homotopy equivalence.

At fixed lifted sum the angular configurations have precisely these
gap coordinates, independently of the chosen sum. Inserting one
double at a fixed angle sends $K_r(k)$ to $K_r(k+1)$ with the
correspondingly shifted sum. This is a homotopy equivalence if $k>r$.
In fact slide the double from its chosen lift $u$ to the first
lifted node $x_1^{\rm ang}$, at the same time translating all slots
by $-t(x_1^{\rm ang}-u)/(k+1)$ at time $t$. The total sum stays
fixed. A pair changes no parity and preserves angular balance.
At the end the new gap vector is the original vector with two
consecutive zeros inserted, since the new list can start with
three copies of the old first node after translation and has the
required sum. The moment map on this inclusion just uses a different
cyclically ordered sample list for the old vector. Hence the
insertion induces a homotopy equivalence. Any change by whole turns
in the final sum only permutes slots cyclically, which is a
homeomorphism. Several fixed insertions follow by composition.

## The auxiliary sphere and its attachments

Write $B_j$ for unordered lists of at most $j$ positive heights
with angles, of total height one, erasing an entry whenever its
height tends to zero. Do not merge equal angles. There is a
homeomorphism $B_j\cong S^{2j-1}$. Indeed take the complex numbers
$h e^{iu}$ and pad by zeros to $j$ roots. This is precisely the
unit sum-of-moduli locus of $\operatorname{Sym}^j(\mathbb C)$.
Identify with monic coefficient space via unordered roots. Scaling
all roots by a positive factor scales the elementary coefficient
of order $i$ by its $i$th power. Thus every nonzero orbit crosses
both the coefficient unit sphere and the unit sum-of-moduli locus
once, continuously in both directions. This also identifies
$B_{j-1}$ inside $B_j$ with a coordinate equator by zero constant
term.

Let $E_j$ retain all $j$ angles, allowing zero heights, still
unordered and with sum of heights one. Let $A_j\subset E_j$ be the
subspace having a zero height. Thus for $j\ge2$
\[
 B_j=B_{j-1}\cup_{A_j} E_j
\]
by forgetting zero-height angles. These are pushouts by compactness
and the Hausdorff description just given. The pair $(E_j,A_j)$ is
a finite CW pair. For example triangulate the product of $j$ circles
and the closed height simplex equivariantly by barycentrically
subdividing the product of polygonal circle decompositions and
simplex faces. A stabilizer of a simplex in this subdivision fixes
it pointwise since the chain of face dimensions is strict.
The quotient has cells the simplex orbits and $A_j$ is a subcomplex.
Also $E_j\simeq S^1$: deform all heights to $1/j$ by linear
interpolation, leaving $\operatorname{Sym}^j(S^1)$. The argument
of the product has closed gap simplex fibers with cyclic monodromy,
as seen by ordering at fixed lifted sum, and contracts fiberwise to
the barycenter.

Fix $r$. Write $Z_j=L_{r,N-j}$ for $1\le j\le N-r$ and
$K=K_r(N)$. The natural map
\[
 F_j:Z_j\longrightarrow K\times B_j
\]
records the entire angular configuration with heights set to zero,
and the positive pairs with their heights and angles separately.
We show it is a homotopy equivalence whenever $N-j>r$.

Over $E_j$ take the bundle $P_j$ of the $2(N-j)$ remaining real
slots satisfying angular balance, at most $2r$ parity changes, and
the required phase after including the $j$ pair angles. Its fiber
is $K_r(N-j)$, using a local lift of the product argument of the
pairs. Put $Q_j=P_j|_{A_j}$. Then
\[
 Z_j= Z_{j-1}\cup_{Q_j}P_j
\]
for $j\ge2$, by inserting each pair of height zero as a real double.
This attachment is continuous, including simultaneous zeros, as
seen in the unordered root model. Equivalently, on each closed
part of the labelled boundary choose a vanishing label, insert
that one, and pass to the smaller link. The maps agree on overlaps.
On positive heights the remaining real slots and the $j$ pairs
are recovered uniquely. Compactness and the Hausdorff root topology
give the pushout. For $j=1$ just take $Z_1=P_1$.

The map from $P_j$ to $K\times E_j$ recording the filled angular
configuration and the original pair list is over $E_j$. Each fiber
map inserts the $j$ fixed doubles, hence is a homotopy equivalence
when $N-j>r$. Therefore this map, and its restriction over $A_j$,
are homotopy equivalences. In detail, over a closed characteristic
disk of a cell one can lift the phase and trivialize both bundles.
A map over that disk with fiberwise equivalences is an equivalence
by retracting to one fiber, and on the bounding sphere the same
follows by homotoping the family of fiber maps through the disk
to a constant family. Induct over cells by gluing. In particular
$Q_j\subset P_j$ is a cofibration: over each attached cell one uses
the pair of a disk and its boundary times the fiber, starting with
the preimage of $A_j$. For this and the following pushouts I use
[tom Dieck, Algebraic Topology, Propositions 5.3.2 and 5.3.3,
p. 112](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/diecktop.pdf#page=125):
a pushout with a cofibration leg computes the homotopy pushout,
and a map of such diagrams equivalent at the three inputs induces
an equivalence at the fourth. Applying this to the two displayed
attachments, with the first multiplied by $K$, proves the assertion
about $F_j$ inductively. This gives the case $r<s$.

## Last attachment

Now $d=N-r$. At $j=d$ the remaining fiber $K_r(r)$ is the entire
product of closed simplices and contractible. Thus $P_d\to E_d$
and $Q_d\to A_d$ are equivalences, by the same cell argument. For
$d=1$ the link is consequently homotopy equivalent to a circle.

Suppose $d,r\ge2$. Replace $Z_{d-1}$ by $K\times B_{d-1}$ using
$F_{d-1}$. In the attaching map from $Q_d$, the $K$ coordinate is
the restriction of a map on $P_d\simeq S^1$. This map is null
since $K\simeq S^{2r-1}$ is simply connected. Homotope that
coordinate to a constant $k_0$, leaving the $B_{d-1}$ coordinate
unchanged. This is permitted using the double mapping cylinder
model for the homotopy pushout. The attachment now factors through
$A_d$, so replacing $Q_d,P_d$ by $A_d,E_d$ gives
\[
 Z_d\simeq (K\times B_{d-1})\cup_{\{k_0\}\times B_{d-1}}B_d .
\]
On the right $B_{d-1}$ includes as an equator of $B_d$, a
nullhomotopic map. Since the other inclusion is a cofibration
(choose a vertex as $k_0$), this space is homotopy equivalent to
the wedge of $B_d$ and $(K\times B_{d-1})/(\{k_0\}\times B_{d-1})$.
Replacing $K$ by a based sphere of dimension $a=2r-1$ and taking
$b=2d-3$, the latter quotient is $S^a\vee S^{a+b}$ up to homotopy.
Indeed the product has cells of dimensions $0,a,b,a+b$. Collapsing
the indicated factor leaves the $a$-sphere and a top cell attached
by a nullhomotopic map since the projection to the $a$-sphere
extends over this cell. This proves the wedge formula.

Finally if $r=1$, use the already established homeomorphism
$C_1\cong S^1\times\mathbb R^{2N-4}\times[0,\infty)$.
Its Euclidean half-space tails retract to a circle since the link
of a closed half-space is a hemisphere, including the one-dimensional
case. These tails and the height tails are cofinal by properness.
Choose nested tails $U_0\supset V_0\supset U_1\supset V_1$
alternating the two descriptions. Both inclusions within the same
description are homotopy equivalences. Thus $U_1\hookrightarrow V_0$
has both a left and a right homotopy inverse and is an equivalence.
This gives the remaining circle case.

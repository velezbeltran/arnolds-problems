# 2002-8. Exact-total induction and a surviving angular variable

29 December 2026 UTC. Candidate obstruction supplementing [the manuscript](../paper.tex), §§6–8. The target is the distribution of normalized rows and transitivity on a sequence of exact totals for a prescribed order, pp. 144 and 626 [catalog record](../../../catalog/2002/2002-8.json). I retain the manuscript sampling. I find that induction changes the height vector of the slice, and for **even full reversals** even the exact coincidences of slices reached by forward right induction preserve the vector of consecutive pair sums up to permutation. Thus the angular constancy step from the full cone does not follow from that subsystem of identifications alone. This does not disprove a local limit law.

## Recurrences with the slicing covector retained

Label the two rows top and bottom. For an integral positive primitive height vector $w$ count positive integer lengths $a$ with $w^t a=n$. On the associated real simplex $S_w=\{x>0:w^t x=1\}$ use measure $\lambda_w$ given by Euclidean hyperplane measure divided by $\|w\|_2$. Mark each permutation by its number of cycles and by its decreasing list of the **weighted** cycle lengths divided by $n$. A cycle with visit vector $b$ has weighted length $w^t b$. This statistic agrees with the question at $w=\mathbf1$.

Fix an unbounded sequence of totals stabilizing each residue modulo every integer, extracting if needed. Denote the stabilized residues by $\rho_m$. Simultaneously for all labelled states $\pi$, positive primitive $w$, moduli $m$ and vectors $v\bmod m$, extract weak limits of the measures
\[
 n^{1-k}\sum_{\substack{w^ta=n,\ a>0\ \mathrm{integral}\\a\equiv v\bmod m}}
 \delta_{(a/n,\text{mark})}.
\]
Use the one-point compactification of the positive integers for cycle count and the coordinatewise topology on decreasing unit subpartitions for the marks. This is compact after including the simplex boundary. Countably many extractions suffice. The projection onto the lengths has density $m^{1-k}\mathbf1_{w^tv=\rho_m}$ relative to $\lambda_w$. Indeed $w$ extends to an integral unimodular row basis by the Euclidean algorithm; in those coordinates the slice fixes the first coordinate and the other $k-1$ form an ordinary grid of step $m/n$. The normalizing factor also follows by integrating over the first coordinate. Boundary faces of positive codimension have zero measure. Write $F_{\pi,w,v}$ for the limiting measure-valued density of marks with respect to $\lambda_w$ at fixed modulus.

For an inverse Rauzy path product $B$ from $\pi$ to $\pi'$ the exact relation on the entire terminal simplex is
\[
 F_{\pi,w,Bv}(Bx)=F_{\pi',B^tw,v}(x)\quad\text{a.e. on }S_{B^tw}.
\]
In a step with winner $i$ and loser $j$, $B=I+e_i e_j^t$. The time on the loser increases by $w_i$ because first return visits the deleted winner piece once. This holds for either row by inversion, and no cycle disappears. Displacement of the mass of inputs is exactly by the integral unimodular bijection, including residues. Ties lie in null hyperplanes. The relation follows by pushforward and restriction inside each open cone. These identities are compatible with the rational subgroup test in the manuscript: on the initial rank-at-least-four slice without isolated blocks, no rows disappear in the limit by the shortest-row bound, and membership of $1/d$ in the integer span of row sizes has the probability of $\Omega a=0\bmod d$.

The nearby-loop comparison from [the radial proof](../proofs/15-radial-comparison.md) cannot simply be repeated. If $B_u=I+uN$ is a repeated winner loop with $N\ge0$ nonzero, then
\[
 (B_{u+1}^tw-B_u^tw)^t a=w^tNa>0
\]
for all positive $a$. Thus the two sets of terminal lengths giving the prescribed total are disjoint, even if their two totals have ratio at most $1+1/u$. There is no common initial interval of radii to average. Congruence agreement of two slicing covectors does not change this issue.

## An invariant of paths ending at the same slice

Take $k=2g$ and the full reversal. For a labelled state define $\Omega$ by differences of bottom and top prefix matrices as in §4 of the manuscript. Under an inverse length step $B$ the next matrix is $B^t\Omega B$, by the crossed suffix calculation in [11-residues.md](11-residues.md). All these matrices are invertible since the initial one is. Set
\[
 \tau=-\Omega^{-1}w,\quad
 u_i=\sum_{p\text{ before }i\text{ on top}}\tau_p,\qquad
 v_i=\sum_{p\text{ before }i\text{ on bottom}}\tau_p,\qquad
 s=\sum_i\tau_i .
\]
Here $v$ denotes a list of prefix sums, unrelated to the earlier residue. Thus $w_i=u_i-v_i$. Initially $\tau=(1,-1,1,-1,\ldots,1,-1)$ and $s=0$. Along every path starting here, $u_i\ge0$, $v_i\le0$, and $\tau$ stays integral. In a top win with top last $A$ and bottom last $B_0$, only $\tau_A$ changes, to $\tau_A-\tau_{B_0}$. The new sum $s'=v_{B_0}\le0$ replaces $s$. All top prefixes before labels are unchanged, as are bottom ones except the moved $B_0$, whose new bottom prefix is $s'-w_A$. For a bottom win interchange the two rows and negate $\tau$.

On levels $(i,j)$ with $0\le j<w_i$ define a horizontal successor $\phi$ using $t_i=u_i+\tau_i$. For $j<t_i$ move to the next top label at the same level $j$. For $j\ge t_i$ move to the next bottom label $l$ at level $j-w_i+w_l$. The two endpoint exceptions use $A,B_0$ as above, and $J$ the top successor of $B_0$, $L$ the bottom successor of $A$.

* If $i=A$ and $j<s$, go to $(J,w_{B_0}+j)$.
* If $i=B_0$ and $j\ge w_{B_0}+s$, go to $(L,j-w_{B_0}-w_A+w_L)$.

These are the two possible overflows in joining integer-height rectangles. A direct verification follows, so no geometric suspension convention is needed. At the initial state the permutation pairs $(1,2),(3,4),\ldots,(k-1,k)$ on the unique levels. Interchanging top and bottom and negating $\tau$ conjugates the rules by reflecting the levels $j\mapsto w_i-1-j$, because the new threshold is $w_i-t_i$.

Consider a top win, abbreviating $B_0$ to $b$. The new $b$ is inserted after $A$ in the bottom row and its height becomes $w'_b=w_b+w_A$. The new permutation inserts the single level $(b,w_b+j)$ just after each old $(A,j)$, leaving every other old arrow intact except that the new level inherits the old successor of $(A,j)$. Here are the checks.

* From $A$ the new threshold is $s'\le0$ so its bottom move reaches $(b,w_b+j)$.
* Suppose first $A$ was not immediately before $b$ on the bottom. Its old bottom successor $L$ is the new bottom successor of $b$. The threshold at $b$ stays $w_b+s$. On the new upper levels $w_b+j$ the top move for $j<s$ reaches $(J,w_b+j)$, the old overflow from $A$. Otherwise the bottom move reaches $(L,j-w_A+w_L)$ as before from $A$. The old lower levels of $b$ retain their top moves, and any old bottom overflow now uses an ordinary bottom move to exactly the same level. The old bottom predecessor $p$ of $b$ becomes bottom last. Its old bottom moves to $(b,j-w_p+w_b)$ now use the bottom overflow formula with last label $p$ and new $L'=b$, giving the same target. All other moves are unchanged.
* If $A$ was immediately before $b$ then the bottom order is unchanged. The new bottom overflow from level $z\ge w_b+s$ of $b$ targets $(b,z-w_A)$ since $L'=b$. For $z<w_b$ this is the old bottom overflow, and for $z=w_b+j$ it is the old ordinary bottom move of $A$. Below the threshold the same top calculation applies.

Reflection gives the bottom case, with the new levels then inserted at the opposite end of the loser stack. Thus $\phi$ is always a permutation. Give each level of label $i$ horizontal length $x_i$. At each top step the two pieces on the subdivided arrow have lengths $x_A-x_b$ and $x_b$ and replace one piece of length $x_A$; all other pieces keep their lengths. The reflected description gives the same assertion in a bottom step. Hence the multiset of circumferences, one sum per cycle of $\phi$, is preserved.

In particular if two paths from the initial reversal have products $D,D'$ and end in the same labelled state with $D^t\mathbf1=(D')^t\mathbf1$, then for every positive column $x$ the sorted lists
\[
  \operatorname{sort}\big((Dx)_{2i-1}+(Dx)_{2i}\big)_{i=1}^g,\qquad
  \operatorname{sort}\big((D'x)_{2i-1}+(D'x)_{2i}\big)_{i=1}^g
\]
are identical. Indeed the terminal $\tau$ and level permutation are determined by the state and heights. This yields nonconstant bounded scalar solutions of the forward subsystem of the density equations for $g\ge2$, for instance the sum of squares of these circumferences on the unit slice, transported by the above level rule to every descendant. Consequently the direct analogue of the radial density proof cannot force constancy on that subsystem. A genuine limit law could still be constant. The extra solutions have not been shown to arise from the actual grid.

## Remaining issue

This argument covers right induction and direct comparisons of its descendants. It does not prove invariance under chains through arbitrary ancestors with positive heights, other transversals, or arbitrary refinements. In particular it does not rule out another argument proving uniqueness of the fixed-total limits. It identifies which variables are absent from a proposed proof by direct path coincidence.

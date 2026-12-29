# [2001-1](../../../catalog/2001/2001-1.json) · Binary octic obstruction

**Candidate theorem, 29 December 2026.** For binary forms $S_d$ and a real functional $L:S_8\to\mathbb R$, put $M(Q)(u,v)=L(Q^3uv)$ with $Q\in S_2$, $u,v\in S_1$. Then $\det M$ has at most **nine regular projective ovals**. By [09-octic](09-octic.md), a smooth complex projective quintic Hessian with ten real ovals therefore admits at most one projective derivative pair for its matrix. This rules out freely moving the infinity line in this family to obtain thirteen affine components on a smooth determinant. The singular extension follows below. The unique-pair case remains unresolved.

## Reduction to triples

Take generic $L$, working over the complex numbers for incidence dimensions. The quadrics $L(C^2S_2)=0$ in $\mathbb P(S_3)$ have finite intersection by dimension (three independent conditions on $L$ with three parameters for $C$), hence at most eight points. All solution cubics have simple roots by the same count on the repeated-root stratum. Distinct solutions with gcd of degree one or two impose six or five independent conditions by intersecting their spaces $C^2 S_2$ via the least common multiple, against five or four parameters respectively. Thus all roots are distinct. Use one affine chart containing them. For each solution
$$
 L(Cp)=\sum_{i=1}^3\lambda_i p(r_i),\qquad p\in S_5
$$
by evaluation at its roots, since $C S_2$ is annihilated. All weights are nonzero generically since they are independently arbitrary on each fixed-$C$ fiber by linear extension from $C S_5$.

The projective determinant is smooth. Rank zero imposes three conditions with two parameters for $Q$. Rank one with kernel $v$ and singular determinant requires $L(Q^3vS_1)=L(Q^2v^2S_2)=0$, four conditions against three parameters when $v\nmid Q$, three against two otherwise.

Singular points of the directional cubic $G_v(Q)=L(Q^3v^2)=0$ correspond exactly to $C=Qv$ as above. The quadratic term is proportional to $\sum_i\lambda_i v(r_i) T(r_i)^2$ on displacements $T\in S_2$, of rank two modulo the radical $Q$. The direction derivative cannot vanish by smoothness of the determinant. These give precisely the Morse critical points of [10-fibration](10-fibration.md). A real solution with one real root contributes one saddle by conjugacy. For three ordered real roots take $v(t)=t-r_i$ in turn. Alternating weights give three saddles, all other patterns one saddle and two extrema. Call the counts of these cubic types $c,a,b$ respectively.

## At most four alternating triples

Take a basis $f,g$ of quintics annihilating $S_3$ under $L$. Generically this space has dimension two with no basepoint and the linear multiples span the degree-six forms annihilating $S_2$, by open rank and resultant conditions witnessed by extraction of the middle coefficient with basis $x^5,y^5$. Write $C^2=l_C f+m_C g$, $U_C=(l_C,m_C)^t$. The linear map $U_C$ is invertible since otherwise $L((C^2/l) S_3)=0$ for some factor $l$ of $C$, four conditions against three parameters. Thus $(f,g)^t(r_i)=k_i J U_C(r_i)$ for $J(x,y)=(-y,x)$ and nonzero $k_i$. Evaluating $L(C f)=L(C g)=0$ gives $\sum_i \lambda_i k_i(1,r_i)=0$. For alternating triples all $k_i$ have the same sign, labeling two classes.

For same-class triples $C,D$, the quadratic $\det(U_C,U_D)$ has one strict sign at all roots of $C$ and the opposite strict sign at all roots of $D$, by evaluating $D^2,C^2$ there. In the restricted cyclic list of these two letters the three occurrences of each are consecutive. The quadratic has two simple roots separating the two runs.

Suppose three triples $C,D,E$ have one class. Put $A=\det(U_D,U_E)$, $B=\det(U_E,U_C)$, $K=\det(U_C,U_D)$. The identity
$$
 A C^2+B D^2+K E^2=0
$$
gives a map to the projective line of triples summing to zero, using the three terms as coordinates. The degree is at most eight. At each of the nine roots only its corresponding coordinate vanishes, to order at least two. This gives nine ramification units over three target values called $C,D,E$. Common factors would lower the degree without affecting these contributions.

The cyclic word of nine letters has three or four runs. Indeed if a letter has multiple runs then each other letter lies in just one intervening gap by pairwise separation, and each gap must be occupied. Thus the only four-run pattern is $C,D,C,E$ up to relabeling.

Each gap between successive roots of the same letter contributes another ramification point. Between consecutive $C$ roots neither $B$ nor $K$ vanishes, since both zeros of each are needed for separation. Apply Rolle to $AC^2/(BD^2)$ vanishing at the ends. Each zero of $A$ in the open gap adds another point by Rolle, and at an endpoint it adds ramification there. Likewise cyclically.

Three runs give $9+6=15$ units, impossible by Riemann–Hurwitz. Four give $9+5=14$, hence equality, degree eight and no cancellation. No separating quadratic can vanish at the nine roots or within a same-letter gap. Thus a root of $A$ lies in a transition gap, say from $D$ to $C$ after relabeling and reversal. That gap contains exactly one zero of $A$, one of $K$ and none of $B$, by the run pattern. The two are distinct by absence of cancellation. Thus the real target path starts at $D$, visits $C,E$ in some order and ends at $C$, with no other visits to these three values. Without further ramification its lifted angle is strictly monotone, which would cycle through the three letters and end back at $D$. This contradiction proves $a\le4$.

## Cost of the other split triples

Suppose there are $m\ge4$ ovals. For each nonalternating split $C=uvw$ label the two extrema $(uv,w),(uw,v)$ in spatial and directional coordinates. Their common spatial line $Q=uU$ has matrix the Hessian in $U$ of $F(U)=L(u^3 U^5)/20$. Generically $F$ and its Hessian determinant are squarefree even for these selected lines. Restricting $L$ to $u^3 S_5$ for fixed $C$ imposes only the conditions from its intersection $u C^2 S_1$ with $C^2 S_2$, since one extends by zero on $C^2 S_2$. Thus in the basis $v,w$ the two middle coefficients vanish and the others are free. The form $X^4Y+XY^4$ witnesses both squarefreeness conditions. The dimension count therefore excludes failures over all such triples.

At most one of the two extrema lies over an inner negative disk. Indeed a line meeting such a disk cuts both its oval and the containing oval twice each. By [10-affine](10-affine.md) four intersections exhaust the possible marks, leaving just one negative interval inside. Yet $v,w$ are a reversed pair of double spatial roots of directional leading cubics by $L(C^2 u S_1)=0$. With four marks they belong to opposite negative intervals by the last section of [10-affine](10-affine.md). There are no deeper nests by the line argument in [10-fibration](10-fibration.md).

Hence at least $b$ extrema occur over the exterior. The componentwise Euler count in [10-fibration](10-fibration.md) requires $2(m-1)+2b$ or more critical points, against $3a+3b+c$ available. This gives
$$
 2(m-1)\le 2a+(a+b+c)\le16 .
$$
Any selected regular ovals persist under small generic perturbation of $L$.

## Extension to singular octic determinants

**Further candidate theorem.** The same bound of nine holds counting all real projective components of the determinant, even singular ones. Consequently the binary octic family never gives thirteen affine components. Here we use the generic estimate above in the form
$$
                      m'\le 1+n'/2+a'                                      \tag{1}
$$
for a generic perturbation with $m'\ge4$ ovals, $n'$ real solution cubics and $a'$ alternating triples. If $m\ge10$ for the original determinant, [06-singular](06-singular.md) gives geometric irreducibility and
$$
 \sum\delta_P-\#\{\text{isolated real points}\}\le1.
$$
The identically zero case has one component. No point of multiplicity three is possible, by the genus cost. Any real singularity other than a solitary ordinary double point costs at least one in this inequality. So does each complex conjugate pair, in fact at least two. For the affine implication apply [06-singular](06-singular.md) on any admissible Hessian chart, including any infinity line $u S_1$. The derivative-pair argument of [09-octic](09-octic.md) extends as well, since exclusion of misaligned dependent pairs over the complex numbers only needs exclusion of multiplicity at least three.

### Classification at the limiting functional

We check that all solution cubics are isolated and classify the singularities contributing to the count.

For a solution $C$ with distinct factors, each vanishing weight at a root of $v$ says $L(Q^2v S_3)=0$, $C=Qv$. This is precisely a rank-one singularity at $Q$ with kernel $v$, unless $M(Q)=0$. The latter would have a derivative of rank at most one with image annihilating $v$, giving multiplicity at least three. Two vanishing weights are impossible. They would produce distinct singular points with degenerate determinant quadratic terms, since those quadratic terms are proportional to $N_v(T)=L(CvT^2)$ by [09-octic](09-octic.md). A single vanishing weight gives a nondegenerate quadratic term. Call such a point type A. If it is solitary the factors of $C$ are real, since a conjugate pair contributes an indefinite form. With no weight zero the solution is simple, by differentiating the three equations and using evaluation at the three roots.

At type A the solution has intersection multiplicity two. Continue the simple factor $v$ locally by using $(Q,v)$ as coordinates. For fixed varying direction solve the two affine stationarity equations for $G_v(Q)$ near the original point, using nondegeneracy of $N_v$. The remaining equation sets its stationary value to zero. With direction $v+t w$ this value starts with $t^2 M(Q)(w,w)$ since the first variation of the mixed entry vanishes there. The coefficient is nonzero for $w$ independent of $v$. For perturbations $L+\epsilon R$ the first-order constant term is $\epsilon R(Q^3v^2)$. Thus for generic $R$, the two nearby solutions over a real type A point are real for one sign of $\epsilon$ and nonreal for the other. For a solitary point the nonreal option is exactly the sign retaining a small oval, since the determinant changes to positive there. If the two solutions are real at a solitary point, neither is alternating, by persistence of the definite form $N_v$.

For $C=v^2 w$ with distinct factors put $c_i=L(v^i w^{8-i})$, so $c_4=c_5=c_6=0$. At $Q=vw$ the matrix has kernel containing $v$ and the determinant is singular. Here $c_3\ne0$, since otherwise $M(Q)=0$ and $L(Q^2 T U)$ on quadratics has rank at most one with image a rank-one matrix, impossible. Also $c_7\ne0$. Otherwise $v^2$ itself gives a second singular point with kernel containing $w$, while the determinant quadratic term at $vw$ is degenerate by the calculation below. At $v^2$ the second point cannot be a solitary ordinary node since its determinant quadratic term has negative sign in some directions and positive in others when $c_8\ne0$ (the form $L(v^2 w^2 T^2)$ has an indefinite block with off-diagonal entry $c_3$). If $c_8=0$, rank zero and the vanishing first differential there are impossible.

Call $vw$ type B. In displacements $T=xv^2+yw^2$ the quadratic determinant term is
$$
                  3 c_3 c_7 x^2-6 c_3^2 y^2 .
$$
Indeed the first mixed term is $3 c_3 y$ and the quadratic kernel entry is $3(c_7 x^2+c_3 y^2)$. This solution cubic is simple by the differential in [09-octic](09-octic.md). Under perturbation $L+\epsilon R$ its first variation in the coefficient of $w^3$ is $-R(v^5w^3)/(2c_3)$ from testing against $vw$. Thus the double root splits into two real roots exactly for the sign making the determinant positive at $vw$. At a solitary point this retains an oval, and the split triple is alternating because the two coalescing directions give saddles by $c_3c_7<0$. At an ordinary crossing they give extrema instead.

For $C=v^3$ we have $c_6=c_7=c_8=0$, hence $M(v^2)=0$. Here $c_5\ne0$ by exclusion of multiplicity three. The solution is simple by the antitriangular differential with antidiagonal $2c_5$. For generic perturbation it becomes nonsplit for either sign, since the coefficient of $w^3$ acquires a nonzero first variation by testing against $v^2$. This finishes the classification of solution cubics. By Bézout their multiplicities sum to eight.

Every rank-one singularity was included. Indeed if $v\nmid Q$, the conditions imply $L(Q^2v S_3)=0$, giving type A when $Q$ has distinct factors. The case $Q=s^2$ would force $c_4,\ldots,c_7$ to vanish in the basis with $s$ first and $v$ second, excluded by the double-root argument. If $v\mid Q$, we already have type B or rank zero.

At a real rank-zero point $Q$, the differential $T\mapsto 3L(Q^2T\,\cdot\,)$ has image in the plane annihilating $Q$. It fills this plane. Indeed in rank one the symmetric bilinear form $L(Q^2 T U)$ is a scalar times $\phi(T)\phi(U)$, and $\phi(st)^2=\phi(s^2)\phi(t^2)$ makes the image consist of singular matrices. This would again violate the multiplicity bound. For split $Q$ the plane has indefinite determinant. For definite $Q$ it has negative definite determinant, giving a solitary node retained by every generic perturbation. To check retention, the plane has a positive definite matrix as complementary direction. The first variation from $R$ is arbitrary by extension from $Q^3 S_2$. Cancel its in-plane part by a displacement of order $\epsilon$, leaving strictly positive determinant. Finally $Q=v^2$ has $c_5\ne0$ as above. If it is isolated, the surrounding determinant is negative by the differential. The kernel diagonal has first variation $\epsilon R(v^8)$, while the differential of the original matrix fills the plane of zero kernel diagonal. By a displacement of order $\epsilon$ cancel the mixed first-order entry and make the other diagonal equal to the kernel diagonal to first order. Again the determinant becomes positive inside. These retention arguments use only regularity of the perturbation and a separating boundary.

### Counting the limiting triples

Let $s$ count simple alternating triples with distinct real roots at the original functional. Let $h$ count solitary points of type B. We claim $s+h\le4$. Regard each of the latter also as an alternating triple with a repetition, since it becomes alternating on splitting. We give the details to avoid assuming simultaneous independent control of all splitting signs.

First suppose the middle pairing $L(S_4 S_4)$ is nonsingular. Then the pencil $f,g$ and degree-six span used above still exist. Indeed an annihilator of degree below four would yield one of degree four by multiplication. The dimension assertions follow by transposing the pairings. A common factor $l$ of degree one in the quintic pencil would give a kernel of dimension at least two in the map $S_4\to S_3^*$ defined by $L(l\,\cdot\,\cdot\,)$, forcing a quartic annihilator by transposition. Coprimality gives independence of the four linear multiples. For each of the $s+h$ triples the map $U_C$ is invertible. Otherwise $L((C^2/l)S_3)=0$ as above, contradicting nonzero weights or, for $C=v^2w$, one of $c_3,c_7\ne0$. The signs of the multipliers $k_i$ at the two distinct roots of a repeated triple agree, by taking a splitting perturbation of that point with continuously chosen pencil basis.

Same-class triples cannot share a root. If they did, $\det(U_C,U_D)$ would vanish at least twice there, by the identity
$$
                    C^2 U_D-D^2 U_C=\det(U_C,U_D)\,J(f,g)^t
$$
up to an overall sign. The quadratic is not identically zero, by invertibility and distinctness. It cannot have two common roots, and a single common root leaves a nonshared root of each triple, requiring opposite strict signs there. Thus the previous separation argument works at all their roots.

If the middle pairing is singular, take a real quartic annihilator $R_4$. It must have four distinct complex roots. If there are at most two distinct factors choose $Q$ of degree two with $R_4\mid Q^3$. For a triple and simple factor or two double factors this gives $M(Q)=0$ with differential of rank at most one, since $R_4$ divides $Q^2$ times a single linear factor. For a fourth power the determinant vanishes along a whole line by rank at most one of $M$ on quadratics containing that factor. With three distinct factors the cubic $C$ which is their product solves the three quadrics, with at least two weights zero by divisibility, impossible. For four distinct roots $z_i$ the functional is evaluation there with weights $d_i$. None vanish, since an annihilating cubic multiplied by a suitable linear factor would give a quartic annihilator with repetitions.

Take an affine chart avoiding these roots too. The equations give $d_i C(z_i)^2=\alpha_C/R_4'(z_i)$ with $\alpha_C\ne0$, real for real cubics, by interpolation. For distinct roots of $C$, partial fractions of $p/(C R_4)$ give
$$
                \lambda_i=-\alpha_C/(C'(r_i)R_4(r_i)).
$$
Thus label the alternating triples by the common sign of $R_4(r_i)/\alpha_C$. This still works for a repeated triple of type B by splitting it slightly and varying the four $d_i$ by the displayed equation with fixed $\alpha_C$. Both coalescing directions still have indefinite quadratic terms, so all weights alternate. For two same-class triples take the separating quadratic
$$
          \frac{C^2/\alpha_C-D^2/\alpha_D}{R_4}.
$$
It has opposite strict signs on their nonshared roots. A shared root would again give a double zero, impossible as before. The cyclic sum of these three pairwise quadratics times the remaining normalized squares is zero, giving exactly the same map argument.

In both cases the run proof still applies to the cyclic word with coincident copies of the same letter. A gap of zero length inside a repeated letter is paid for by extra ramification there, since a repeated root gives order at least four instead of two separate double roots. In detail a block of $d$ coincident copies contributes at least $2d-1=d+(d-1)$ units, with an extra unit if its own coefficient vanishes. The transition gaps are unchanged. This proves $s+h\le4$.

### Comparing both signs

Let $r$ count solitary type A points, so $2r+h\le8$. In either generic perturbation at most $r+h\le6$ components are lost. Indeed every nonisolated component persists by a smooth real point in an isolating neighborhood, and we checked retention for isolated rank-zero points. Thus $m'\ge4$ and (1) applies.

For each sign let $r_+,h_+$ denote the numbers of retained solitary points of types A and B for that sign. Let $d$ count **non**solitary type A points, so $d\le1$, and let $d_+$ count how many have two real nearby solutions for this sign. We have
$$
 m'\ge m-r-h+r_++h_+,\quad
 n'\le 8-2r_+-2(d-d_+),\quad
 a'\le s+h_++2d_+ .
$$
The last count uses the full classification, including that a simple triple-root solution becomes nonsplit. The three counts with subscript $+$ for opposite signs sum respectively to $r,h,d$. Substitution in (1) and averaging the two upper bounds on $m$ gives
$$
                 m\le5+s+h+d/2\le9.5,
$$
contradicting $m\ge10$. This proves the proposed extension.

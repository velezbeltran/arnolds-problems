# Uniqueness of the derivative pair for ten solitary points

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate obstruction, 29 December 2026.** Suppose a real symmetric matrix $M$ of ternary cubics has irreducible projective determinant sextic with exactly ten real points, all ordinary solitary nodes, and no other real locus. For this fixed matrix, the derivative system
$$
 \partial_a M_{11}+\partial_b M_{12}=0,\qquad
 \partial_a M_{12}+\partial_b M_{22}=0
$$
has nullity at most one. Equivalently the six columns in [08-robinson](08-robinson.md) have rank at least five. In particular each congruence class determines at most one possible line at infinity for an affine Hessian realization. There are finitely many such classes for a fixed sextic by the matching argument. The rank-five possibility remains open, as do arbitrary smooth ten-oval examples.

The proof uses the three quadrics below. In the special binary-octic representation arising from a two-dimensional derivative kernel, they imply that there are at most eight ordinary solitary **rank-one** nodes even without requiring that these exhaust the real locus. A separate winding argument rules out a shortage of rank-one nodes in the stated setting. Reviewer 08 checked the key differential test and suggested the short collision argument below.

## The binary-octic representation

Throughout, $S_d$ denotes binary forms of degree $d$, with $V=S_1$ and basis $s,t$. Regard $M$ as a bilinear form on $V$ depending cubically on a point of a three-space $E$. A nonzero derivative pair necessarily has independent entries even over the complex numbers. Otherwise both cubics in some nonzero constant combination of the columns would have derivative zero in the same direction. In coordinates centered at this projective point those cubics vanish to order at least three. Completing the combination to a basis shows the determinant has multiplicity at least three, impossible since the ten ordinary nodes exhaust the genus budget.

Suppose there is a real two-space $W$ of derivative pairs. Define $V\otimes W\to E$ by $s\otimes(a,b)\mapsto -b$, $t\otimes(a,b)\mapsto a$. The complexified kernel contains no nonzero decomposable tensor. Every two-space of two-by-two matrices over the complex numbers contains a nonzero singular member, by the homogeneous quadratic determinant. Thus the map is onto with one-dimensional kernel spanned by a real invertible tensor. Choose a basis of $W$ identifying it with $V$ so this kernel is spanned by $s\otimes t-t\otimes s$. In the resulting coordinates $E=S_2$, the derivative pairs are $(tw,-sw)$ for $w\in V$.

Polarize the cubic entries of $M$ in their three $S_2$ slots. Each slot is symmetric in its two linear factors. The derivative equations now exchange a linear factor from one such slot with a matrix argument, since $\partial_{tw} M(s,u)=\partial_{sw}M(t,u)$ for all $u,w$. By bilinearity, polarization and the existing symmetries, all eight linear factors are interchangeable. There is therefore a real functional $L:S_8\to\mathbb R$ with
$$
 M(Q)(u,w)=L(Q^3uw).
$$
In particular restricting to $Q=lU$ for fixed $l\in V$ gives the binary Hessian in $U$ of $G_l(U)=L(l^3 U^5)/20$.

## Counting rank-one nodes by three quadrics

Take a real rank-one solitary node $[Q]$ with kernel $[v]$. The kernel and singularity conditions are
$$
 L(Q^3 v U)=0\quad(U\in S_1),\qquad
 L(Q^2v^2 T)=0\quad(T\in S_2).
$$
Thus $[C]=[Qv]\in\mathbb P(S_3)$ belongs to the intersection of three quadrics
$$
 L(C^2 T)=0\qquad(T\in S_2).
$$
We show the corresponding points are isolated over the complex numbers and distinct. The argument in this section only requires the sextic to be reduced with isolated singularities.

**Case A, $v\nmid Q$.** Since $Q S_1+v S_2=S_3$, one has $L(Q^2 v S_3)=0$. Thus the entire derivative of $M$ takes values annihilating $v$. Use any basis beginning with $v$, and call the nonzero complementary diagonal entry $m$. The quadratic part of the determinant on displacements $T$ equals
$$
 3m L(Qv^2 T^2).
$$
Consequently $N(T,U)=L(Qv^2 TU)$ has kernel exactly $\mathbb R Q$ and is definite modulo this kernel. The quadratic $Q$ must be indefinite. If it were a square $s^2$, then $N(st,st)=N(s^2,t^2)=0$. If it were $s^2+t^2$, then $N(st,st)=-N(s^2,s^2)$, likewise impossible. Thus $C$ has three distinct real factors.

Locally even over the complex numbers we can factor nearby cubics uniquely as $Qv$ with the selected simple factor continued, using fixed projective charts. Varying $Q$ alone, the differential of the three equations is $2N(\delta Q,\cdot)$ and has rank two. Therefore two independent components solve for $Q$ analytically in the single parameter $v$. If the intersection were not isolated, the third component would vanish identically on this graph by the one-variable identity theorem. Differentiate the identity $L(Q^3 v^2)=0$ along the graph. Its term $3L(Q^2 v^2 Q')$ vanishes by the three equations. Hence $L(Q^3 v v')=0$ as well. The vectors $v,v'$ span $S_1$, so $M(Q)v=0$ throughout. The rank remains one nearby, and the three equations make all these points singular on the determinant curve. The point $[Q]$ cannot be constant since its kernel line varies. This contradicts isolated singularities. In fact this isolated intersection has multiplicity at least two, since the original differential vanishes upon taking $T=Q$ by $L(Q^2 v S_3)=0$.

**Case B, $Q=vw$.** The possibility $Q=v^2$ is excluded since $L(v^6 T)=0$ would give rank zero. Put $c_i=L(v^i w^{8-i})$. Then $c_4=c_5=c_6=0$ by the three quadrics, and $c_3\ne0$ by rank one. In displacement $T=v^2$, the quadratic part of the determinant is $3c_3 c_7$ in this basis, since the first variation of the mixed entry is $3c_5=0$. Thus $c_7\ne0$. The differential $2L(C\,\delta C\, T)$ has rank three. Indeed its half matrix in the monomial bases, with rows indexed by increasing $v$ exponent in $\delta C$, is
$$
 \begin{pmatrix}
 c_2&c_3&0\\ c_3&0&0\\ 0&0&0\\ 0&0&c_7
 \end{pmatrix}.
$$
This is a simple isolated point.

Case B gives a cubic with a unique double factor, which recovers the node. In case A take $Q=st$, $v=s-t$ after rescaling the factors, and put $c_i=L(s^i t^{8-i})$. The vanishing of $L(Q^2 v S_3)$ gives $c_2=\cdots=c_6$. Also $c_2-c_1\ne0$ from $N(t^2,t^2)\ne0$. Taking $s$ as the other possible kernel factor would require $M(t(s-t))(s,t)=c_4-3c_3+3c_2-c_1=0$, impossible. The choice $t$ is excluded by symmetry.

If there are $a$ nodes of case A and $b$ of case B, then
$$
                         2a+b\le8 .
$$
Indeed the isolated intersection multiplicities of three quadrics in projective three-space sum to at most eight. Even when there are other components, perturb the three quadrics generically. Locally at the indicated intersections two equations have full rank two, so the number of zeros counted with multiplicity in disjoint small neighborhoods persists by one-variable Rouché after solving those two equations. A generic triple has eight intersections by Bézout. This use of isolated multiplicities does not assume a finite entire base locus.

## Closing the rank-zero alternative

With finite real locus the determinant is strictly negative off the nodes. It cannot be positive there because the trace of the odd cubic matrix changes sign along a path to the antipode on the sphere avoiding the finitely many lifted nodes. At any rank-zero node $Q$ the quadratic part is $\det dM_Q(T)$, definite negative modulo $Q$. If $Q=lw$ with real factors, take $T=lU$ independent of $Q$. Then $dM_Q(T)(w,\cdot)=3L(Q^3 U\,\cdot)=0$, impossible. Thus all real rank-zero quadratics are definite. The argument in cases A and B also shows that every rank-one node is an indefinite quadratic.

For generic real $l$, the projective line $Q=lU$ misses all nodes. Its complement has a Hessian realization, since the two affine coordinate directions $ls,lt$ satisfy the curl equations. Its leading quintic is $G_l$ above. By the [winding argument of 08-nodes](08-nodes.md) the number $k$ of rank-zero points is exactly the number of distinct real projective roots of $G_l$ minus two. Its Hessian is strictly negative off zero, so all real roots are simple. Hence $k=1$ or $3$. The case $k=1$ requires nine rank-one nodes, impossible by the quadrics.

If $k=3$, the quintic $G_l$ splits into real factors for every generic real $l$, hence for all real $l\ne0$ by compactness of projective factor space. It cannot vanish identically or be a fifth power since its Hessian would vanish on the entire line. For a split binary quintic other than a fifth power, its Hessian determinant is strictly negative at any direction where the quintic is nonzero. Indeed normalize that direction to $(1,0)$ and write the form as $c\prod_{i=1}^5(x+\lambda_i y)$. There the determinant is $4c^2((\sum\lambda_i)^2-5\sum\lambda_i^2)<0$.

Now any rank-one node factors as $Q=lU$ with distinct real factors. Choose the order so $U$ is not the kernel vector. Then $G_l(U)=M(Q)(U,U)/20\ne0$, while the Hessian determinant there vanishes, a contradiction. This excludes the remaining alternative and proves uniqueness for the fixed representation. Congruence right-multiplies the matrix of derivative directions by an invertible change of basis, preserving the resulting line at infinity.

# Tangent dimension of the ten-node determinant locus · 2026-12-29

[2001-1](../../../catalog/2001/2001-1.json) · **Candidate restriction.** In the projective family of irreducible complex plane sextics with ten ordinary nodes, the locus admitting *any* symmetric two-by-two matrix of ternary cubics as a determinantal representation has dimension at most 16. More precisely, through any representation with fixed rank-zero sites among the labeled nodes the map to the nodal stratum has constant projective rank 16. The stratum itself has dimension 17. Thus allowing the three entries to be independent already misses a general ten-node configuration. The same dimension restriction holds over the reals on the stratum of ten solitary points. This does not yet show that the smaller Hessian locus is empty. I use the [matching construction](08-robinson.md) and give the tangent argument separately.

## Independent node constraints

Fix a representing matrix $M$ with $F=\det M$, and let $X_i$ be the ten nodes. Work with affine coordinates on the plane in separate neighborhoods of the nodes. List the $k$ nodes where $M$ has rank zero and the remaining $10-k$ where it has rank one. Let $\mathcal S$ be the three-dimensional space of symmetric matrices with the determinant polar form
$$
 [M,N]=M_{11}N_{22}+M_{22}N_{11}-2M_{12}N_{12}.
$$
Any symmetric cubic perturbation $D$ can take arbitrary values in $\mathcal S$ independently at the ten points. A cubic vanishing at the ten nodes would have intersection multiplicity at least twenty against the irreducible sextic, contradicting Bézout. Thus evaluation is an isomorphism by dimension.

At a rank-one node the critical point of the determinant persists by nondegeneracy and its value has differential $[M(X_i),D(X_i)]$. This is one independent condition for that moving node to stay singular. The nonzero matrix entry there persists. At a rank-zero node the spatial derivative $dM$ maps injectively into $\mathcal S$ with nondegenerate image plane $L_i$, since the determinant restricts on that plane to the quadratic part of $F$ at the node. Two independent image coordinates therefore locate a unique nearby candidate rank-zero point. Vanishing of the remaining coordinate imposes one condition, with linearization
$$
 D(X_i)\in L_i .
$$
The determinant there is automatically singular. Nondegenerate quadratic parts persist. By independent evaluations the ten conditions cut out a smooth local manifold of dimension $30-10=20$. It consists of the matrices retaining the specified types of the ten nodes. No other singularity can occur nearby by projective compactness and the implicit function theorem at the original critical points. Irreducibility is open since the projective multiplication maps have compact images.

For unrestricted sextic variations the corresponding ten independent critical-value conditions follow from the squares of the fundamental interpolation cubics. This gives dimension $28-10-1=17$ projectively.

## Infinitesimal rigidity of a representation

Suppose $D$ is tangent to the matrix manifold and $[M,D]$ vanishes identically. At each rank-zero point the spatial differential of this last identity gives $D(X_i)\in L_i^\perp$. Together with the moving-site constraint this gives $D(X_i)=0$, because $L_i$ is nondegenerate. This is where fixing the rank-zero type matters. Without it the kernel of the determinant differential can be larger.

Use the degree-six parametrization $P$ of the normalization, with the same labels, preimages and scalar factors as in [08-robinson](08-robinson.md). Put $g$ equal to the binary product of the two simple factors above every rank-zero node. Then
$$
 M(P)=g\begin{pmatrix}U^2&UV\\ UV&V^2\end{pmatrix},
 \qquad
 D(P)=g\begin{pmatrix}A&B\\B&C\end{pmatrix}.
$$
Here $U,V$ are coprime binary forms of degree $9-k$. The factor in the second matrix follows from the just-proved zero values. The identity $V^2 A-2UVB+U^2 C=0$ forces
$$
 A=2Uu,\qquad B=uV+Uv,\qquad C=2Vv
$$
for binary forms $u,v$ of degree $9-k$, by coprimality. At each remaining node, $(U,V)$ agrees at its two preimages up to a nonzero multiplier $d_i$, and the entries $A,B,C$ agree up to $d_i^2$ because they are evaluated from the same cubics with the same factor $g$ removed. The linear map $b\mapsto a b^t+b a^t$ is injective for a nonzero two-vector $a$. Thus $(u,v)$ satisfies **the original signs**, not just the squared equations. The corresponding matching space has dimension exactly two, by the three-section adjugate argument of 08-robinson. Consequently $u,v$ are constant linear combinations of $U,V$. Pullback of cubics is injective, so
$$
 D=T^t M+MT
$$
for a constant matrix $T$. Its trace is zero by the determinant identity. Conversely all these variations occur by congruence. The three entries of $M$ are independent, since a quadratic relation with constant coefficients between $U,V$ of the form $aU^2+bUV+cV^2=0$ contradicts their nonconstant ratio. Hence the map from traceless $T$ is injective and the differential kernel has dimension three.

The affine determinant map on this manifold has rank $20-3=17$. Scaling the matrix changes the nonzero determinant radially. Its projectivized image therefore has local rank 16. The rank is constant on each fixed-type chart. This proves the asserted dimension bound, including over the reals since the kernels complexify. More explicitly the incidence of labeled distinct nodes and matrices of the specified ranks is locally algebraic with finitely many types. The dimension bound may be interpreted analytically by the constant-rank theorem and countably many charts, or algebraically by the generic rank on each irreducible piece in characteristic zero. In particular these images have measure zero in the corresponding smooth 17-dimensional stratum. A smooth stratum of real solitary sextics is nonempty by the Robinson example. The nodes remain ordinary solitary and there are no further real points locally there by compactness and definiteness.

## A test in the vanishing ideal

The tangent argument gives an explicit linear obstruction without constructing the normalization once a matrix is supplied. The space of sextics vanishing at all ten nodes has affine dimension 18. Inside it, the image of
$$
 D\longmapsto [M,D],\qquad
 [M(X_i),D(X_i)]=0\text{ at rank one},\quad
 D(X_i)\in L_i\text{ at rank zero}
$$
has codimension exactly one. Hence a unique additional functional modulo the ten site evaluations vanishes on the allowed variations. All matrices in a given congruence class yield the same hyperplane. For a fixed sextic there are only finitely many such classes by the finite matching-sign choices and the exact dimension of a realizing section space. This yields finitely many explicit tests for paths of fixed type. It does not assert that a sequence with changing sites must always lie on a chosen local branch.

For comparison, if a rank-deficient derivative system of 08-robinson occurs on such a cubic matrix, any nonzero solution $(a,b)$ automatically has linearly independent vectors. Otherwise write $a=\alpha u,b=\beta u$ for a nonzero $u$. Both cubics of $M(\alpha,\beta)^t$ have zero derivative along $u$, hence vanish to order at least three at $[u]$. Completing this vector to a basis gives determinant multiplicity at least three, impossible. Thus a rank drop is sufficient as well as necessary over the chosen field. Use $-b,a$ as the first two coordinate directions, complete to three homogeneous coordinates and dehomogenize. The equations are precisely the two curl identities for the rows of the matrix. Integrating polynomials twice gives a potential of degree at most five, necessarily five by irreducibility of the projective sextic. The remaining issue is whether this rank drop occurs at a ten-solitary-point representation over the reals.

## Sharp dimension for symmetric cubics via three secants

The bound 16 for symmetric matrices is attained even near Robinson. Here is a construction independent of the matching enumeration. Take any three of the nodes as the desired rank-one sites, the other seven as rank-zero. Map the normalization line to its plane conic by the complete quadratic system. Then a representation of this type exists over $\mathbb C$ **exactly when the three joining lines of the chosen preimage pairs concur**.

Necessity follows from the matching space. In dimension three the three nonzero equations for quadratic sections must be proportional if the kernel contains two independent sections. Their common projective class is a point lying on each of the three lines through the paired evaluations. Conversely let $O$ be that point. It is off the conic since all six points are distinct. Take $U,V$ a basis of the two sections vanishing on $O$ as linear forms on the plane of the conic. These sections have no common zero on the normalization, and the three pairs map under $(U:V)$ to three distinct points, because a line meets the conic in at most two points. Define $d_i$ by the common ratio of evaluations at the two members of each pair. For $\psi$ the product of the six factors, Lagrange interpolation gives
$$
 \sum_i s(u_i)^2\left(\frac1{\psi'(u_i)}+\frac{d_i^2}{\psi'(v_i)}\right)=0
$$
for every linear combination $s$ of $U,V$. The three squares of the three distinct projective linear forms in the combination coefficients are independent by the Vandermonde determinant. Thus the ratios are exactly allowable signs in the matching problem. All three products multiplied by $g$ descend to cubics.

Their determinant is a multiple of the sextic. It cannot vanish identically. Otherwise three independent cubics making a symmetric rank-one matrix everywhere are $h(x,y)^t(x,y)$ for a linear factor $h$ and two independent linear forms $x,y$, by unique factorization and homogeneity. Their common zeros lie on a line and at most one other point. A line contains at most three of the nodes by Bézout, contradicting the seven common zeros. Thus the representation exists.

For the Robinson parametrization the three chord equations have the node vectors as normals. Select $(1,1,1),(1,1,-1),(1,1,0)$. The three normals are collinear projectively, giving concurrency. This also yields a **real** representation. Use the real plane conic $a^2+b^2+c^2=0$ and take real linear forms through its real concurrency point. Take the product of the other seven real chord forms for $g$. Restriction to the parametrizing projective line gives the same construction up to scalar and basis, and the three descended cubic entries are real by uniqueness of interpolation and conjugation. The resulting rank-zero sites and determinant ordinary nodes are real, so the rank-16 local image exists in the real stratum too. By [08-robinson](08-robinson.md) no projective change makes this matrix or another representation of Robinson into a Hessian. Thus the distinction between the symmetric determinantal condition and integrability is substantive even in the real ten-solitary-point setting.

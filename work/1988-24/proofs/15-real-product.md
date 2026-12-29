# [1988-24](../../../catalog/1988/1988-24.json) · Products of real triples

**29 December 2026. Candidate proof.** For real symmetric matrices a single triple with any number of additional double clusters has exact local length five. With at least two triples the local length is at least six. This does not determine the minimum for several triples. I use the reduction of the [draft](../paper.tex) to a product of homogeneous discriminants, with the real size-three discriminant denoted by $D$.

## The rank-five family

Let $H_k$ denote the degree-$k$ real harmonic polynomials on $\mathbb R^3$ with squared monomial norms $\alpha!$ and distinct monomials orthogonal. For a traceless symmetric $3\times3$ matrix $A$ put $f_A(x)=\det(x,Ax,A^2x)\in H_3$. In orthogonal eigenframe coordinates this is $\pm\sqrt{D(A)}\,x_1x_2x_3$, and the norm is orthogonally invariant. Thus
$$
 \|\partial_v f_A\|^2=|v|^2 D(A),\qquad \partial_v f_A\in H_2.
$$
This is the derivative observation of [slot 12](../attempts/12-arrow.md). Taking $v$ to be the complex product of all double-block vectors embedded in a real two-plane proves the upper bound of five for one triple. The lower bound follows by fixing the doubles to unit vectors and applying [Domokos, Theorem 7.3](https://arxiv.org/pdf/1003.0475#page=13).

I will also need the following rigidity of equality. The coordinates of $f_A$ span the cubics vanishing at nonsimple $A$ by irreducibility of $H_3$ and [Domokos, Proposition 7.1](https://arxiv.org/pdf/1003.0475#page=12). The Gram forms on $H_3$ whose value on $f_A$ is $D(A)$ form an affine space of dimension five by Proposition 7.2 there. A full parametrization is
$$
 Q_M(f)=\sum_{ij} M_{ij}\langle\partial_i f,\partial_j f\rangle,\qquad M=M^t,\quad\operatorname{tr} M=1.
$$
The norm identity proves inclusion. To see injectivity diagonalize a difference by an orthogonal basis change, writing the diagonal entries $x,y,z$. Evaluate on
$$
 f=X(aX^2+bY^2+cZ^2),\qquad 3a+b+c=0.
$$
This gives $4[(x+y)b^2+xbc+(x+z)c^2]$, which detects every nonzero diagonal difference.

In an eigenbasis of $M$, this block and its two cyclic permutations together with the line $XYZ$ are orthogonal for $Q_M$ by parity. The line has value one. No two-dimensional block is identically zero. Thus rank at most five requires at least two singular blocks. Their determinants divided by sixteen are
$$
 d_x=(x+y)(x+z)-x^2/4=x+yz-x^2/4
$$
and cyclic permutations. If $d_x=d_y=0$, their difference gives $3(x^2-y^2)/4=0$. For $x=-y$ one has $z=1$ and $d_x=-x^2/4$. For $x=y$ one has $d_x=2x-9x^2/4$ and $x=8/9$ gives $d_z<0$. Hence a positive semidefinite rank-five Gram form forces $M=vv^t$ for a unit vector $v$, determined up to sign. Every rank-five factor is therefore the derivative $\partial_v$ followed by an isometry of $H_2$ onto $\mathbb R^5$.

## Two triples

A length-five representation of $D(A)D(B)$ restricts to traceless blocks. The summands are cubic in each by comparing both least and greatest degree in each block. For fixed eigenlines of $B$, each summand in the eigenvalues is an alternating Vandermonde times a cubic in $A$, by divisibility by each difference and degree. Thus over the flags of three orthogonal real lines in the second block, quotienting by the interchange of just the first two lines, they give Gram factors $L:H_3\to\mathbb R^5$ changing sign under this interchange. They vary continuously, as is seen by using any fixed three distinct eigenvalues on ordered flags and dividing by their signed Vandermonde.

The rank-five classification gives a continuous map from this quotient to $\mathbb RP^2$ by $[v]$ since $M$ depends affinely on $Q_M=L^*L$. For a local choice of $L$ and of unit $v$, write $L=U\partial_v$. The isometry $U$ is continuous by surjectivity of the derivative, for instance using its continuous right inverse $\partial_v^*(\partial_v\partial_v^*)^{-1}$. Replacing either $v$ or $L$ by its negative changes $\det U$ by a sign. Consequently $(\det U)v$ is a well-defined unit vector on ordered flags, reversing sign under the interchange. The sign line on the quotient therefore embeds in the trivial three-plane.

But this quotient is the real projectivization of the traceless symmetric operators on the complement of the third line over $\mathbb RP^2$. Its sign line is the tautological line. If $x$ generates the base cohomology in degree one, the rank-two operator bundle has total class $1+x$ by splitting into lines as in the draft. Hence the tautological class $t$ satisfies $t^2=xt$ and $t^3=x^2t\ne0$. A line in a trivial three-plane has zero cubed class. This contradiction also applies with extra clusters by specializing them to simple fixed spectra.

**Shorter alternative suggested by slot 14.** The sign-changing surjections already give a bundle quotient of the trivial seven-plane onto five copies of the sign line. Its kernel has rank two but has third class $\binom73t^3=t^3\ne0$ by the Whitney product formula. This bypasses rank-five classification. The bound of six extends to any two real clusters of sizes at least three by restricting to triple subblocks with all further eigenvalues fixed and taking leading terms. The exact length five for one triple plus doubles also extends to one quadruple plus doubles by the [Hodge reduction of slot 13](../attempts/13-four.md).

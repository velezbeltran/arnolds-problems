# [2001-1](../../../catalog/2001/2001-1.json) · Exceptional directions at solitary points

Candidate necessary condition, 29 December 2026. Suppose the real projective sextic of a real symmetric matrix of ternary cubics $M$ consists of ten isolated points. Assume as in [08-robinson](08-robinson.md) that the sextic is irreducible, so all ten points are ordinary solitary nodes. For each rank-one site $p$ take its real kernel $v$ and the directional cubic $A=v^t M v$, singular at $p$. Count the following exceptions.

* $d$ sites where $A$ has definite quadratic term.
* $e$ sites where $A$ is reduced and has degenerate quadratic term.
* $l$ distinct kernel directions for which $A$ is nonreduced.

Then
\[
                         d+e+l\le3 .
\]
Each of the $l$ directions accounts for exactly three sites. For an actual affine quintic Hessian with three rank-zero nodes one has $l=0$. Thus **at least four of the other seven sites are ordinary saddles of their directional cubics**. With one rank-zero site and no nonreduced directional cubic, at least six of the nine are such saddles. The count does not settle existence.

## Perturbing the ten sites

Cubic evaluation at these sites is an isomorphism by Bézout, since a cubic through all ten would spend twenty intersections against eighteen. The determinant is strictly negative away from the sites. Indeed the complement is connected and a definite matrix along a path to the antipode would have to switch sign. Work in real affine charts at the individual sites, changing the matrix sign locally so that the nonzero eigenvalue at a rank-one point is positive. In a fixed kernel basis write
\[
 M=\begin{pmatrix}A&B\\B&C\end{pmatrix},\qquad
 A(p)=B(p)=0,\quad C(p)>0,\quad dA(p)=0.
\]
The quadratic term of $A-B^2/C$ is negative definite. In particular the quadratic part of $A$ has a negative direction.

Take $M+\epsilon R$, $\epsilon>0$ small. At the rank-zero sites prescribe a definite $R$. At the $d$ definite sites require $R_{11}<0$ in the chosen chart. At every remaining rank-one site require $R_{11}>0$ (further specifications below). The real determinant now has $10-d$ unnested ovals. Indeed each node is a nondegenerate maximum of the determinant, so the perturbed determinant remains strictly concave in a small disk with negative boundary and a unique maximum. The value at a rank-zero center becomes positive, and at rank-one centers the maximum changes to first order by $\epsilon C(p)R_{11}(p)$. Compactness excludes other zeros.

After a still smaller generic symmetric cubic perturbation, apply the signed count in [10-fibration](10-fibration.md). If $N,P$ count real saddle and extremum singular fibers and $Q$ the number of nonreal conjugate pairs of roots of the degree-24 directional discriminant, then
\[
 N-P=18-2d,\quad N+P+2Q=24,\quad P+Q=3+d.
\]
The genericity here includes squarefree discriminant and absence of common zeros. In particular each singular fiber has only one singular point even over the complex numbers. The local solutions counted below are simple as solutions of the equations for a singular fiber including the direction parameter. Thus they persist after this final perturbation, may be counted separately even if several have the same limiting direction, and nonreal solutions must give nonreal discriminant roots by uniqueness.

## Local contributions

Write $\tau$ for the direction near $v$, so the unperturbed fiber equation is $A+2\tau B+\tau^2 C$. At a definite site its critical point continues uniquely for small $\tau,\epsilon$. The critical value has expansion
\[
 \epsilon R_{11}(p)+
 \left(C(p)-b^t D^{-1}b\right)\tau^2+
 O(|\tau|^3+\epsilon|\tau|+\epsilon^2)
\]
where $D$ is the negative definite quadratic matrix of $A$ and $b$ the linear coefficient vector of $B$. The two simple roots near opposite multiples of $\sqrt\epsilon$ give two definite singular fibers. Thus $P\ge 2d$.

At a degenerate site of a reduced cubic the quadratic term has rank one, say $-x^2$ after rescaling, and $B_y(0)\ne0$. Eliminate $x$ by stationarity in $x$, writing the resulting function as $g(y,\tau,\epsilon)$. At $\tau=\epsilon=0$ it has leading term $\sigma y^j$ with $j=3$ or $4$. Indeed either the pure cubic in $y$ is present, or the $xy^2$ coefficient $h$ is nonzero and the leading term is $h^2 y^4/4$. Otherwise the cubic has a double line. We have $g_{y\tau}(0)=2 B_y(0)\ne0$. Solving $g_y=0$ gives
\[
 \tau=-j\sigma y^{j-1}/(2 B_y(0))+O(y^j)+O(\epsilon).
\]
Substituting into $g$ gives $(1-j)\sigma y^j+\epsilon R_{11}(p)+O(y^{j+1}+\epsilon |y|+\epsilon^2)$. After scaling $y=\epsilon^{1/j}Y$, at least two simple roots are nonreal, since a real polynomial $Y^j-c$ with $c\ne0$ has at most two real roots and for odd $j$ only one. Thus $Q\ge e$ from these sites alone.

## Nonreduced fibers

For a nonreduced cubic write $A=L^2 K$. The line $L$ is real. The restriction of $B$ to $L$ is a nonzero cubic by irreducibility. Each of its roots is a singular point of the determinant over the complex numbers, hence real. The quadratic term $C(p)K(p)L^2-(dB)^2$ at such a point must be definite, so these are three distinct simple roots, $K$ is a different line, and $C(p)K(p)<0$ at all three. They are rank-one sites and no other singular point of $A$ exists off $L$. In particular the triples belonging to different directions are disjoint. A nonreduced cubic with nonreal proposed kernel is irrelevant to the stated count.

Use homogeneous plane coordinates $(X,Y,Z)$ with $X=L,\ Z=K$. In this common chart do not change matrix sign. On $X=0$ prescribe the three values of $R_{11}$ to be those of
\[
                 R_*=-Z^3+\eta ZY^2
\]
for sufficiently small fixed $\eta>0$. Since $C$ has sign opposite to $Z$ there, these are precisely signs retaining all three small ovals. All these prescriptions are possible simultaneously by the evaluation isomorphism. On the line we then have $R_{11}=R_*+\lambda B$ for some real scalar $\lambda$.

Near $X=Z=0$ use $Y=1$, $X=\sqrt\epsilon\, u$ and $\tau=\epsilon\, t$. Divide the fiber by $\epsilon$. Its limiting equation is
\[
 Z(u^2-Z^2+\eta)+(2t+\lambda)B(0,1,Z)=0.
\]
At $t=-\lambda/2$ this has two nonreal singularities $Z=0,\ u=\pm i\sqrt\eta$. The Hessian in $(u,Z)$ has determinant $-4u^2\ne0$ and the $t$ derivative is nonzero because $B(0,1,0)\ne0$. Both solutions persist, giving one additional conjugate pair per such direction. Consequently $P+Q\ge 2d+e+l$, proving the bound.

## Hessian refinement

For actual Hessians all rank-zero sites are affine by [08-double](08-double.md). A rank-zero site cannot lie on $L$ in the preceding argument, so all lie on $K$. If $K$ is the infinity line there is no rank-zero site. Otherwise choose affine orthonormal coordinates taking the kernel direction of $A$ to the first coordinate, so that $A=f_{xx}, B=f_{xy}, C=f_{yy}$. At a rank-zero point the Jacobian of $(A,B)$ is strictly negative. In fact $A_y=B_x,\ B_y=C_x$ give
\[
                  A_x B_y-A_yB_x=A_x C_x-B_x^2,
\]
the quadratic coefficient of the determinant along the $x$ axis. On $K$ this Jacobian equals $L^2(K_x B_y-K_y B_x)$, so the derivative of $B$ along the fixed tangent $(-K_y,K_x)$ is strictly negative at every rank-zero site. A cubic on a line cannot have three distinct simple roots with all derivatives negative. Thus three rank-zero sites rule out the entire nonreduced alternative.

## At most one nonreduced direction

For actual Hessians with a rank-zero site translate that site to the origin. Every nonreduced direction $v_i$ gives in the affine plane
\[
 D_{v_i}^2 f=K_i(1+l_i)^2
\]
with real linear forms $K_i,l_i$. The double line cannot be at infinity since the second directional derivative of the leading binary quintic would then be identically zero, forcing at least a quadruple factor. The forms are independent. Indeed if the double line is parallel to $v_i$, in coordinates with this as the first direction $B_x=A_y=0$ along the line. Thus $B$ there is constant, contradicting three simple roots. If $K_i,l_i$ are proportional one can consequently choose $K_i$ as first coordinate while keeping the first direction parallel to $v_i$. Then $B_x=A_y=0$ everywhere. The three simple roots on the double line transfer to the parallel line $K_i=0$. All three are finite since at the common infinity point $K_i=L_i=0$ the determinant could not have definite quadratic term. These roots are rank zero by the gradient of $A$, impossible by the previous paragraph.

Given two distinct such directions $v_i,v_j$, also $K_i,K_j$ are independent. Otherwise both diagonal entries in this basis vanish along the same simple line. The three roots counted with multiplicity of the mixed entry there are rank zero, hence real, affine and simple by the definite determinant quadratic. Again there cannot be three.

Put $k_{ij}=K_i(v_j),\ l_{ij}=l_i(v_j)$. Differentiate $D_{v_i}^2 f$ twice along $v_j$ and interchange the directions. Comparing constant and linear terms gives
\[
 k_{ij}l_{ij}=k_{ji}l_{ji}=q,\qquad
 l_{ij}^2 K_i+2q l_i=l_{ji}^2 K_j+2q l_j .
\]
If $q=0$, both $l_{ij},l_{ji}$ vanish by independence of $K_i,K_j$. The mixed entry $B$ then satisfies $B_y=k_{ji}(1+l_{jj}y)^2$ in the basis $(v_i,v_j)$. Here $k_{ji}$ and $l_{jj}$ are nonzero by independence of $K_j,l_j$. On the line $1+l_{ii}x=0$ this makes $B$ a constant plus a nonzero multiple of $(1+l_{jj}y)^3$, contradicting three simple real roots.

So $q\ne0$. Rescale the two basis vectors and the potential to make $k_{ij}=k_{ji}=q=1$. Explicitly replace $v_i,v_j$ by $(k_{ji}/q)v_i,(k_{ij}/q)v_j$ respectively, giving $l_{ji}=l_{ij}=1$, then scale $f$ by the inverse common cross coefficient. Use these vectors as coordinate axes. Put $k_{ii}=1-2h,\ k_{jj}=1-2j_0$. Then $h,j_0>0$ since the quadratic coefficients of the determinant along the two axes are $-2h,-2j_0$. The displayed linear identity gives $l_{ii}=1+h,\ l_{jj}=1+j_0$. Relabel so $j_0\ge h$, and write $j=j_0$ as a scalar for the rest of the calculation. With $r=x+y$ and $L_1=1+r+h x,\ L_2=1+r+j y$ we obtain
\[
 A=(r-2hx)L_1^2,\quad C=(r-2jy)L_2^2,\quad
 B=r(1+r)^2-hx^2-jy^2-h^2x^3-j^2y^3 .
\]
For the last equality differentiate in $x,y$ and use $B(0)=0$.

Set $D=h+j+hj$. At $L_1=L_2=0$ one has $(x,y)=(-j,-h)/D$. Restrict $B$ to $L_1=0$, substituting $x=-(1+y)/(1+h)$ and writing $s=y+h/D$. The cubic becomes
\[
 -\frac{hj(h+j)}{D^2}+
 \frac{2hj-h-j}{1+h}s^2-
 \frac{D(j-h+hj)}{(1+h)^2}s^3.
\]
The leading coefficient is nonzero. Three distinct real roots require positive discriminant, equivalently
\[
 4(2hj-h-j)^3(1+h)>27hj(h+j)(j-h+hj)^2.
\]
Put $t=\sqrt{hj}$. This would require $t>1$ by $h+j\ge2t$. But the left side is at most $32t^3(t-1)^3(1+t)<32t^7$, whereas the right side is at least $54t^7$. This contradiction proves $l\le1$.

Consequently the one-rank-zero alternative always has at least **four saddle sites**. Indeed when $l=1$, the triple leaves six further rank-one sites, of which at most two have a reduced nonsaddle cubic.

## All eighteen Wronskian roots are required

In the notation of [10-wronskian](10-wronskian.md), ten unnested smooth projective ovals force **all eighteen** roots of the directional Wronskian to be real, allowing the zero polynomial in the nongeneric case. The same stronger conclusion holds for ten solitary points by the positive smoothing at all ten. This improves the sixteen-root necessary test for ten components in these schemes. It works for any symmetric matrix of ternary cubics.

In fact take generic data as in that note and let $D=A^3-B^2$, $W=2AB'-3A'B$ in an affine chart, viewed homogeneously. At the $N+P$ distinct real roots of $D$ the sign of $B$ is constant on the $N$ saddles and constant on the $P$ extrema. Thus at most $2P$ cyclic sign changes are possible. Since $D'=-(B/A)W$ at every root, each arc between successive roots of the same sign of $B$ contains a zero of $W$. There are at least $N-P=18$ such arcs. The degree forces equality and a simple root on each. Consequently all extrema are isolated from one another in cyclic order, and every zero lies in a saddle-to-saddle arc. This also proves nonvanishing for generic data. Density and continuity of projective roots give the asserted result for a nongeneric limit if its Wronskian is nonzero.

A signed version remains useful even at multiple roots. Choose $\epsilon=\pm1$ so that $\epsilon W/D$ has positive residues at all saddles, by the same derivative identity and $A>0$ at real roots of $D$. Between consecutive saddle poles containing the unique simple zero, $\epsilon W/D$ crosses from positive to negative. Thus all eighteen residues of $\epsilon D/W$ are negative. Choose coordinates with infinity neither a root of $W$ nor of $D$. In the affine chart
\[
              \epsilon D/W=Q_6(t)-\sum_{j=1}^{18}c_j/(t-r_j),\qquad c_j>0,
\]
for a polynomial $Q_6$ of degree at most six. In particular the seventh derivative of the left side is strictly positive away from its poles. The Hankel matrices of Taylor coefficients starting at order seven at any real regular argument are positive definite up to size eighteen. Indeed coefficient $7+i+j$ of the expansion about $t_0$ is
$\sum c_k(r_k-t_0)^{-8}(r_k-t_0)^{-i-j}$, a positive Gram form by the Vandermonde determinant. Passing to the limit with fixed chart, after fixing the sign along a subsequence, gives positive semidefinite matrices for the nongeneric ratio wherever its limiting denominator is nonzero. In fact after cancellation every remaining finite pole is simple and has negative residue. To see this, divide the expansion at one regular real point by removing its polynomial of order six. The eighteen locations remain in a bounded set when infinity avoids the limiting Wronskian, and the coefficient of order seven bounds all $c_k$ there. Thus a subsequence has finite nonnegative limiting weights, which can only add at coincident locations.

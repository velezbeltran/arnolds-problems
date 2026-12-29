# [1997-6](../../../catalog/1997/1997-6.json) · A rational graph with prescribed quartic oval

29 December 2026. **Candidate proof.** There is a bounded elliptic
disk with a single regular connected parabolic boundary bearing just
one special point of index $+1$. This also contradicts the second
proposed inequality on an individual component. Other parabolic
components may occur. The first outstanding verification is an
independent check of the explicit constants and of the perturbation
away from the marked oval.

I checked the [printed statement](../../../book/arnolds-problems.pdf#page=134),
[Aicardi's comment and continuation](../../../book/arnolds-problems.pdf#page=603)
and the [related bridge construction](../../../book/arnolds-problems.pdf#page=586).
The bridge joining the examples with zero and one negative point adds
two positive points. A direct boundary correction from the lead and
[slot 13](13-collar.md) avoids the need for subsequent cancellation.
I use their local model, with a different algebraic oval, polynomial
identities and independent effective estimates. The rational profile
also appears in [slot 15's calculation](../proofs/15-rational.md).
[Guadarrama-García, Corollary 1 p. 2 and §7 pp. 10–11](https://arxiv.org/pdf/2510.04025v1)
uses hypotheses on polynomials and the full parabolic set. I impose
neither a single global component nor a prescribed hyperbolic end.

## A single formula

Set
\[
 v=x^2,\quad u=y+v,\quad R=u-u^2-v^2,\quad
 B=(1-4v)^2+2v(1-6v+16v^2)+8vu^2,\quad
 F=(v+u^2+v^2)/B .
\]
Use any $M\ge10^{51}$ and put
\[
 K(t)=\frac{t^2}{2(1+Mt+M^2t^2)},\qquad
 f=f_0-FK(R),\qquad f_0=\frac{y^2}2+\frac{x^2y}2+\frac{x^4}6 .
\]
This is a real rational function, globally smooth. The quadratic
$1-6v+16v^2$ has minimum $7/16$. For $v\ge1/8$ the second term in
$B$ is at least $7/64$, and for smaller $v$ the first is at least
$1/4$. In particular $B>1/10$. The other denominator is positive too.
In $(x,u)$ coordinates $R>0$ is the interior of
$x^4+(u-1/2)^2=1/4$, a bounded disk with smooth regular boundary.

Write $s=1-2u$, $C=s-4v$, $n=\nabla R$. Then
\[
 H_0=\nabla^2 f_0=\begin{pmatrix}u+v&x\\x&1\end{pmatrix},
 \quad\det H_0=u,\qquad
 Q=n^\top\operatorname{adj}(H_0)n=u s^2+v C^2.
\]
Indeed $R_x-xR_y=xC$. The algebraic reason for the denominator is
\[
 B=(u+v)s^2+(1-u+v)C^2+4(1-4v)R.
\]
Multiplying by $u$ and using $v+u^2+v^2=u+v-R$ gives
\[
 u-FQ=R\,J/B,\qquad J=C^2+4u(1-4v)+Q.                 \tag{1}
\]
Consequently $H_*=H_0-FK''(R)nn^\top$ has determinant
\[
 \det H_*= u(1-K''(R))+K''(R)RJ/B.
\]
On $R=0$ this is zero, and $\nabla^2 f=H_*$ there. In particular
there is no approximation in the defining equation of the oval.

## Interior positivity

Use Euclidean norms and their operator norms below. On $R\ge0$,
$0\le u\le1$, $v\le1/2$, $|s|\le1$, $|C|\le3$, $Q\le6$, $|J|\le19$.
Put $L=\min(R,M^{-1})$. Direct differentiation at $t=R$ with $z=MR$
gives
\[
 K''=\frac{1-3z^2-z^3}{(1+z+z^2)^3},\qquad
 |K''|\le1,\quad R|K''|\le5L,\quad
 1-K''\ge\frac{z}{1+z}\ge ML/2,
 \qquad 0\le K'\le2L,\quad 0\le K\le L^2/2.
\]
For $z\ge1$ use $|1-3z^2-z^3|\le5z^3$ for the second bound.
The error in the actual Hessian is
\[
 E=-K'(F\nabla^2R+n\otimes\nabla F+\nabla F\otimes n)-K\nabla^2 F .
\]
Here are convenient overestimates on the whole closed disk:
\[
 |n|\le5,\quad\|\nabla^2 R\|\le30,\quad |F|\le20,\quad
 |\nabla F|\le3\cdot10^4,\quad\|\nabla^2 F\|\le10^8 .
\]
Indeed $|\nabla u|\le3$, $|\nabla v|\le2$ and both second derivative
norms are two. For the numerator of $F$ the bounds for orders zero
through two are $2,10,40$. For
$B=1-6v+4v^2+32v^3+8vu^2$ the first and second derivative bounds
are $120,1000$ by the product rule. Apply the quotient rule using
$B>1/10$. Thus $\|E\|\le10^6 L$, $\|H_*\|\le503$, and
\[
 |\det\nabla^2f-\det H_*|
 \le(2\|H_*\|+\|E\|)\|E\|\le2\cdot10^9 L .         \tag{2}
\]
For $u\ge10^{-40}$ the formula after (1) now gives
\[
 \det\nabla^2 f\ \ge\
 (10^{-40}M/2-950-2\cdot10^9)L
\]
which is strictly positive for $R>0$.

For $u\le10^{-40}$ one has $v\le\sqrt u\le10^{-20}$,
$|x|\le10^{-10}$ and $J/B\ge1/4$ since $J\ge C^2>1/2$ and
$B\le2$. Now $\det H_*\ge u-FQ\ge R/4$ by $FQ\ge0$ and (1).
The numerator of $F$ is at most $2\cdot10^{-20}$ and its gradient
at most $5\cdot10^{-10}$. The same quotient rule gives
$F\le2\cdot10^{-19}$ and $|\nabla F|\le10^{-8}$. In the formula for
$E$ this gives $\|E\|\le10^{-6}L$, so the first estimate of (2)
bounds the determinant error by $0.002R$. This proves positivity
throughout the interior, with a uniform positive multiple of $R$
as a lower bound since $L\ge R/M$.

The determinant is zero along the boundary with positive inward
normal derivative by this bound, since $\nabla R\ne0$ there. The
outside is therefore hyperbolic in a collar. The positive interior
is a whole connected component and has positive definite Hessian
by connectedness and the boundary matrix at the origin.

## Lifted sign and global genericity

At boundary points other than $(0,0)$, $u>0$ and $H_0$ is positive
definite. Its restriction to the tangent line is unchanged by the
normal correction. Thus there is no special point there. At zero
the tangent is horizontal, the Hessian is $\operatorname{diag}(0,1)$
and the tangent is its kernel. In weights one for $x,p$ and two for
$y$, the correction $FK(R)$ starts at weight at least six. Hence
\[
 P=f_{xx}+2pf_{xy}+p^2 f_{yy}=y+2x^2+2xp+p^2+
 \text{terms of weight at least four}.
\]
On $P=0$ we may solve for $y(x,p)$. The contact form $dy-p\,dx$
gives the lifted vector field $(P_p,-P_x-pP_y)$ in these coordinates.
Its linearization is
$\left(\begin{smallmatrix}2&2\\-4&-3\end{smallmatrix}\right)$,
with determinant two and trace minus one, a focus of index $+1$.

To impose the corresponding genericity conditions on the entire plane
without losing even the exact oval, add
\[
 R^5 P_4(x,y)/(1+x^2+y^2)^{20}
\]
where $P_4$ ranges over sufficiently small polynomials of degree
at most four. This does not alter any four-jet along $R=0$.
On a compact neighborhood of the closed disk the perturbation to
the Hessian is $O(\|P_4\||R|^3)$, using any coefficient norm.
The positive determinant estimate survives by taking small coefficients.
Off the oval the jet map in these coefficients is onto all jets of
order four at each point, by Taylor expansion and multiplication by a
nonvanishing smooth scalar.

For clarity, rank zero has jet codimension three. At rank one in
orthonormal coordinates aligned to the kernel let $A=f_{yy}\ne0$,
$a=f_{xxy}$, $b=f_{xxx}$, $e=f_{xxxx}$. A singular determinant
requires $a=b=0$, giving two more conditions after rank one.
A regular special point has $b=0$, $a\ne0$. Its lifted linearization
by the same contact calculation is
$\left(\begin{smallmatrix}2a&2A\\-e&-3a\end{smallmatrix}\right)$.
A zero eigenvalue or a repeated eigenvalue thus imposes one more
independent equation in $e$. These bad sets have codimension at
least three. Adding the two coordinates of a point off the oval
and projecting to coefficients gives a measure-zero exceptional
set, by countably many local smooth parametrizations of lower
dimension. This proves existence for generic small perturbations
in this rational family. For additional dense smooth genericity
conventions the oval and its unique nondegenerate tangency persist
under small $C^4$ changes near it by the implicit function theorem.
No assertion about the absence of other parabolic components is used.

## Appendix · Many disks with degrees at most $20M$

**Candidate refinement, 29 December 2026.** Use the hypotheses and
placement of [00-many-disks](../proofs/00-many-disks.md), SHA-256
b016a6f8fe1c08108a2f664009206dd023d8f9bf30674590d0e9079b54adc17e.
Here $M$ is redefined as the total length of a nonempty finite
collection of cyclic words in saddles, nodes and foci, plus twice
the number of empty words. Other components outside the prescribed
disks are allowed. The degree bound includes global regularity of
the determinant zero set and nondegenerate special points with distinct
linear eigenvalues. Independent verification of this refinement remains
the first check.

Use that note's degree-$M$ polynomial $P$ and $a'=PW$, $\deg W\le M-1$.
In brief, start with a sufficiently large multiple of a product of
powers at separated centers, one power per word with exponent the
length or two for an empty word. Split the roots slightly into real
simple roots, or a nonreal conjugate pair for an empty word. The
transverse endpoints of each component of $|P|<1$ persist under
these perturbations, and uniform growth at infinity and compactness
elsewhere exclude new endpoints. At the real roots $x_i$ interpolate
$W(x_i)=a''(x_i)/P'(x_i)$ with $a''=1,-1/16,-1$ for saddle, node,
focus respectively in left-to-right order. Use $W=1$ if no real
roots are prescribed. Write $q=y+x^2/2$, $v=q-a(x)$,
$f_0=q^2/2+\Phi(x)$ with $\Phi''=-a$. Now put
\[
\begin{split}
 R&=1-P^4-(1-v)^2,\qquad L=(v-1)W-2P^2P',\\
 A&=4(P^2L^2+v(1-v)^2),\qquad
 B=4((2-v)L^2+P^2(1-v)^2),\\
 D&=A+B+C R^2,\qquad F=(v-R/2+P^2)/D .
\end{split}                                                     \tag{3}
\]
The sets $R>0$ are bounded disks, one per interval, between the
two graphs $v=1\pm\sqrt{1-P^4}$. Their boundaries are smooth
regular ovals by the endpoint transversality. In the affine plane
the Hessian of $f_0$ is $(dy+x\,dx)^2+v\,dx^2$, with determinant
$v$. Since $R_x-xR_y=2PL$ and $R_y=2(1-v)$, one has
$A=\nabla R^\top\operatorname{adj}(\nabla^2 f_0)\nabla R$.

Choose $C>0$ large enough that $D>0$ on the whole plane. Indeed on
the ovals $A>0$ by positive definiteness and regularity except at
$v=P=0$, where $B=8W^2>0$. Both terms are nonnegative there.
For $t=\max(1,|P|,\sqrt{|v|})$, $t\to\infty$ at infinity, and
$|P'|+|W|=O(t)$ by their degrees. Thus $|L|=O(t^3)$,
$|A|+|B|=O(t^8)$ and $R^2\gtrsim t^8$ there. On the remaining
compact region off a neighborhood of the ovals $R^2$ is bounded
below. This gives the required $C$.

Set $K_\tau(z)=z^2/[2(1+\tau z+\tau^2z^2)]$ and
$f=f_0-FK_\tau(R)$ for sufficiently large $\tau>0$. The identity
$vB-P^2 A=4RL^2$ gives
\[
 v-FA=R(4L^2+A/2+vCR)/D .
\]
It is nonnegative on the closed disks, and at least $cR$ in fixed
neighborhoods of all designated points for some $c>0$, since
$L=-W\ne0$ there. The numerator of $F$ equals
$(v^2+P^4)/2+P^2$. Thus $F\ge0$, with $F$ and $\nabla F$ zero
at every designated point.

The principal Hessian $H_*=\nabla^2 f_0-FK_\tau''(R)\nabla R\nabla R^\top$
has determinant $v-FAK_\tau''(R)$, zero on the ovals.
The profile bounds above with $\tau$ replacing the large parameter
give both $\det H_*\ge v-FA$ and
$\det H_*\ge v\min(1,\tau R)/2$ on the disks. For the second
bound use $0\le FA\le v$ when $K_\tau''\ge0$, and the bound by
$v$ from below otherwise. The omitted Hessian terms give determinant
error bounded by
\[
 C_1\big((|F|+|\nabla F|)\min(R,\tau^{-1})
              +\min(R,\tau^{-1})^2\big)
\]
by the product rule, bounded second derivatives of $F$ on the
compact disks and uniform boundedness of $H_*$. Shrink the designated
neighborhoods to bound this error by $cR/2$ there, using the
vanishing just proved. On the compact remainder $v$ is bounded
below by a positive constant, so the second lower bound dominates
for large $\tau$. The true determinant therefore vanishes on the
ovals with positive inward derivative, and is positive inside.
The Hessian is positive definite inside by connectedness and its
limit at any fixed interior point as $\tau\to\infty$. On the ovals
the tangential value remains positive except at the designated
points, where the tangent is the kernel.

Here the correction need only vanish to order four. It preserves
the full third jet at a designated point, and also the fourth
derivative along the straight kernel line since $R$ has order at
least two on that line. These are all the jets used in the lifted
linearization: for an orthonormal frame with first axis in the
kernel the matrix in $(x,p)$ is
$\left(\begin{smallmatrix}2a_1&2A_1\\-e_1&-3a_1\end{smallmatrix}\right)$
with $a_1=f_{xxy}$, $A_1=f_{yy}$, $e_1=f_{xxxx}$ as above.
For the base model in coordinates $(x,z=dq/dx)$ the equation
$z^2=-v$ and contact condition give
$(\dot x,\dot z)=(2z,a'(x)-z)$. Trace $-1$ and determinant
$-2a''(x_i)$ realize the chosen types.

Finally keep the positive denominator $D(1+\tau R+\tau^2 R^2)$
fixed and add $R^4P_4(x,y)$ to the cleared numerator with arbitrary
small polynomial $P_4$ of degree at most four. This preserves
the necessary jets by the same argument, changes the Hessian by
$O(\|P_4\|R^2)$ on the disks, and allows arbitrary four-jet
variations off the ovals. The earlier codimension-three argument
therefore gives the claimed global genericity. One has
$\deg v\le2M$, $\deg R\le4M$, $\deg L\le3M-1$,
$\deg A,\deg B,\deg D\le8M$. The denominator has degree at most
$16M$. The numerator has degree at most
$\max(16M+2M+2,\,4M+8M,\,16M+4)\le20M$, also when $M=1$.

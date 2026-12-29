# [1997-6](../../../catalog/1997/1997-6.json) · Many bounded domains in one rational graph

**Candidate proof, 29 December 2026 UTC.** Given finitely many cyclic
words in saddles, nodes and foci, there is one rational function on the
real plane, without real poles, with mutually disjoint bounded positive
Hessian determinant components realizing the words on their respective
smooth connected boundaries. Their Hessians are positive definite in
the interiors. There is no requirement that these exhaust the parabolic
locus. Empty words are allowed. The numerator and denominator degrees
can both be bounded by $64M$, where $M$ is the total length plus twice
the number of empty words, assuming the list of words is nonempty.

This argument extends the team's thin collar construction using the
rational boundary identity from the [article](../paper.tex). The idea
of using selected extrema to prescribe signs arose independently in the
source audit and here. The point of this version is to prescribe a
whole **finite collection** at linear degree cost. The conclusion is
about the selected components. No global genericity of the displayed
formula or optimality of the degree is assumed. The article discusses
generic perturbation. No computational input is needed.

## Place the components and prescribe the indices

Choose a real polynomial $P$ of degree $M$ such that $\{|P|<1\}$ is a
disjoint union of bounded intervals, one per word. The corresponding
interval is to contain as many simple real roots as letters, and both
endpoints are transverse crossings of $|P|=1$. To see existence, start
with a large constant times $\prod_j(x-c_j)^{m_j}$ for distinct real
centers $c_j$, with $m_j$ the length of a nonempty word and two for an
empty one. In small disjoint neighborhoods the absolute value increases
strictly away from each center on either side. It is uniformly greater
than one outside those neighborhoods for a large multiplier. The
simple crossings persist under small coefficient perturbations with no
new crossings, by compactness away from them and uniform growth near
infinity. Split each group into distinct nearby real roots, except for
the two roots assigned to each empty word, which become a conjugate
nonreal pair.

At each real root $x_i$ prescribe $a''(x_i)$ equal respectively to
$1,-1/16,-1$ for a saddle, a node, a focus, in the desired order on the
lower arcs. Use $a'=PW$ with $W$ of degree at most $M-1$ interpolating
$a''(x_i)/P'(x_i)$ at all real roots. Take $W=1$ if there are none.
Set
$$
 q=y+x^2/2,\qquad v=q-a(x),\qquad f_0=q^2/2+\Phi(x),
 \qquad \Phi''=-a .
$$
The Hessian quadratic form in the original affine plane is
$(dy+x\,dx)^2+v\,dx^2$. Use
$$
 R=1-P^6-(1-v)^2.
$$
Each component of $R>0$ is an open disk with smooth compact boundary,
by the interval construction in coordinates $(x,v)$. At $v=1$ on
the boundary the $x$ derivative at fixed $v$ is nonzero, and elsewhere
the $v$ derivative is nonzero. We have $v>0$ inside and $v=0$ on
the boundary precisely at the designated roots on the lower arcs.

At a designated point the kernel of the Hessian is tangent since
$a'=0$ and the derivative of the lower arc in $(x,v)$ vanishes.
The two asymptotic directions above $v<0$ are $dq/dx=z$ with $z^2=-v$.
The induced lifted differential equation is represented by
$$
 \dot x=2z,\qquad \dot z=a'(x)-z .
$$
At a tangency the linearization has trace $-1$ and determinant
$-2a''(x_i)$. This gives exactly the chosen types, including distinct
eigenvalues in the node case. The lift is the one in the printed
question on p. 119, where saddle means index $-1$ and node or focus
means index $+1$.

## A rational correction

Put $H_0=D^2 f_0$ in affine coordinates and define
$$
 L=(v-1)W-3P^4P',\quad
 A=4(P^2L^2+v(1-v)^2),\quad B=4((2-v)L^2+P^4(1-v)^2).
$$
In fact $A=\nabla R^{\mathsf T}\operatorname{adj}(H_0)\nabla R$,
by differentiating along $(1,-x)$ and $(0,1)$. On $R=0$, the identity
$v(2-v)=P^6$ gives $vB=P^4A$. There $A$ can vanish only at a
designated point, by positive definiteness elsewhere. At such a point
$B=8W^2>0$. It follows that
$$
 F=\frac{v A^3+P^4 B^3}{A^4+B^4+R^2}
$$
is globally smooth and $FA=v$ on the entire boundary. It vanishes to
order at least four at each designated point.

Take $\varepsilon>0$ small and set
$$
 \chi(t)=\frac{t^2}{2(1+t+t^2)},\qquad
 f=f_0-\varepsilon^2\chi(R/\varepsilon)F .
$$
There are no real poles. Both $v$ and $R$ have degrees at most $2M$
and $6M$ respectively, $A,B$ have degrees at most $12M$, and $f_0$
has degree at most $2M+2$. Clearing the two displayed denominators
gives the claimed bound. Since $\chi(0)=\chi'(0)=0$, $\chi''(0)=1$,
the determinant along $R=0$ is exactly $v-FA=0$. Away from the
designated points the tangential quadratic value is unchanged and
strictly positive. At the designated points the correction vanishes
to order at least six, preserving the four-jet and hence the linearized
lift. Indeed in an affine chart with $f_{yy}\ne0$ one solves the
quadratic equation for slopes by completing the square. The regular
discriminant gives the transverse coordinate and only derivatives
through order four enter the linearization of its lifted equation.

## Positivity and regularity

On $t\ge0$ the function and its first two derivatives are bounded, with
$$
 \chi''(t)=\frac{1-3t^2-t^3}{(1+t+t^2)^3},\qquad
 1-\chi''(t)\ge c\min(t,1)
$$
for a fixed $c>0$, by the strictly positive difference for $t>0$,
the derivative at zero and the limit at infinity. On the closed disks
the determinant is therefore
$$
 D=\det D^2 f=v-FA\chi''(R/\varepsilon)+E,\qquad
 |E|\le C\min(\varepsilon,R).
$$
To check this bound, the other Hessian terms have coefficients
$\varepsilon\chi'$ and $\varepsilon^2\chi$. The underlying derivatives
of $R,F$ are bounded on this compact set. Use $|\chi'|\le C\min(1,t)$
and $|\chi|\le C\min(1,t^2)$, then expand the two-by-two determinant
about the bounded rank-one correction.

Use a smooth collar $(s,R)$ with $s$ on $R=0$. Near each designated
point $v_R=1/2$ at that point because $dR=2\,dv$, while $(FA)_R=0$
there. The preceding crude error bound can be strengthened locally to
$|E|\le\eta R$ for any fixed $\eta>0$ by reducing the neighborhood,
since the terms omitted all contain $F$ or one of its first two
derivatives, vanishing at the point. Subtract the boundary values of
$v,FA$, keeping the same multiplier $\chi''(R/\varepsilon)$ in the
subtraction. The remaining contribution is at least $R/4$ in small
neighborhoods, uniformly for $0<\varepsilon\le1$, by the derivative
estimates. The boundary term $v(s,0)(1-\chi'')$ is nonnegative.

On the compact remainder of the boundary $v(s,0)$ has a strictly
positive minimum. The same subtraction now gives
$D\ge c_1\min(R/\varepsilon,1)-C_1R$ for some $c_1>0$. First choose a
sufficiently thin fixed collar and then sufficiently small $\varepsilon$.
This proves $D>0$ throughout the interior of the collar and $D_R>0$
on the boundary, by the strictly positive linear lower bound at zero.
On the remaining compact part of each disk the correction tends to
zero in $C^2$ since $\chi''(+\infty)=0$, and $H_0$ is positive definite.
By connectedness positive definiteness extends to the whole interior.
The regular boundaries separate these disks from negative determinant
points outside. Thus the disks are distinct components with exactly
the prescribed tangencies.

In particular the one-letter focus word realizes a single positive
point with no negative ones. This local conclusion places no restriction
on how many other parabolic curves the full graph has, a distinction
relevant to the [2025 preprint, Corollary 1](https://arxiv.org/pdf/2510.04025v1#page=2).

## Further checks

Reviewers 12 and 15 independently checked the calculation above. The
[lower degree version](../attempts/12-oval.md) gives a bound of $20M$,
including generic parabolic data on the whole plane. In the displayed
$64M$ version one can likewise add $R^5 P_4$ to the cleared numerator,
with $P_4$ any sufficiently small generic polynomial of degree at most
four. This changes no fourth jet on the ovals. Elsewhere the multiplier
of $P_4$ is nonzero, so its fourth jets span the full fiber as in
section 4 of the paper. The degree cost is at most $30M+4$ before
combining with the existing numerator. The interior Hessian changes
by at most a constant times the coefficient norm times $R^3$ on the
closed disks, preserving the strict interior estimates and the
boundary crossings.

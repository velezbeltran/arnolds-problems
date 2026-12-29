# [1983-5](../../../catalog/1983/1983-5.json) · Sharp fivefold bound at large mixed coefficient

Candidate partial result, 29 December 2026. Use the original complex variables $z=r e^{i\theta}, w=s e^{i\phi}$ and quotient angles $\alpha=\theta+2\phi,\ \beta=2\theta-\phi$ from [the symmetry note](14-symmetry.md). The generator rotates the planes by $2\pi/5,4\pi/5$ respectively.

## Statement

Consider invariant real quartics
$$
\begin{split}
 F={}&-m r^2-ns^2+a r^2s\cos\beta+b rs^2\cos\alpha
 -r^2s^2-\epsilon^4(A r^4+B s^4)\\
 &+2\epsilon^2\Re\left(c r^3s e^{i(\alpha+\beta)}
 +d rs^3 e^{i(\alpha-\beta)}\right).
\end{split}
$$
Assume the leading part is strictly negative off zero, $a,b,m,n,A,B>0$, $c,d\ne0$. Uniformly on compact subsets of these parameter ranges (the leading sign may approach equality), for sufficiently small positive $\epsilon$ there are at most **31** strict maxima. This is attained for arbitrarily small $\epsilon$. The assertion still holds if the coefficient of $-r^2s^2$ tends to 1 by division of the whole polynomial by this coefficient.

This does not exclude 36 or 41 over the whole fivefold family.

## Counting losses

Pass by arbitrarily small invariant perturbation to a smooth complex projective leading form and Morse real critical points, preserving prescribed strict boundary gaps. The former is generic since in independent complex variables $(z,w,\bar z,\bar w)$ the cyclic sum $\sum_i x_i^3 x_{i+1}$ is allowed and smooth. Its partial equations force all zero if one coordinate is zero, otherwise multiplication would give $3^4=1$. For the latter, no nonzero axis point is critical by radial differentiation. On $rs>0$ the two quadratic radial coefficients and the two freely phased cubic coefficients span all four components of the first derivative. Apply Sard to the parameter projection of this smooth incidence manifold. Independent rotations restore positive real cubic coefficients with only small changes in the other parameters. The origin is Morse already.

There are 81 complex critical points counted with multiplicity by Bézout. The signed real count by Hessian determinant is one by the outward degree of $-\nabla F$ on a sufficiently large sphere. Hence each nonreal conjugate pair and each real nonmaximum of even index costs one against 41. It suffices to prove a loss of five near each of two disjoint scales, interchanged by swapping $z,w$ and conjugating one plane. In detail, swapping to $(w,\bar z)$ changes the angles to $(-\beta,\alpha)$ and interchanges the cubic amplitudes, with the quartic coefficients interchanged up to conjugation. We give the argument at $r\asymp\epsilon^{-1}$ and $s$ bounded, in the sense of complexified squared radii. Work sequentially and take convergent parameter subsequences.

## The first scale away from resonance

Write $r=x/\epsilon$, $v=s e^{i\beta}$, $u=s e^{-i\beta}$ and $T=\epsilon u e^{5i\theta}=\epsilon v e^{i\alpha}$. This is a local complex chart whenever $xuT\ne0$, including $v=0$. Indeed, choose a fifth root $E$ of $T/(\epsilon u)$ and use
$$
 (z,\bar z,w,\bar w)=(x E/\epsilon,x/(\epsilon E),u E^2,v E^{-2}).
$$
These five choices give one orbit, and replacing $(x,T)$ by $(-x,-T)$ gives the same orbit. Real points require $v=\bar u$, $|T|=\epsilon |u|$ and real $x$.

The exact polynomial multiplied by $\epsilon^2$ is
$$
 x^2[-m+a(v+u)/2-vu]
 +xT(bu/2+cx^2)
 +\epsilon^2 xvu T^{-1}(bv/2+\bar c x^2)
 -\epsilon^2(nvu+A x^4)
 +\epsilon^2 x d u^2 T
 +\epsilon^4 x\bar d v^3u/T
 -\epsilon^6 B(vu)^2 .
$$
Put $\delta=m-a^2/4$. At $\epsilon=0$ the critical equations give
$$
 u=a/2,\qquad x^2=-ab/(4c),\qquad
 T=\delta/(cx),\qquad v=a/2+bT/(2x).
$$
Indeed $v,T$ are Lagrange multipliers for the first two conditions with independent gradients, giving a simple point for $\delta\ne0$. If $\delta$ has nonzero limit the complex implicit function theorem therefore gives one nonreal orbit. Its conjugate is distinct since $|T|/\epsilon$ tends to infinity and conjugation replaces $T$ by $\epsilon^2\overline{vu/T}$ whenever $v\ne0$. If $v=0$ the conjugate has $u=0$. This supplies the desired loss.

If $\delta\to0$ with $|\delta|/\epsilon\to\infty$, set $T=\delta W$. Eliminate $u,v$ at their nondegenerate stationary point near $a/2,a/2$. After dividing the reduced function by $\delta$ its holomorphic limit on compact subsets with $xW\ne0$ is
$$
 -x^2+xW(ab/4+cx^2).
$$
Here the corrections before division are $O(\delta^2+\epsilon^2/|\delta|+\epsilon^2)$. The simple stationary point $x^2=-ab/(4c)$, $W=1/(cx)$ gives the same conclusion.

## Resonance

Suppose $\delta/\epsilon\to\lambda\in\mathbb R$. Use $T=\epsilon v Z$, $Z=e^{i\alpha}$, $Y=x^2$. Work over $Y\ne0$ with a local square root. Changing square root negates $Z$ and describes the same orbit. Eliminate $v,u$ near $a/2,a/2$ as above. This removes two negative real directions at real points. The reduced function divided by $\epsilon$ converges holomorphically on compact chart subsets to
$$
 J=-\lambda Y+\tfrac12\sqrt Y\big[(h+jY)Z+(h+\bar jY)/Z\big],
 \qquad h=ba^2/4,\quad j=ac.
$$
Here and below parameters in limits denote limiting values. A real solution needs $Y>0$, $|Z|=1$.

Put $P=Y(h+jY)(h+\bar jY)$. If $j$ is nonreal the angular equation has two simple branches away from the roots of $P$, with reduced values $-\lambda Y\pm\sqrt P$. At the nonzero roots of $P$ only one angular coefficient vanishes so there is no solution. Elsewhere stationarity is counted by
$$
 (P')^2-4\lambda^2P=0 .
$$
This gives four solutions counting multiplicity. When $\lambda=0$, each branch contributes the multiplicity of the corresponding root of $P'$. For real $j$ the angular equation factors. At $Z=\pm1$ the radial equations are $\pm(h+3jY)=2\lambda\sqrt Y$, giving two points in total with multiplicity by using signed $\sqrt Y$. At $Y=-h/j$ there are two angular roots with multiplicity by the radial equation, a quadratic after multiplication by $Z$. Coincident points are counted additively by intersection multiplicity for products. Thus there are again four isolated complex solutions with multiplicity.

For any limiting parameters these four solutions have total real local gradient degree zero. To see this, perturb in the model to nonreal $j$ and generic $\lambda$. On the real cylinder the branches now have profiles $-\lambda Y\pm f(Y)$, $f=\sqrt P$. The derivative of the plus branch is positive at both ends and that of the minus branch negative at both ends, so on each branch the real degrees cancel since the angular Hessian has fixed sign. Local complex multiplicity is conserved under small perturbation by the local mapping degree (simple holomorphic zeros contribute one). As the total is always four, none is lost from small neighborhoods of the original points. Nonreal points stay nonreal and the real gradient degrees in the remaining neighborhoods are conserved. This proves the degree assertion, also for the actual perturbed reduced functions for small $\epsilon$.

Among the four continued solutions at most one orbit can be a real maximum. For nonreal $j$ only the plus branch is eligible. The numerator $2PP''-(P')^2$ of $f''$ has derivative $2PP'''>0$ on the positive ray. Thus $f'$ decreases and then increases with a single nondegenerate minimum. A simple maximum persists uniquely. If the two stationary points coalesce, the derivative has nonzero second derivative, allowing at most one maximum after perturbation. All these local tests apply after smooth angular elimination by the implicit function theorem.

For $j>0$ real the same plus-branch argument applies. For $j<0$ put $L=-h/j>0$, so the real model is
$$
 -\lambda Y+g(Y)\cos\alpha,\qquad g(Y)=\sqrt Y(h+jY).
$$
Here $g''<0$ everywhere. Away from $L$ only $\alpha=0$, $Y<L$ can be maximal, and this occurs for at most one $Y$ by strict concavity. At $L$ the stationary angular positions with $\sin\alpha\ne0$ give saddles by the mixed derivative. At $\alpha=\pi$ the radial second derivative is positive. The sole remaining case is $\alpha=0$ with $\lambda=g'(L)$, then no other maximum is possible away from $L$. Eliminate the radial variable there. The leading angular variation is
$$
 -\frac{g'(L)^2}{8g''(L)}\alpha^4
$$
with positive coefficient. A nearby smooth function with strictly positive fourth derivative has at most one Morse maximum on this interval, since its derivative has at most three roots and cannot cross downward twice (by the signs of the third divided difference). This completes the check at collisions.

With four complex points per quotient and total real degree zero, the number of nonreal pairs plus positive-degree real points is two. At most one of the latter can be a maximum. Lifting the remaining loss by five proves the claim on this scale. The opposite scale supplies a second loss of five as required.

## Attaining 31

Take $k=\epsilon^{-2}$, $A=B=a=b=1$, $c=-1,d=1$, $m=n=13/50$, and replace the coefficient of $-r^2s^2$ by $1+(2+\eta)/k^2$, where $0<\eta<2$ is fixed. The positive quartic being subtracted is
$$
 \frac{(r^2+s^2-krs)^2+
 2krs[r^2(1+\cos(\alpha+\beta))+s^2(1-\cos(\alpha-\beta))]+\eta r^2s^2}{k^2}.
$$
It is strictly positive off zero.

At bounded radii both angles maximize strictly at zero in the limit. For fixed positive $s$ maximize in $r$ at $r=s^2/(2(m-s+s^2))$. The remaining profile is
$$
 -ms^2+s^4/[4(m-s+s^2)].
$$
Its derivative has the sign of $s^2(4m-3s+2s^2)-8m(m-s+s^2)^2$, respectively negative, positive, negative, positive, negative at $0,1/2,1,2,20$ by substitution. Thus all four roots are simple, giving two Morse maximum orbits.

Near the large-$r$ channel put $r=k^3X$, $s=k^2S$, with $X,S>0$. After division by $k^{10}$ the leading term is
$$
 -X^2[(S-X)^2+2XS(1+\cos(\alpha+\beta))].
$$
It has a Morse maximum in $(S,\alpha+\beta)$ at $(X,\pi)$ for each fixed $X,\beta$. The first correction is of order $k^{-2}$, with restriction there
$$
 X^3\cos\beta-X^4(4\cos^2\beta+\eta).
$$
The two eliminated variables shift by $O(k^{-2})$, leaving the displayed correction unchanged to this order in smooth local coordinates. Maximizing in $\cos\beta$ gives $1/(8X)$ and profile $X^2/16-\eta X^4$, hence $X^2=1/(32\eta)$. Since $\cos^2\beta=\eta/2<1$ these are two Morse maxima. On exchanging $r,s$ the strong angle is $\alpha-\beta=0$ and the correction is the same with $\alpha$ replacing $\beta$. This gives two more orbits. Including zero there are $1+5(2+2+2)=31$ maxima, attaining the upper bound. Small perturbations can remove the extra conjugation symmetry.

## A separate obstruction at small mass

For a fixed positive invariant quadratic $Q$, cubic $C$ with both complex amplitudes nonzero, and positive invariant quartic $H$, the family $-\tau Q+C-H$ also has at most 31 maxima for sufficiently small positive $\tau$. Normalize $Q=r^2+s^2$ and cubic phases by radial dilations and phase shifts. Scaling both radii by $\tau$ and dividing by $\tau^3$ gives the limiting inner model $-Q+C$. On the unit sphere with $t=s/r$, each mixed angular sign gives one positive strict peak in $t$ of
$$
 \pm(a t-bt^2)/(1+t^2)^{3/2}.
$$
Indeed the numerator of the derivative for the plus sign is $a-2bt-2at^2+bt^3$, with exactly two simple positive roots by the signs at $0,a/b,+\infty$ and Descartes' rule. Each peak has one positive and one negative angular direction. The radial stationary direction of the inner model is positive, yielding two orbits of index two. They persist and the same counting loss proves the bound. No sharpness claim is made for this separate regime.

## A second sharp regime near phase-independent leading forms

Assume the real invariant quartic has a maximum at zero with strictly negative quadratic term and strictly negative leading form. Use the two phase rotations to make the cubic amplitudes positive. Consider first
$$
 F=-mr^2-ns^2+a r^2s\cos\beta+b rs^2\cos\alpha
   -Ar^4-e r^2s^2-Bs^4,
 \qquad m,n,a,b,A,B>0,\quad e>-2\sqrt{AB}.
$$
Then there are at most **11** strict maxima. The same bound holds in a neighborhood in the full invariant family of each such polynomial, allowing the two complex phase-dependent quartic coefficients to become nonzero. In particular this is uniform for compact sets of the displayed parameters.

For a sequence converging to a displayed polynomial, all nonzero real critical points stay bounded and away from the origin by radial differentiation and the strict signs at the two ends. They also stay away from the axes since neither axis has a nonzero stationary point in the limit by radial differentiation. Thus we may work with the local fivefold quotient. Every limit of maxima has $\alpha=\beta=0$ since the limiting angular equations require both sines zero and angular curvature is strictly positive for any angle equal to $\pi$. Near these limits the angular equations can be eliminated by the implicit function theorem, smoothly over the reals and holomorphically over the complex numbers.

For positive $r,s$ in the limiting positive angular branch, write $t=s/r$. Dividing the two radial equations by $-r$ gives
$$
 2(2A+et^2)r^2-(2at+bt^2)r+2m=0,\qquad
 2t(e+2Bt^2)r^2-(a+2bt)r+2nt=0 .
$$
The quadratic resultant in $r$, divided by four, is
$$
\begin{split}
 R(t)={}&4t^2\big[2An-me+(en-2Bm)t^2\big]^2\\
 &+(2Aa+4Abt-eat^2+ebt^3-4Bat^4-2Bbt^5)
     (ma+2mbt-2nat^2-nbt^3).
\end{split}
$$
In increasing degree the coefficients at $0,1,7,8$ are strictly positive. Those at $3,5$ are
$$
 -ab(10An+em),\qquad -ab(10Bm+en).
$$
They cannot both be positive by $e>-2\sqrt{AB}$. Hence six sign changes, which would require strict alternation from degree one to degree seven, are impossible. There are at most four sign changes and hence at most four positive roots with multiplicity.

The multiplicity count bounds the sum of local complex intersection numbers over all positive radial solutions. Indeed at each positive slope at least one quadratic coefficient is nonzero, since simultaneous vanishing would require $e=-2\sqrt{AB}$. Make that equation monic locally in $t$. In the free rank-two algebra over the local one-variable ring defined by the monic equation, the determinant of multiplication by the other equation is the resultant up to a unit. Its order equals the length of the quotient by both equations by diagonal reduction over the discrete valuation ring. This counts both radial roots with their local lengths, including a double root if present. Equivalently this is the usual projection formula for resultants. Thus the limiting solutions are isolated. Angular elimination preserves these multiplicities.

The sum of real local gradient degrees over the positive branch is zero. Indeed scale the cubic from full strength to zero on the closed radial quadrant with both angles zero. Radial differentiation excludes all roots uniformly near zero and infinity. There are none on the punctured axes for any strength and none anywhere off zero at zero strength. Apply homotopy invariance on the intervening quadrant annulus. The two angular directions are negative, leaving these degrees unchanged in the full quotient.

Take disjoint small neighborhoods of the limiting solutions. Under sufficiently small perturbation at most four complex roots counted with multiplicity remain in them by conservation of local degree over the complex numbers. Their total real degree stays zero. As before we can take the real points Morse after an arbitrarily small invariant perturbation preserving any prescribed finite set of strict maxima by boundary gaps. Thus at most two positive-degree points can occur in these neighborhoods. All maxima off zero must belong there by the compactness argument. This proves the bound after lifting by five.

The two bounded orbits of the construction attaining 31 used only the limiting function on bounded radii. They therefore persist also for $c=d=0$, with $k$ sufficiently large but fixed. This gives eleven Morse maxima, persisting in the full invariant family. The unrestricted fivefold case remains open in this note.

## Losing one angular term

Here is a bound requiring no smallness of the remaining angular term. For any invariant quartic with negative definite quadratic and leading terms, if **one of the two phase-dependent quartic coefficients vanishes**, there are at most **26** strict maxima. At generic coefficients in this family the bound also persists in a full open neighborhood, allowing both angular terms.

Exchange planes if necessary to assume the missing term is $\bar z w^3$ and its conjugate. Put $u=\bar z$, $v=\bar w$ as independent variables over the complex numbers, and homogenize with $h$. Write the full form (up to an irrelevant constant) as
$$
 -Az^2u^2-Bw^2v^2-ezuwv-cz^3w-\bar c u^3v
 +h(a u^2w+\bar a z^2v+bzw^2+\bar b uv^2)
 -h^2(mzu+nwv).
$$
In the chart $w=1$ the origin is a nonreal projective root of the four homogenized affine gradients. Use weights $2,1,3,4$ on $z,u,v,h$ respectively. The terms of least weight six are
$$
 -Az^2u^2-Bv^2-ezuv-cz^3-\bar c u^3v+h(a u^2+bz).
$$
The four partials in $z,u,v,w$, taken before setting $w=1$, have initial weights $4,5,3,6$. Generically their initial systems have no common point except zero. Indeed this is an open algebraic condition by substituting powers of fresh variables with the stated weights and using the ordinary homogeneous resultant. At $A=e=a=0$, $B=b=c=1$ the $v,z$ equations give $v=-u^3/2$, $h=3z^2$, the $u$ equation then gives $u^5=0$ and the $w$ equation gives $5z^3=0$.

Thus the local complex multiplicity is
$$
 \frac{4\cdot5\cdot3\cdot6}{2\cdot1\cdot3\cdot4}=15.
$$
To see it directly after the power substitution, homotope to the initial equations on a sufficiently small sphere. Ordinary radial scaling and compactness exclude a boundary zero uniformly in this homotopy, since the rescaled leading equations have none on the unit sphere. The initial homogeneous map has local degree equal to the product of its degrees by Bézout on perturbing the target. Divide by the degree of the power substitution. The conjugate projective point has the same multiplicity.

For generic coefficients the whole projective gradient intersection is finite. In detail, outside the coordinate axes at infinity where both products $zu,wv$ are nonzero, the leading gradients in the radial variables and the one surviving angle must vanish. Writing $t^2=wv/(zu)$ and $\xi=z^3w/(zu)^2$ gives the leading expression divided by $-(zu)^2$ as
$$
 A+et^2+Bt^4+c\xi+\bar c t^2/\xi .
$$
The two variables are independent local coordinates up to the remaining free angular direction. A singularity forces $c\xi^2=\bar c t^2$ and then a repeated root of $A+et^2+Bt^4\pm2|c|t$, excluded generically. If $zu=0$ the leading $w,v$ derivatives force $wv=0$ unless one of $z,u$ is nonzero and the corresponding $w$ or $v$ derivative is offset by its cube. More explicitly if $u=0$ and $w\ne0$ the $v$ derivative forces $v=0$ and then the $w$ derivative forces $z=0$. If $u=w=0$ the $w$ derivative forces $z=0$. Use conjugation for $z=0$. If $zu\ne0$ and $wv=0$, the derivative in the surviving variable among $w,v$ forces a nonzero cube to vanish. Thus the two isolated projective points above exhaust infinity. Any positive-dimensional projective component must meet infinity and would violate local isolation.

Consequently these two nonreal projective neighborhoods retain a total complex multiplicity of thirty under small arbitrary perturbations, leaving at most 51 real affine points. More precisely this last argument applies first at generic coefficients in the missing-term family. Even at exceptional limits it still gives the bound on strict maxima in that family by the usual perturbation preserving boundary gaps. No persistence at exceptional limits is asserted. For the count, perturb to real Morse points and use the same outward degree as before, giving at most $(51+1)/2=26$ maxima.

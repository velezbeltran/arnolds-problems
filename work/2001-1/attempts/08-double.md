# [2001-1](../../../catalog/2001/2001-1.json) · Projection from an infinite double point · 29 December 2026

**Candidate obstruction.** Suppose the projective sextic of a real quintic Hessian consists over the reals of ten isolated points. Write \(M\) for the symmetric cubic matrix obtained by homogenizing the three second derivatives. The number of rank-zero sites is the number of real roots of the leading quintic **counted with multiplicities**, minus two, even when some isolated points are at infinity. There is a further restriction at each double real leading root.

Choose that root as the \(x\) axis. Up to affine substitutions and scaling one can write
\[
 f=(y^2-1)x^3+B(y)x^2+C(y)x+D(y),\qquad
 \deg B\le3,\quad\deg C\le4,\quad\deg D\le5.
\]
If \(B\) is divisible by \(y^2-1\), translate \(x\) by an affine function of \(y\) to remove \(B\), updating \(C,D\). **This divisible case is impossible.** The proof uses an intermediate double cover if neither fiber has real points, and [a cubic resolvent](09-resolvent.md) if one does. It leaves the nondivisible case and the general question of ten isolated points unresolved.

## Counting the rank-zero sites

As in [08-robinson](08-robinson.md), all ten points are ordinary nodes, the complex sextic is irreducible and its normalization has genus zero. Off the real nodes \(\det M<0\), since a definite matrix would have nonvanishing trace along any path to the antipode avoiding the finitely many lifted nodes, whereas the entries have odd degree.

There is no rank-zero site at infinity. If \(M(p)=0\) there, write the leading form as \(F\). Differentiating \(D^2F(p)p=4\nabla F(p)\) shows that every variation of \(D^2F\) along the infinity line kills \(p\). The determinant therefore lacks a nonzero quadratic term on that line at the proposed rank-zero point, contradicting definiteness. Every real root of \(F\) has multiplicity at most two since a triple root forces the matrix to vanish.

Use \(Z=F_{xx}-F_{yy}+2i F_{xy}\) on the unit circle, and put \(P_0(\theta)=F(\cos\theta,\sin\theta)\). We have \(|Z|\ge|\Delta F|\), with \(Z\) never zero. For \(0<\epsilon\le1\) the expression
\[
 e^{-2i\theta} Z+(1-\epsilon)\Delta F
   =(40-25\epsilon)P_0-\epsilon P_0''+8iP_0'
\]
does not vanish. As \(\epsilon\) decreases to zero each simple root of \(P_0\) gives one crossing of the imaginary axis, and each double root gives two, both oriented clockwise in angle about zero. Indeed the real part near a double root has second derivative with the sign of \(P_0''\) and has the opposite value sign at the root. At its two zeros its derivative and \(P_0'\) have the same sign, by Taylor expansion at offsets \(\pm\sqrt{\epsilon/20}+O(\epsilon)\). No other crossings occur by compactness. Counting both antipodes, the winding is \(-r\) for \(r\) the real projective root count with multiplicities. Thus \(Z\) has winding \(2-r\). In the affine plane the analogous traceless field vanishes only at the rank-zero nodes, with index \(-1\) at each by [08-nodes](08-nodes.md). Its winding at large radius agrees with \(Z\), proving the count \(k=r-2\in\{1,3\}\).

## The two fibers

For a double leading root \([1:0]\), write \(f=A(y)x^3+B(y)x^2+C(y)x+D(y)\). Here \(A\) has degree two. The coefficient of \(x^4\) in the determinant is \(6AA''-9(A')^2\), strictly negative for every real \(y\) by the definite quadratic part at \([1:0:0]\). Evaluation where \(A'=0\) shows that \(A\) splits with distinct real roots. Normalize \(A=y^2-1\) and impose the divisibility in the statement so \(B=0\) after the shear. Put \(P=C'\), \(W=D''\), and write
\[
 -\det M=a x^4+b x^2-6A W x+P^2,\qquad
 a=12(2y^2+1),\quad b=6(A'P-A P').
 \tag{1}
\]
Here and below polynomials of degrees \(2,4,3,3\) in \(a,b,P,W\) are homogenized to those degrees when evaluating at \(y=\infty\). We have \(\deg P=3\). Otherwise the leading form is \(x^3y^2+d y^5\), and its Hessian changes sign near \((0,1)\) for \(d\ne0\), or the leading matrix vanishes there.

At \(e=\pm1\), (1) is \((6e x^2+P(e))^2\). An order-four real zero is impossible. If two real zeros occur, both must have \(M=0\), since \(\partial_y f_{xx}=12ex\ne0\) there and the derivative of the determinant is zero. This gives the exceptional pair of the statement and forces \(k=3\). Henceforth suppose both fibers have **no** real zero. Thus \(eP(e)>0\). All rank-zero sites now occur at \(x=0\), where the real roots of \(P\) give exactly these sites. Indeed \(f_{xx}=6Ax,\ f_{xy}=3A'x^2+P\), and a real zero at \(x=0\) requires \(W=0\) by the determinant gradient. At these roots \(P'\ne0\) by the ordinary quadratic part on \(x=0\), and \(b=-6A P'>0\). Thus \(P\) is squarefree, including over the complex numbers.

Projection by \(y\) from the infinite node has degree four on the normalization over \(\mathbb C\), equivalently by irreducibility of (1) over \(\mathbb C(y)\). Both fibers \(y=\pm1\) consist there of two points of multiplicity two. The affine points are smooth since all singularities are real and the projection has already used the two intersections at the center of projection. Therefore \(A=y^2-1\) has even divisor on the rational normalization and is a square there, by factoring into linear factors in a rational parameter. This gives the intermediate field \(\mathbb C(y,z)\), \(z^2=A\). The map to this conic has degree two.

The trace of \(x\) to the conic has no finite poles. In fact the only possible finite poles of \(x\) lie over the two simple roots of \(a\). Near either, setting \(u_*=1/x\) in (1) gives \(a=O(u_*^2)\). The order of ramification over \(y\) is at least twice the pole order. The conic is unramified there, so the index is exactly two and the pole simple. Summing the two local conjugates removes the simple pole. At infinity \(x/y\) is bounded by the monic equation in that variable, so the trace grows at most linearly. Its sum with the conjugate under \(z\mapsto-z\) is zero since the \(x^3\) coefficient vanishes. Thus the trace is \(-h z\) for a constant \(h\). Indeed an anti-invariant rational function regular at finite points is \(z\) times a polynomial in \(y\), also at the two branch values.

## The even quartic case

If \(h=0\), the conjugate quadratic factors are even in \(x\), so \(W=0\). Every remaining node off the axis and away from the projection center comes in a pair with the same \(y\), and requires a double root of
\[
 b^2-4aP^2=A J,\qquad \deg J\le6 .
\]
Indeed the quadratic in \(x^2\) has a repeated positive root there and its minimum value is stationary. This also applies at \(y=\infty\) using \(x/y\), and \(J\) cannot vanish identically by irreducibility. The count \(k=1\) requires four pairs, impossible. For \(k=3\) the three pairs exhaust the sextic, giving \(J\) constant sign. But at successive roots of \(P\), \(J=b^2/A\) alternates in sign because \(b=-6AP'>0\). This excludes both possibilities.

## The two non-even factors

Let \(h\ne0,\ H=h^2\). Comparing the factors \(x^2+h z x+R+S z\) and its conjugate gives
\[
 R=\frac{b+H A a}{2a},\quad S=\frac{3 W}{a h},\qquad
 (b+H A a)^2=4aP^2+36A W^2/H.                         \tag{2}
\]
At any real root of \(P\) we have \(H=6P'/a\), ruling out three such roots. In the remaining case \(P\) has just one real root \(u\in(-1,1)\) and \(H>0\).

The discriminant of the first quadratic is
\[
 -N/a,\quad N=2b+HAa+12Wz/h.
\]
The double cover of the conic is branched at exactly two points. For example a degree-two rational function of a parameter on the normalization has derivative numerator of degree two homogeneously, counting ramification also at poles. The two poles of \(x\) above the distinct roots of \(a\) already give these two points. Thus the divisor of the norm of the discriminant to the \(y\) line is odd precisely at the two roots of \(a\). This follows by adding orders over points of each fiber, including a single order at a branch value of the conic. By (2) that norm is \(K/a\) where
\[
 K=16P^2-4H A b-3 H^2 A^2 a .                         \tag{3}
\]
Hence \(K\) must be a square polynomial over \(\mathbb C\).

## A univariate obstruction to (3)

Write \(P=(y-u)P_2,\ P'-2H(2y^2+1)=(y-u)R_1\) and \(W=(y-u)W_2\). Substituting in (2) gives
\[
 W_2^2/H=\tfrac43 P_2^2-4yP_2R_1+A R_1^2
   =(\tfrac2{\sqrt3}P_2-\sqrt3 yR_1)^2-(2y^2+1)R_1^2 .
\]
If \(R_1=0\), then \(W\) is proportional to \(P\), yielding two further complex singular points on \(x=0\), impossible. Otherwise the two real polynomial factors of the difference of squares on rearranging have degree at most two, and one is divisible by the irreducible \(2y^2+1\). Consequently
\[
 P_2=\tfrac32 y R_1+c(2y^2+1)+d R_1^2,\qquad cd=3/16 .
\]
Set \(dR_1=Xy+Y,\ t=dH\), and let
\[
 U=8X^2+8X+3,\quad V=-24X^2-16X-1,\quad
 T=12X^2+14X+3,\quad t_0=24X^2+28X+9 .
\]
Comparing coefficients in \(dP'=2t(2y^2+1)+(y-u)(Xy+Y)\) gives
\[
 32t=t_0,\qquad uU=8Y(1+2X),\qquad
 T/8=Y^2-uY(1/2+2X)=Y^2 V/U .
\]
Here \(U,t_0>0\), and \(V\ne0\) since \(V,T\) are coprime. If \(Y=0\), then \(u=0\), \(P\) is odd and \(W\) is odd by the two factors above. The potential is centrally odd up to affine summands. Such a Hessian cannot have ten isolated projective zeros. Indeed the [radial discriminant proof](08-nine.md) also applies projectively in this situation. Off the center, along every projective direction the equation is quadratic in the squared radial coordinate after division by the central double point. A finite positive double root yields a pair of isolated sites and costs two orders of the angular octic. A site at infinity costs at least one order since the leading sextic and its first angular derivative vanish there. If the octic is identically zero the finite double roots would continue, and only the zeros of the nonzero leading sextic at infinity are possible.

For \(Y\ne0\) put \(e=4VY\), so \(e^2=2TUV\) and \(u=2e(1+2X)/(UV)\). The [exact check](../experiments/08-double.py) scales \(P,H\) together by \(32dUV^2\), using the following expression before clearing denominators:
\[
 dP=\tfrac{X+4t}3 y^3+\tfrac{Y-uX}2 y^2+
     (2t-uY)y-u(3/16+Y^2).
\]
This only scales \(K\) by a nonzero square. If \(K\) is the square of a cubic or lower, differentiating its square root four times forces
\[
 8K^3K^{(4)}-16K^2K'K'''-12K^2(K'')^2+36K(K')^2K''-15(K')^4=0.
\]
The constant coefficient in \(y\) and the linear coefficient divided by \(e\) are polynomials in \(X\). The script computes their primitive gcd by integer pseudo-division, obtaining \(U^4 V^6 t_0\). This is nonzero, a contradiction. Run with assertions enabled from the repository root.

~~~sh
python3 work/2001-1/experiments/08-double.py
~~~

This excludes the case with neither exceptional fiber. A fiber containing two real rank-zero points would lose both ramification contributions after normalization. The intermediate double cover proof does not extend to that case.

## The exceptional pair · sharpening with the resolvent

**Candidate strengthening in collaboration with reviewer 09.** Even the exceptional pair is impossible. Therefore at a real double root of a quintic giving ten isolated projective Hessian points, the indicated divisibility **cannot** occur. This part uses [the resolvent lemma](09-resolvent.md) and a separate integer coefficient check below.

Reflect \(y\) and rescale \(x,f\) so the exceptional pair is \((\pm1,1)\). At these rank-zero points \(P(1)=-6,\ P'(1)=-2,\ W(1)=0\). The other exceptional line \(y=-1\) has no real points, hence \(P(-1)<0\). There is exactly one more rank-zero site, of the form \((0,u)\), with \(P(u)=W(u)=0\) and \(-6A(u)P'(u)>0\). As before \(P\) is cubic and all real roots are simple. Since \(k=3\), its leading quintic splits over the reals including multiplicities. In particular the coefficient of \(y^3\) in \(P\) is strictly negative. Indeed the residual monic cubic in \(x/y\) has no quadratic term and splits, with at least two distinct roots. Therefore \(u<-1\).

Put \(w=1/(1-u)\in(0,1/2)\) and \(v=y-1\). Then
\[
 P=-6(1+wv)(1+(1/3-w)v+\beta v^2),\qquad
 W=(1+wv)v(m+nv)
\]
with \(\beta>0\). At either sign \(\sigma=\pm1\), the quadratic part of \(\det M\) at \((\sigma,1)\) in the coordinates \(h=x-\sigma,v\) is
\[
 -144(h+\sigma v/6)^2 +12(P''(1)+\sigma m-1)v^2 .
\]
The residual leading cubic is \(X^3-3w\beta X/2+wn/20\), where \(X=x/y\). Its discriminant is nonnegative. Together these facts give
\[
 |m|<1+12\beta+4w-12w^2,\qquad n^2\le200w\beta^3. \tag{4}
\]

Use \(T=1/(y+1)\). Write \(a_0>0,c_0\in\mathbb R,d_0,e_0>0\) for the parameters of the rational function
\[
 T(t)=a_0 t+c_0-d_0/t-e_0/(t+1)
\]
in the resolvent proof, using the unscaled \(T\) here. Let \(A_1,A_2\ge0\) be the normalized slopes there. The identities at \(y=-1\) give
\[
 \begin{aligned}
 q&=4\beta+2w+1/3,\qquad g=(4\beta+w-1/3)/q,\\
 D_*&=A_1-A_2=\tfrac16+\tfrac{P'(-1)}{2P(-1)}
        =\tfrac16+\tfrac{w}{2(1-2w)}-\tfrac g2,\\
 A_1 A_2&=-\frac{3W(-1)^2}{8P(-1)^3}
    =\frac{(m-2n)^2}{144(1-2w)q^3}.
 \end{aligned}                                                   \tag{5}
\]
For instance the slopes multiplied by \(C_*=-2P(-1)/3\), with the second slope negated, are the roots of the quadratic obtained by substituting \(\lambda=(y+1)\xi\) into the cubic resolvent and taking the coefficient of \((y+1)^2\).

The sum and reciprocal sum of the nine positive collision parameters are
\[
 \begin{aligned}
 S&=-2-(4c_0-1+A_1-2A_2+d_0-e_0)/a_0,\\
 S'&=-2+(4c_0-3e_0-1+2A_1-A_2-a_0)/d_0.
 \end{aligned}                                                     \tag{6}
\]
In particular the positive preimage \(z\) of \(T=1/2\) occurs twice and the positive preimage \(r\) of \(T_u=-w/(1-2w)\) at least once. Consequently
\[
 a_0 S>2a_0 z>1-2c_0,\qquad
 d_0 S'>d_0/r>c_0-e_0-T_u .
\]
By (5)–(6) these imply, respectively,
\[
 A_2>2a_0+2c_0+d_0-e_0+D_*,\qquad
 A_2>2d_0-3c_0+2e_0+2/3+a_0+g.
\]
Combine with weights three and two and discard the positive \(8a_0+7d_0+e_0\). Thus
\[
 A_2>C_0=(3D_*+4/3+2g)/5 .
\]

In fact (4) and (5) force the strict reverse. To check it put \(t=w/(1-2w)\) here only. Then
\[
 C_0=(11+9t+3g)/30,\qquad C_0+D_*=(16+24t-12g)/30
\]
are both positive since \(-1<g<1\). We show \(A_1A_2<C_0(C_0+D_*)\), enough because \(A_1=A_2+D_*\). Set
\[
 \begin{aligned}
 U&=1+2t,\qquad Q=12\beta U+6t+U,\quad G=12\beta U+3t-U,\\
 X&=(11+9t)Q+3G,\qquad Y=(16+24t)Q-12G,\\
 M_0&=(1+12\beta)U^2+4tU-12t^2,\qquad N_0=800t\beta^3 U^3 .
 \end{aligned}
\]
Here \(Q=3Uq,\ G/Q=g,\ U^2|m-2n|\le M_0+\sqrt{N_0}\). Clearing positive denominators reduces the claim to
\[
 4QXY>675(M_0+\sqrt{N_0})^2 .
\]
Indeed \(J=4QXY-675(M_0^2+N_0)\) and \(J^2-4(675)^2M_0^2 N_0\) have respectively 24 and 77 nonzero coefficients, all positive, including constants 221 and 48841. Run [the integer check](../experiments/08-fibers.py) with assertions enabled.

~~~sh
python3 work/2001-1/experiments/08-fibers.py
~~~

The contradiction treats the final case, conditional on the resolvent lemma. It does not exclude a general \(B\) at a double leading root.

## Alternative verification by varying the two functions

For an independent check, the inequalities needed from (6) can be deduced by perturbation, bypassing the separate imprimitive and higher-ramification cases. This is an alternative to the corresponding arguments of [09-resolvent](09-resolvent.md), using the same divided difference. The perturbation is **only** of the map from the normalization. It need not preserve the Hessian condition.

On the complex parameter sphere with its fixed-point-free real structure, \(T=1/(1+y)\) has two conjugate double poles, by the perfect square fiber at \(-1\). The second coordinate \(X=xT\) has the same double poles and two further simple poles above the projective center, where the line \(y=-1\) is transverse to the two branches. The latter points are ramified for \(T\), by (1) in \(1/x\), with values \(\alpha,\bar\alpha=(2\pm i\sqrt2)/3\).

Vary \(T\) through nearby real functions with the same poles and orders, making the four other ramification points simple with distinct values. Indeed over the complex numbers the available variation in a parameter \(s\) with poles at \(0,\infty\) consists of Laurent powers \(-2\) through 2. For \(s^2+s^{-2}+\epsilon s\) the four finite critical values separate by their distinct first variations. Thus the exceptional condition is proper algebraic and the real form of the system is Zariski dense. Move the two simple poles of \(X\) to a conjugate pair of ramification points tending to the originals. Such points exist by continuity of polynomial roots. Move the poles by replacing the denominator in any chart avoiding them at infinity, then average with the real conjugate. Subtract one quarter of the trace over \(T\) to retain zero sum on fibers. This trace is affine in \(T\) since the simple poles cancel under ramified summation, and growth at the double poles is at most linear in \(T\). It tends to zero by evaluation on two fixed generic fibers of the original trace-free map. Write \(\alpha,\bar\alpha\) now for the moving pair of values.

All nine real nodes away from the center persist in the \((T,X)\) chart, including any originally on the infinity line. Indeed on a neighborhood of either preimage the two real equations \(\Im T=\Im X=0\) have invertible Jacobian by the distinct conjugate tangent lines. Two resulting nodes have values tending to \(1/2\), and one has value tending to \(T_u\).

For the perturbed cover the four finite branch permutations are transpositions generating a transitive group since the infinity loop is the inverse of their product. Thus the group is symmetric. The four sheets have distinct generic \(X\) values since equality would force all equal, impossible by the simple poles. As in the cited proof, the three pairings have connected degree-three cover with four simple ramifications and none over infinity. Hence it is rational. All three pairings are real over real \(T\), since conjugation has no fixed sheet. The square of a pair sum \(\Lambda\) has one branch with leading quadratic growth \(-C_*T^2\), pairing together sheets near the same pole, since their limiting ratios \(X/T\) are nonzero opposite imaginary numbers. The two other branches have at most linear growth and odd order at infinity because a turn exchanges the pairs and negates their sum. Thus as before use \(t=-1,0,\infty\) for these poles of \(T\), taking the quadratic branch first and choosing orientation so \(a_0,d_0,e_0>0\). The positive interval is the conjugate pairing.

Define \(A_1,A_2\) and \(\gamma\) by the expansions
\[
 \Lambda_\infty=C_* A_1 T+O(1),\qquad
 \Lambda_0=-C_* A_2 T+O(1),\qquad
 \sum\Lambda=-C_*(T^2+\gamma T)+O(1).
\]
These coefficients are continuous in the limit by the local expansions in \(1/\sqrt T\) at the two fixed poles. The slopes have the indicated opposite weak signs, so their limits are uniquely assigned even if one vanishes. Thus (5) holds in the limit and \(\gamma\to1/3\) by the original trace \(-2T^2 b/a\).

Use the degree-nine polynomial of [09-resolvent](09-resolvent.md) unchanged with the moving \(\alpha\). Only the simple transposition case of its pole argument is needed. In its expansion the term \(-1\) in each numerator of (6) is replaced by \(\gamma-2\Re\alpha=-1+o(1)\), from the linear terms of the quadratic branch and the two pole factors. All nine roots are accounted for by the persisting nodes. For each positive inverse \(z_i\) near the two exceptional **values** (meaning \(T(z_i)\to1/2\)), use \(a_0z_i>T(z_i)-c_0\). For the inverse \(r\) of the value tending to \(T_u\), use \(d_0/r>c_0-e_0-T(r)\). The two bounds following (6) therefore hold with additive errors tending to zero. Take the same weighted combination and discard \(8a_0+7d_0+e_0\) **before** passing to the limit. No boundedness assumption on the varying coordinate parameters is needed. The resulting \(A_2\ge C_0\) still contradicts the strict integer check.

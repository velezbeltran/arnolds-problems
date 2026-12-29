# [2001-1](../../../catalog/2001/2001-1.json) · Small quartics that cannot be removed by translation

**29 December 2026 · candidate partial theorem.** The target is ten regular compact ovals of the affine Hessian determinant for one quintic, within the wider problem on printed pp. 137–138. The result below excludes them locally even for quartic terms transverse to the translation orbit. The first unresolved regime is a quartic term of comparable size to the other normalized coefficients. The local theorem excludes neither that regime nor the approach to a nonsplit or repeated leading quintic.

## Statement

Let \(F\) be a real binary quintic with **five distinct real linear factors**. Write \(B,C\) for arbitrary homogeneous cubic and quadratic forms, respectively, not both zero. There is a coefficient neighborhood of
\[
 f_0=F+B+C
\]
such that the Hessian zero set of every quintic in the neighborhood has at most **nine regular ovals**. Perturbations can change every coefficient, including the quartic. An affine linear summand never matters.

By scaling \(x,y\) and the whole potential, this is uniform over compact sets of strictly split leading forms. Specifically, in any fixed coefficient norms, for \(F\) in such a compact set there is \(\epsilon>0\) such that the same conclusion holds for \(F+A+B+C\) whenever
\[
 \|A\| < \epsilon \max(\|B\|^{1/2},\|C\|^{1/3})
\]
and \(A\) is homogeneous quartic. Substitute \(X=rU\), divide by \(r^5\) and take \(r\) to be the maximum on the right without \(\epsilon\). The normalized lower pair belongs to a compact set avoiding zero. Take a finite subcover or argue by sequential compactness. This also works after any translation for which the displayed test holds.

## Directional counting input

We use the [directional fibration argument](10-fibration.md), in particular its generic density and critical point count. For \(v\in\mathbb{RP}^1\) let \(G_v\) be \(D_v^2 f\) homogenized to a ternary cubic. Let \(R\) be the resultant of its three partial derivatives. This is a binary form of degree 24 since the three derivatives are quadratic in \(v\) and the resultant has degree four in each row of quadrics. For the determinant implementation see [Cox, Little and O'Shea, *Using Algebraic Geometry*, 2nd ed., Ch. 3, §2, p. 89, (2.8)](https://doi.org/10.1007/b138611) as cited in that note. We need the following consequences.

* If \(R\ne0\), ten regular ovals require at least 18 real projective roots counted with multiplicity.
* It suffices in any open family to exclude 18 real singular fibers for the generic coefficients of the note. Indeed such coefficients give distinct simple direction roots, and any selected regular ovals survive a further sufficiently small perturbation. The root test uses both signs of the Morse indices, so no restriction on nesting is needed.

At \(f_0\), in affine coordinates \(X=(x,y)\),
\[
 G_v(X,1)=h_v(X)+L_v\cdot X+q_v,\quad h_v=D_v^2F,\quad
 L_v=2\nabla B(v),\quad q_v=D_v^2 C .
\]
Each \(h_v\) for real \(v\ne0\) is a binary cubic with three simple real factors by Rolle. In particular there is no real direction with a singular point of the fiber at infinity.

## When the resultant is nonzero

The binary octic \(D(v)=\operatorname{disc}(h_v)\) has no real root. Every complex root gives a singular \(G_v\) at infinity, since there is no term linear in the homogenizing variable. Moreover \(D\) divides \(R\) with multiplicities. To see this, perturb the family \(h_v\) in the full space of binary cubics with quadratic dependence on \(v\), retaining the missing quartic term of the potential in the sense that \(G_v=h_v+z^2L_v\cdot X+q_v z^3\). Generically \(D\) is squarefree. For example
\[
 h_{s,t}=s^2(x^3-3xy^2)+t^2(3x^2y+y^3)
\]
has discriminant \(108(s^8-s^4t^4-t^8)\). Thus divisibility is clear after perturbation, and it passes to the limit by ordinary polynomial division in a chart with the leading coefficient of \(D\) nonzero.

It follows that \(R\) has at most sixteen real roots counted with multiplicity. The same bound holds for nearby quintics by continuity of the multiset of roots on the complex projective line, retaining at least eight nonreal roots. This finishes this case.

## An elementary lemma about the leading Hessian

For a strictly split binary form \(P\) of degree \(d=4\) or \(5\), its Hessian determinant is squarefree over the complex numbers unless \(P\) becomes a multiple of \(\operatorname{Re}(x+iy)^d\) after a real linear substitution.

Indeed that determinant is strictly negative on nonzero real vectors, by the logarithmic derivative and strict Cauchy–Schwarz argument in [the paper](../paper.tex), §6. Let \(u\) represent a multiple complex projective root, and let \(v\) span the kernel of \(D^2P(u)\). Rank zero would imply \(\nabla P(u)=0\) by Euler, impossible for simple roots. For the same reason \(u,v\) are independent. Write \(T\) for the polarized symmetric tensor of \(P\), suppressing repeated entries as powers. Rank one and the derivative of the determinant give
\[
 T(u^{d-2},v,\cdot)=0,\qquad T(u^{d-3},v,v,\cdot)=0.
\]
The latter uses that the adjugate of the rank-one matrix is proportional to \(vv^t\). By independence, \(T(u^{d-3},v,\cdot,\cdot)=0\). Thus \(D_u^{d-3}P\) is a pure cube, since differentiation in direction \(v\) kills it.

In the basis \(u,\bar u\), put \(c_j=T(u^{d-j},\bar u^j)\), so \(c_{d-j}=\bar c_j\). The first four coefficients \(c_0,c_1,c_2,c_3\) in binomial convention form a pure cube. If \(c_0=0\) then \(c_1=c_2=0\) and conjugacy makes all coefficients zero. Otherwise \(c_j=c_0 r^j\) for \(0\le j\le3\). If \(r\ne0\), then \(|c_1|=|c_3|\) for \(d=4\), or \(|c_2|=|c_3|\) for \(d=5\). Thus \(|r|=1\) and conjugacy extends the same progression to the full form, a pure power, impossible. If \(r=0\) only the two conjugate pure powers survive. This gives the claimed real normal form.

## Identically singular directional family

Suppose \(R\equiv0\). We claim there is a **common real point** \(p\ne0\) satisfying
\[
 D^2 f_0(p)=D^3 f_0(p)=0.
\]
First suppose \(\det D^2F\) is squarefree. Then the affine sextic \(\det D^2 f_0\) is squarefree too, because a repeated factor would give a repeated leading factor. It has only finitely many complex singular points. We have \(B\ne0\), since if \(B=0\), a real direction with \(q_v\ne0\) gives a smooth cubic by squarefreeness of \(h_v\).

On an open arc of real directions where \(L_v\ne0\), the affine critical points of \(G_v\) over \(\mathbb C\) are simple. In fact put \(h_v\) in the real normal form \(x^3-3xy^2\). In complex coordinates \(x\pm iy\) the two critical equations are independent squares equal to nonzero conjugate constants. Hence four critical points vary locally analytically. At every direction one has zero critical value. On a smaller arc one branch has identically zero value by analyticity. Denote it by \(p(v)\). Differentiating the zero value shows that the angular derivative also vanishes. Consequently \(D^2 f_0(p(v))v=0\), and the two spatial derivatives of \(G_v\) imply that \(p(v)\) is singular on the determinant curve. This follows directly from the adjugate formula, also at rank zero. By finiteness the branch is constant. Polynomial dependence on \(v\) now gives the claimed two tensor identities at this common point over \(\mathbb C\).

In the exceptional harmonic case take complex coordinates in which \(F=x^5+y^5\). Write \(v=(s,t)\). The critical equations are
\[
 60s^2 x^2=-L_{v,1},\qquad 60t^2y^2=-L_{v,2}.
\]
Every critical zero also satisfies \(2(L_{v,1}x+L_{v,2}y)+3q_v=0\). As \(s\to0,t=1\), the second term remains bounded. If \(L_{(0,1),1}\ne0\), the first term diverges in modulus, a contradiction. A singular point must exist and be affine for \(st\ne0\) by the resultant and squarefreeness of \(h_v\). The swapped argument gives \(L_{(1,0),2}=0\). These conditions kill both mixed terms of \(B\). Thus the critical equations have a fixed finite solution set independent of \(st\ne0\), and some point must have zero critical value identically. Again both tensor identities follow.

At a common point, Euler's identities imply
\[
 D^2 B(p)=-3 D^2F(p),\qquad D^2 C=2D^2F(p).
\]
Thus \(p=0\) would force \(B=C=0\), and \(C=0\) would force \(D^2F(p)=0\), impossible away from zero. To see that the common point is real, return to a real direction with \(q_v\ne0\) and \(L_v\ne0\). The four critical points of the normalized cubic above consist of two real and two purely imaginary points. Indeed the square coordinates are roots of conjugate constants, with matching or opposite signs. A purely imaginary point cannot satisfy \(2L_v\cdot p+3q_v=0\). This proves the claim.

Taylor expansion about \(p\) therefore gives, up to affine terms,
\[
 f_0(p+X)=F(X)+D_p F(X).
\]
The quartic \(P=D_p F\) is strictly split by Rolle.

## Rescaling the common point

For real unit \(v\), the two critical points of \(G_v\) at \(f_0\) are exactly \(p,-p\). Indeed \(p\) solves the equations, the equations are even and \(L_v\ne0\) since \(\nabla h_v(p)\ne0\). Both are saddles. Their critical values are zero and \(2q_v\), respectively. The binary quadratic \(q_v\) has two simple real projective roots since \(D^2 C=2D^2 F(p)\) is indefinite. For all nearby quintics the critical points continue smoothly, uniformly in \(v\). No others can appear, as the gradient of the highest cubic is uniformly nonzero on the product of real unit circles in the direction and the spatial variable. Only two singular directions are possible near the branch \(-p\) by the simple roots.

It remains to count the branch at \(p\). Suppose a sequence of generic counterexamples tends to \(f_0\), and express each near \(p\) in local coordinates. Translate its center by a further \(o(1)\) so that its cubic coefficient lies in a fixed linear complement to
\(\{D_a P:a\in\mathbb R^2\}\) in binary cubics. This is possible by the implicit function theorem, as the differential in translation is precisely \(a\mapsto D_a P\), an injection. The potentials now have parts \(F_j,P_j,B_j,C_j\) of degrees 5 down to 2, with \(P_j\to P\), \(B_j,C_j\to0\). We can assume
\[
 \rho_j=\max(\|B_j\|,\sqrt{\|C_j\|})>0
\]
since otherwise every directional cubic would be singular. Rescaling by \(X=\rho_j U\) and dividing by \(\rho_j^4\), we obtain after a subsequence the limit
\[
 P(U)+B_*(U)+C_*(U)
\]
with \((B_*,C_*)\ne(0,0)\) and \(B_*\) in the same complement. The quintic term tends to zero.

Each limiting directional polynomial is quadratic in \(U\), with invertible indefinite matrix \(M_v=D^2 D_v^2 P\) by Rolle. Write its linear term as \(\ell_v\) and constant as \(c_v\). The critical value is
\[
 c_v-\tfrac12 \ell_v^t M_v^{-1}\ell_v .
\]
Its numerator after multiplication by \(\det M_v\) has degree six. It is not identically zero, as follows.

* If \(\det D^2P\) is squarefree, the finite singular-locus argument above gives a common critical zero \(u\), real since the linear critical system is real and invertible. Then \(D^3(P+B_*)(u)=0\), i.e. \(B_*=-D_uP\). The complement forces \(u=0\), then \(B_*=C_*=0\), impossible.
* Otherwise put \(P=x^4+y^4\) in conjugate complex coordinates using the lemma. The quadratic terms in the directional polynomial are \(12s^2 x^2+12t^2 y^2\). An identically zero critical value would imply \(c_v=\ell_{v,1}^2/(48s^2)+\ell_{v,2}^2/(48t^2)\). Taking the two coordinate limits as above forces both mixed coefficients of \(B_*\) to vanish. Thus \(B_*\) is in the complexified span of derivatives of \(P\), and hence in its real span by taking real parts in the original coordinates, which forces \(B_*=0\), and then \(C_*=0\).

The rescaled critical point continues smoothly by uniform invertibility on the real direction circle. After reversing the scaling it is precisely the unique branch near \(p\). Its rescaled critical value converges with all angular derivatives. A zero of order \(k\) in the limiting value therefore permits at most \(k\) zeros nearby by Rolle. Compactness excludes additional zeros. Thus at most six projective singular directions occur near this branch, for a total of at most eight, below the 18 required. In fact this exceptional limit allows at most five ovals nearby. This completes the neighborhood argument.

## Scope and checks

The calculation uses the directional root test from the companion proof, elementary tensor identities, and analytic continuation of nondegenerate critical points. There is no numerical assumption. The directional-fibration reviewer checked the classification and rescaling internally. No external review is claimed. The argument gives no explicit value of the neighborhood radius and does not cover a repeated leading factor in the neighborhood statement.

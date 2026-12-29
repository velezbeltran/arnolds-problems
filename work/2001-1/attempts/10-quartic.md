# 2001-1 · Neighborhoods dominated by a split quartic

**29 December 2026 · candidate partial theorem.** This addresses ten or eleven regular compact Hessian ovals for quintics, a subproblem of Arnold's question on pp. 137–138. The first missing regime here is a quartic with nonsplit directional quadratics, or with lower terms too large for the local argument. The conclusion is complementary to [the small-quartic theorem](06-nonremovable.md). It uses the translation and quartic critical numerator of that argument and [the directional root test](10-fibration.md).

## Statement

Take any squarefree real homogeneous quintic \(F\) and any binary quartic \(A\) with four distinct real factors. Throughout a coefficient neighborhood of \(F+A\), even with all coefficients allowed to vary, the affine Hessian determinant has at most **nine regular compact ovals**. In particular there is no leading sign requirement on the quintic Hessian. The result is unchanged by affine translations and by adding affine terms.

The proof needs only the following property of the top form. With \(h_v=D_v^2 F\) and \(Q_v=D_v^2 A\), the homogeneous binary resultant
\[
 E(v)=\operatorname{Res}_{x,y}(h_v,Q_v)
\]
must not vanish identically. Its degree in \(v\) is ten. Here and below the convention for this resultant may change a universal sign.

## Why squarefreeness suffices

The biform \(h_v(X)\) is irreducible over the complex numbers for every squarefree \(F\). Indeed a factor depending only on \(X=(x,y)\) would give a projective zero of every entry of \(D^2F\), contradicting simplicity of the binary roots by Euler's identity. A factor depending only on \(v\) would give a direction in which \(D_v^2F\) vanishes identically, forcing a fourth power factor by taking that direction horizontal. Any remaining factorization has bidegrees \((1,1),(2,1)\) in \(X,v\), since factors of a bihomogeneous polynomial are bihomogeneous. The bilinear factor is nondegenerate by what was just proved. It would give an invertible linear map \(T\) such that
\[
 (TX)^t D^2 F(X) (TX)=0
\]
identically. Change coordinates simultaneously on \(X,v\) so that \(T\) is upper triangular with diagonal \(\lambda,\mu\). For a nontrivial Jordan block the operator on quintics on the left is triangular with diagonal \(20\lambda^2\), impossible. In the diagonal case, on \(x^n y^{5-n}\) its eigenvalue is
\[
 n(n-1)\lambda^2+2n(5-n)\lambda\mu+(5-n)(4-n)\mu^2.
\]
The coefficients for \(n=0,5\) must vanish, so both \(n=1,4\) must occur by squarefreeness. Their eigenvalues cannot both vanish since they require \(2\lambda+3\mu=3\lambda+2\mu=0\). This proves irreducibility. Hence \(h_v,Q_v\) cannot share a factor over the rational function field in \(v\), by Gauss's lemma, proving the claim about \(E\).

## Initial term of the discriminant

Write \(R(G)\) for the six-row determinant of [the directional test](10-fibration.md) for a ternary cubic \(G\). Put \(M=D^2Q\), where \(Q\) is a binary quadratic. For a binary cubic \(h\), linear coefficient column \(L\), scalar \(q\) and parameter \(r\), I obtain
\[
 R(h+zQ+r z^2 L^t X +r^2 q z^3)=
 C r^2 (\det M)^2\operatorname{Res}(h,Q)
 \left(q\det M-\tfrac12 L^t\operatorname{adj}(M)L\right)+O(r^3)
\]
with an absolute nonzero constant \(C\). This is a polynomial coefficient identity.

To check it, first consider the derivative \(D(h,Q)\) of \(R(h+zQ+c z^3)\) in \(c\) at zero. Since \(h+zQ\) is singular at \((0,0,1)\), every derivative in \(h,Q\) is zero there. For invertible \(M\), derivatives in \(z^2 L^t X\) vanish too by translating \(X\) by \(z\) times a constant vector. Indeed \(R\) transforms by \((\det T)^{12}\) under a three-variable substitution \(T\). The quadrics basis contributes exponent four, the first three gradient rows one, and the last three rows seven from the Hessian determinant and gradient transformation.

Over the complex numbers normalize \(Q=xy\). A shear of \(z\) by a binary linear form removes both mixed terms of \(h\). It does not change \(D\) since the change in the varying \(z^3\) term involves only the zero derivatives just listed. Write the remaining cubic as \(a x^3+b y^3\). For \(G=a x^3+b y^3+xyz+c z^3\), the Hessian determinant is
\[
 J=(216abc+2)xyz-6(ax^3+by^3+cz^3).
\]
The six rows split into three two-by-two blocks, giving \(R=\pm abc(648abc+24)^3\). Thus \(D=\pm24^3 ab\), a fixed nonzero multiple of \((\det M)^3\operatorname{Res}(h,Q)\) at \(Q=xy\). Both sides transform with exponent twelve under two-variable linear substitutions since the binary resultant has exponent six, directly by factoring the forms into linear factors. The formula for \(D\) follows generally by density.

Finally translate \(X\) by \(-r z M^{-1} L\). The coefficient of \(z^2 X\) becomes \(O(r^2)\). The constant coefficient in the affine chart becomes
\(r^2(q-\tfrac12 L^t M^{-1}L)+O(r^3)\). Changes in the quadratic part do not affect the leading coefficient, by the vanishing derivatives for every nonsingular quadratic part shown above. This proves the identity, first for invertible \(M\) and then polynomially.

## Applying the identity

Suppose counterexamples tend to \(F+A\). We may take them with nonzero directional determinant by density and persistence of regular compact ovals. Translate each by a vector tending to zero to arrange that its cubic part lies in a fixed linear complement to \(\{D_u A\}\). The derivative in the translation parameter at the limit maps \(u\) to \(D_u A\), an injection, so this follows by the implicit function theorem. Write the resulting potentials up to affine terms as
\[
 F_j+A_j+r_j B_j+r_j^2 C_j
\]
with parts of degrees five down to two, \(r_j\to0\) positive and \(\max(\|B_j\|,\sqrt{\|C_j\|})=1\). Both lower terms cannot vanish together by nonzero directional determinant. After a subsequence \(B_j,C_j\) converge to \(B,C\).

Apply the identity in direction \(v\), with \(L_v^t X=D_v^2 B\), \(q_v=D_v^2 C\) and \(M_v=D^2 Q_v\). The directional determinants divided by \(r_j^2\) converge coefficientwise to
\[
 C_0\,(\det M_v)^2 E(v) N(v),\qquad
 N(v)=q_v\det M_v-\tfrac12 L_v^t\operatorname{adj}(M_v)L_v ,
\]
where \(C_0\ne0\). By Rolle, \(Q_v\) is split simple for every real direction, hence \(\det M_v\) never vanishes on the real direction circle. The sextic \(N\) is nonzero by the quartic critical numerator proof in [06-nonremovable.md, Rescaling the common point](06-nonremovable.md). That proof uses only strict splitting of the quartic, the derivative complement and \((B,C)\ne(0,0)\). In the harmonic exceptional case, membership of the real cubic in the complexified derivative span implies membership in its real span by taking real parts in the original coordinates.

The nonzero product has at least eight nonreal roots counted with multiplicity from its first factor. By continuity of roots on the complex projective line the same holds for all sufficiently large \(j\), leaving at most sixteen real directions with multiplicities. The root test requires at least eighteen, a contradiction.

## Extension to a nowhere-zero quartic Hessian

The same proof works whenever \(\det D^2 A\) has no real projective root, of either sign. Indeed \(M_v=2D^2 A(v)\) by polarization, so the first factor still contributes eight nonreal roots. Only the nonvanishing of \(N\) needs attention. If \(\det D^2 A\) is squarefree the finite singular-locus proof in [06-nonremovable.md](06-nonremovable.md) applies verbatim since every real \(M_v\) is invertible.

If \(A\) is squarefree but its Hessian is not, the same pure-cube argument as in the elementary lemma of that note applies. It uses only squarefreeness of \(A\) and nonreality of the multiple Hessian root. Thus \(A\) is equivalent to a multiple of \(\operatorname{Re}(x+iy)^4\), already covered. If \(A\) itself has a repeated factor it cannot be real since that would force a real Hessian root. It is therefore a multiple of the square of a positive definite quadratic. Normalize to \(A=(x^2+y^2)^2\). Then \(M_v=8((v^tv)I+2vv^t)\). At either complex isotropic direction \(v\), its adjugate is \(-16vv^t\). Thus \(N\equiv0\) implies \(L_v^t v=6B(v)=0\) at both such directions. It follows that \(B\) is divisible by \(x^2+y^2\), hence is in the derivative span. Again the complement forces \(B=0\), then \(C=0\), contradicting normalization.

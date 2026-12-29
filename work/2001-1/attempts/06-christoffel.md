# [2001-1](../../../catalog/2001/2001-1.json) · Bounding individual directional residues

Candidate partial theorem, 29 December 2026. In the homogeneous layers of degrees five, four, three take
\[
  F_5=x^5-\Re(z^5/\kappa^2),\quad F_4=0,\quad
  F_3=Xx^3+\Re((U-iV)z^3/\kappa),\qquad z=x+iy,
\]
\[
  \kappa=l+im=95+20i,\quad M=l^2+m^2,\quad
  X=-6,\quad U=-23/25,\quad V=1/2 .
\]
Throughout a neighborhood of these three layers, **every quadratic and lower part gives at most twelve affine Hessian components**, including singular examples. The method needs no restriction on the nesting scheme. In particular it handles the sign pattern where two real distinguished residues are positive and two negative. This is an exclusion in an open set, leaving the overall maximum undecided.

## The individual residue test

Use the normalization of [10-residues](10-residues.md) with invariants \(A,B\) of binary degrees eight and twelve, \(D=A^3-B^2\), and take any positive scale \(c\). Write \(\mu=cA/B\), \(a=A/c^2\). At real roots of \(D\) for a generic matrix, \(\mu=\pm1/\sqrt a\). For each homogeneous quartic \(P\) one has
\[
 \sum_{D(v)=0} \mu(v)P(v)=0
\]
by summing the residues of \(P(2AB'-3A'B)/D\) in an affine chart avoiding poles at infinity. The degree of the numerator is at most 22 by leading cancellation.

After removing some distinguished roots, let \(\mathcal H(P)\) be their sum (without sign reversal). Thus the other roots contribute \(-\mu P\) to \(\mathcal H\). Suppose these other roots are real and a quadratic \(S\) has sign opposite to their \(\mu\). Then for each such root and any linear form \(L\)
\[
       |S(v)|L(v)^2\le \mathcal H(SL^2)\sqrt{a(v)}.
\]
This uses the entire contribution at the root, since its weight cannot be divided into smaller arbitrary positive masses. If all remaining \(\mu\) are negative, the same argument applies with \(SL^2\) replaced by any square of a quadratic. In matrix notation let \(H_j=\mathcal H(t^j)\), where homogenization to degree four is understood, and let \(H=(H_{i+j})_{i,j=0}^2\). With \(\nu=(u^2,ut,t^2)^T\) for \(v=(u,t)\), if \(H>0\) one obtains the Christoffel function bound
\[
    \nu^T\operatorname{adj}(H)\nu\le\det H\sqrt{a(v)}
\]
by taking the quadratic with coefficient vector \(H^{-1}\nu\). The tests pass to limiting roots when the distinguished weights converge in fixed charts. These inequalities only use finite polynomials and square roots of nonnegative values. In particular the remaining weights need not be defined at the limit.

## The distinguished roots

At the specified three layers fix any homogeneous quadratic \(F_2\). By [07-pocket](07-pocket.md) the leading determinant has four transverse marks since \(m^2>4(1+|l|)\). For \(v=(1,t)\), the directional cubic in homogeneous spatial coordinates \((x,y,w)\) is
\[
  20h+6w^2\Re(Lz)+q_v w^3,\quad
  h=x^3+\Re(bz^3),\quad
  b=-(1+it)^2/\kappa^2,\quad
  L=X+(U-iV)(1+it)^2/\kappa,
\]
where \(q_v=D_v^2F_2\). For complex \(t\), conjugation in real and imaginary parts acts on coefficients only. Take \(c=1440/M\). By the determinant identity of [10-c4](10-c4.md) the scaled octic is
\[
 a=M^2\big[ |b|^2|L|^2+\Im L(\Re b\,\Im L-\Im b\,\Re L)\big]
\]
by evaluating \(-\det D^2h/36\) at \((\Im L,\Re L)\).

The eight zeros of the binary discriminant of \(h\) are simple. For the double spatial root \((1,s)\), the equations are \((1+it)(1+is)=\pm\kappa\) and \((1-it)(1-is)=\pm\bar\kappa\), independently. These give eight distinct directions as follows, with \(s\) the other root of the same quadratic:
\[
\begin{array}{c|cc}
 & Mk & \lambda\\\hline
 t^2-\sigma mt+1-\sigma l=0,\quad\sigma=\pm1 & 1+t^2 & X+\sigma(U+Vt)\\
 t^2-ilt+1+im=0 & -(1+t^2)&X+i(V-Ut)
\end{array}
\]
and the conjugate of the last row. Here \(k=-\Re(b(1+is))\), \(\lambda=\Re(L(1+is))\). Both are nonzero in all cases by substitution. The cubic in coordinates \(x,Y=y-sx,w\) becomes
\[
   x(60kY^2+6\lambda w^2)+20\Im b\,Y^3-6\Im L\,Yw^2+q_v w^3.
\]
Thus \(D=0\) and \(\mu=1/(Mk\lambda)\) by scaling \(Y,w\) together and retaining the displayed terms in \(x\), as in 10-residues. Explicitly \(A=16(360k\lambda)^2,\ B=64(360k\lambda)^3\). The real roots in order are
\[
   -12,\quad -8,\quad 10-\sqrt{194},\quad 10+\sqrt{194}
\]
with signs \(+,-,-,+\).

Moreover \(D\) is nonzero as a polynomial. At \(t=-12\), \(k,\lambda>0\), and
\(-6\Im L-20\Im b\,\lambda/(10k)\ne0\).
An affine singularity would require \(Y^2=-\lambda/(10k)\) and the displayed nonzero real number times \(Y\) equal to \(-q_v\), impossible.
The ordinary node at infinity is the unique singularity and has nonzero parameter derivative of its critical value by the simple binary discriminant root. Thus by the implicit function theorem and projective compactness it is absent in punctured nearby fibers. The binary discriminant itself is nonzero since the fiber at direction infinity has a nonzero harmonic leading cubic with three simple roots.

## Excluding thirteen

If arbitrarily nearby determinants had at least thirteen affine components, smooth to generic cubic matrices retaining at least nine compact ovals and the four simple marks by [06-singular](06-singular.md) and [10-affine](10-affine.md). Thus each has at least ten projective ovals. Each nearby directional discriminant has at least four nonreal roots by continuity at the four nonreal distinguished directions. By [10-fibration](10-fibration.md), the real count for \(m_0\) ovals is \(2(m_0-1)+2e\) with \(e\) the number of exterior incidence extrema. Ten ovals would put all four marks on one oval, hence both negative gaps of the infinity line in the exterior. The two definite critical points at the marked directions \(-12,10+\sqrt{194}\) persist on the exterior by nonsingularity of their quadratic parts, since their spatial points lie in these negative gaps. This gives \(e\ge2\), impossible.

There must therefore be eleven ovals, twenty real directions and four nonreal ones. Select one continuing root at each of the eight distinguished directions, using real ones for the four real directions. Those four real continuations exist by persistence of their nondegenerate critical points. The full direction derivative is nonzero there by simple roots of the leading discriminant. The eight selected weights converge to those tabulated, regardless of additional limiting coincidences. Form \(\mathcal H\) from these eight, using the same notation for the limit. We have
\[
 (H_0,H_1,H_2,H_3,H_4)\simeq
 (0.302114,0.125980,0.295494,-0.517537,15.482153).
\]
The [exact check](../experiments/06-christoffel.py) uses traces in the quadratic algebras for each row and its conjugate.

By [10-wronskian](10-wronskian.md) there are at most two cyclic switches of sign of \(B\) at the twenty real roots. Both are required by the distinguished signs, one in each opposite-sign gap between consecutive distinguished real roots. In each such switch there must be a zero of \(B\) where \(a<0\). Indeed \(D\) is negative between consecutive roots with opposite signs of \(B\), since when positive the endpoint labels agree by the paired-oval description there. Each negative interval of \(a\) contains no roots of \(D\). By Descartes' rule on the two rays (three variations each) and signs at \(0,\pm1,\pm10,\pm24\), the limit \(a\) has precisely six simple real roots and its three negative intervals contain \(-10,0,10\). This description persists. Thus the first switch gap contains \(-10\), and the other contains \(0\) or \(10\). The former would allow \(S=-t(t+10)\), of sign opposite to \(\mu\) at all twenty roots, so \(0\le\mathcal H(S)=-H_2-10H_1<0\) in the limit. Here the test linear form is \(u\). Therefore \(S=100-t^2\) has sign opposite to \(\mu\).

Take \(L=t\) in the first individual bound and write \(C=100H_2-H_4>0\) at the limit. The octic
\[
 t^4(t^2-100)^2-C^2a(t)
\]
has all coefficients positive upon either substitution \(t=\pm(10+x)\), as checked by exact Newton interpolation at \(x=0,\ldots,8\). This excludes every remaining limiting root with \(|t|\ge10\), including infinity. Thus all sixteen remaining weights are negative for sufficiently close members of the sequence. The limiting \(H\) is positive definite by its leading minors. Now
\[
  (\nu^T\operatorname{adj}(H)\nu)^2-(\det H)^2a
\]
has all coefficients positive at \(t=\pm(6+x)\), by the same check.
Consequently all sixteen remaining roots have limiting slope of absolute value less than six. Applying positivity to the quartic \(t^2(36-t^2)\) now contradicts \(36H_2-H_4<0\).

Finally if the quadratic varies unboundedly, rescale spatial coordinates by the cube root of its coefficient norm and divide the potential by the fifth power of the spatial scale. A subsequence then limits to \(F_5+Q\) with \(Q\) a nonzero quadratic. The limiting directional discriminant is proportional to the binary leading discriminant squared times \((D_v^2 Q)^4\) as in 10-residues, so it has at least eight nonreal roots. This contradicts the eighteen real directions needed in degree twenty-four, proving uniformity.

## A parity test when the support estimate alone is insufficient

The same neighborhood conclusion holds at the second triple
\[
 \kappa=543+50i,\quad X=-376/25,\quad U=-10517/5000,\quad V=1/2 .
\]
Again \(F_4=0\) at the center and \(F_2\) is arbitrary. Here the four distinguished directions are
\[
   -34,\quad-16,\quad25-\sqrt{1167},\quad25+\sqrt{1167},
\]
with signs \(+,-,-,+\). At \(-34\) the previous exclusion of another singularity works verbatim, replacing the parameter \(-12\). The scaled octic has three variations on each ray, with alternating signs starting negative at \(0,\pm1,\pm20,\pm60\). As before the switch at \(0\) is excluded by \(H_2+20H_1>0\). Use \(S=400-t^2\). The same two shifted octic tests now use cuts at \(\pm20\) and \(\pm5\), in that order. Thus all remaining weights are negative and all remaining limiting roots have \(|t|<5\). The remaining roots in fact stay away from \(a=0\), by the Christoffel bound and positivity of the limiting \(H\).

On the nearby generic sequence \(D\) is positive at infinity. Otherwise the first distinguished direction would be paired across a positive interval with the second one of opposite label. Indeed the arc through infinity from the fourth to the first has no other real roots, and neither does the arc from the first to the second. But at \(t=0\) the discriminant is negative since \(a<0\). Therefore the number of negative roots is odd. Three of the distinguished roots are negative, so the number \(n\) of remaining negative roots is even. Take a subsequence with fixed \(n\).

On the permitted limiting support, use the following quartics (ascending coefficients). The final columns give strict lower bounds for \(P/\sqrt a\).
\[
\begin{array}{c|rr}
 10P & t<0 & t>0\\\hline
 (52,2588,86,-1,-2) & -111/100&1\\
 (119,-2644,9,3,-1)&97/100&-103/100
\end{array}
\]
The script checks these inequalities by midpoint subdivision on \([-5,0]\) and \([0,5]\) using respectively 12 and 13 leaves. On each leaf either the Christoffel gap is strictly positive, excluding it, or both inequalities hold. For positive lower bound \(d\), check \(P>0,\ P^2-d^2a>0\). For negative \(d\), check \(P>0\) or \(d^2a-P^2>0\). Each sign uses strictly positive Bernstein coefficients in degree eight on the leaf, computed by Newton interpolation followed by the ordinary power-to-Bernstein conversion.

Summing at the sixteen roots and using the limiting residue identity therefore gives
\[
  16-2.11n < \mathcal H(P_1)<7.56,\qquad
  2n-16.48 < \mathcal H(P_2)<-4.48 ,
\]
where the right inequalities follow directly from the five rational moments. Thus \(4<n<6\), contradicting parity.

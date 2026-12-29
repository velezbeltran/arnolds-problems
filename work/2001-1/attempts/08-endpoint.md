# [2001-1](../../../catalog/2001/2001-1.json) · The two endpoint fibers · 29 December 2026

**Candidate neighborhood obstruction.** In the family \(f=(y^2-1)x^3+B(y)x^2+C(y)x+D(y)\) let \(P=C',\ W=D''\). A limit with \(B=0\) and a shared double root of \(P,W\) at \(y=1\) or \(y=-1\) has a neighborhood within this family with at most nine compact affine Hessian components, unless \(P,W\) both vanish identically. Zeros of order higher than two are included.

Together with [08-compact](08-compact.md), [08-triple](08-triple.md) and [09-infinity](09-infinity.md) this gives a **uniform separation**. Shear away the multiple of \(y^2-1\) in \(B\). For fixed coefficient norms there is an absolute \(\epsilon>0\) such that ten compact components imply
\[
 \|B\|\ge\epsilon\max\{\|B\|,\ \|P\|^{1/2},\ \|W\|^{1/3}\}>0 .
\]
Indeed \(f(x,y)\mapsto s^3 f(x/s,y)\) scales the three entries in the maximum by \(s>0\). The all-zero case has zero set \(x=0\). On the resulting compact normalized parameter set every limit with \(B=0\) has now been excluded. The bound does not settle the remaining region with appreciable \(B\).

## Fiber reduction

Reflect \(y\) to take the shared root at \(1\), write \(h=y-1\) and set
\[
 P=h^2(b+ch),\qquad W=h^2(m+nh).
\]
Suppose ten compact components occur along a converging sequence. For \(F=-\det D^2 f\) at the limit use \(x=h z\), obtaining
\[
 D_*(z,h)=F(hz,1+h)/h^4
  =a z^4-6(2b+4ch+c h^2)z^2-6(h+2)(m+nh)z+(b+ch)^2,
 \qquad a=24h^2+48h+36 .
\]
When \(m=0\), the discriminant as a quadratic in \(h\) is
\[
 4UV,\quad U=24z^4-6cz^2-6nz,\quad
 V=-12z^4+(12b-18c)z^2-6nz+2bc-b^2 .                  \tag{1}
\]
For general \(m\) the leading term of this discriminant is still \(-1152z^8\).

First suppose the horizontal quartic discriminant is nonzero as a polynomial. As in [08-triple](08-triple.md), take the local covering over a disk around \(h=0\). Exactly the same argument applies because all four roots coincide there, the discriminant contains \(a\), and the perturbed ten ovals are bounded. With \(k\) boundary circles of which \(r\) are invariant, either \(k=r\) or \(r=0,\ k=2\). Moreover the square fiber at \(h=-2\) must have real roots so \(b-2c\ge0\).

At \(h=0\) the transformed quartic is
\[
                          (6z^2-b)^2-12mz .
\]
For \(m\ne0\) it has a simple nonreal conjugate pair. In fact real roots must have the sign of \(m\), and there are at most two by Descartes. A repeated nonreal pair would imply a square with vanishing cubic and nonzero linear term. Each simple nonreal root yields a distinct noninvariant boundary circle by analytic continuation. This contradicts both alternatives since there is at least one further circle. Hence \(m=0\). Also \(b\ge0\) by the final directional Hessian condition of [08-compact](08-compact.md), with \(L=12,\ J=2b,\ K=m=0\). Indeed if \(b<0\), then \(P\) has a double root here and no other projective multiple root, so [08-compact](08-compact.md) forces this very fiber as the concentration point. The determinant there would be strictly negative in every direction.

## A maximal smoothing constraint

We recall the gluing argument needed below. Let a geometrically irreducible real plane curve occur as a limit of smooth real curves of the same degree attaining the Harnack maximum. Then its real normalization attains its Harnack maximum too. At any singularity with at least one real branch, all branches are real and their preimages lie on **one** real normalization circle. Moreover, on that circle the two preimages of an ordinary real crossing cannot separate two preimages of a different singularity.

Here are details. Cut around each singularity by a small local disk projection transverse to all tangent lines, with a fixed transverse boundary and a sufficiently small fiber box keeping all local sheets inside. The exterior is the normalization with branch disks removed and persists equivariantly by smooth convergence. The nearby local surface is connected by precisely the boundary resultant argument of [08-triple](08-triple.md), since all local sheets coincide at the center. Write \(g\) for the normalization genus, \(g_i\) for the capped local genera, \(k_i\) for boundary counts. Gluing gives total genus \(g+\sum_i(g_i+k_i-1)\).

Start with the capped exterior and glue in each local part in any order. A nonreal pair contributes no real circles. At a real singularity with no invariant boundary the gain is at most \(g_i+1\le g_i+k_i-1\) since \(k_i\ge2\). With \(r_i>0\) invariant boundaries the gain is at most \(g_i+r_i-1\). Indeed the local part starts with at most \(g_i+1\) circles after capping. The first real attachment merges two circles, and each remaining attachment gains at most one. This uses equivariant caps with fixed arcs on invariant boundaries and paired caps on exchanged ones. Equality overall forces equality at every step, in every order. Thus the exterior is maximal, \(k_i=r_i\) in the last case, and all its attachments start on the same exterior circle. Otherwise the first attachments to two distinct exterior circles would both merge. At an ordinary crossing the capped local genus is zero by the elementary smoothing of a transverse double point. Attaching its two real boundaries must split the exterior circle into two, one containing each of the two intervening arcs. Attaching another singularity next proves the asserted nonseparation.

Here the required maximal smoothings exist for the limiting sextic. For each member of the proposed sequence, smooth its eleven components as in [06-singular](06-singular.md), prescribing independent signs of the equation at the solitary points, and then perturb to smoothness over the complex numbers. Retaining one oval at each original component already attains the maximum.

## Exclusion for the quadratic projection

Suppose first that \(b>0,\ m=0\). The equation is primitive as a quadratic in \(h\) over \(\mathbb C[z]\). A common zero of all coefficients would require \(6z^2=b=b-2c\) by the fibers \(h=0,-2\), hence \(c=0\). When \(c=0\), nonnegativity of the leading quartic \(24z^4-6cz^2-6nz+c^2\) forces \(n=0\), so this is impossible. This nonnegativity follows by taking limits of determinants negative at infinity away from the horizontal node.

At the two points \(z=\pm\sqrt{b/6}\), \(h=0\), the derivatives in \(h\) are \(4b^2/3-2bc-12nz\). At least one is nonzero since \(b-2c\ge0\). Then \(D_*=0\) has a smooth real arc there and the discriminant (1) is strictly positive at that \(z\). Its negative leading coefficient precludes a square even over \(\mathbb C\), since a complex polynomial square real on the line must have constant weak sign there. Thus the sextic is geometrically irreducible by the birational change, as \(h\) is not a factor of \(F\). The two transformed points are tangent directions of the singularity at \(x=h=0\), one giving a real branch. By maximality both directions must therefore occur on the same real normalization circle.

For \(z\) real the discriminant \(4UV\) must be nonnegative on that circle. It is strictly negative near infinity. Thus \(z\) is a finite continuous real function there, taking both signs. At \(z=0\), \(U=0\) and \(V=b(2c-b)\). A simple zero of the product is impossible since then one side is forbidden. If \(n=0,\ b>2c\), the product is negative near zero for \(c\le0\). For \(n=0,\ b=2c\) the leading term near zero is \(-36c^2z^4\), again impossible. In the cases left, \(UV\) has a double zero with positive leading coefficient, namely \(n\ne0,\ b=2c\) or \(n=0,\ 0<c<b/2\). Now \(c\ne0\) and \(D_*\) has leading quadratic coefficient \(c^2\) at \(z=0\). Thus there is a real crossing at \(z=0,\ h=-b/c\ne0\), also a crossing in the original chart. Its two preimages are the only zeros of \(z\), both simple. They separate the two signs on the circle, contradicting the nonseparation just proved.

Suppose next \(b=m=0\). Then \(c<0\), since \(c\le0\) and \(c=0\) forces \(n=0\), the excluded zero case. The quadratic is again primitive by the two square fibers. The cubic \(4z^3-cz-n\) has a nonreal conjugate pair of simple roots since its derivative is positive on the line. Neither root is shared by \(V\). Indeed substituting \(n=4z^3-cz\) into \(V\) gives \(-(6z^2-b)(6z^2-b+2c)\), whose roots here are real. Hence the discriminant is nonsquare and the sextic is irreducible. Its normalization is a double cover of the \(z\)-line with at least two nonreal branch points, impossible for a maximal curve with no real points over infinity. Explicitly, for \(r\) real and \(s\) nonreal branch points counted individually, the genus plus one is \((r+s)/2\), whereas the real circle count is \(r/2\) from the intervals of positivity after removing square factors. This proves the exclusion when the horizontal discriminant is nonzero.

## Identically vanishing horizontal discriminant

A repeated factor of \(D_*\) involving \(h\) would make the discriminant in \(h\) vanish identically, contradicting its degree-eight term. Hence a constant root \(z=r\) occurs with multiplicity at least two for every \(h\), even if we work over the complex numbers. The fiber \(h=-2\) gives \(b=2c+6r^2\). The fiber at zero gives
\[
 m=2r(6r^2-b),\qquad (6r^2-b)(18r^2+b)=0 .
\]
The coefficient of \(h^2\) gives \(n=16r^3-2cr,\ (c-6r^2)(c+12r^2)=0\). Since \(r=0\) forces the excluded zero case, this leaves only
\[
         b=-18r^2,\qquad c=-12r^2,\qquad m=48r^3,\qquad n=40r^3 .
\]
Thus \(r\) is real. Replace \(x\) by \(rx\) and divide the equation by \(r^4\). The resulting sextic factors as
\[
         (x-h)^2 Q,\qquad Q=a(x+h)^2+24 h^2(5h+6)(h+2).
\]
The quartic is geometrically irreducible by coprimality and the simple zeros of the second term away from \(h=0\). It cuts the doubled line in two nonreal simple points and two conjugate transverse branches at the origin. Indeed restriction gives \(72h^2(3h^2+8h+6)\), while the quadratic term at the origin is \(36(x+h)^2+288h^2\).

This is the same cut as in [09-infinity](09-infinity.md), last section, using the strip argument of [07-double-axis](07-double-axis.md). For clarity, separate the two sheets near the line away from small contact disks, including all contacting sheets inside the disks. Each local piece must meet a line sheet by positive winding of the product of root differences across any split leaving only quartic branches on one side. If the resulting region were disconnected there would be two separate graphs over the punctured line. In each contact disk the winding of their difference would have to cancel the positive total order of all other cross differences, since the two pieces there do not intersect. But the graph difference is a nonvanishing section of the normal bundle on the punctured line and these windings sum to \(1\), the degree of that bundle. This proves connectivity. The exterior is connected by irreducibility of \(Q\), as its smooth part persists and local smoothings cannot have a closed component inside a small ball. Thus the two surfaces have four seam circles, exchanged in pairs. No real oval is cut. After capping, their genera sum to \(10-4+1=7\), allowing at most nine real circles by Harnack. This contradicts maximal smoothing and finishes the exclusion.

## Extension in all quintic coefficients

Take the same divisible limit \(A=y^2-1,\ B=0\), assuming the top Hessian has no real zero on the infinity line except \(p=[1:0:0]\). There is a neighborhood in **all quintic coefficients** with at most ten projective Hessian components. In particular at most nine affine compact components are possible there whenever there is a Hessian point at infinity. This removes the root multiplicity restrictions in the last section of [08-compact](08-compact.md).

Indeed \(P\) has degree three since the infinity value of the negative determinant at \([0:1:0]\) is the square of its cubic coefficient. Suppose eleven components approach the limit. By that last section, at least ten are in a fixed bounded box and a chosen inner disk or isolated point concentrates at a finite fiber \(e\). The proof through the directional Hessian condition applies unchanged. Thus either \(P=c(y-e)^3,\ W=(y-e)^2 w(y),\ e^2\ne1\), or \(P,W\) share a double root at an endpoint. Take smooth sextic perturbations preserving the eleven components as above, choosing ten ovals in the fixed box.

Here are details justifying use of the horizontal discriminant argument even though the perturbed degree in \(x\) can now be six. On a closed complex neighborhood of the bounded real projection interval containing the box and both endpoints, avoid the two nonreal zeros of \(a\). Choose \(|x|=R\) strictly enclosing all four roots of the limiting quartic there and enclosing the real box in its \(x\)-range. For the smoothings the four bounded roots persist as a multiset by Rouché. Their monic quartic coefficients converge holomorphically to those of \(F/a\), by contour integration of the logarithmic derivative as in [08-contact](08-contact.md). Choose smoothings generic so all critical values in this projection are simple and distinct by the free polynomial jets. When \(\Delta\ne0\) as a polynomial, the number of branch points near each limiting real value is at most its multiplicity in \(\Delta\), and exactly that multiplicity in a small complex disk surrounding it. This follows by applying the argument principle to the convergent quartic discriminants with limit \(\Delta/a^6\). No real extrema can approach a fiber with only nonreal roots.

Consequently the local disk at \(e\) has precisely the genus and boundary data used in [08-triple](08-triple.md). All its real arcs and circles belong to the bounded components by the separation from the disk about \(p\), shrinking that disk in advance to miss the finite box enlarged to \(R\). If more than ten bounded ovals occur the same lower count of outside extrema only increases. Thus at least \(22-\operatorname{ord}_e\Delta\) outside extrema still consume roots of the limiting discriminant away from \(e\). The two zeros of \(a\) are unavailable, so all the same necessary saturation and reality conditions hold. The remaining triple and endpoint arguments concern only the limiting equation and the existence of maximal smoothings, both unchanged. The identically vanishing endpoint discriminant is excluded already by the doubled line's extra real infinity point. This proves the extension.

# [2001-1](../../../catalog/2001/2001-1.json) · Divisible limits at infinity

**Candidate exclusion.** Use the split normalized family of [08-compact](08-compact.md), with \(A=y^2-1\). Suppose the limit has \(B=0\), and both \(P=C',W=D''\) have degree at most one, as required there for concentration at infinity. Unless the horizontal discriminant vanishes identically, there is a neighborhood in this family with at most nine compact affine Hessian components, even allowing arbitrary small \(B\). The exceptions to the discriminant argument are precisely \(P=W=0\), or, after constant scaling of \(x,f\) preserving \(A\),
\[
                     P=-y,\qquad W=\pm\kappa,\qquad \kappa=2/(3\sqrt6).
\]

The final section handles the nonzero exceptional pair independently.

## Disk count

Suppose ten compact components approach this limit. Use the smooth auxiliary quartics of [08-triple](08-triple.md), with ten bounded ovals. The limiting horizontal polynomial is
\[
 F=a x^4+6(A'P-AP')x^2-6A W x+P^2,\qquad a=12(2y^2+1).
\]
Its degree-24 binary discriminant \(\Delta\) has factors \(aA^2\) by the displayed formula in that note. In \(t=1/y,X=x/y\), all four roots of \(t^6 F(X/t,1/t)\) coalesce at \(X=0\) when \(t=0\).

For nonzero \(\Delta\), put \(d_0=\operatorname{ord}_{t=0}\Delta\). As in that note, above a small complex disk at zero the nearby four-sheeted cover is connected, of capped genus \((d_0-k-2)/2\), with \(k\) boundary circles of which \(r\) are invariant under conjugation. Genericity here can also be obtained by perturbing the coefficients of a sextic of degree at most four in \(x\) with fixed leading coefficient \(a\), keeping smooth bounded ovals, no real intersections at \(t=0\) and the solitary horizontal node. The lower coefficients have arbitrary values and first jets in this chart. The number \(u\) of complete real circles in the disk is at most the capped genus if \(r>0\), at most the genus plus one otherwise.

For clarity the outside interval now contains the entire finite middle part of the line. Among the \(r\) arcs outside let \(b\) connect opposite ends. Inside, no arc passes through infinity. Each oval involving such crossings uses at least two, so at most \(r-b/2\) ovals traverse the boundary. The other \(r-b\) outside arcs require extrema. Thus at least
\[
 2(10-u-r+b/2)+r-b=20-2u-r
\]
outside extrema occur. This is at least \(22-d_0+k-r\) for \(r>0\), and \(20-d_0+k\) otherwise, with \(k\ge2\) in the latter case. Only \(22-d_0\) slots are available since \(a\) has two nonreal roots. In particular every finite root except those two must come from real collisions. If \(P=0\) identically and \(W\ne0\), the factor \(a^2\) immediately contradicts this.

The squares \((6yx^2+P)^2\) at \(y=\pm1\) force \(P(1)\le0,\ P(-1)\ge0\). This condition is necessary also if \(\Delta\equiv0\). Otherwise near the offending fiber there would be no real roots, and every nearby quartic would have two conjugate double roots, forcing \(W=0\) identically and \(36(A'P-AP')^2=4aP^2\), impossible at the simple complex roots of \(a\) for nonzero \(P\). Thus for nonzero \(P\) we may put \(P=-(y-e)\), with \(0\le e\le1\), by scaling and reflection.

For constant \(W=N\) use \(X=t z\). After division by \(t^4\) the local quartic at zero becomes
\[
                   24 z^4-6z^2-6Nz+1.
\]
It has a simple nonreal conjugate pair. For \(N\ge0\) it is positive at all nonpositive arguments and has at most two positive roots by Descartes. Two repeated conjugate roots would make it a square, impossible by the negative quadratic coefficient and missing cubic. Reflection handles \(N<0\). Thus two boundary circles are exchanged, forcing \(k-r\ge2\), and if \(r=0\) necessarily \(k\ge4\) since the other sheets also meet the boundary. Both violate the outside count for nonzero \(\Delta\).

## Threshold and multiplicities

Write \(h=y-e,\ L=y^2-2ey+1\). Then \(F=a x^4-6Lx^2-6AWx+h^2\). Define
\[
 T_\pm=(L\pm\sqrt{L^2+a h^2/3})/a,\quad z=\sqrt{T_+},\quad
 g=\frac{2z(aT_+-3L)}{3A}.
\]
Here \(T_+>0,\ T_-<0\) away from \(h=0\), with \(T_+>0\) there too for \(e<1\). At the zeros of \(A\) with \(L>0\) the quotient extends analytically since \(ah^2=9L^2\). For \(e=1\) at \(y=1\) it has a continuous extension with expansion \(c\,\operatorname{sgn}(h)\sqrt{|h|}(1+O(|h|))\), \(c>0\), analytic in the square root on each side. At either infinity \(g\to\kappa\). Directly
\[
 \Delta/(aA^2)=-27\cdot6^4 a(W^2-g^2)
 \left[A^2 W^2-\tfrac49 T_-(aT_--3L)^2\right].
\]
The bracket is positive away from \(h=0\). For \(e=0\), \(T_+=1/6,\ g=\kappa\). For \(0<e<1\) the derivative check below shows \(g\) nonconstant, as is clear for \(e=1\). Thus identical vanishing occurs exactly as claimed, including the evident zero pair.

Take nonconstant \(W\) with slope \(M\). The quotient has degree ten by the asymptotics \(T_-\to-1/12\) and bounded \(g\). All ten roots must be real. For \(e<1\) the bracket contributes at most two orders at \(h=0\) since \(T_-\) has a double zero there. Yet \(W^2-g^2\) contributes at most six. Indeed for \(e=0\) it contributes two. Otherwise \(g'\) has one simple zero and \(g''\) at most two zeros with multiplicities. On the two intervals of fixed sign of \(g'\), only one of \(g'=M,-M\) can hold per interval. By Rolle the total number is at most four, giving at most six roots for \(W\pm g\) combined.

For \(e=1\) away from \(y=1\) there is at most one zero of \(g'\) and at most two of \(g''\). Thus \(g'=\pm M\) has at most five solutions combined. Rolle still applies across the exceptional point for counting zeros of each \(g\pm W\), counting a zero there once. Indeed the derivative is positive nearby on both sides, so an intervening extremum cannot occur there. If \(W(1)\ne0\) this gives at most seven zeros away from \(1\), and the quotient has order two there since \(T_-=\Theta(-|h|)\) and the bracket has order two. If \(W(1)=0\) it gives at most five away from \(1\), with order four there since the first factor has magnitude comparable to \(|h|\) and the bracket to \(|h|^3\). Both totals are strictly less than ten.

## Derivative check

Use [09-infinity.py](../experiments/09-infinity.py), with integer polynomial arithmetic from [08-inflections.py](../experiments/08-inflections.py). First \(0<e<1\). Writing \(T=T_+\), differentiate \(g=(az^3-6Lz+h^2/z)/(6A)\), stationary in \(z\). Reduction modulo \(3aT^2-6LT-h^2\) gives
\[
 g'=(\alpha T+\beta)/(9aA^2 z),\quad
 \alpha=-216yL+18a(2y-e(y^2+1)),\quad
 \beta=-36yh^2+3ah(ey-1).
\]
Set \(U=aA\alpha'-(a'A+2aA')\alpha\), similarly \(V\) from \(\beta\). The second derivative times \(108a^2 A^3 T z(aT-L)\) is
\[
 E=12T(aT-L)(UT+V)+aA(\alpha T-\beta)(2h+6L'T-3a'T^2).
\]
Let \(XT+Z\) be the remainder of \((3a)^2 E\). The norm \(\mathcal N(X,Z)=3aZ^2+6LX Z-h^2X^2\) equals \(3a\) times the product of the two evaluations. Up to constant factors the script verifies
\[
 \mathcal N(\alpha,\beta)=A^2 h e^2 (2y^2+1)(2ey^2-3y+e),
 \qquad
 \mathcal N(X,Z)=A^3 h^3 e^2 (2y^2+1)^5 N_2.
\]
The \(A\) factors removed belong to the positive sheet by analyticity. The \(h\) factors belong to the negative sheet, since there a signed complex square root of \(T_-\) vanishes simply and \(\beta(e)=0\), so the displayed first derivative quotient and its derivative extend. The remaining normalized factors vary analytically locally also in \(e\).

The quadratic has simple roots, and \(N_2\) has degree eight with leading coefficient \(216e\) and all roots simple. Indeed the script interpolates its derivative resultant at integers through a Sylvester degree bound, removes factors \(e,e^2-1\), and verifies 37 positive coefficients after clearing denominators in \(e=t/(1+t)\). At \(e=0\) the binary octic reduces in the affine chart to \(y(30-210y^2-486y^4-486y^6)\), giving three simple real roots and a simple fourth at infinity. Hence there are always four real roots. Simple roots cannot switch sheets, even at removed factors, since the normalized product would have a multiple zero.

At \(e=2/3\) the quadratic roots \(1/4,2\) have \((\alpha,\beta)=(-90,25/2),(288,16)\), respectively. Only the first belongs to \(T_+\). For \(N_2\) the script brackets roots in \((k,k+1)/10^6\) for \(k=-173347,440154,645476,2882122\) and checks signs of \(-Z/X\) by bounding all Taylor terms after the constant. They are \(+,-,+,-\), giving two positive-sheet zeros. At \(e=1\) away from \(1\) the same bounds hold by continuation since the quadratic is simple and \(N_2/(y-1)^2\) is squarefree there by the final resultant test.

## The nonzero exceptional pair

In fact the same neighborhood bound holds for \(P=-y,W=\pm\kappa\), by an independent double-line cut. Reflect \(x\) in the quartic if needed and put \(u=\sqrt6 x\). Then in homogeneous coordinates
\[
 3F=(u-z)^2 R,\qquad R=(2y^2+z^2)(u+z)^2+(y^2-z^2)z^2.
\]
The residual quartic is irreducible over the complex numbers, since in \(z=1\) the rational function \((1-y^2)/(2y^2+1)\) is not a square and the two coefficients are coprime, and \(z\) is not a factor. On the double line \(u=z\) it restricts to \(3z^2(3y^2+z^2)\). There are two nonreal transverse contacts and two conjugate branches at \([0:1:0]\), each transverse to the line by the nondegenerate definite quadratic \(2(u+z)^2+z^2\).

Use [07-double-axis](07-double-axis.md), sections on the connected strip and cuts. Its core proof applies verbatim with these three contact disks. Each local residual branch differs from the axis to order one and each difference between the two branches in the same disk has order one. Consequently the core is connected, as is the exterior since the residual curve is irreducible and its local smoothings at singularities off the line join all branches by positive cross-difference windings. Thus for any sufficiently close smooth complex sextic defined over the reals we can cut all four necks and cap in conjugate pairs. None of the necks carries a real point. The sum of the capped genera is \(10-4+1=7\), hence at most nine real circles occur by Harnack on the two surfaces. Ten projective components of a nearby Hessian would persist under suitable arbitrarily small smooth sextic perturbations by [09-neighborhood](09-neighborhood.md), a contradiction.

This leaves **only the zero pair** for the infinity criterion. It cannot be excluded solely by normalizing \(A\). Under the change \(f(x,y)\mapsto s^3 f(x/s,y)\) the coefficients \(B,P,W\) scale by \(s,s^2,s^3\), preserving the compact count for \(s>0\). Excluding that neighborhood would settle the whole family. Instead, remove the affine shear part of \(B\) and fix \(\max(\|B\|,\|P\|^{1/2},\|W\|^{1/3})=1\) with coefficient norms. In this compact normalization any sequence with ten compact components tending to \(B=0\) must concentrate at a **finite** fiber.

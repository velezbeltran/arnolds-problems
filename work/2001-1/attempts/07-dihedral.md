# A sharp seven-component bound for dihedrally symmetric quintics

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138. **Candidate subclass theorem, 2026-12-29 UTC.** For a real quintic invariant under the six symmetries of an equilateral triangle, there are at most seven connected components of the Hessian zero set, including isolated points. All are compact. Seven regular ovals occur. Affine changes of the independent variables and arbitrary affine summands do not affect the conclusion. The unrestricted ten-oval question is unresolved.

## Symmetric variables

Use coordinates \(x,y,z\) with \(x+y+z=0\), so the group permutes the three coordinates. Set \(s=-(xy+yz+zx), t=xyz\). By the fundamental theorem of symmetric polynomials the invariants through degree five are spanned by \(1,s,t,s^2,st\). Indeed extend off the plane by orthogonal projection first. The power sums of degrees two through five are respectively \(2s,3t,2s^2,5st\). Thus the potential can be written as
\[
               f=P(x)+P(y)+P(z)
\]
up to a constant. By a scalar normalization take \(P''(x)=x^3+a x^2+b x+c\). A common dilation of the three coordinates and rescaling of the potential make \(a=1\) if nonzero.

Write \(A_x=P''(x)\), etc. In independent coordinates \(x,y\) the Hessian determinant is \(H=A_x A_y+A_y A_z+A_z A_x\). Using \(x^3=sx+t\) and its cyclic analogues gives
\[
 H=3(t+c)^2+a(s-3b)t+4asc+a^2s^2-s(s+b)^2 .
\]
Each of the six open chambers between the three mirror lines maps diffeomorphically to
\[
            s>0,\quad |t|<T(s)=2s^{3/2}/(3\sqrt3).
\]
Indeed the three coordinates are the distinctly ordered roots of \(u^3-su-t=0\) there. Equality at either endpoint of the \(t\)-interval corresponds to a mirror. Since \(s=(x^2+y^2+z^2)/2\), the top term \(3t^2-s^3\le-5s^3/9\) ensures compactness.

## Every component meets a mirror

A component disjoint from all mirrors is entirely in one chamber. Complete the square as \(H=3(t-t_*(s))^2+g(s)\). For \(a=0\), \(g=-s(s+b)^2\le0\), so no such compact component can occur: the two continuous solution branches continue through any meeting point until they leave the chamber.

For \(a=1\),
\[
 t_*=-\frac{s-3b+6c}{6},\qquad
 g=-s^3+(11/12-2b)s^2+(3c+b/2-b^2)s+3bc-3b^2/4 .
\]
The projection of a compact component in the open chamber is a closed interval \([s_1,s_2]\), possibly a singleton. At both endpoints \(g=0\), and \(g\) must be strictly positive just outside the interval on either side. Otherwise one of the two square-root branches would continue through that endpoint while remaining in the open chamber. As \(g\) is a cubic with negative leading coefficient, it must have three positive roots counting multiplicities, ordered \(s_1\le s_2<s_3\), with \(g'(s_2)\ge0\).

The coefficient signs imply \(b<0\). In fact \(3bc-3b^2/4>0\), and for \(b>0\) this forces \(c>b/4\). Then \(11/12-2b>0\) would give \(3c+b/2-b^2>0\), contradicting the negative linear coefficient. Put \(p=-b>0\). We have \(g(p)=-p^2/3<0\). In the singleton case this already implies \(p>s_2\). Otherwise the curve is regular on the component, since both endpoint roots are simple and the open projected interval has \(g<0\). Along a regular zero the Hessian has rank one, so its trace in an orthonormal basis of the plane has constant nonzero sign. That trace is \(2(A_x+A_y+A_z)/3\), since each coordinate has squared projection length \(2/3\). At \(t=t_*(s)\) it equals \(s-p\). Thus \(s_1,s_2\) lie on the same side of \(p\), and again \(g(p)<0\) gives \(p>s_2\).

Set \(s=s_2\) and \(v=(p-s)/s>0\). Substitution of \(g(s)=0\) gives
\[
 3c=-s^2v-s(4+24v+9v^2)/(12v),\qquad
 g'(s)=s^2v(1-v)-s(2/3+5v/4+1/(3v)).
\]
Hence \(v<1\), and with \(w=\sqrt s\,v\),
\[
 w^2\ge\frac{4+8v+15v^2}{12(1-v)}
      >\left(\frac1{\sqrt3}+\frac{\sqrt3}2 v\right)^2.
\]
The strict inequality follows by subtracting numerators, obtaining \(18v^2+9v^3\). But now
\[
 \frac{t_*(s)}{s^{3/2}}=\frac w3+\frac{4-9v^2}{36w}
            > \frac2{3\sqrt3}
\]
by \(12(w-1/\sqrt3)^2>9v^2\). This is outside the chamber, a contradiction.

## Counting, including singular components

Each of the three mirror-line restrictions is a sextic with nonzero leading coefficient. Each component meeting a mirror consumes at least two zeros counted with multiplicity on that line. To see this even for singular curves, a sole simple contact would be transverse and persist as exactly one transverse contact in a small neighborhood of that component on nearby regular levels \(H=\epsilon\), which is impossible for a union of closed regular curves. In detail there are only finitely many components already, since each meets one of the three finite sets of mirror roots. Use pairwise disjoint bounded neighborhoods with zero-free boundaries, and note that near-zero levels are uniformly bounded by leading negativity. Take arbitrarily small regular values by Sard's theorem, also regular for each restriction. On the mirror away from the sole simple root, compactness excludes additional contacts in that neighborhood.

At least one component meets all three mirrors. If \(c=0\) take the origin component. Otherwise \(H(0)>0\), and small positive regular levels have an oval surrounding the origin because the value at infinity is negative. For example, a generic ray from the origin has an odd number of crossings, so one closed curve separates the origin from infinity. Such an oval meets all three mirrors. Along a sequence tending to zero it stays, after a subsequence, in the neighborhood of a fixed component. Taking limits on each mirror proves the assertion since the neighborhoods can be chosen with disjoint closures. This component costs at least six of the eighteen available intersections, and each remaining component costs at least two. The total is at most seven.

## Equality

Take \(P''(x)=x^3+x^2-100x-1\). At the origin \(H>0\). On \(s=36\) and \(s=400\) the value is strictly negative throughout the allowed interval of \(t\). Indeed the maximum is at \(t=T(s)\) by convexity and the positive linear coefficient \(s+294\). Direct substitution gives the asserted signs. At \(s=100\) both mirror values \(H(100,\pm T(100))\) are positive. Every mirror therefore has six sign changes, hence only simple roots.

For this example
\[
 g(s)=-(s-11/12)(s-100)^2+\tfrac{391}3(s-100)-10000/3
\]
is strictly negative everywhere for \(s\ge0\). For \(s\ge3\) use \(s-11/12>2\) and complete the square. For \(0\le s\le3\) the original expression \(-s(s-100)^2+11s^2/12-53s-7200\) is negative. Thus every off-mirror zero is regular by its \(t\)-derivative. On \(36\le s\le400\), \(|t_*|=(s+294)/6<T(s)\) by checking 36 and monotonicity of the ratio. The six arcs \(t=t_*(s)\), one per chamber, separate this annulus into six open sectors, each containing one mirror ray and a positive witness at \(s=100\). Their boundaries are negative. Each contains a compact oval, and the disk \(s<36\) contains another. This proves equality.

**Verification status.** This is an elementary candidate argument using the symmetry quotient. The example and elimination identities await independent review.

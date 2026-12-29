# An explicit patchwork with exactly nine Hessian ovals

[2001-1](../../../catalog/2001/2001-1.json), pp. 137–138, comment pp. 621–622. **Candidate proof of a partial result, 2026-12-29 UTC.** The target here is at least ten smooth compact components for a quintic graph. The argument below gives an explicit family attaining nine and excludes a tenth throughout this family. The first unresolved step is to change the degeneration so that additional components can form. No claim about all quintics, singular zero sets or general algebraic graphs follows.

## Statement and provenance

Let \(S=\{(u,v)\in\mathbb Z_{\ge0}^2:u+v\le3\}\) and \(h(u,v)=3u^2+3uv+v^2\). For arbitrary signs \(\sigma_a\), take
\[
 f=xy\sum_{a=(u,v)\in S}\sigma_a t^{h(a)}x^uy^v,\qquad 0<t\le2^{-36}.
\]
Then \(H=f_{xx}f_{yy}-f_{xy}^2\) has exactly nine real connected components, all smooth ovals bounding disjoint disks. An integer example is obtained by choosing \(t=2^{-36}\) and replacing each coefficient inside the sum by
\(\sigma_a 2^{36(9u+3v-h(a))}\).
This is an invertible diagonal rescaling of the variables and an overall constant factor.

The count and the shapes of the three types of truncation follow the idea of [Bertrand and Brugallé, Theorem 1.1 and §3](https://arxiv.org/pdf/0904.4652). The literal exponent bounds in §3 of that version do not directly produce the stated count. For degree five the part with both exponents at least two contains just one unit triangle. Here both may start at one. Along an axis an edge Hessian can then be a negative square with a real zero, so a proof relying on all edge curves being nonsingular in the torus would need a change. The following argument uses compact coordinate disks including those points. It does not invoke a patchworking theorem.

## Coordinates and arithmetic

Write \(m_a=\sigma_a t^{h(a)}x^uy^v\). For \((i,j)=a+(1,1)\), \((k,l)=p+(1,1)\), put
\[
 B_{ap}=i(i-1)l(l-1)+j(j-1)k(k-1)-2ijkl.
\]
Direct differentiation gives \(2H=m^TBm\), and \(|B_{ap}|\le128\). Use the following ordered triples \((a,p,q)\), with all indices constrained to lie in \(S\).
\[
\begin{array}{c|ccc}
 &a&p&q\\\hline
 A&(u,0)&(u+1,0)&(u,1)\\
 B&(u,v+1)&(u+1,v)&(u,v+2)\\
 C&(u+1,v)&(u,v+2)&(u+1,v+1)
\end{array}
\]
Here \(u,v\ge0\). A triple determines the affine plane \(su+rv+c\) interpolating the three heights. Put \(X=t^s x, Y=t^r y\). The two signed ratios \(U=m_p/m_a,V=m_q/m_a\), up to the corresponding signs, are \((X,Y),(X/Y,Y),(Y^2/X,Y)\) respectively. Each map has a smooth inverse wherever denominators of map and inverse are nonzero. Ratios are taken in charts with \(m_a\ne0\).

Let \(z=(U,V)\), let \(B_T\) be the submatrix on that ordered triple, and complete the square
\[
 E=(1,U,V)B_T(1,U,V)^T=R-(z-z_0)^TP(z-z_0).
\]
Here \(P\) is the negative of the last two by two block of \(B_T\), with positive diagonal. Here are the finite data. \(d=\det P\), \(D=\det B_T\), \(R=D/d\). A letter in the final column marks a coordinate whose zero line touches the ellipse.

|Type|a|s,r,c|d|D|center|touch|
|---|---|---|---:|---:|---|---|
|A|00|3,1,0|48|32|−1/3,−1/3|U,V|
|B|01|5,3,−2|144|288|−1/2,−2/3|U|
|C|10|7,4,−4|288|288|1/2,−3/4||
|B|02|8,5,−6|704|1152|−3/11,−15/22|U|
|C|11|10,6,−9|960|512|2/5,−13/15||
|A|10|9,4,−6|288|288|−1/2,−1/4|V|
|B|11|11,6,−10|864|4608|−2/3,−2/3||
|C|20|13,7,−14|1280|4608|3/5,−9/10||
|A|20|15,7,−18|960|1152|−3/5,−1/5|V|

On \(E\ge-1/4\) the coordinate half-widths are \(\sqrt{(R+1/4)(P^{-1})_{ii}}\). They imply \(|U|,|V|\le2\), and each unmarked coordinate has absolute value at least \(1/16\). Thus the chart includes this whole closed disk, even at points with a marked coordinate zero. In A00 at least one coordinate has absolute value at least \(1/16\), since the linear terms combined at smaller values cannot bring the constant \(-2\) up to \(-1/4\), even on dropping the negative quadratic part. We also have \(1/2<R<6\), \(\|z_0\|_\infty<1\), and \(R(P^{-1})_{ii}<9/25\).

Every omitted monomial ratio has the form
\[
 m_b/m_a=\pm t^{h(b)-s b_1-r b_2-c}U^nV^k,
 \quad b-a=n(p-a)+k(q-a).
\]
All height differences in this expression are positive integers, and marked coordinates have nonnegative powers. To bound each ratio and each first partial on the disk, multiply the power of \(2^{-36}\) by
\[
 M(n)M(k)\max(1,16|n|,16|k|),\quad
 M(n)=\begin{cases}2^n&n\ge0,\\16^{-n}&n<0.\end{cases}
\]
Summing these bounds for the seven omitted terms gives less than \(2^{-16}\) in each chart. The [exact arithmetic script](../experiments/07-certificate.py) checks these finite inequalities, the table and the incidence and midpoint tests below. Run with Python 3.11 or newer, assertions enabled, from the repository root.

```sh
python3 work/2001-1/experiments/07-certificate.py
```

## Exactly one regular oval per chart

On each disk the normalized polynomial \(2H/m_a^2\) differs from \(E\) by a function of absolute value and first partials less than \(1/16\). Indeed the retained ratio vector has 1-norm at most 5, each first derivative has 1-norm 1, and the error for a derivative of the quadratic is at most \(256(6+2^{-16})2^{-16}\). The value has bound \(128(10+2^{-16})2^{-16}\).

Parametrize a ray by \(z=z_0+\rho w\), \(w^TPw=R\), so \(E=R(1-\rho^2)\). The perturbed function is positive at the center and negative at the disk boundary. Any zero has \(|E|<1/16\) and hence \(\rho>1/2\). In this band the radial derivative is negative, since \(2R\rho>1/2\) while \(\|w\|_1/16< 2(3/5)/16\). There is exactly one zero per ray. The implicit function theorem gives a smooth embedded circle enclosing a disk of positive sign.

The chart disks are disjoint. In each, the base monomial has size at least half the largest monomial, and every unmarked ratio has size at least \(1/16\). For a triangle with no marks these three large terms determine it uniquely. With one mark, the base and the unmarked vertex are a boundary edge belonging to only that triangle. With two marks, either of the two possible large pairs is such an edge. Thus a second chart would have to include all terms of a uniquely determining subset, since its omitted terms have size less than \(2^{-16}\) times its base.

## Excluding any other zeros

Normalize \(p_b=m_b/\max_a |m_a|\), which is defined even at the origin. Call a pair an edge if some triple contains it. For each nonedge pair \(a,b\), two indices \(c,d\) (possibly equal) satisfy \(c+d=a+b\) and \(h(c)+h(d)<h(a)+h(b)\). Hence \(|p_ap_b|\le t\), also on the axes. Every pairwise adjacent subset lies in a triple, by finite inspection of the nine triples. Thus all entries greater than \(2^{-18}\) in modulus lie in one triple. The terms of \(p^TBp\) outside its retained three by three block have total absolute value at most \(100\cdot128\cdot2^{-18}<1/16\).

If the base entry is nonzero the retained block value equals \(E/\max(1,\|z\|_\infty)^2\). For \(E<-1/4\) and \(\|z\|_\infty\le2\) it is below \(-1/16\). If \(L=\|z\|_\infty>2\), the half-width estimate gives
\[
 E/L^2\le R(1/L^2-(L-1)^2/(L^2(3/5)^2))<-1/16.
\]
The latter estimate is uniformly strict as \(L\to\infty\) and therefore also applies to zero base by continuity of the homogeneous block. Consequently every zero belongs to one of the chart disks. In particular the count is exact for all sign choices and the interiors are mutually disjoint.

**Verification status.** The authoring agent checked the finite calculations using Python integer and rational arithmetic. The regularity and exclusion arguments above are mathematical arguments, independent of plotting or discretization. Independent review of the proof remains desirable.

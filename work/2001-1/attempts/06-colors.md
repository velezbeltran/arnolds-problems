# [2001-1](../../../catalog/2001/2001-1.json) · Direct curvature on the nonred disks

**29 December 2026. Candidate elementary replacement for Klein's inequality in [10-flexes](10-flexes.md).** Together with [07-algebraic](07-algebraic.md), this targets the lower bound \(4d^3/3-O(d^2)\) for the global single-valued algebraic class in the final paragraph on p. 138. The exact leading coefficient is unknown. This argument concerns curvature on the input plane curve only. It uses the notation and sign convention of 10-flexes. An independent corner calculation by reviewer 10 was reported simultaneously.

Use any nonred point with all three lattice margins at least two. Write \((X,Y)=(t^{2i+j}|x|,t^{i+2j}|y|)\) before centering on any corner. Permuting the three homogeneous coordinates of \([X:Y:1]\) preserves lines, hence inflections. We may assume \(X,Y\ge1\) pointwise by putting the smallest coordinate last. The new relative terms follow the same rules up to swapping the two nonred colors: the three-coordinate quadratic form and the sign rule are permutation invariant, and the differences modulo three defining the color are preserved up to sign on triples of sum zero. All six neighbors remain present, even after this permutation; only far offsets can be absent.

Write the normalized equation as \(1-F=0\). Its four terms of interest have positive sign in \(F\) and are
\[
 a=t^u X,\quad b=t^vY,\quad c=t^v X/Y,\quad d'=t^u Y/X,\qquad
 \{u,v\}=\{1,9/10\}.
\]
Indeed the height gaps for offsets \((1,0),(-1,1),(0,-1)\) agree, as do the opposite three. The two remaining neighbors are \(t^v/X,t^u/Y\). All six neighbor monomials are uniformly bounded by 2 on the selected oval for small \(t\), because all nonneighbors are uniformly negligible on the original collar and all neighbors have the same sign. Also \(\max(a,b,c,d')\ge1/8\) there since the last two terms are \(O(t^{.9})\).

For \(F_0=a+b+c+d'\) set \(m=XF_{0,X}=a+c-d'\), \(n=YF_{0,Y}=b-c+d'\). Then
\[
 \begin{aligned}
 X^2Y^2(\nabla F_0)^t\operatorname{adj}(D^2 F_0)\nabla F_0
 &=2d'n^2+2(c+d')mn+2cm^2\\
 &=2(a+b)\big(ca+d'b+(c-d')^2\big)=:J_0 .
 \end{aligned}
\]
In the scaled gradient and scaled Hessian (each derivative multiplied by its corresponding coordinate after differentiation), any omitted term contributes \(O(1)\) times its size, for fixed degree. Since all entries are bounded, it suffices to prove every omitted term is \(o(J_0)\).

Consider first the nonneighbor \((1,1)\). Its term has size \(t^3 XY=t^{1.1}ab\). The offsets \((2,-1),(-1,2)\) also have relative color zero and contribute \(t^{1.1}ac,t^{1.1}bd'\) respectively, so keep these two separately as well. The remaining offsets with \(l=\max(|r|,|s|,|r+s|)=2\) have bound \(O(t^{1.9})\) by \(1\le X,Y\le 2/t\), inspecting the twelve possibilities. For \(l\ge3\) use \(3l^2/4-.1-l>1.9\) in the exponent with a constant depending on the fixed support.

If \(c\) or \(d'\) is at least \(1/8\), the other tends to zero since \(cd'=t^{1.9}\). Also \(a\ge t^{.1}c,\ b\ge t^{.1}d'\). Hence \(J_0\gg t^{.1}\) and all the omitted terms are negligible. Otherwise \(a\) or \(b\) is at least \(1/8\); take \(a\) by symmetry. Now
\[
 J_0\gg ca+d'b,\qquad ca\gg t^{2v-u}\ge t^{1.1},\qquad
 ca+d'b\ge2t^{.95}\sqrt{ab}.
\]
Here \(ca=a^2t^{v-u}/Y\) and \(Y\le 2t^{-v}\). These inequalities handle all nonneighbors, and \(t^v/X=t^{1.9}/a\). Finally \((t^u/Y)/(ca)=t^{2u-v}/a^2=O(t^{.8})\). This proves strict positive tangent curvature of \(F\) in the chosen chart at every point. Since the finitely many changes of chart preserve the nonvanishing of tangent curvature, the selected nonred ovals have no flexes.

Thus the direct red samples and all nonred ovals already supply the inputs to the strip construction. A generic perturbation makes the flexes ordinary while retaining the compact tests and the \(d\) transverse line intersections. No upper estimate for the total number of flexes is needed.

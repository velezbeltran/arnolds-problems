# [1999-9](../../../catalog/1999/1999-9.json) · A uniform gap via one forbidden orthant

**2026-12-29 UTC · candidate proof and independent audit.** For fixed \(n=d+1\ge3\), primitive positive generators \(a=(a_1,\dots,a_d,m)\), and \(K>0\) the least conductor, set \(R=\#(S(a)\cap[0,K))/K\). The claim tested here is that every family with \(\min a_i\to\infty\) satisfies a strict, dimension-dependent gap above \(1/n\) in the limit inferior. This suffices for sampling uniformly from the primitive tuples in \([M,2M)^n\). No assertion is made about the optimal gap.

The lead suggested a forbidden orthant and a first-violation partition. The following *minimum-ratio* partition and monotone coupling give one bound for the whole range of sizes of that orthant. The first verification still needed is a separate reading of this coupling and its application to the lead's final argument. No computations are used as evidence.

## 1. A down-set comparison

Write \(|x|=\sum_j x_j\) for \(x\ge0\), and \(\Delta=\{x\ge0:|x|\le1\}\). A down-set contains the box from zero to each of its points. Suppose a measurable down-set \(D\subset\Delta\) of positive volume misses \(w+\mathbb R^d_{\ge0}\) for some \(w\ge0\) with \(0<\alpha=|w|<1\). For \(X\) uniform on \(D\),
\[
 \mathbb E |X| \le \frac d{d+1} -
 \frac{\alpha(1-\alpha)^d}{(d+1)(1-(1-\alpha)^d)}. \tag{1}
\]

For almost every \(x\in D\) there is a unique minimizing index \(i\) among the ratios \(x_j/w_j\) with \(w_j>0\), since pairwise ties lie on hyperplanes. Use coordinates
\[
 y=\alpha x_i/w_i,\qquad x=(y/\alpha)w+z,\qquad z_i=0 .
\]
The full sector in the simplex outside the forbidden orthant becomes
\(E=\{0\le y<\alpha,\ z_{-i}\ge0,\ y+|z|\le1\}\).
The Jacobian in the inverse direction is the constant \(w_i/\alpha\). Use the closed inequalities for the minimizing index so the preimage of \(D\) in this sector is a down-set, since all coefficients in the inverse transformation are nonnegative. The overlaps are null. The cost is \(t=y+|z|\).

Under uniform volume in \(E\), conditional on \(0<t<1\), the quantity \(r=|z|\) has density proportional to \(r^{p-1}\) on \([(t-\alpha)_+,t]\), with \(p=d-1\). Indeed, the transformation from the \(p\) nonzero-coordinate slots of \(z\) to their sum and proportions contributes \(r^{p-1}\), and \(y=t-r\) contributes unit Jacobian. The proportions are uniform on the sum-one simplex and independent of \(r\), a point mass for \(p=1\). Couple all these conditional laws by using the same proportions and the same uniform \(u\in(0,1)\), setting
\[
 r(t)=\left(u t^p+(1-u)(t-\alpha)_+^p\right)^{1/p}.
\]
This is nondecreasing. The weighted norm triangle inequality and the 1-Lipschitz property of both arguments give \(|r(t')-r(t)|\le |t'-t|\). Hence \(y=t-r(t)\) and all coordinates of \(z\) are nondecreasing as well.

Thus the conditional probability of the down-set is nonincreasing in \(t\). Its covariance with \(t\) is nonpositive, by averaging the product of differences of the two quantities at independent draws of \(t\). Every positive-volume sector of \(D\) therefore has mean cost at most that of uniform \(E\). To compute this last mean, the excluded simplex has relative volume \((1-\alpha)^d\) and mean \(\alpha+(1-\alpha)d/(d+1)\). Subtract its first moment from the full simplex's mean \(d/(d+1)\) and divide by \(1-(1-\alpha)^d\). This yields (1), also after averaging over the sectors.

## 2. The missing orthant has a dimension-dependent size

For a full-rank lattice \(L\), choose in each coset a vector of least cost in the nonnegative orthant, resolving ties by lexicographically least vector. Every coset meets this orthant, since a bounded fundamental parallelepiped lets one find a lattice vector within bounded distance of any sufficiently large positive diagonal vector. Cost-bounded subsets of the orthant are compact. Thus the representative exists, is unique, and its range is Borel by the countable comparisons with translates. The range is a down-set, because a preferred competitor for a coordinatewise smaller point can be translated up to a preferred competitor for the original point. It tiles by translations of \(L\), having volume \(\det L\). Scale the range and lattice by the reciprocal of the supremum of representative costs, which is positive and finite by boundedness of the parallelepiped and a common positive translate. Call the scaled range \(D\subset\Delta\) and reuse \(L\) for the scaled lattice. A maximum need not exist.

Define
\[
 \alpha=\min_{v\in L\setminus\{0\}}
 \max\{|v^+|,|v^-|\},\qquad
 b_d=\left(\frac{2^d}{\binom{2d}{d}}\right)^{1/d}<1 .
\]
Here \(v=v^+-v^-\) uses coordinatewise positive and negative parts. The minimum is attained by discreteness and bounded sublevel sets. The unit ball of this norm is \(\Delta-\Delta\), because the two parts have disjoint supports and are coordinatewise minimal in decompositions as a difference of nonnegative vectors. Its volume, by orthants, is
\[
 \sum_{j=0}^d\binom dj\frac1{j!(d-j)!}=\binom{2d}{d}\operatorname{vol}(\Delta).
\]
The translates of \((\alpha/2)(\Delta-\Delta)\) have disjoint interiors, so
\[
 (\alpha/2)^d\binom{2d}{d}\operatorname{vol}(\Delta)
 \le \det L \le \operatorname{vol}(\Delta).
\]
In particular \(\alpha\le b_d\) (the strict bound on \(b_d\) follows from \(\sum_j\binom dj^2>\sum_j\binom dj\)). Orient a minimizing \(v\) so that \(v^-\) is preferred to \(v^+\) by cost and then lexicographic comparison. This gives \(|v^+|=\alpha\), including equal-cost ties. Any \(x\ge v^+\) loses to \(x-v\) in the same coset. Apply (1) with \(w=v^+\) and use \(1-(1-\alpha)^d\le d\alpha\). Writing \(H\) for one minus the mean cost in the scaled range, we obtain
\[
 H\ge \frac1{d+1}+\frac{(1-b_d)^d}{d(d+1)}. \tag{2}
\]
An improved version replaces the second term by \(b_d(1-b_d)^d/((d+1)(1-(1-b_d)^d))\), since \(((1-x)^{-d}-1)/x\) increases by convexity. Also \(H\le1/2\) by subadditivity on the torus: for each class \(q\), integrate \(h(q)\le h(x)+h(q-x)\) over Haar probability, then take the supremum of the representative cost \(h(q)\).

## 3. Exact correction for numerical semigroups

Use the lattice of the weighted integer vectors \((a_i k_i)_{i=1}^d\) for which \(\sum_i a_i k_i\equiv0\pmod m\). For each residue \(j\), the least representable value \(w_j\) exists since the generating residues span the finite group and negative coefficients can be shifted by multiples of \(m\). A representation of \(w_j\) needs no term \(m\). Each such least vector chosen lexicographically, plus the box \(\prod_i[0,a_i)\), gives one piece of the unscaled representative range: the fractional remainders are unchanged under the lattice, and nonnegativity forces all integer parts to be nonnegative. This proves the box description even with redundant generators or ties. Let \(B=\sum_i a_i+m-1\), summing over the first \(d\) slots in the sigma. Counting gaps in each residue gives
\[
 g=\frac1m\sum_j w_j-\frac{m-1}2,\qquad
 K=\max_j w_j-m+1 .
\]
The unscaled mean and supremum are respectively \(g+B/2\) and \(K+B\). Consequently
\[
 H=\frac{KR+B/2}{K+B},
 \qquad R=H-\frac{B}{K}(1/2-H). \tag{3}
\]
The sign in this correction matters. For small generators one cannot substitute (2) directly for \(R\).

To see uniform convergence under \(\min_i a_i\to\infty\) one must take care with unbalanced tuples. If the largest is arbitrary, \(B/K\) need not tend to zero: append a very large redundant generator to two consecutive ones. Delete all redundant generators before applying (2)–(3). If even a *minimal* generator is of order \(K\), a further argument is needed. For tuples in a fixed compact subbox of the positive orthant after division by \(M\), the volume inequality \((K+B)^d/d!\ge m\prod_i a_i\) and \(B=O(M)\) immediately give \(B/K=O(M^{-1/d})\). This proves the asserted strict gap for balanced families. The unbalanced case is addressed separately below.

## 4. Unbalanced generators and quantitative comparison

This part adapts Y. Svoray, [A proof of Wilf's conjecture and its equality case for (almost) every numerical semigroup](https://arxiv.org/pdf/2612.15621), December 2026 preprint, Theorem C on p. 4 and Lemmas 4.2–4.4 on pp. 16–18. The qualitative gap for fixed embedding dimension already appears there. Another claim is in T. Tanaka, [A Kernel-Verified Strict Asymptotic Gap in Wilf's Density](https://hexagonmath.org/pdf/2612.01240v1), December 2026 preprint, abstract. I have not checked that formalization. A fixed number of generators permits only finitely many embedding dimensions, so these antecedents already have consequences for Arnold's question. The potential improvement below is quantitative. It uses smoothing in place of the block estimate in Svoray, Lemma 4.3.

Take \(m\) the least generator, \(W=\max w_j\), \(h_i=a_i/W\) for the other \(d\) generators, \(q=\sum h_i\), and \(s=\min h_i=h_j\). Let \(X\) now be uniform on the **discrete** down-set of the \(m\) chosen representative vectors, each divided by \(W\). It is a down-set in its rectangular grid by the competitor argument in §2. Its maximum cost is 1. In particular
\[
 m\le (1+1/s)^d,\qquad (m-1)/W\le s\le 1/(m^{1/d}-1).
\]
Write \(\delta=d-(d+1)\mathbb E|X|\). Given all coordinates except \(i\), the remaining coordinate is uniform on an initial grid segment from 0 to \(l_i\). Its conditional mean is \(l_i/2\). Hence for the nonnegative deficits
\[
 D_i=1-\sum_{k\ne i}X_k-l_i,\qquad
 \mathbb E D_i=1-\mathbb E|X|-\mathbb E X_i,\qquad
 \sum_i\mathbb E D_i=\delta.
\]

Fix \(i\ne j\), and condition on the coordinates other than \(j\). With \(h=h_i\), \(A=1-\sum_{k\ne i,j}X_k\), and \(r_h(t)=t-h\lfloor t/h\rfloor\), we have
\[
 D_i\ge r_h(A-X_j)
\]
since \(l_i\) is an integral multiple of \(h\) and \(D_i\ge0\). The other coordinates determining \(l_i\) can change along this line. No constancy of \(l_i\) is needed. For each grid value \(x=0,s,\ldots,l_j\), integrate \(r_h(A-x+v)\le r_h(A-x)+v\) over \(0\le v<s\). These intervals concatenate to an interval of length \(L=l_j+s\). Thus the discrete mean of the residual is at least the interval mean minus \(s/2\). If \(L=kh+b\), \(0\le b<h\), that integral is at least \((kh^2+b^2)/2\), by splitting off \(k\) periods and using that the last arc has smallest integral when starting at zero modulo \(h\). Cauchy–Schwarz gives \(kh^2+b^2\ge L^2/(k+1)\). The conditional mean deficit is therefore at least
\[
 \frac{hL}{2(L+h)}-\frac{s}{2}
 \ge \frac{hl_j}{2(1+h)}-\frac{s}{2},
\]
using \(L\ge l_j\) and \(l_j\le1\). Averaging and summing gives
\[
 \delta\ge \mathbb E D_j+\frac{q-s}{1+q}\mathbb E X_j-\frac{(d-1)s}{2}
 \ge \frac{q}{(d+1)(1+q)}-d s . \tag{4}
\]
Indeed, \(\mathbb E X_j=(1+\delta)/(d+1)-\mathbb E D_j\) and the coefficient of \(\mathbb E D_j\) after substitution is nonnegative.

Let \(\theta>0\) bound \(d-(d+1)\mathbb E|Y|\) from below on a uniform **continuous**, normalized, lattice-tiling down-set \(Y\) in the simplex. Section 2 gives the elementary choice \((1-b_d)^d/d\). Svoray, Lemma 4.2, last display of its proof, gives \(\theta=(1-16^{-1/d})/15\) by a volume argument using three overlapping translates and Brunn–Minkowski. The geometric proof there uses just the fundamental-domain and down-set properties, so redundant generators are harmless. Padding the grid boxes as in §3 and dividing by \(1+q\) gives
\[
 \theta\le \frac{\delta+(d-1)q/2}{1+q}
 \le \delta+\frac{d^2-1}{2}(\delta+d s).
\]
Since \(g=W\mathbb E|X|-(m-1)/2\), \(K=W-m+1\), and \((m-1)/W\to0\), this proves
\[
 \liminf_{m\to\infty} R\ \ge\ \frac1{d+1}
 \left(1+\frac{2\theta}{d^2+1}\right).
\]
With Svoray's choice of \(\theta\), the denominator \((d^2+1)/2\) improves the general \(3d^2-2\) in his Theorem C. His separate sharp result for \(d=2\) is much stronger. No claim of priority relative to further literature is intended.

## 5. Probability and normalization checks

The printed question on p. 129 uses every integer from zero through \(K-1\) once. The shared comment on pp. 614–615 proves finiteness and the two-generator symmetry. The pointer on p. 616 does not fix the probability law for 1999-9. Uniform primitive tuples in a dilated bounded Jordan-measurable region of positive volume in the positive orthant are consistent with the adjacent comments. The count asymptotic in [Marklof and Strömbergsson, Diameters of random circulant graphs](https://arxiv.org/pdf/1103.3152), (1.3), applies on sorted regions. Permute pieces into order and add, with repeated coordinates contributing only \(O(M^{n-1})\) points. For each fixed bound on the least coordinate, tuples below it likewise contribute \(O(M^{n-1})\). Consequently the least generator tends to infinity in probability. Even if the sampling region approaches a coordinate plane, the occasional \(K=0\) cases may be discarded at vanishing cost. A law concentrating mass on such tuples would require a separate convention.

For the stronger distributional conclusion, Theorem 3 of the same source on p. 10 uses *fixed* lengths and any bounded boundary-null subdomain with the last coordinate maximal. Test the unweighted lattice with a bounded continuous function on each rectangular restriction of that domain. This yields joint weak convergence of the scaled tuple and lattice to independent uniform and Haar variables, by tightness of both marginals and uniqueness on rectangles. Multiplying by the determinant-one diagonal of the first \(d\) coordinates of the scaled tuple is continuous away from the null coordinate planes and preserves Haar probability conditionally. This supplies the joint input that cannot be inferred from the two marginal statements in §§5.1–5.2 alone.

For continuity of mean and radius, center \(\Delta\) by its centroid. Replacing the simplex by a translate changes neither the covered fraction at each scale on the torus nor the covering radius. A linear deformation \(A\to I\) of the lattice is equivalent to replacing the centered simplex by its \(A^{-1}\)-image, sandwiched between its dilates by \(1\pm o(1)\) since zero is interior. Both the radius and the integrated uncovered fraction transform between the reciprocal multiplicative factors. The integrated uncovered fraction is the mean by layer cake. This works even when the directed distance jumps on the torus. For \(L=\mathbb Z^d\) its value is half the radius. Haar measure has full support, so any fixed lower threshold below \(1/2\) gives a positive liminf by the open-set inequality, without an assumption of atomlessness.

## 6. A second-moment improvement to §4 · candidate quantitative estimate

For Svoray's \(\theta=(1-16^{-1/d})/15\), the same argument yields
\[
 \liminf R\ \ge\ \frac{1+\theta/(2d)}{d+1}.
\]
This improves the order of the general explicit gap from Theorem C cited above. It does not aim to improve the separate two-dimensional sharp estimate there.

Keep §4's notation and put \(Z=1-|X|\). On each \(i\)-fiber, \(Z=D_i+l_i-X_i\), and the first two conditional moments of \(X_i\) are \(l_i/2\) and \(l_i^2/3+h_i l_i/6\). Direct substitution gives
\[
 \mathbb E Z^2=2\mathbb E(X_i Z)+\mathbb E D_i^2+h_i\mathbb E X_i,
 \qquad \mathbb E l_i^2\le3\mathbb E Z^2.
\]
Using \(D_i^2\le D_i\), \(\mathbb E X_i\le\mathbb E Z\), summing the identity and rearranging gives
\[
 (d+2)\mathbb E Z^2\le (2+q)\mathbb E Z+\delta.
\]
In the residual bound of §4, replace the denominator \(1+h\) by \(l_j+h\) before averaging, which is valid since \(L\ge l_j\) and \(x/(x+h)\) is increasing. Cauchy–Schwarz applied with \(l_j=\sqrt{l_j/(l_j+h)}\sqrt{l_j(l_j+h)}\) yields
\[
 \mathbb E D_i\ge \frac{h_i}{2}
 \frac{(\mathbb E l_j)^2}{\mathbb E l_j^2+h_i\mathbb E l_j}-\frac{s}{2}.
\]
Thus, with \(\mu=\mathbb E X_j\ge(1-d\delta)/(d+1)\), whenever \(\mu>0\),
\[
 \delta+\frac{(d-1)s}{2}\ge
 \frac{q-s}{F(q,\delta)},\qquad
 F(q,\delta)=\frac{3[(2+q)(1+\delta)+(d+1)\delta]}{2(d+1)(d+2)\mu_0^2}
 +\frac{q}{\mu_0},\quad \mu_0=\frac{1-d\delta}{d+1},
\]
where the displayed estimate is used only for \(\delta<1/d\). This follows by summing over \(i\ne j\), increasing each denominator using \(h_i\le q\), and replacing \(\mu\) by its lower bound.

Suppose along a subsequence \(\delta\le D=\theta/(2d)\). By §4's padding estimate \(q\ge q_0=2(\theta-D)/(d-1)\). As \(F\) increases with \(\delta\) and is affine increasing in \(q\) with positive intercept, the right side is bounded below by \((q_0-s)/F(q_0,D)\) once \(s<q_0\). Since \(\theta\le1/15\), we have \(q_0\le2/(15(d-1))\), \(D\le1/60\), \((d+1)D\le1/20\), \(1-dD\ge29/30\). Therefore
\[
 F(q_0,D)\le \tfrac32(30/29)^2\left[(2+2/15)(1+1/60)+1/20\right]
 +\tfrac25(30/29)<4.
\]
Here \(q_0/D=(4d-2)/(d-1)>4\), so sending \(s\to0\) gives a contradiction. This proves the stated bound. For \(d\ge4\) it improves §4's explicit estimate as well.

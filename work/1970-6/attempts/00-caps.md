# [1970-6](../../../catalog/1970/1970-6.json) · Which pairs of caps exclude conjugacy for every one-signed swirl?

**29 December 2026. Candidate theorem.** Consider the [two caps](19-caps.md) on a smooth sphere, separated by the Euclidean annulus $1\le r\le R$, $R>1$. Fix the metric, including both smooth disk caps. On the annulus take $X=-\Omega(r)\partial_\theta$, extended smoothly by zero. We vary the smooth one-signed profile. At issue are conjugate points to time zero along the Euler geodesic. This is a subclass of the printed question. For a fixed prescribed speed the negative half of the criterion below supplies no conclusion unless that speed realizes the required test.

## Result

Use $\ell^2$ on the strictly positive integers. Normalize an angular Fourier coefficient of index $\pm k$ by multiplying it by $\sqrt k$. Ignore constants. In the inner disk let $A$ give the negative coefficients of a holomorphic trace in terms of its positive coefficients. On the outer disk let $B$ give the positives in terms of the negatives. Here positive and negative throughout refer to increasing $\theta$ in the same annulus coordinates. The orientation induced on the outer cap boundary reverses this coordinate.

Put
\[
 D_{kk}=R^{-k},\qquad Q_{kk}=\frac{k-1}{k+1},\qquad K=BDA
\]
with $D,Q$ diagonal. Then the following are equivalent.

1. **Every** one-signed profile gives no conjugate time.
2. $K^* Q K\le Q$.

If the inequality fails, there exists a nonnegative profile with bounded gaps between positive times conjugate to zero. It may be chosen strictly positive on the entire open annulus. In particular, it is necessary for universal absence that $K e_1$ be a multiple of $e_1$. For $R\ge\sqrt3$ this simple condition is also sufficient, since $\|K\|\le1/R$ and $Q\ge I/3$ on $e_1^\perp$.

## The disk identity

Write $\mathcal E$ for Dirichlet energy divided by $2\pi$ of the harmonic extension of a complex trace. Constants are factored out. On a disk use positively oriented boundary coordinates and denote normalized positive and negative vectors by $(u,v)$. The trace space is $\ell^2\oplus\ell^2$ in these coordinates, with squared norm equivalent to $\mathcal E$. Indeed pull the metric to the unit disk by a smooth diffeomorphism respecting the boundary parameter. Such an extension can be obtained from any disk chart by interpolating an increasing boundary angle lift to the identity near the center. Uniform metric comparison and the Dirichlet principle reduce the assertion to the ordinary Euclidean disk, where the Fourier extension gives exactly $\|u\|^2+\|v\|^2$. One can work first on smooth data, then use completion.

Holomorphic and antiholomorphic parts give an orthogonal direct sum for $\mathcal E$. A smooth complex harmonic extension splits by integrating the two types of its differential, each closed by harmonicity and exact on the disk. The splitting extends continuously by orthogonality. The signed Hermitian form with diagonal value $\|u\|^2-\|v\|^2$ is the integral of twice the signed Jacobian divided by $2\pi$, by Stokes. It agrees with $\mathcal E$ on the holomorphic subspace and with $-\mathcal E$ on the antiholomorphic subspace, with zero mixed term. For the latter assertion take the complex differential paired via exterior product with the conjugate differential of the other function. Both factors then have the same type.

Consequently the holomorphic subspace is the graph of a strict contraction $A$ on **all** of $\ell^2$. Its first projection is bounded below and has closed image by the energy equivalence. If some $u$ were orthogonal to this image, $(u,0)$ would belong to the signed orthogonal complement, which is exactly the antiholomorphic subspace by the splitting. Its positive signed norm would be impossible. The antiholomorphic subspace thus consists of $(A^*w,w)$. In the decomposition
\[
 (u,v)=(h,Ah)+(A^*w,w)
\]
we have $v-Au=(I-AA^*)w$. Subtracting the signed form from the energy gives twice the energy of the second summand, hence
\[
 \mathcal E(u,v)=\|u\|^2-\|v\|^2+
 2\|(I-AA^*)^{-1/2}(v-Au)\|^2. \tag{1}
\]
Use the same identity with $B$ and reversed roles on the outer disk.

## Relaxing the radial integrals is sharp when the speed can vary

Denote the inner trace by $(u,v)$ and the outer by $(y,x)$ in positive, negative order in $\theta$. Use the [annular square and endpoint argument](19-caps.md) with $\omega>0$ and $\Omega\ge0$, by complex conjugation and flow reversal. Divide the harmonic index by $2\pi\omega^2$. The zero temporal frequency gives a nonnegative square on its own. The angular mean has a nonnegative cost and can be set to zero at both boundaries, since constants in the cap traces have no cost.

For every positive order $k$ keep just the boundary difference $(|y_k|^2-|u_k|^2)/k$. For the negative order $-k$ the squared multiplier $(1+k\Omega/\omega)^2$ is at least one. Replacing it by one and adding the boundary term gives precisely the Euclidean radial energy. Minimize this energy for fixed endpoints. In $\log r$ the minimizing scalar solves $f''=k^2 f$, so the resulting value is
\[
 |v_k|^2-|x_k|^2+2\frac{|x_k-R^{-k}v_k|^2}{1-R^{-2k}} .
\]
This follows also by substituting the combination of $r^k,r^{-k}$ with the prescribed values. Using (1) for each cap, the lower bound is
\[
 \begin{split}
 L={}&\langle Pu,u\rangle-\langle Py,y\rangle\\
 &+2\|(I-AA^*)^{-1/2}(v-Au)\|^2\\
 &+2\|(I-D^2)^{-1/2}(x-Dv)\|^2\\
 &+2\|(I-BB^*)^{-1/2}(y-Bx)\|^2 ,
 \end{split}\tag{2}
\]
where $P_{kk}=1-1/k$.

If (2) is negative anywhere, truncate all four traces to a common finite set of indices, keeping strict negativity by continuity. Use the harmonic extensions on the caps. Take $\omega=1$ and put a smooth nonnegative bump of height two in each of $(1,1+\delta)$ and $(R-\delta,R)$, zero elsewhere. For every negative order use its radial harmonic extension. The multiplier is bounded for each fixed order and differs from one on a set of length at most $2\delta$, so the excess is $O(\delta)$.

For a positive order $k$ use $f_k=r u_k/\sqrt k$ on the inner side and $f_k=(r/R)y_k/\sqrt k$ on the outer side. Cut these independently to zero at crossings of $\Omega=1/k$ in their respective bumps, leaving zero in between. For fixed $\delta$ the cost of the differentiated cutoff tends to zero with its width, since the multiplier vanishes quadratically at the crossing. The remaining potential integrals are $O(\delta)$ as $\delta$ tends to zero. Thus one obtains a strictly negative test by first choosing $\delta$ small enough, then the widths sufficiently small, and then smoothing any normal derivative jumps at the seams at fixed frequency. Splice only inside the stationary caps. Extend the finite annular modes across the seam in smooth collar coordinates, then blend with the harmonic extension over width $h$. Since their values agree at the seam, the difference on the collar is $O(h)$. A cutoff with derivative $O(1/h)$ gives bounded gradient there and changes the cap energy by $O(h)$. The annular test itself is untouched. A sufficiently small smooth addition to $\Omega$ positive on the entire open annulus and flat at its endpoints preserves the strict inequality for this one test. The [time cutoff and fixed-initial-time argument](../paper.tex) now applies. Conversely, if (2) is nonnegative for all traces, Plancherel and the zero-extension argument in [19-caps](19-caps.md) exclude conjugacy for every such speed.

## Elimination of the intermediate traces

Name the three vectors inside the norms in (2) $w_1,w_2,w_3$ and concatenate them as $w$. By forward substitution
\[
 y=Ku+Tw,\quad
 T=\big[BD(I-AA^*)^{1/2},\ B(I-D^2)^{1/2},\ (I-BB^*)^{1/2}\big].
\]
Conversely $u,w$ are entirely free. Direct multiplication gives $TT^*=I-KK^*$. Thus the test is
\[
 \|P^{1/2}(Ku+Tw)\|^2\le \|P^{1/2}u\|^2+2\|w\|^2.\tag{3}
\]
It first requires $P^{1/2}Ke_1=0$. Let $H=e_1^\perp$, write $K_0$ for the compression to $H$, and in the following operator formulas restrict $P,Q$ to $H$. On $H$ they have bounded inverses. Testing the norm of the row operator in (3) by multiplying it by its adjoint gives
\[
 K_0 P^{-1} K_0^* + (I-K_0K_0^*)/2\le P^{-1}.
\]
Here the dropped first column of $K$ has zero projection onto $H$. Since $P^{-1}-I/2=Q^{-1}/2$, the last display is equivalent to $\|Q^{1/2}K_0 Q^{-1/2}\|\le1$. Restoring the first column gives exactly the claimed criterion.

## Two unmatched caps with a one-signed counterexample

Use inner and outer positively oriented disk coordinates $w$ with boundary values $e^{i\theta}$ and $e^{-i\theta}$ respectively. For small $c,d>0$ give the disks metrics for which the functions
\[
 F_1(w)=w+c\bar w,\qquad F_2(w)=w+d\bar w^2
\]
are holomorphic, with the following collar adjustment. On the first disk replace $\bar w$ by $1/w$ near the boundary, interpolating smoothly away from zero. On the second replace $\bar w^2$ by $1/w^2$ in the same way. With fixed cutoffs these maps are $C^1$ small perturbations of the identity for sufficiently small $c,d$, so they are orientation-preserving embeddings by the segment estimate on the closed disk. Their pullbacks of the Euclidean metric are conformal to the standard metric in the collars. Multiply by smooth positive functions there and inside to give exactly the annular Euclidean metric in the collars, using $w=z$ inside and $w=R/z$ outside. This keeps the adjusted maps holomorphic.

The boundary traces give $Ae_1=c e_1$ and $Be_1=\sqrt2\,d e_2$. Thus $Ke_1=(\sqrt2 cd/R)e_2$ violates the criterion **at every finite $R>1$**. The trial $u=e_1,w=0$ in (3) has relaxed value $-c^2d^2/R^2$. This is the same interaction as the independently derived example by reviewer 19. Changing only the exterior cap to a matched one makes $B=0$ and restores universal absence. With two elliptic traces of the first type the polynomial recursion $p_0=2,\ p_1=t,\ p_{j+1}=tp_j-cp_{j-1}$ gives $p_j(w+c/w)=w^j+c^j w^{-j}$, hence both operators are diagonal and universal absence also holds.

This argument uses the annular index identity and smooth-surface geometric implications as inputs. It gives a metric criterion for a quantifier over all one-signed profiles and an existence result for a bad profile. It does not classify every individual prescribed profile on caps that fail the inequality.

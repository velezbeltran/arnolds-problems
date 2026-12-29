# [1970-6](../../../catalog/1970/1970-6.json) · Counting on thin rotating cylinders

29 December 2026 UTC. **Candidate uniform local lemma** for the smooth counting problem. This extends the harmonic-mean step of [19-weyl](19-weyl.md) to many shrinking cylinders and to free and fixed radial boundaries. It uses scalar streams, so the kinetic form is a spatial gradient energy.

## Statement

Let $B(\theta)$ range over a compact family of continuous uniformly positive symmetric two by two real matrices on the circle. Let $\omega$ range in a compact set of nonzero angular velocities. On
$$
 I_\ell=(0,\ell)\times(\mathbb R/2\pi\mathbb Z),\qquad 0<\ell\le1
$$
take the real spatial Hilbert space $\mathcal H$ with squared norm $\int |\nabla f|^2\,dr\,d\theta$. Use one of three radial boundary conventions:

* Dirichlet at both ends,
* free ($H^1$ modulo spatial constants),
* periodic ($H^1$ on the rectangular torus modulo constants).

The second and third quotients work since the angular derivative pairs to zero with constants. On $H^1_0([0,T];\mathcal H)$, with the zero subscript referring to time, use
$$
 Q_b(f)=\int_0^T\int_{I_\ell}
    b(\nabla f_t)^\top B(\theta+\omega t)\nabla f_t
                   +f_\theta f_t\,dr\,d\theta\,dt
 \tag{1}
$$
where $b$ ranges over a compact subset of $(0,\infty)$. Write $n_b$ for its strict negative index. The same conclusions hold with the opposite sign on the last term by reversing both $\omega$ and time.

For $v=(k,m)\ne0$ define
$$
 p_B(v)=|m|\int_0^{2\pi}\frac{d\theta/(2\pi)}{v^\top B(\theta)v},
 \qquad A(B)=|\{v\in\mathbb R^2:p_B(v)>1\}|.
$$
The area is equivalently $\tfrac12\int_{S^1}p_B(e)^2\,de$, and depends continuously on $B$. Uniformly over these choices,
$$
              \frac{n_b}{\ell T^2}=\frac{A(B)}{48\pi b^2}+o(1)
     \quad\text{if}\quad T\to\infty,\quad
                    \ell T/\log(2+T)\to\infty.
 \tag{2}
$$

## Time averaging with an error uniform in width

Use the gradient inner product. The positive operator $G(t)$ is given by the spatial term with matrix $B$ and $b=1$. Let $K$ be the skew operator $\langle Kf,g\rangle=\int f_\theta g$ and put $P=2\pi/|\omega|$. The complex Fourier expansion in angle and the radial scalar Laplacian of each convention diagonalize $K$ with eigenvalues
$$
             \frac{im}{k^2+m^2},\qquad m\in\mathbb Z .
$$
Take $k=\pi j/\ell$, $j\ge1$ in the Dirichlet case, $j\ge0$ with free ends, and $k=2\pi j/\ell$, $j\in\mathbb Z$ in the periodic case. Omit the constant. In particular $\|K\|\le1$, and the rank of the portion at singular values $>\delta$ is bounded in terms of $\delta>0$ alone. Both $G$ and $G^{-1}$ have uniform upper and lower bounds.

Put $H=P^{-1}\int_0^P G(t)^{-1}dt$ and $D=H^{-1}$. For each small fixed $\delta>0$ compare (1) on whole periods $T=lP$ to the constant kinetic operator $D$. If $n^0_b$ denotes this latter count, then
$$
       n^0_{b+3\delta}-O_\delta(T)
           \le n_b \le n^0_{b-3\delta}+O_\delta(T).
 \tag{3}
$$
Here and below the bounds are uniform over the stated compact sets. To recall the argument, remove the part $F$ of $K$ above a fixed small singular threshold, making $P\|K-F\|\le\delta c$ with $c$ a common coercivity constant. Splitting the forms with kinetic cost $\delta G$ gives an index error at most that of $\delta c$ times the identity kinetic term with either sign of $F$, of order $O_\delta(T)$ by rank and the constant formula below. This comparison changes $b$ by $\delta$. The subadditivity used here follows by intersecting nonnegative subspaces of codimensions equal to the negative indices.

For $S=K-F$ replace the skew integral on each period by $\langle S f(jP), f((j+1)P)-f(jP)\rangle$. The error is at most $P\|S\|\int\|f_t\|^2$ by Cauchy, absorbed by changing the kinetic coefficient by $\delta$ for either $G$ or $D$. At prescribed increments $u$ on a period, the minimum kinetic energy before multiplication by its coefficient is $\langle Du,u\rangle/P$ for either operator. The minimizing derivatives are $G(t)^{-1}Du/P$ and $u/P$. The zero-node remainder adds only nonnegative kinetic energy. Thus the two replacements give the same index at equal coefficients.

For constant $D$, let $W=H^{1/2} K H^{1/2}$ and let $\mathcal N_W(u)$ count its singular values strictly above $u$. We have
$$
                   n_b^0=\sum_{j\ge1}\mathcal N_W(2\pi b j/T).
 \tag{4}
$$
Indeed set $q=D^{1/2} f$ and use the square $b\|q'+Wq/(2b)\|^2-\|Wq\|^2/(4b)$. Conjugation by $e^{tW/(2b)}$ and the Dirichlet sine basis give (4), including multiplicities. The same formula applies to $S$ in place of $K$. Restoring $F$ changes the spatial count by at most its rank at each threshold by min-max, and there are only $O(T)$ nonzero summands by the norm bounds. This proves (3). Constant or time-dependent counts are monotone under enlargement of the interval by zero extension. Thus neighboring whole periods will suffice.

## Radial boundaries by finite angular bandwidth

Complexify without changing multiplicities. Angular translation is unitary in every convention. It conjugates $G(0)$ to $G(t)$ as the angle varies. Consequently $H$ is block diagonal with angular blocks
$$
           H_m=\Pi_m G(0)^{-1}\Pi_m|_{\mathcal H_m}
$$
where $\Pi_m$ denotes projection onto angular frequency $m$. For $m=0$ the contribution to (4) is zero. For $m\ne0$, set $L_m$ equal to the operator of the positive form $|m|\int |f|^2$ on $\mathcal H_m$. Then $K_m=i\,\mathrm{sgn}(m)L_m$. The singular values in this block are the eigenvalues of $H_m^{1/2}L_mH_m^{1/2}$. Their count above $u$ equals the maximal positive dimension of
$$
            |m|\int |f|^2-u\langle H_m^{-1} f,f\rangle .
 \tag{5}
$$

For $f\in\mathcal H_m$ the last energy in (5) is exactly
$$
 \mathcal E(f)=\min_{\Pi_m v=f}\langle G(0)v,v\rangle ,
$$
by taking $v=G(0)^{-1}H_m^{-1} f$. For any $\epsilon>0$ restrict the minimization to $|j-m|\le R$ in angular frequency. For some $R$ depending only on the family and $\epsilon$ the restricted energy satisfies
$$
 \mathcal E(f)\le\mathcal E_R(f)\le(1+\epsilon)\mathcal E(f)
 \tag{6}
$$
uniformly in width, frequency and boundary convention. Indeed approximate $B$ uniformly by matrix trigonometric polynomials of uniformly bounded degree by compactness. This approximates $G(0)$ in operator norm in the gradient inner product and gives uniformly bounded angular bandwidth. Approximate its inverse by a polynomial on the common positive spectral interval. The result approximates $G(0)^{-1}$ within any desired tolerance by a matrix of operators with uniformly bounded bandwidth, since multiplication adds bandwidths. Thus the projection of the true minimizer onto this strip differs in norm by at most a small constant times $\|f\|$, as $H_m^{-1}$ is uniformly bounded. Projection preserves the constraint, so the cross term with the minimizer is zero. Uniform coercivity gives (6).

With $\mathcal E_R$ the count is the positive index on the whole angular strip of
$$
            |m|\|\Pi_m v\|_{L^2}^2-u\langle G(0)v,v\rangle ,
$$
by minimizing on each fiber. The spaces embed as Dirichlet inside periodic inside free, with the same forms, and total codimension at most $2(2R+1)$ by the two radial traces per angular mode. If the zero angular mode occurs, equal endpoint values in that mode can be made zero by adding one spatial constant. Thus for any convention, writing $\mathcal N^{\rm per}$ for the periodic convention,
$$
 \mathcal N^{\rm per}((1+\epsilon)u)-O_\epsilon(1/u)
 \le\mathcal N_W(u)\le
 \mathcal N^{\rm per}(u/(1+\epsilon))+O_\epsilon(1/u).
 \tag{7}
$$
Indeed the restricted count at $u$ is between the full counts at $(1+\epsilon)u$ and at $u$. Only $|m|\le C/u$ can contribute by coercivity and $|m|\int|f|^2\le \|f\|^2/|m|$, with the right norm the gradient norm. All counts vanish above a fixed threshold.

## Periodic symbol and lattice count

For periodic radial boundary each radial frequency $k=2\pi j/\ell$ is preserved because the coefficients are independent of $r$. On this frequency the form $\mathcal E$ on a single angular mode is scalar. For $(k,m)$ with $m\ne0$ its ratio to $\|f\|_{L^2}^2$ is asymptotic to
$$
            \left(\int \frac{d\theta/(2\pi)}{v^\top B(\theta)v}\right)^{-1}
                 \quad (v=(k,m),\quad |v|\to\infty)
 \tag{8}
$$
with relative error tending uniformly to zero.
To prove (8), retain the angular strip in (6) and divide by $|v|^2$. After factoring out the central exponential the minimization becomes one over trigonometric polynomials $a$ of degree $\le R$, of mean one. The gradient divided by $|v|$ uses $i(v/|v|)a+(0,a')/|v|$. Since $\|a'\|_2\le R\|a\|_2$ this changes the limiting quadratic form by a relative $O(R/|v|)$ uniformly. For large $|v|$ there is no spatial constant in this strip at the given radial frequency. The limiting minimization uses weight $e^\top B e$ for $e=v/|v|$. Its unrestricted minimum with normalized circle measure is the reciprocal average of the inverse weight, attained by the reciprocal weight normalized to mean one. These minimizers form a compact family in continuous functions and can be approximated uniformly by polynomials in angular frequency of sufficiently large degree, retaining their means. Taking $R$ sufficiently large first proves (8) by (6).

Consequently the positive singular values for the periodic convention at large $|v|$ have relative error as small as desired from $p_B(v)$. Thus
$$
 \mathcal N^{\rm per}(u)=\frac{\ell A(B)}{2\pi u^2}
                   +o(\ell/u^2)
 \qquad (u\to0,\ u/\ell\to0)
 \tag{9}
$$
uniformly. In fact the scaled grid has mesh spacings $2\pi u/\ell$ and $u$. The regions have continuous radial functions on the circle from a compact family. Their boundaries have area zero by polar integration. Uniformity follows also by subsequences and uniform convergence of the radial functions, sandwiching by fixed radial enlargements and shrinkages. The bounded frequencies cost uniformly $O(1)$ grid points.

Equations (7)–(9) give the same asymptotic for all boundary conventions, first keeping $\epsilon$ fixed and then sending it to zero. For summation use the crude bound
$$
        \mathcal N_W(u)\le C\big(\ell/u^2+1/u\big)
$$
by uniform boundedness of $H$ and the explicit eigenvalues of $K$. For fixed $j$ equation (9) applies to the $j$th term in (4). The normalized tail beyond $J$ is bounded by a constant times $\sum_{j>J}j^{-2}+\log(2+T)/(\ell T)$ since only $O(T)$ summands occur. Thus (4) gives the limit in (2) using $\sum j^{-2}=\pi^2/6$. Finally apply (3) with $\delta$ arbitrarily small and bracket by neighboring whole periods to prove (2).

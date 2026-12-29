# [1983-5](../../../catalog/1983/1983-5.json) · A lower bound in every dimension from a sequence of coordinate flags

**29 December 2026. Candidate proof.** Write $M_n(d)$ for the largest possible number of strict local maxima of a real polynomial of degree $d$ on $\mathbb R^n$. For fixed $n\ge2$ I obtain
$$
 M_n(d)\ge A_n d^n-O_n(d^{n-1}),\qquad A_n=b_n+2^{-n-1},
 \qquad \sum_{k\ge0}b_k z^k=\frac1{(1-z/2)e^{z/2}-z/2}.
$$
For example $A_2=1/2$, $A_3=17/48$, $A_4=97/384$, $A_5=11/60$. The method gives Morse maxima. In dimensions above three I have not proved full reality for this count. See [the separate three-variable proof](15-three.md) for that additional result. The exact maximum is not asserted here.

## A local model used in every codimension

For a given dimension $N$ choose constants $a_0=1,a_1,\ldots,a_N$ by
$$
 q_N(z)=\prod_{i=1}^N(z-R^i)=\sum_{i=0}^N\binom Ni a_i z^{N-i}
$$
for large $R$. Put $q_j(z)=\sum_{i=0}^j\binom ji a_i z^{j-i}$, a monic normalization of the $(N-j)$th derivative. For fixed $j$ its roots are positive simple and their successive ratios tend to infinity. To see the separation, whenever $r_1\ll\cdots\ll r_h$ are separated positive roots of a polynomial, the derivative root between $r_{i-1}$ and $r_i$ is asymptotic to $(i-1)r_i/i$. Indeed, rescale the logarithmic derivative at $z=r_i v$ and multiply by $r_i$. On compact subintervals of $(0,1)$ it tends to $(i-1)/v+1/(v-1)$. This applies repeatedly to the successive derivatives.

With $e_i$ the elementary symmetric functions in $j$ variables, $e_0=1$, put
$$
 H_j(X)=\sum_{i=0}^j a_i e_{j-i}(X).
$$
On $H_j=0$ the height $-\sum_i X_i$ has at least $w_j=\max(1,j-1)$ Morse maxima. At a diagonal point corresponding to a root $r$ of $q_j$ each first partial of $H_j$ is $q_j'(r)/j$, the pure second derivatives vanish, and the mixed ones for $j\ge2$ equal $q_j''(r)/(j(j-1))$. Thus the constrained Hessian on $\sum_i dX_i=0$ is the Euclidean metric times
$$
 -\frac{q_j''(r)}{(j-1)q_j'(r)}.
$$
For all roots except the smallest this is negative, since $q_j''(r)/(2q_j'(r))=\sum_{u\ne r}(r-u)^{-1}$ is positive by separation. For $j=1$ use the unique point of the zero-dimensional hypersurface.

## Flag data and recursion

Take even $d=2m\ge4$. Write $u_i=x_i-c_i$ and $u_0=1$. In dimension $N$ let $F_k$ be the affine coordinate $k$-plane $u_{k+1}=\cdots=u_N=0$, including $F_0$ a point. For each $k$ maintain a finite set of selected nondegenerate maxima of the restriction to $F_k$. At them require
$$
 \operatorname{sign}u_k=(-1)^k\quad(0\le k<N),\qquad
 \operatorname{sign}\partial_{x_{k+1}} f_N=(-1)^{k+1}\quad(0\le k<N).
$$
For full-dimensional maxima require only $u_N\ne0$, with no prescribed sign. In the next step they are only used on single hyperplanes, with no higher-order contact to smooth.

Start with $f_2$ as in [the split construction](15-split.md), with leading coefficient of $x_1^d$ negative after rotation. Take $c_2>0$ very large. All full maxima then satisfy $u_2<0$. On the line $x_2=c_2$ the restriction has $m$ simple maxima, all with $\partial_{x_2} f_2>0$ by scaling to the split leading form and Euler's identity. Take $c_1$ very large positive, so $\partial_{x_1} f_2(c_1,c_2)<0$ and $u_1<0$ at every selected line maximum.

Given $P=f_{N-1}$, $N\ge3$, take $c_N=0$ and choose distinct positive $\lambda_1,\ldots,\lambda_m$. Define
$$
 \ell(\lambda)=\sum_{h=0}^N(t\lambda)^h u_{N-h},\quad
 \ell_i=\ell(\lambda_i),\qquad r_i=\ell'(\lambda_i)
$$
where prime denotes differentiation in $\lambda$. Use the polynomial
$$
 Q=\sum_{I\subseteq\{1,\ldots,m\},\ |I|\le N}
   a_{|I|}\epsilon^{|I|}\prod_{i\in I}r_i\prod_{i\notin I}\ell_i,
 \qquad f_N=-Q^2+\tau P.
$$
First choose $t>0$ small, then $\epsilon>0$ small, then $\tau>0$ small. The degree is $2m$, since $Q$ is monic of degree $m$ in $x_N$. On $F_0$ all $\ell_i$ are positive, so $\partial_{x_1}(-Q^2)<0$ there by the same sign at $\epsilon=0$.

I claim that if $C_{N,k}$ is the number selected on $F_k$ then we can take $C_{N,0}=1$ and
$$
 C_{N,k}=\sum_{j=1}^{\min(k,m)}\binom mj w_j C_{N-1,k-j}
 \qquad (1\le k\le N).
$$
Fix $I$ of size $j$, $l=k-j$, and $s=N-k$. At $\epsilon=0$ work near the intersection of $\ell_i=0$ for $i\in I$ in $F_k$. Use $x_1,\ldots,x_l$ as free coordinates, abbreviated $x'$. The polynomial
$$
 T(\lambda)=\ell(\lambda)/(t\lambda)^s
 =\sum_{h=0}^k (t\lambda)^h u_{k-h}
$$
vanishes on those $j$ nodes. The first $j$ coefficients are determined by interpolation, so on this intersection
$$
 T(\lambda)=t^j(u_l+O(t))\prod_{i\in I}(\lambda-\lambda_i).
$$
All expansions are smooth on compact sets near the chosen lower-dimensional point, including derivatives, by polynomial division. Thus $u_k=(-t)^j\prod_{i\in I}\lambda_i(u_l+O(t))$ and the graph tends smoothly to $F_l$. The restricted $P$ on this intersection has a persisting Morse maximum near each selected one of $F_l$. Here $u_l\ne0$ keeps the intersection away from all other planes. For $k=N,j=1$, the restricted $P$ is simply the original $P$, independent of $x_N$. In that case the regular hypersurface $Q=0$ is a smooth perturbation of the plane, so all these points persist even without the sign assumptions for $l=N-1$.

Otherwise $l<N-1$. Write $p=\partial_{x_{l+1}} P$ at $(x',c_{l+1},\ldots,c_{N-1})$ and $D_i=\prod_{h\in I,h\ne i}(\lambda_i-\lambda_h)$. On the intersection at fixed free coordinates we have
$$
 g_i:=\partial_{\ell_i} P=
 \frac{p+O(t)}{t^{s+j-1}\lambda_i^s D_i},\qquad
 r_i=t^{s+j}\lambda_i^s D_i(u_l+O(t)).
$$
Indeed a unit change in $\ell_i$ adds to $T$ the $i$th Lagrange basis polynomial divided by $(t\lambda_i)^s$. Its highest coefficient determines the displayed leading term through $x_{l+1}$, and all other variable contributions have one power of $t$ to spare. The second formula is differentiation at a root. Thus $g_i r_i=t(pu_l+O(t))$ with $pu_l<0$ at every selected point by the two sign assumptions.

Now set $\ell_i=\epsilon r_i^0 X_i$ for $i\in I$, using the values $r_i^0$ on the intersection as smooth functions of $x'$. Divide $Q$ by $\epsilon^j(\prod_{i\in I}r_i^0)(\prod_{i\notin I}\ell_i)$. The limit as $\epsilon\to0$ is $H_j(X)$ since exactly the subsets of $I$ survive. The local zero set is therefore a smoothly varying graph over the free coordinates and $j-1$ normal coordinates near each of the selected diagonal points. In those coordinates the restriction of $P$ is
$$
 P_{\rm intersection}(x')+
 \epsilon\sum_{i\in I}g_i r_i^0 X_i+O(\epsilon^2)
$$
where $X$ in the first variation lies on $H_j=0$. For $t$ sufficiently small the linear form in this expression, divided by $t|pu_l|$, is arbitrarily close to $-\sum X_i$. Hence for each free maximum the first variation supplies at least $w_j$ normal maxima. Divide the normal derivative equations by $\epsilon$ and leave the free ones unchanged. At $\epsilon=0$ the resulting derivative matrix is block triangular with invertible diagonal blocks. At the continued critical points the free Hessian is negative definite, and the normal Schur complement divided by $\epsilon$ tends to a negative definite matrix. This proves persistence as maxima of $P$ on $Q=0$.

Finally $-Q^2+\tau P$ retains each as a Morse maximum in $F_k$, since $Q$ itself serves as one additional transverse coordinate with negative second derivative for $-Q^2$, and the reduced function divided by $\tau$ tends to the restricted $P$. Distinct subsets yield disjoint neighborhoods for fixed $t$ first because no extra planes vanish. Distinct normal maxima separate on the $\epsilon$ scale. The finitely many choices of scales can be made simultaneously.

## Transverse signs for iteration

For $k<N$ we still need the sign of the derivative of $f_N$ in $x_{k+1}$ at these restricted maxima. Regard $x_{k+1}$ as an additional free parameter, initially equal to $c_{k+1}$, holding higher entries fixed. The construction by implicit functions permits differentiation in this parameter for fixed $t$, first taking $\tau\to0$, then $\epsilon\to0$. In detail, solve $Q=0$ with this extra parameter by the same scaled graph construction, using $r_i^0$ on the parameter-dependent intersection. The continued maxima of the restricted height depend smoothly on the parameter by the triangular system just described. Normal elimination for $-Q^2+\tau P$ gives a critical value divided by $\tau$ tending smoothly to the height there. Differentiating a critical value gives the corresponding partial derivative, since all derivatives tangent to the flag vanish. Thus the limiting derivative after division by $\tau$ is exactly that of $P$ at the intersection maximum as the intersection moves.

At fixed $x'$ and fixed $\ell_i$, changing $x_{k+1}$ at unit speed alters the $j$ interpolation values for the low coefficients of $T$ by $-1/(t\lambda_i)$. Consequently
$$
 \partial_{x_{k+1}} x_{l+1}
 =-t^{-j}\sum_{i\in I}\frac1{\lambda_i D_i}
 =\frac{(-1)^j}{t^j\prod_{i\in I}\lambda_i},
$$
the last identity by partial fractions at zero. The remaining derivatives of constrained coordinates are $O(t^{1-j})$. The resulting height derivative has sign $(-1)^j\operatorname{sign}p=(-1)^{k+1}$ as required. The sign of $u_k$ for $k<N$ and its nonvanishing for $k=N$ follow already from the constant coefficient of $T$ above. This completes the induction.

## Leading constants

For $N=2$ take $C_{2,0}=1$, $C_{2,1}=m$, $C_{2,2}=\binom{d-1}2$. In the recurrence, for $k<N$ the leading coefficient of $d^k$ is $b_k$ determined by
$$
 b_0=1,\qquad b_k=\sum_{j=1}^k\frac{w_j}{2^j j!} b_{k-j}.
$$
This gives the stated ordinary generating function. On the full flag the excess over $b_N$ starts at $1/2-b_2=1/8$ in dimension two and is multiplied by $1/2$ at each step, since only $j=1$ uses the preceding full-dimensional count. Hence the claimed $A_N$. A tiny perturbation by a term of degree $d$ in odd degree starting with the preceding even degree preserves this asymptotic bound.

The positive pole $z=2r$, $(1-r)e^r=r$, is simple and uniquely smallest in modulus by the strictly positive coefficients of $\sum_{j\ge1}w_j(z/2)^j/j!$. Consequently $A_n^{1/n}\to 1/(2r)\approx0.759$ as $n$ grows, compared with $1/\sqrt2$ for separate plane constructions. This comparison concerns coefficients at fixed dimension before sending the dimension to infinity.

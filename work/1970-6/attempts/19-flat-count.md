# [1970-6](../../../catalog/1970/1970-6.json) · Sharp equivalents arbitrarily close to quadratic growth

29 December 2026 UTC. Candidate theorem using [00-cylinders](00-cylinders.md), the index identity of [19-weyl](19-weyl.md), and the angular form of [19-rotational-count](19-rotational-count.md). We work entirely on the unit round sphere.

## Profiles

Write \(s\) for height, \(R=1-s^2\), longitude \(\theta\), area \(ds\,d\theta\), \(X=-\Omega(s)\partial_\theta\). Take
\[
                \Omega(s)=1+F(|s|),
\]
with \(F\) smooth and flat at zero, \(F'>0\) on \(0<s\le1\), \(F'\) strictly increasing near zero. Suppose it is rapidly varying at zero, meaning
\[
        \frac{F'(\beta s)}{F'(s)}\longrightarrow0\qquad(0<\beta<1).
\]
Set \(d_T=(F')^{-1}(1/T)\) on that increasing branch, for large \(T\). Then
\[
                   \boxed{N(T)\sim T^2 d_T/12.}                     \tag{1}
\]
Here \(N(T)\) counts times in \((0,T)\) conjugate to zero with real multiplicities. The result is unchanged for \(\Omega(s)=1+\operatorname{sgn}(s) F(|s|)\) (a strictly increasing profile) by exactly the same proof. Thus a single infinitely flat latitude suffices. For instance \(F(s)=e^{-1/s^a}\) near zero, \(a>0\), gives \(N(T)\sim T^2/(12(\log T)^{1/a})\).

Some elementary consequences used below are
\[
        d_{\gamma T}/d_T\to1\quad(\gamma>0),\qquad
        F(x)=o(x F'(x)),\qquad
        1/d_T=o(T^\epsilon)\quad(\epsilon>0).
\]
The first follows by trapping the inverse between arguments \(\beta d_T,d_T/\beta\). The second follows by integration and dominated convergence after rescaling to \([0,1]\), the third by flatness. We will use
\[
      d_{m/D}\le C d_T\max(1,(T/m)^{1/2})
\]
for fixed \(D>0\) and all \(m\) sufficiently large, by iterating \(d_{t/2}/d_t\le\sqrt2\).

## A central cylinder

Put \(\zeta=-(R\Omega)'\), \(\zeta'(0)=2\). On \(|s|\le\beta d_T\), fixed \(0<\beta<1\), one has \(T|\Omega'|=o(1)\) uniformly. For a stream \(f\) put \(y(t,s,\theta)=f(t,s,\theta-\Omega t)\). The kinetic term is the integral of the squared spatial gradient of \(y_t\) with the pulled-back metric. Its coordinate matrix tends uniformly to the identity since \(R\to1\) and the shear is \(o(1)\). The skew term on streams is
\[
               \int\zeta' y_\theta y_t\,ds\,d\theta\,dt .
\]
These formulas need no boundary integration in the cell, as one restricts the global form after its derivation. Change radial variable to \(r=\zeta/2\), so the kinetic matrix still tends uniformly to identity and the skew coefficient becomes exactly two. The radial width is \(\ell\sim 2\beta d_T\).

Consequently the index of \(b\) times the kinetic term plus the skew term, for fixed \(b>0\), on this cell for either free or zero radial boundary is
\[
                        \sim \frac{\beta d_T T^2}{12 b^2}.           \tag{2}
\]
Indeed divide the whole form by two, use 00-cylinders with constant identity matrix (any fixed nonzero angular rotation) and kinetic coefficients squeezed by \((b/2)(1\pm o(1))\). Its area \(A(I)=\pi/2\), and \(\ell T/\log(2+T)\to\infty\).
 Extending zero-boundary streams by zero gives the lower bound for (1) at \(b=1\) by letting \(\beta\uparrow1\). As in 00-count, approximate finite negative spaces by smooth tests at each fixed \(T\).

## Splitting for the upper bound

There is no harmonic sector. Ignore the nonnegative angular mean. For \(m\ge1\), temporal Fourier grid \(m\alpha=2\pi k/T\), put \(w=\Omega-\alpha\). Before integrating by parts, the stream form for a profile \(f\) at this frequency, up to the common factor \(2\pi m^2\), is
\[
 \int R|(wf)'|^2+(m^2/R)w^2 |f|^2-\zeta'w|f|^2\,ds .
\]
Use smooth tests of finite angular expansion and support away from poles by density as in 19-rotational-count. For \(m\ge\sqrt T\) split by a smooth radial partition of squares \(\chi_0^2+\chi_1^2=1\), \(\chi_0\) supported on \(|s|\le\beta d_T\), \(\chi_1=0\) on \(|s|\le\beta' d_T\), for \(1/2<\beta'<\beta<1\). Choose \(|\chi_i'|\le C_{\beta,\beta'}/d_T\). Summing kinetic terms costs the extra integral of \(Rw^2(\chi_0'^2+\chi_1'^2)|f|^2\), a relative \(o(1)\) uniformly at these \(m\). We can therefore lower-bound the original form by the sum for the two pieces with kinetic multiplier \(b\), fixed in \((1/2,1)\), keeping the entire skew term. The central contribution costs at most the free count in (2). The coordinate pullback is compatible with the radial cutoffs. These comparisons are in time on the original tests, before relaxing any of their endpoint conditions.

For \(m<\sqrt T\) take only the exterior piece with no cutoff and again reduce the kinetic multiplier to \(b\).
 Negative dimensions are subadditive under this comparison. We give all remaining estimates with constants independent of \(b,\beta,\beta'\), except fixed thresholds on \(T\) and negligible fixed-order terms.

## The remaining count

Integrate by parts and divide by \(b\). The exterior forms are
\[
   \int Rw^2|f'|^2+(m^2/R) w^2|f|^2 -2cw|f|^2\,ds ,
        \qquad 2c=\zeta'/b+(R\Omega')'.
\]
Thus \(c\) is uniformly bounded. Summing in time, first lower-bound \(w^2\) in both positive terms by \((w^2+a^2)/2,\ a=1/(mT)\), as in 19-rotational-count. This uses time Dirichlet Poincaré before counting periodic coefficients independently. Let \(P\) be the integral of these regularized positive terms. The angular mass absorbs the potential for all \(m>C T\), or wherever \(|w|>U=C/m^2\), at an arbitrarily small fixed cost relative to \(P\), taking \(C\) large. Take \(U\ge a\) for retained orders.

For large \(m\) choose \(d=d_{m/D}\), so \(F'(d)=D/m\), where \(D\) is large and fixed. Treat each side of zero separately, \(x=|s|\). Set \(d'=d_{m/(2D)}\), so \(F'(d')=2D/m\). Then \(d'/d\to1\) and \(m(d'-d)\to\infty\), the latter by the mean value theorem and \(F''(0)=0\). Use a monotone cutoff \(\eta\) rising from zero at \(d\) to one at \(d'\), \(|\eta'|\lesssim1/(d'-d)\). On its support \(|\Omega'|\ge D/m\) for large \(m\), and the derivative has constant sign. Hence
\[
     \int\eta |w||f|^2\,ds
      \le \frac m{2D}\int \eta |(w|w|)'||f|^2\,ds
      \lesssim D^{-1}\big(1+1/[m(d'-d)]\big)P
\]
by integration by parts and Cauchy with weights \(R,1/R\).
 This absorbs that part of the potential at arbitrarily small cost by choosing \(D\) large then \(m\) sufficiently large. For the finitely many smaller \(m\), a compact interior interval costs \(O(T\log(2+T))\) by the dyadic estimate below with bounded width and \(O(T)\) grid points. Regular pole collars cost \(O(T)\) by the fixed-order shell estimate in 19-rotational-count with \(p=1,\tau=1,h=0\).

It remains to consider
\[
       r_m\le x\le d',\qquad |w|\le U,\qquad
       r_m=\begin{cases}0&m<\sqrt T,\\
                     \beta'd_T&m\ge\sqrt T.\end{cases}
\]
For the orders in question \(R\) is uniformly comparable to one here. Use the ranges \(|w|\le a\) and \(u/2<|w|\le u,\ u=2^j a,\ j\ge1\), with \(u=a\) for the first. Each gives at most two intervals by monotonicity. On each interval \(I\) impose \(O(1+|I|/\sqrt u)\) conditions by pinning the left endpoints of a subdivision of length at most a small constant times \(\sqrt u\), giving absorption by Poincaré since the derivative coefficient is \(\gtrsim u^2\) and the potential \(O(u)\). For each \(u\) each position belongs to \(O(u/a)\) intervals across the \(k\)-grid. Thus summing the length costs through \(u\le2U\) gives at most
\[
                  C T\big(d'-r_m\big)_+ .
\]
At each grid point the constant endpoint cost is \(O(1+\log_+(T/m))\).

The range of \(\Omega\) on \(x\le d'\) has length \(F(d')=o(d'/m)\), so the number of grid points is
\[
                O(1+T/m)+o(Td').
\]
Consequently the total endpoint cost is \(o(T^2d_T)\). Indeed the first term with logarithms sums to \(O(T\log^2(2+T))\). For the other term divide by \(T^2 d_T\), use \(m/T=y\), and apply dominated convergence with majorant \(C(1+y^{-1/2})(1+\log_+(1/y))\) on \(0<y\le C\), by the inverse estimate above with \(2D\). Explicitly extend sums as step functions on \(((m-1)/T,m/T]\), taking zero for omitted orders. For each fixed \(y>0\), \(d'/d_T\to1\) by slow variation and monotonicity, and the little-oh factor tends to zero. The same argument shows that the normalized length cost has limsup at most \(C'(1-\beta')\), since the lower orders \(m<\sqrt T\) disappear at each fixed \(y>0\). All factors for complex conjugates and both sides of zero are included in this error bound.

Thus (2) gives
\[
        \limsup \frac{N(T)}{T^2 d_T}
           \le \frac{\beta}{12 b^2}+C'(1-\beta').
\]
Take \(b,\beta,\beta'\) to one to prove (1).

## No uniform rate of decay

Given any positive function \(r(T)\to0\), one can even require \(N(T)/(T^2 r(T))\to\infty\). Replace \(r\) by a nonincreasing majorant tending to zero and choose increasing times \(T_j\to\infty\) with \(r(T_j)\le 2^{-2j}\). Choose \(F'(x)=e^{-1/x}p(x)\) with \(p\) smooth nondecreasing and strictly positive for \(x>0\), such that \(p(2^{-j})\le1/T_{j+1}\) for all large \(j\).
 For example, use
\[
             p(x)=\sum_{j\ge1}2^{-j^2} T_{j+1}^{-1}\chi(2^j x),
\]
with smooth nondecreasing \(\chi\) zero through one and one from two onwards. The series and every derivative converge uniformly. This \(F'\) satisfies all assumptions by the exponential and monotonicity, with \(F(0)=0\). On \(T_j\le T\le T_{j+1}\) one has \(d_T\ge 2^{-j}\), so \(d_T/r(T)\to\infty\).

Multiplying \(F\) by any fixed sufficiently small positive constant leaves the equivalent unchanged by slow variation. Hence one may place these examples in any given smooth neighborhood of unit rotation, including with strictly increasing angular speed and strictly increasing vorticity (by \(C^2\) closeness). There is no common-period open set and the quadratic coefficient is zero.

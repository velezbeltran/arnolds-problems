# [1970-6](../../../catalog/1970/1970-6.json) · Sharp intermediate growth of the count on the round sphere

29 December 2026. Candidate theorem. On the round unit sphere use ordinary height \(s\), longitude \(\theta\), orientation \(ds\,d\theta\), and set
\[
        r=1-s^2,\qquad X=-\Omega(s)\partial_\theta,\qquad
        \Omega=p+1-s^p
\]
for any fixed even integer \(p\ge2\). These are analytic steady fields. For the number \(N(T)\) of positive times below \(T\) conjugate to zero counted with real multiplicity,
\[
  \boxed{\qquad N(T)\asymp_p
       \begin{cases}
          T\log T & p=2,\\
          T^{\,2-1/(p-1)} & p>2
       \end{cases}
       \quad(T\to\infty).\qquad}                                    \tag{1}
\]
This gives growth strictly between linear and quadratic, depending on the order of the frequency maximum. We use the index counting proof (4) of [19-weyl](19-weyl.md), which up to that step does not assume a common period.

## Mechanical form and regularization

There is no harmonic sector. Opposite nonzero orders give conjugate forms on complex streams and the mean is nonnegative. For angular order \(m\ge1\), complex stream coefficient \(f(t,s)\), and temporal frequency \(m\alpha\), the mechanical frequency form divided by the common positive factor \(2\pi m^2\) is
\[
   \int_{-1}^1 r w^2|f'|^2+
       \left(\frac{m^2}{r}w^2-2c(s)w\right)|f|^2\,ds,
 \qquad w=\Omega-\alpha,\qquad
       c=(s\Omega)'=(p+1)(1-s^p).                                  \tag{2}
\]
Here and below prime denotes \(s\)-derivative. This is (1) in [19-rotation](19-rotation.md) with meridional distance increasing with \(s\), radius \(\sqrt r\) and radius derivative \(-s\) in that distance. In particular \(0\le c\le C_p r\). We may start with smooth tests compact in time on \((0,T)\), of finite angular expansion supported away from the poles in nonzero orders, by density for the index. Indeed in the material frame smooth tests are dense in the path space of 19-weyl. Angular truncation converges smoothly, and pole cutoffs are valid by the first-derivative bounds in 19-rotation, also for each time derivative. The angular mean can be dropped in counting negative dimensions.

Expand such tests in periodic time frequencies \(2\pi k/T\), \(k\in\mathbb Z\), so \(\alpha=2\pi k/(mT)\). The temporal Dirichlet condition improves the sum of the positive terms in (2): we may replace \(w^2\) in **both** positive terms by
\[
             \tfrac12(w^2+a^2),\qquad a=1/(mT)
\]
to get a lower bound after summing all \(k\). Indeed for each fixed \(s\), the time operator is \(m^{-1}(\partial_t-im\Omega)\) applied separately to \(f\) and \(f'\). Conjugation by the unit phase removes the frequency shift before Dirichlet Poincaré. This step is on the original tests only. In estimating the negative index of the resulting lower form one may then count periodic coefficients independently.

## Localization and counting

Write \(P\) for the integral of the two regularized positive terms. For all \(m>C T\), \(P\) alone absorbs the potential by \(w^2+a^2\ge 2a|w|\). Constants below depend only on \(p\) unless otherwise indicated. Put
\[
          d=D m^{-1/(p-1)},\qquad b=p+1-\alpha,\qquad w=b-s^p ,
\]
where \(D\) is a sufficiently large constant. Work on \(0<s<1\) and reflect. For the exterior use a smooth cutoff \(\eta\) from zero on \(s\le d\) to one on \(s\ge2d\), \(|\eta'|\lesssim1/d\). It is identically zero when \(d\ge1\). With \(w_+=\max(w,0)\),
\[
 \int\eta w_+|f|^2
 \ \lesssim\ d^{1-p}\int -(w_+^2)'\eta |f|^2
 \ \lesssim\ d^{1-p}(1/m+1/(dm^2))P .
\]
The second inequality integrates by parts, with no endpoint term, then uses Cauchy with weights \(r,r^{-1}\). This absorbs the negative term there with at most \(P/4\) by taking \(D\) large. A further \(P/4\) absorbs it where \(w>C_0/m^2\) for fixed large \(C_0\).

Only the interval
\[
       I=\{0<s<\min(2d,1),\quad 0<w\le C_0/m^2\}
\]
remains. In particular \(0<b\lesssim d^p\). Put \(t=b^{1/p}>0\). On the part \(0<w<\kappa t^{2p-2}\) of \(I\), with small fixed \(\kappa>0\), impose one linear condition of vanishing at the left endpoint if this part is nonempty. There \(w\ge(t-s)t^{p-1}\) and
\[
   \int r |f|^2\le 4\int r(t-s)^2|f'|^2 .
\]
Indeed \(-(r(t-s))'\ge r\) and the right endpoint term is nonpositive, even when \(t>1\). Hence \(2\int c w|f|^2\) on that part costs at most \(C\kappa\int r w^2|f'|^2\), absorbed by the remaining positive terms.

Divide the rest of \(I\) into intervals with \(w\le a\) and \(u/2<w\le u\), \(u=2^j a,\ j\ge1\). For the first take \(u=a\). On each such interval \(I_u\) it suffices to impose \(O(1+|I_u|/\sqrt u)\) linear conditions: divide into pieces of length at most \(c_0\sqrt u\), with \(c_0\) small, and prescribe zero at each left endpoint. Since \(r\) decreases, on a piece of length \(l\) one has \(\int r|f|^2\le l^2\int r|f'|^2\) by Cauchy from the left. Now \(w\le u,\ w^2+a^2\ge u^2/4\) give absorption. Thus these conditions make the regularized form nonnegative. They may be imposed on the smooth dense test space, so the total number bounds its index up to the factor for the real and imaginary parts and the two hemispheres.

Here are the sums, keeping track of endpoint costs. At fixed \(m\) the \(b\) grid has spacing \(2\pi a\). For a fixed \(u\), any \(s\) occurs in at most \(C u/a\) grid intervals of this scale since \(u\ge a\). Therefore the sum over \(k\) of \(|I_u|/\sqrt u\) is \(O(d\sqrt u/a)\). Summing the geometric progression through \(u\lesssim m^{-2}\) costs \(O(Td)\). This upper range also includes \(a\) since \(m\lesssim T\).

For the constant cost per interval (including the initial Hardy interval) count at most
\[
   C\left[1+\log_+\frac{C}{m^2\max(a,\kappa b^{2-2/p})}\right]
\]
per positive \(b\lesssim d^p\), where \(\log_+=\max(\log,0)\). Indeed only those scales with \(u\ge\kappa t^{2p-2}\) can occur beyond the Hardy interval. The first grid point costs \(O(1+\log_+(T/m))\). By monotonicity the others cost at most \(C/a\) times the integral over \(0<b<Cd^p\), which is \(O(d^p)\) by \(b=d^p v\), \(m^2 d^{2p-2}=D^{2p-2}\), and logarithmic integrability. Thus their total is \(O(Td)\). Summing through \(m\le CT\), including the first grid points at total cost \(O(T)\), gives the upper bound in (1).

## Packing negative tests

Use a real spatial profile \(f\) of compact support and the complex temporal carrier \(e^{im\alpha t}\) with real bump of duration \(L\). In (2), after dividing by the squared time norm of the bump, this adds exactly
\[
         \frac{C_{\rm bump}}{m^2 L^2}
             \int r|f'|^2+\frac{m^2}r|f|^2\,ds
\]
by Parseval and evenness of the bump's frequency density. It suffices to find profiles supported near zero, of derivative norm at most \(C m\|f\|_2\), with (2) bounded above by \(-c m^{-2}\|f\|_2^2\), for \(m\) sufficiently large. Indeed then a fixed sufficiently large multiple of \(m\) suffices for duration, allowing \(\gtrsim T/m\) disjoint temporal tests whenever \(m\le c' T\).

At \(p=2\) take \(b=\beta^2/m^2,\ f(s)=g(ms/\beta)\) for a fixed small \(\beta>0\), \(g\in C_c^\infty((-1,1))\). After division by \(\beta^3/m^3\), (2) tends to
\[
    \int_{-1}^1(1-y^2)^2 |g'|^2+
       \left[\beta^2(1-y^2)^2-6(1-y^2)\right]|g|^2\,dy .
\]
This is strictly negative for a fixed smooth cutoff of the constant one near the two ends, since tapering on width \(\eta\) costs \(O(\eta)\). The norm estimates follow by scaling. Summing \(T/m\) gives the lower bound at \(p=2\).

For \(p>2\) fix a nonzero real smooth bump supported inside \((0,1)\). Use translates scaled to intervals of length \(1/m\) contained in \(0<s<\gamma m^{-1/(p-1)}\), with \(\gamma>0\) to be chosen. On each interval beginning at \(s_0\), take \(b=s_0^p+\beta/m^2\), choosing small \(\beta>0\) first, then \(\gamma\) so \(p\gamma^{p-1}<\beta/2\). Thus \(\beta/(2m^2)\le w\le\beta/m^2\). The two positive terms cost \(O(\beta^2 m^{-2})\|f\|_2^2\) by scaling, whereas the negative term saves at least \(c\beta m^{-2}\|f\|_2^2\). The number of disjoint intervals is at least \(c_p m^{1-1/(p-1)}\) for all large \(m\). Combining with the time packing and summing gives the remaining lower bound. Different angular orders are orthogonal and within an order the tests have disjoint space or time supports, so their real fields span a negative space of the required dimension.


# [1970-6](../../../catalog/1970/1970-6.json) · An explicit high-frequency cutoff

29 December 2026. Candidate quantitative refinement of
[16's equal-amplitude frequency reduction](16-symmetric.md).
Use its two cells, quarter period K, \(K_0=\pi/2\),
\(a=|\cos x+\cos y|/2\), \(\Omega=K_0/K\), physical position
\(P(K,\theta)\), generator L, measure \(m(K)dK\,d\theta\) up to
normalization, and frequency convention. I use 16's period identities
and position derivatives from [the resolvent note](16-resolvent.md).
Both of us considered a radial square completion. The shifted square
and estimates below are my derivation.

**Claim.** For a smooth mean-zero complex spatial stream f on the
square torus of periods \(2\pi\), set \(h=(i\omega+L)f\). Then
\[
 E_\omega(f)=\|\nabla h\|^2-\operatorname{Re}\langle h,Lf\rangle
 \ge (1-6.8/|\omega|)\|\nabla h\|^2\qquad (|\omega|\ge7).
\]
This is the temporal Fourier index from
[Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6).
The argument does not determine the intervening frequency band.

## Weights

Let
\[
 C=-aK_a=\int_0^{\pi/2}\frac{\cos^2 t}{\sqrt{\cos^2 t+a^2\sin^2t}}dt,
 \quad w=1-\Omega,\quad p=K^2 w=K(K-K_0).
\]
As in the resolvent note,
\(\pi/4\le C\le1\), \(K\le K_0+\log(1/a)\), \(K\sqrt a\le K_0\),
\(m=Ka/C\). A prime below denotes a K derivative. Then
\[
 m'/m=1/K-g,\qquad g=1/C-a C_a/C^2\ge1 .
\]
Two consequences needed later are
\[
 p+p'+p m'/m\ge0,\qquad p/4+(p'+p m'/m)/2\le2.1. \tag{1}
\]
For the first it suffices that
\(K(g-1)\le 2+K/(K-K_0)\).
For \(a\le1/2\), \(1-C\le a^2 K/2\) and \(-a C_a\le a^2 K\).
Indeed for \(D=\sqrt{\cos^2t+a^2\sin^2t}\),
\(\cos t-\cos^2 t/D= a^2\sin^2t\cos t/(D(D+\cos t))\),
and differentiation gives the second bound. Hence
\[
 K(g-1)\le(2/\pi+16/\pi^2)a^2 K^2\le(\pi/2+4)a<3.
\]
For \(a\ge1/2\) use \(-a C_a\le C\), so
\(g\le8/\pi\) and \(K\le\sqrt2 K_0\). The left side is less
than four and the right side exceeds five. For the second estimate
in (1) the expression is at most \(-p/4+(3K-2K_0)/2\), whose maximum
is \((3+K_0/2)^2/4-K_0<2.1\).

## A simultaneous position and speed estimate

The following pointwise bound is sufficient:
\[
 \frac{p}{1.3}|P_K|^2+0.325\frac{|LP|^2}{w}\le5.78. \tag{2}
\]
By symmetry use only the first eighth of the positive orbit, with
\(s=(x+y)/2\), \(t=(x-y)/2\), \(0\le t\le s\), \(\cos s\cos t=a\).
Put
\[
 v=\sqrt{\cos^2t-a^2},\quad \xi=a\tan t/v,\quad
 \tau=\int_0^t(\cos^2u-a^2)^{-1/2}du,\quad
 z=av^2\int_0^t(\cos^2u-a^2)^{-3/2}du .
\]
Here \(0\le\xi\le1\) since \(\cos^2t\ge a\).
Differentiating \(\sin t/v\) gives \((1-a^2)\cos t/v^3\). Thus
\[
 0\le z\le\xi v^2/(1-a^2)\le\xi/(1+\xi^2),
\]
where the last inequality uses \(v^2+a^2\tan^2t\le1-a^2\).
At fixed orbit time \(t_a=-z/v\) and \(s_a=(-1+\xi z)/v\).
At fixed angle \(\tau_K=\tau/K\), so
\[
 \sqrt p\,(s_K,t_K)=A(1-\xi z,z)+T(-\xi,1),\quad
 A=\frac{Ka\sqrt w}{Cv},\quad T=\tau v\sqrt w .
\]
The first vector multiplying A has norm at most one, and its dot
product with the second vector is nonpositive by the upper bound
on z. Converting back to physical coordinates gives
\[
 p|P_K|^2\le2(A^2+2T^2),\qquad
 A^2\le\frac{aK^2}{C^2(1+\sqrt a)},\qquad
 T^2\le\frac49(1-\sqrt a).
\]
Here \(v^2\ge a(1-a)\), \(w\le1-\sqrt a\). Also
\(\tau v\le\cos t\int_0^t \sec u\,du\)
by comparing the integrands. The last product is \(q/\cosh q\) for
\(q=\log(\sec t+\tan t)\), at most \(2/3\). Indeed
\(1+q^2/2+q^4/24-3q/2\) has second derivative at least one and
at \(q=1.2\) its value and derivative are 0.0064 and −0.012,
so its minimum is positive. Lastly
\(|LP|^2=\sin^2 x+\sin^2 y\le2(1-a^2)\) and
\(w\ge(1-a)/2\) by the arithmetic upper bound for the AGM.
This gives \(|LP|^2/w\le4(1+a)\).

For reproducibility the following is a finite rational check of (2).
The binomial expansion through the quadratic term in \((1-a^2)\sin^2t\)
gives
\(C\ge (\pi/4)B(a)\),
\(B(a)=1+(1-a^2)/8+3(1-a^2)^2/64\).
On each interval from the previous right endpoint (initially zero)
to r in the table take l as lower bound for \(\sqrt a\).
Put \(N=4\) except in the first two rows, where
\(N=4r(1+2j/3.14)^2\) for \(j=3,2\) respectively. In all cases
\(aK^2/(\pi/4)^2\le N\). For the first rows this uses monotonicity
of \(a(K_0+\log(1/a))^2\) up to 0.15 and
\(\log20<3\), \(\log(20/3)<2\), verified for instance from the
exponential series. The last column bounds the rational expression
\[
 \frac{2}{1.3}\left(\frac{N}{B(r)^2(1+l)}
              +\frac89(1-l)\right)+1.3(1+r).
\]

| r | l | upper bound |
|---|---|---|
|0.05|0|4.64|
|0.15|0.223|5.43|
|0.25|0.387|5.78|
|0.35|0.500|5.57|
|0.45|0.591|5.48|
|0.55|0.670|5.46|
|0.65|0.741|5.49|
|0.75|0.806|5.56|
|0.85|0.866|5.65|
|0.95|0.921|5.77|
|1|0.974|5.76|

## The radial square and summation

By conjugation take \(\omega\ge7\). For angular expansion in
\(e^{-in\theta}\), write \(u=h_n\), \(K_n=nK_0/\omega\).
The subtracted potential is the sum of \(V_n |u|^2\) with
\(V_n=n\Omega/(n\Omega-\omega)\), zero for order zero. A positive
order has an adverse interval only for \(K_0<K<K_n\), on which
\(d=K_n-K>0\). Set
\[
 b=0.65 nK_0,\qquad \ell=1/d-b/p-1/2 .
\]
Integrate \(p|u'+\ell u|^2\) against \(m\,dK\) on this interval.
The boundary term \(mp\ell |u|^2\) vanishes at both ends.
At the resonance u vanishes linearly or faster by
\(u=i(\omega-n\Omega) f_n\). At the center
\(u=O(\sqrt{K-K_0})\) for nonzero order and \(p\ell\) is bounded
for each fixed nonempty interval. Expanding gives
\[
 p\ell^2-(p\ell)'-p\ell m'/m
 =\frac{b^2}{p}+b(1+m'/m)+\frac p4+\frac{p'+pm'/m}{2}
 -\frac{2b+p+p'+pm'/m}{d}.
\]
Using (1), \(1+m'/m\le1/K\) and \(2b/d=1.3\omega V_n\), we get
\[
 \omega\int V_n|u|^2 m\,dK\le
 \int\left(\frac{p}{1.3}|u'|^2+
 \left(0.325\frac{(n\Omega)^2}{w}
 +\frac{n\Omega}{2}+\frac{2.1}{1.3}\right)|u|^2\right)m\,dK .
\]
The final two multipliers are together at most
\((1/(2\omega)+2.1/(1.3\omega^2))(n\Omega)^2\) there.
For negative orders use instead
\[
 \omega V_n\le |n\Omega|\le0.325(n\Omega)^2/w+w/1.3.
\]
Extend the nonnegative bounds for the radial and angular squares
to all K and all orders, then apply Parseval to each derivative
of the full output. The two leading terms cost at most
\(5.78\|\nabla h\|^2\) by (2). The last two positive-order terms
cost at most \((1/\omega+4.2/(1.3\omega^2))\|\nabla h\|^2\)
since \(|LP|^2\le2\). The negative-order remainder costs at most
\(\|\nabla h\|^2/1.3\) by mean-zero Poincaré. Thus the potential
times frequency costs at most
\[
 (5.78+1/7+4.2/(1.3\cdot49)+1/1.3)\|\nabla h\|^2
 <6.8\|\nabla h\|^2.
\]
No uniform differentiation of single Fourier coefficients at the
center is needed. The radial and angular derivative integrals are
finite by (2), and the potential is absolutely summable by
Cauchy–Schwarz applied to h and Lf before division at resonances.
This proves the claimed estimate.

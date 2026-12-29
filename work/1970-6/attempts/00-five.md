# [1970-6](../../../catalog/1970/1970-6.json) · A boundary calculation for the eigenvalue five

**Candidate lemma, 29 December 2026 UTC.** The target is a strictly negative spatial index for the pair of opposite-parity, orthogonal integral modes of square length five on a square torus. The argument is conditional on the diamond construction of the analytic team. The first separate check needed is that the glued, piecewise smooth functions annihilate all invariant distributions of order $H^{-1}$, including when the two saddle levels coincide. The calculation here concerns the test function, its descent and energy. No conjugacy theorem is inferred from a numerical experiment.

Let $u=p\cdot z$, $v=q\cdot z$ for $p=(1,2)$ and $q=(2,-1)$, and put $s=(u+v)/2$, $t=(u-v)/2$. Phases of the two Fourier modes can be absorbed by translation. The two new covectors are orthogonal, each of squared norm $5/2$. Work on a square $[-l,l]^2$ with $l=\pi/2$. We extend by the multipliers $e^{4\pi i/5}$ in $s$ and $e^{2\pi i/5}$ in $t$ for shifts by $\pi$. For the two physical periods the combined multipliers are one because
\[
  \tfrac45(p+q)+\tfrac25(p-q)=(2,2).
\]
A shift by $2\pi$ in $v$ multiplies the field by $e^{2\pi i/5}$, which is nontrivial. These are properties of the field on the cover. Its pullback is single-valued on the physical torus.

## A trial field from the boundary data

Take $a=\tan(2\pi/5)$, $b=\tan(\pi/5)$, $k=\sqrt 2$, and put
\[
 S(s)=\frac{\sinh(ks)}{\sinh(kl)},\qquad
 R(s)=\frac{\cosh(ks)}{\cosh(kl)},\qquad
 d=\tfrac12.
\]
Define the complex field $G=U+dV+i(W+dZ)$ by
\[
\begin{split}
 U&=(s\sin s\cos t-t\sin t\cos s)/l,\\
 V&=S(s)\sin(2t)-S(t)\sin(2s),\\
 W&=a\sin s\cos t-b\sin t\cos s,\\
 Z&=b^{-1}\sin(2s)R(t)-a^{-1}\sin(2t)R(s).
\end{split}
\]
All four summands solve $(\partial_s^2+\partial_t^2+2)f=0$ on the square. For $U$ the two extra terms produced by the linear factors cancel. They were chosen to minimize interior energy subject to the given traces. Only the differential equation is needed.

On the two vertical sides the traces are
\[
 G(\pm l,t)=(1\pm ia)\cos t+d(\pm1-i/a)\sin(2t).
\]
Both coefficients on the positive side differ from those on the negative side by the prescribed multiplier $(1+ia)/(1-ia)$. The horizontal traces follow by interchanging $s,t$ and $a,b$ and negating the result. All corner values vanish. Thus the extension is continuous and piecewise smooth with bounded first derivatives on each closed tile, hence locally $H^1$. In each centered tile,
\[
 G(s,t)+G(t,s)+G(-s,-t)+G(-t,-s)=0
\]
in local coordinates because $U,V$ are skew under exchange and $W,Z$ are odd under central inversion. This gives the required cancellation on contractible orbits in a tile by the two coordinate reflections in $(u,v)$.

## Exact energy

For real functions write
\[
 B(f,h)=\frac{1}{2\pi^2}\int_{[-l,l]^2}
        \big(\nabla f\cdot\nabla h-2fh\big)\,ds\,dt.
\]
For a complex function use $B(G,G)$ as shorthand for the sum on its real and imaginary parts. Five times this form equals the physical mean of $|\nabla_z G|^2-5|G|^2$ by the lengths of the covectors, the unimodular phases and the torus covering. In particular a negative value suffices to give a negative real or imaginary component.

For the displayed solutions Green's identity replaces the integral by $\int_{\partial} f\partial_\nu h$. With square brackets denoting the mean on $[-l,l]$, the needed scalar identities are
\[
 [\cos^2 t]=[\sin^2(2t)]=\tfrac12,\quad
 [t\sin t\cos t]=\tfrac14,\quad
 [\sin t\sin(2t)]=\frac4{3\pi},\quad
 [S(t)\sin(2t)]=\frac2{3\pi}.
\]
The last equality follows by integration by parts twice, using $S''=2S$ and $S(l)=1$. Hence
\[
\begin{array}{ll}
 B(U,U)=3/\pi^2,&
 B(V,V)=k\coth(kl)/\pi+8/(3\pi^2),\\
 B(W,W)=0,&
 B(Z,Z)=(a^{-2}+b^{-2})k\tanh(kl)/(2\pi),\\
 B(U,V)=0,&
 B(W,Z)=-4(a/b+b/a)/(3\pi^2).
\end{array}
\]
For example, $\partial_s U(l,t)=(\cos t+t\sin t)/l$ and
$\partial_s V(l,t)=k\coth(kl)\sin(2t)+2 S(t)$.
For $B(W,Z)$ the term $\sin s\cos t$ has zero normal derivative on the vertical sides and derivative $-\sin s$ on both horizontal sides. Its pairing with $\sin(2s)R(t)$ is $-4/(3\pi^2)$. The other contribution follows by exchange and all unmatched parity pairs integrate to zero.

Elementary fifth-root identities give $a^{-2}+b^{-2}=2$ and $a/b+b/a=2\sqrt5$. Using $\coth x+\tanh x=2\coth(2x)$,
\[
 \pi^2 B(G,G)=\frac{11}{3}+\frac{\pi\sqrt2}{2}\coth(\pi\sqrt2)
                         -\frac{8\sqrt5}{3}<0.
\]
Indeed $\pi<22/7$, $\sqrt2<1.42$, $\sqrt5>2.23$, and $\coth(\pi\sqrt2)<1.001$ since $2\pi\sqrt2>8$ and $e^8>2001$ by the first eleven terms of its exponential series. These rational inequalities give a strict margin.

The derivation was independent of the finite trigonometric correction for this same case in the parallel investigation. The two arguments share the same proposed geometric reduction. Agreement on the sign does not verify that reduction.

# 1970-6 · Both orientations of the opposite-sign pairs four orders apart · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate computer-assisted proof extending [the original Schur estimate](20-schur.md). This concerns the equal first modes in [Le Brigant–Preston §6](https://arxiv.org/pdf/2304.05674v3#page=16). All symbols for the flow, frequency convention, metric averages and elliptic functions are as in that estimate.

**Claim.** At \(\omega\ge0\), on either entire cell, nonnegative index density after spatial integration holds for
\[
 h=(X-i\omega)f =u(I)e^{in\phi}+v(I)e^{-im\phi},\qquad
 (n,m)=(1,3),(2,2),(3,1),(4,0)
\]
with \(f\) a globally smooth complex spatial function. In particular, for any real time-dependent test using only the angular orders \(2,-2\) on each cell, the full index is nonnegative, by temporal Fourier transform and conjugation. The same is true of complex streams using a fixed pair \(1,-3\), or \(3,-1\), at all times, since both orientations are controlled. For the sum of the indices of the real and imaginary parts the complex convention is essential. In the real case the conjugate pair belongs to the different quarter-turn character when \(n=1,3\), so allowing all four orders \(\pm1,\pm3\) simultaneously is also valid. One can combine systems of different characters, but the remaining interactions within each character, including positive orders \(1,5\), are unresolved here. These are obstructions to negative tests, not an answer to unrestricted conjugacy.

## Shift before eliminating the second order

Use the [original derivation, §§1–2](20-schur.md) through the angular metric. The two adverse potentials are \(g/(g-\omega/n)\) on \(u\) and \(mg/(mg+\omega)\le1\) on \(v\) for \(m>0\). For \(m=0\) the second potential vanishes identically. Put \(b=B/(2z), d=c/(4z^2)\). The mixed term is
\[
 2\operatorname{Re}\{(a u'-nbu)\overline{v'}-m(bu'+ndu)\bar v\}.
\]
For \(m>0\) take
\[
 \ell=2(1-r)/\sqrt r-1/2,\qquad
 \ell'=g(1+r)/(2r^{3/2}),\qquad p=2z\ell.
\]
Replace \(v'\) throughout by \(V_1-\ell v/A\), then
\[
 A|v'|^2=A|V_1|^2-\ell(|v|^2)'-\ell^2 |v|^2/A.
\]
After integration by parts the middle term supplies \(\ell' |v|^2\). Its endpoint term vanishes since \(v\to0\) at the center and \(v=O(r(1+|\log r|)^M)\) at the separatrix by [the finite-order trace lemma](20-island.md), with \(\ell=O(r^{-1/2})\). Carry out this integration on the full cell, before splitting at any interior resonance.

Define
\[
 D_m=C+\frac{4z^2}{m^2}(\ell'-1-\ell^2/A),\quad
 B_m=B+\frac{pa}{mA},\qquad c_m=c-\frac{pB}{mA}.
\]
The diagonal coefficients of \(V_1,v\) are now \(A,m^2D_m/(4z^2)\), after overestimating the second potential by one. Their mixed coefficients with the first order are respectively
\(a u'-nbu\) and \(-m(B_m u'/(2z)+n c_m u/(4z^2))\). Minimization in both variables leaves
\[
 E|u'|^2+\frac{n^2 F}{4z^2}|u|^2+\frac{nP_0}{2z}(|u|^2)',\quad
 E=A-a^2/A-B_m^2/D_m,\quad F=C-B^2/A-c_m^2/D_m,
 \quad P_0=Ba/A-B_m c_m/D_m .
\]
For \(m=0\) use only the minimization in \(v'\), omitting all fractions with denominator \(D_m\). In either case the sufficient inequalities are \(E>0\), \(D_m>0\) if used, and
\[
 R=-(Eg')'-2nEg'/A-g>0,\quad
 S=n^2F/(4z^2)-n(P_0/(2z))'-n(E/A)'-n^2 E/A^2>0 .
\]
Indeed in [the preceding radial comparison](20-schur.md) replace \(w_0\) by \(\exp(n\int^I dI/A)\) and \(\omega\) by \(\omega/n\) in the resonance. At the center \(A,C\sim 32q\), \(a,B,c=O(q^2)\), \(p=O(q)\), and \(D_m\) has a strictly positive linear coefficient by the certificate below, so \(P_0=O(q^2)\). At the outer edge \(P_0=O(1)\). These give precisely the same vanishing endpoint terms as before, with no restriction on the order-zero value of \(v\).

## Exact verification on \(0<q\le37/40\)

Run the two checks from the repository root, allowing about two minutes for the longer one.

```
python3 work/1970-6/experiments/20-reverse.py
python3 work/1970-6/experiments/20-reverse-edge.py
```

To reproduce the formulas in [the first check](../experiments/20-reverse.py), retain \(T,U,V,L,B_*,z\) from [the original coefficient certificate](20-schur.md). Write \(t_3=\theta_3(0,q), t_4=\theta_4(0,q), N_4=t_3 t_4, Q=T^2-U^2\), and \(H_*=t_4 Q(4(T-U)-N_4)=t_3p\). Set
\[
 \begin{split}
 D&=T A(m^2 C-4z^2)+2A N_4 Q^2(T+U)-H_*^2,\\
 B_1&=m t_3 A B_*+V H_*a,\qquad C_1=m t_3 A V c-H_* B_*.
 \end{split}
\]
For \(m>0\) these equal \(T A m^2D_m, m t_3 A V B_m, m t_3 A V c_m\), respectively. For \(m=0\) instead take \(D=1,B_1=C_1=0\). Then
\[
 M=A D V^2,\quad X_*=(A^2-a^2)D V^2-B_1^2,\quad
 Y_*=CM-DB_*^2-C_1^2,\quad W=aB_*DV-B_1C_1,
\]
give \((E,F,P_0)=(X_*,Y_*,W)/M\). The cleared numerators \(R_*,S_*\) in the original certificate retain the same positive multipliers. The third summand of \(R_*\) gains a factor \(n\), and the four summands of \(S_*\) gain factors \(n^2,n,n,n^2\), counting the two terms involving \(W\) and \(W_t\) as a single grouped summand.

The proof by repeated coefficient passes is identical with 12000 coefficients and multiplier \(16/15\) instead of \(6/5\). The check requires the first nonzero powers to be at most 12 and the number of passes at most 35. For \(m=0\), multiply the initial integer list by \(2^{256}\) before applying the floor recurrence, because rounding to whole integers otherwise loses too much precision. Require the last coefficient after each pass to be nonnegative. After division by the same scale and removal of the initial power, each truncated polynomial is at least \((1/75)^{35}\), since the constant coefficient is unchanged by each pass. Bounds for the analytic tails follow as before. At radius \(0.99\), \(|t_3|,|t_4|\le200, |T|,|U|\le4\cdot10^4, |z|<10^{15}\), \(|A|,|C|<10^{13}\), \(|a|<10^4, |c|<10^{19}, |H_*|<10^{18}, |D|<10^{50}\). Cauchy's derivative cost is at most 400 for a radius loss of 0.005. At radius \(0.985\), \(|L|<10^8, |V|<2\cdot10^5, |B_*|<10^{13}, |B_1|<10^{31}, |C_1|<10^{41}, |M|<10^{74}\), and \(|X_*|,|Y_*|,|W|<10^{91}\). At radius \(0.98\) substitution gives a common bound \(10^{220}\) for \(D,X_*,R_*,S_*\). The normalized omitted tail is at most
\[
 10^{220}(40/37)^{12}(185/196)^{12000}/(1-185/196)<(1/75)^{35}/2.
\]
No numerical elliptic function evaluation enters this test.

## The complementary end

Use \(0<t\le1/25\), which overlaps the preceding interval since \(e^{-2/25}<37/40\). Retain the notation of [the end estimates in §4](20-schur.md), particularly \(w=t^2, \dot f=t f_t, b=\pi^2/(2t), y=e^{-b}\) in this section only. For \(p=2z\ell\) and \(d=4tz^2\ell'\) one has
\[
 |p|\le w^2/50,\qquad |\dot p|\le4w^2,\qquad |d|\le w^2,\qquad |\dot d|\le300w^2.
\]
Indeed \(\sqrt r\le\sqrt5 e^{-b/4}<1.2\cdot10^{-13}(25t)^{20}\) using \(b>4.9/t\), monotonicity of \(t^{-20}\exp(-4.9/(4t))\), and the exponential series. Then
\[
 0<p\le4\sqrt r/g^3,\qquad
 d=2t\sqrt r(1+r)(1-r^2)^2/g^5 .
\]
Since \(g>0.6t\), these imply the zeroth order bounds. For the derivative bounds use \(|\dot p|\le 2bp\), \(|\dot d|\le2bd\), by logarithmic differentiation with \(20<\dot z/z\le b, |\dot r/r-b/2|\le12by, |\dot g/g-1|\le w^4\) from the earlier estimates. More explicitly, \(|d\log\ell/d\log r|=(1+r)/(2(1-r)-\sqrt r/2)\le1\) in this range, and differentiating the four factors of \(d\) costs at most \(1+b/2+6\) in total. Multiplying the preceding bounds for \(p,d\) by \(10/t\) gives the stated derivative bounds, since the ratios to \(w^2\) are largest at \(t=1/25\).

In [20-reverse-edge.py](../experiments/20-reverse-edge.py) the scaled entries for the second order are
\[
 tD_m=C_s+(d-4Z-wp^2/A_s)/m^2,\quad
 B_m=B+p a_s/(m A_s),\quad t c_m=c_s-w p B/(m A_s).
\]
As before \(A_s=tA, a_s=ta, C_s=tC, c_s=tc, Z=tz^2\). The same rational Taylor calculations, now on \(w\le1/625\), give precisely the five previously stated bounds on \(E_s=tE,P_0,F_s=tF\) for \(m>0\). For \(m=0\) the new bounds are
\[
 21<E_s/w<22,\quad42<\dot E_s/w<44,\quad
 -6<P_0<-5,\quad -1<\dot P_0<1,\quad 1<F_s<2.
\]
In the original scaled expression for \(R\), the positive summand containing \(4zt\) gains a factor \(n\). The scaled expression for \(S\) is now
\[
 4z^2t S=n^2 F_s+n(\dot P_0-P_0\dot z/z)+2nz(E/A)^{\displaystyle\cdot}-4n^2 Z E/A^2.
\]
Here \(E/A^2<1\), \((E/A)^{\displaystyle\cdot}>0\) and \(\dot E/E<4\) in every case. Therefore the same strict signs follow, completing the candidate proof. The end behavior has been kept separate from the power-series certificate to avoid estimates through the singular point \(q=1\).

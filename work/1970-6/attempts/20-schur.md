# 1970-6 · Angular orders 1 and −3 on the full cell · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate computer-assisted proof. This strengthens [the local coupling estimate](20-coupling.md). It concerns a restricted test family in the equal first modes case of [Le Brigant–Preston v3, §6](https://arxiv.org/pdf/2304.05674v3#page=16).

**Claim.** On the standard square torus with \(H=\cos x+\cos y\), \(X=\sin y\,\partial_x-\sin x\,\partial_y\), fix \(\omega\ge0\) and a smooth complex spatial stream \(f\). In either cell let \(\phi\) increase at constant angular speed along each orbit in flow direction. Suppose \(h=(X-i\omega)f\) there has only orders \(1,-3\), that is
\[
 h=u(I)e^{i\phi}+v(I)e^{-3i\phi}.
\]
Then the integral of \(|\nabla h|^2-\operatorname{Re}(h\overline{Xf})\) over that cell is nonnegative. No radial support restriction is imposed. These orders have **the same quarter-turn character**, so one cannot discard their mixed Dirichlet term by symmetry. For negative frequency conjugate both orders. The missing case of reversed orders at the same frequency, larger interacting sets and the unrestricted time-dependent index remain separate questions.

Use the [action coordinates and period notation](20-island.md): \(r=|H|/2\), \(I\) enclosed area divided by \(2\pi\), \(g=\Omega\) angular speed, \(r'=-g/2\) with primes denoting action derivatives. The potential in the temporal index of [Le Brigant–Preston, §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), after angular averaging, is
\[
 \frac g{g-\omega}|u|^2+\frac {3g}{3g+\omega}|v|^2.
\]
At a first resonance \(u=i(g-\omega)f_1\) vanishes. We overestimate the second term by \(|v|^2\).

## 1. The angular metric

Use translated coordinates in the negative cell with time reversed, or reflect as needed. In coordinates \(s=(x+y)/2,\ p=(x-y)/2\), take \(p=0,s=\arccos r\) as angular origin in the positive cell. Then \(r=\cos s\cos p\), the physical metric is \(2(ds^2+dp^2)\), and \(\dot p=\sin s\cos p\) in physical time. Put \(k=\sqrt{1-r^2}\), \(K=K(k)=\pi/(2g)\), \(K_c=K(r)\) for the complete elliptic integral in modulus convention. Set
\[
 t=\frac{\pi K_c}{2K},\quad q=e^{-2t},\quad
 T=\theta_3(0,q)^2,\quad U=\theta_4(0,q)^2,\quad
 z=\frac{dI}{d\log q}=U(T^2-U^2).
\]
Here \(g=1/T, r=U/T\) by [DLMF 20.9.1–2](https://dlmf.nist.gov/20.9#i) and \(\theta_3^4=\theta_4^4+\theta_2^4\). The latter follows by changing the two summation indices to their half-sum and half-difference in each square: \(\theta_3^2,\theta_4^2\) are the sum and difference of \(\theta_3(q^2)^2,\theta_2(q^2)^2\), respectively, and \(\theta_2^2=2\theta_3(q^2)\theta_2(q^2)\), all at argument zero. For the derivative formula, both periods satisfy \((r(1-r^2)y_r)_r=r y\) by differentiation of the defining integral (or the binomial series in the squared modulus, whose successive coefficient ratios are \(((2j+1)/(2j+2))^2\)). The Wronskian gives \(r(1-r^2)(K K_{c,r}-K_c K_r)=\pi/2\) using \(K\sim\log(1/r), rK_r\to-1\) at zero. The latter limit follows by rescaling the integral of \(-rK_r\) near its singular endpoint by \(r\), giving the integral of \((1+x^2)^{-3/2}\) on the positive half-line by dominated convergence. Hence \(dt/dr=g^2/(r(1-r^2))\), and \(z=r(1-r^2)/g^3\) as stated. Below use subscript \(t\) for differentiation in this elliptic parameter, so \(d/dI=-(2z)^{-1}\partial_t\).

Write \(G_{11},G_{12},G_{22}\) for the dot products of the gradients of \(I,\phi\) in order. The determinant is one, so for physical position \(P\), these are \(|P_\phi|^2,-P_I\cdot P_\phi,|P_I|^2\). With bars for angular averages define
\[
 A=\overline{G_{11}},\quad a=\overline{G_{11}\cos4\phi},\quad
 B=2z\overline{G_{12}\sin4\phi},\quad
 C=4z^2\overline{G_{22}},\quad c=4z^2\overline{G_{22}\cos4\phi}.
\]
The other corresponding moments vanish by reflection. The exact formulas are
\[
 \begin{split}
 A&=8\sum_{j>0\ \mathrm{odd}}\operatorname{sech}^2(jt),&
 C&=8\sum_{j>0\ \mathrm{odd}}\operatorname{sech}^2(jt)\tanh^2(jt),\\
 a&=16\operatorname{csch}(4t),&
 B&=(a_t+a g_t/g)/4,\\
 c&=2A\cosh(4t)\operatorname{csch}^2(4t)
       -a(1+2\operatorname{csch}^2(4t)).
 \end{split} \tag{1}
\]
Indeed in flow time \(\tau\), \(\sin p=k\operatorname{sn}(\tau,k)\) by separation of variables, and \(dp/d\tau=k\operatorname{cn}(\tau,k)\). Thus by [DLMF 22.11.2](https://dlmf.nist.gov/22.11#E2) with [22.2.1](https://dlmf.nist.gov/22.2#E1),
\[
 p=2\sum_{j>0\ \mathrm{odd}}\operatorname{sech}(jt)\sin(j\phi)/j,
 \qquad s=p(\phi+\pi/2).
\]
These series differentiate locally uniformly. With \(l(x)=\operatorname{sech}x\), the diagonal averages give the indicated sums, and the fourth moments \(a,c\) are respectively
\(4\sum_{j\ \mathrm{odd}} L(jt)L((j+4)t)\) over signed odd integers with \(L=l,l'\) respectively. For \(x=jt,y=(j+4)t\), use
\[
 l(x)l(y)=(\tanh y-\tanh x)/\sinh(y-x).
\]
The numerator telescopes to 4 on summation. Differentiating first in the two independent variables gives the formula for \(c\), since the derivative terms involve \(l^2(x)+l^2(y)\). Finally
\(\partial_I G_{11}+\partial_\phi G_{12}=\Delta I=2r/g-(g'/g)G_{11}\)
by area coordinates and \(\Delta |H|=-|H|\) within the cell. Its fourth cosine moment yields \(B\).

## 2. Eliminating the counter-rotating order

Set
\[
 D_0=C-4z^2/9,\quad
 E=A-a^2/A-B^2/D_0,\quad
 F=C-B^2/A-c^2/D_0,\quad
 P_0=B(a/A-c/D_0).
\]
The inequalities certified below are \(D_0,E>0\) and
\[
 \begin{split}
 R&= -(E g')'-2E g'/A-g>0,\\
 S&= F/(4z^2)-(P_0/(2z))'-(E/A)'-E/A^2>0 .
 \end{split} \tag{2}
\]
To see why these suffice put \(b=B/(2z)\), \(d=c/(4z^2)\). The mixed term of the Dirichlet form is
\[
 2\operatorname{Re}\{(a u'-b u)\overline{v'}-3(b u'+d u)\bar v\}.
\]
Subtract \(|v|^2\), then minimize independently in \(v'\) and \(v\), whose diagonal coefficients are \(A\) and \(9D_0/(4z^2)\). This gives the lower bound
\[
 E|u'|^2+F|u|^2/(4z^2)+\frac{P_0}{2z}(|u|^2)'.
\]
Integrate the last term by parts. On \(g>\omega\) choose \(w=(g-\omega)w_0\), \(w_0=\exp(\int^I dI/A)\). Then
\[
 -(Ew')'+\left(\frac{F}{4z^2}-\left(\frac{P_0}{2z}\right)'-\frac g{g-\omega}\right)w
 =(R+(g-\omega)S)w_0\ge0.
\]
On \(g<\omega\) choose \(w=w_0\), which gives the same inequality by \(S>0\) and the sign of the potential. Substitution of \(u=w(u/w)\) gives a nonnegative integral plus endpoint differences of
\((P_0/(2z)+Ew'/w)|u|^2\). At resonance \(u\) vanishes to at least first order. At the center \(u\to0\) by continuity, \(E/A\le1\), \(A=O(I)\), and (1) gives \(P_0=O(q^2),z\sim16q\). If \(\omega=1\) use only the outer comparison. At the separatrix the [finite angular trace argument](20-island.md) gives \(u=O(r(1+|\log r|)^m)\) for some fixed \(m\). There \(P_0=O(1)\) by the end estimates below, \(z=r(1-r^2)/g^3\), and even at \(\omega=0\) one has \(E|g'|/g\le A g_r/2=O(1/r)\) by concavity and \(A=J/g\). All endpoint differences thus tend to zero. This proves the claim subject to (2).

## 3. Exact coefficient certificate for \(0<q\le41/50\)

Run from the repository root
```
python3 work/1970-6/experiments/20-schur.py
python3 work/1970-6/experiments/20-edge.py
```
These scripts use only exact integer and rational arithmetic. The first script verifies the signs on the stated nome interval. Write
\[
 \begin{gathered}
 L=-T_t,\quad V=4T,\quad B_*=T a_t+La,\quad D=9C-4z^2,\quad M=A D V^2,\\
 X_*=(A^2-a^2)D V^2-9A B_*^2,\quad
 Y_*=CM-DB_*^2-9Ac^2V^2,\quad W=B_* V(aD-9Ac),\\
 J_*=(X_*)_t M-X_*M_t.
 \end{gathered}
\]
Thus \(B=B_*/V\), \((E,F,P_0)=(X_*,Y_*,W)/M\). Clear positive factors to form
\[
 \begin{split}
 R_*&=4z^3M^2 T^2 A\, R/g\\
 &=X_* M A\left(TLz_t-z(TL_t+2L^2)\right)-J_*LTAz
 +4z^2 X_*MLT-4z^3M^2AT^2,\\
 S_*&=4z^3M^2 A^2 S\\
 &=Y_*MA^2z+(W_tM-WM_t)A^2z-WMA^2z_t
 +2z^2(J_* A-X_*MA_t)-4z^3X_*M .
 \end{split}
\]
All factors are holomorphic on the open unit disk by (1). For each odd \(j>0\), the contributions to \(A,C\) at power \(q^{jk}\), \(k\ge1\), are
\(32(-1)^{k-1}k\) and \(32(-1)^{k-1}k(2k^2+1)/3\) by geometric expansion. Also \(\operatorname{csch}(4t)=2q^2/(1-q^4)\), \(\coth(4t)=(1+q^4)/(1-q^4)\), and \(\partial_t=-2q\partial_q\). These determine the exact coefficient products in [20-schur.py](../experiments/20-schur.py).

The program retains powers below 4200. For \(D,X_*,R_*,S_*\) respectively it checks first nonzero powers \(1,3,9,10\) with positive integer coefficients. Remove each initial power. For each resulting list \(b\), set \(d_0=b_0\), \(d_i=b_i+\lfloor6d_{i-1}/5\rfloor\), then replace the list by \(d\). The last coefficient after each pass is checked nonnegative. Thus the old polynomial is at least \((1-6q/5)\) times the new one on the positive axis by coefficient comparison, including the new highest power. After respectively \(8,5,24,10\) passes all coefficients are nonnegative. The normalized truncated polynomials are therefore at least \((2/125)^{24}\).

Here are crude bounds for the discarded tails. At radius \(0.96\), the absolute series bounds are \(|T|,|U|<2500\), \(|z|<10^{11}\), \(|A|,|C|<10^{10}\), \(|a|<10^3\), \(|c|<10^{15}\). For instance both coefficient series are bounded by \(32\sum n^4(0.96)^n\le 32\cdot24/(0.04)^5\). Use the rational series for the hyperbolic functions in (1). Cauchy's estimate for \(\partial_t\) costs at most 400 per radius loss of \(0.005\). At radius \(0.955\), \(|L|<10^7, |V|\le10^4, |B_*|<10^{11}, |D|<10^{23}, |M|<10^{42}\) and \(|X_*|,|Y_*|,|W|<10^{54}\). At radius \(0.95\) substitution after one further differentiation gives the common bound \(10^{160}\) for the four tested functions. Hence after removing the initial power the omitted series has absolute value at most
\[
 10^{160}(50/41)^{10}(82/95)^{4200}/(1-82/95)<(2/125)^{24}.
\]
This proves strictly positive signs for the four full series throughout the range.

## 4. The end \(0<t\le1/10\)

This overlaps the preceding interval since \(e^{-1/5}<41/50\). Put \(w=t^2\), write \(\dot f=t f_t\) here, and scale
\[
 A_s=tA,\quad a_s=ta,\quad C_s=tC,\quad c_s=tc,\quad
 L_s=t g_t/g-1,\quad Z=t z^2.
\]
We first justify the input enclosures
\[
 |f|,|\dot f|\le w^4\quad
 (f=A_s-4,\ C_s-4/3,\ L_s,\ Z),\qquad
 \dot z/z\ge20 . \tag{3}
\]
Set \(b=\pi^2/(2t)\), \(y=e^{-b}\). Thus \(4.9/t\) is a lower bound for \(b\), and \(b<5/t\). In particular \(y\le6\cdot10^{-22}(10t)^{20}\), since \(y/t^{20}\) increases and \(e^{49}>10^{22}/6\) (e.g. by the Taylor sum through degree 80). With the complementary nome \(y\),
\[
 g=2t/(\pi\theta_3(0,y)^2),\quad
 r=4\sqrt y\left(\sum_{j\ge0}y^{j(j+1)}/\theta_3(0,y)\right)^2 .
\]
This follows by swapping \(K,K_c\) in the period formulas. For either series \(V=\theta_3(0,y)\) or \(\sum_{j\ge0}y^{j(j+1)}\), one has
\(|V-1|, |(y\partial_y)V|,|(y\partial_y)^2V|\le3y\) by the geometric series. As \(\dot y=by\), this gives \(|L_s|,|\dot L_s|\le 30b^2y\),
\(r\le5\sqrt y\), \(|\dot r/r-b/2|\le12by\), and \(g\ge0.6t\). Consequently \(z=r(1-r^2)/g^3\) has \(20\le\dot z/z\le b\), \(Z\le600 y/t^5\), \(|\dot Z|\le(1+2b)Z\), giving the stated bounds.

For \(A_s,C_s\) use the Fourier series of the periodization of \(l^2(x)=\operatorname{sech}^2 x\) at step \(2t\), evaluated at \(x=t\). Its transform at real frequency \(\xi\) is \(\pi\xi/\sinh(\pi\xi/2)\), with value 2 at zero (substitute \(v=e^{2x}\) and use the Euler beta integral and reflection formula). Also \(l^2\tanh^2=l^2/3+(l^2)''/6\). Thus \(A_s,C_s\) have constant terms \(4,4/3\), respectively, and remaining terms indexed by \(j\ge1\)
\[
 8(-1)^j jb/\sinh(jb),\qquad
 8(-1)^j jb\,(1/3-\pi^2j^2/(6t^2))/\sinh(jb).
\]
Termwise differentiation is justified by exponential decay locally for positive \(t\). Since \(1/\sinh(jb)\le3y^j\), \(\coth(jb)\le2\), and \(\sum j^4 y^j\le2y\), each remainder and its dotted derivative are bounded by \(10^3 b^4 y\), proving (3).

Finally write \(H_s=\sinh(4t)/(4t)\), \(K_s=\cosh(4t)\), \(D_s=C_s-4Z/9\). Equations (1) become
\[
 a_s=4/H_s,\quad B=\frac{H_s-K_s}{w H_s^2}+\frac{L_s}{w H_s},
 \qquad c_s=\frac{A_sK_s-a_s}{8wH_s^2}-a_s .
\]
Set
\[
 E_s=tE=A_s-a_s^2/A_s-w B^2/D_s,\qquad
 F_s=tF=C_s-wB^2/A_s-c_s^2/D_s,\quad
 P_0=B(a_s/A_s-c_s/D_s).
\]
The rational Taylor calculation in [20-edge.py](../experiments/20-edge.py) gives
\[
 85<E_s/w^2<97,\quad320<\dot E_s/w^2<400,\quad
 -50<P_0/w<-41,\quad -109<\dot P_0/w<-73,\quad20<F_s/w<26 .
\]
For reproducibility, each scalar is a polynomial through degree \(n-1\) with an error of absolute size at most a rational radius times \(w^n\). Product errors follow by the triangle inequality with absolute coefficient sums evaluated at \(w=1/100\). Inversion uses the truncated formal reciprocal and divides its residual bound by a lower bound for the denominator. Division by \(w\) after a zero constant lowers the order by one. The initial hyperbolic series through degree three have remainders bounded by \(2w^4\), and their dotted derivatives by \(16w^4\), from \(16^j w^j/(2j+i)!\) for \(i=0,1\) by the ratio bound from \(j=4\) onward. The pairs in the program track the function and dotted derivative separately.

These bounds imply \(D_s,E_s>0\), \(\dot E/E<4\) and \((E/A)^{\displaystyle\cdot}>0\). In the identities
\[
 \begin{split}
 4z^2 t^2 R/g
 &=E\{(1+L_s)(\dot z/z-L_s)-\dot L_s\}
 -\dot E(1+L_s)+4ztE(1+L_s)/A-4z^2t^2,\\
 4z^2t S
 &=F_s+\dot P_0-P_0\dot z/z+2z(E/A)^{\displaystyle\cdot}-4Z E/A^2
 \end{split}
\]
the first expression is at least \(14E-4t w^4>0\), and the second at least \((20-109+820)w-4w^4>0\), using \(E/A^2<1\). This proves (2) throughout the remaining end. The proof does not supply an index sign for general mixtures. Independent checking of the Schur signs, nome normalization and integer certificates is particularly important.

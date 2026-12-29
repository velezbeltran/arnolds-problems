# 1970-6 · Excluding every pair of adjacent angular orders within a quarter-turn character · 2026-12-29

[Record](../../../catalog/1970/1970-6.json) · Candidate computer-assisted partial result on the equal first modes of [Le Brigant–Preston, §6](https://arxiv.org/pdf/2304.05674v3#page=16). This note uses the angular metric calculated in [20-schur.md](20-schur.md), including all its notation. The [opposite-sign result](20-reverse.md) is used only to combine the separate cases.

**Claim.** On the square torus for \(H=\cos x+\cos y\), write \(X=\sin y\,\partial_x-\sin x\,\partial_y\), and take any smooth complex stream \(f\). For each real \(\omega\) let \(h=(X-i\omega)f\). In either cell suppose the angular Fourier orders of \(h\), in each residue class modulo four, belong to a set \(\{j,j+4\}\) with \(j\) arbitrary in that class. Then the integral over that cell of
\[
 |\nabla h|^2-\operatorname{Re}(h\overline{Xf})
\]
is nonnegative. This includes, for example, every mixture of all orders from \(-3\) through 4. Thus these restrictions on the transformed output at each temporal frequency preclude a negative stream index by [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6) and Plancherel. Sets may differ between cells and frequencies.

Only same-sign pairs remain to prove. Indeed the quarter turn shifts the angular variable by a quarter period and preserves the metric and the radial region, so unequal residue classes have zero mutual Dirichlet pairing. For \(\omega\ge0\) apply [20-reverse.md](20-reverse.md) to the pairs straddling zero and to \(0,4\). The case \(-4,0\) follows by conjugating and using that same \(4,0\) proof with \(\omega\le0\), since the second potential vanishes and \(g-\omega/4>0\) everywhere. For negative frequency conjugate all orders. Smooth projections to residue classes can also be taken by finite quarter-turn averaging.

## Two positive orders at arbitrary signed frequency

Let \(n\ge1\), \(m=n+4\). Put the **larger order first**:
\[
 h=u(I)e^{im\phi}+v(I)e^{in\phi}.
\]
Both coefficients vanish at the center and are \(O(r(1+|\log r|)^M)\) at the outer edge for a fixed exponent by [the finite-order trace argument](20-island.md). Write \(b=B/(2z)\), \(d=c/(4z^2)\), \(C_0=C/(4z^2)\). In the variables \((u',mu)\), \((v',nv)\) the two diagonal blocks of the averaged Dirichlet form are \(\operatorname{diag}(A,C_0)\). The cross term is
\[
 2\operatorname{Re}(a u'\bar v' + n b u'\bar v - m b u\bar v' + mn d u\bar v),
\]
since the angular average of \(G_{12}e^{4i\phi}\) is \(i b\). The sign of the two entries involving \(b\) changes if one reverses the order of the factors while keeping the same notation for angular frequencies.

Put \(s=\sqrt r\) and divide the smaller-order diagonal block into fractions \(\beta\) and \(1-\beta\), where
\[
 \beta=2s-s^2+s(1-s)^2(1/5+s(1-s)).
\]
This function increases strictly from 0 to 1 in \(s\), since its derivative divided by \(1-s\) is
\(2+(1-3s)(1/5+s(1-s))+s(1-s)(1-2s)\ge2-9/10-1/4>0\).
Thus \(\beta'<0\) in the action. Keep the first fraction for \(v\), and minimize the remaining expression in \(v',nv\) independently. The lower bound is the sum
\[
 \beta(A|v'|^2+n^2 C_0|v|^2)
 +E|u'|^2+\frac{m^2 F}{4z^2}|u|^2+\frac{mP_0}{2z}(|u|^2)',
\]
where
\[
 E=A-\frac{a^2/A+B^2/C}{1-\beta},\quad
 F=C-\frac{B^2/A+c^2/C}{1-\beta},\quad
 P_0=\frac{B(a/A-c/C)}{1-\beta}.
\]
Although the full angular Dirichlet form has no diagonal split, this inequality leaves a radial estimate for each frequency separately.

## Five scalar inequalities

Write
\[
 \mathcal R_j(L)=-(L g')'-2j Lg'/A-g,\quad
 \mathcal S_j=j^2(F/(4z^2)-E/A^2)-j\left(P_0/(2z)+E/A\right)'.
\]
We verify below
\[
 E>0,\qquad A^2 F-4z^2E>0,\qquad
 \mathcal R_5(E)>0,\qquad \mathcal S_5>0,\qquad
 \mathcal R_1(\beta A)>0. \tag{1}
\]
This covers **all** \(n\ge1\). Indeed \(g'<0\), so both radial inequalities persist for larger orders. The second inequality makes \(\mathcal S_j/j\) increasing. The analogous expression for the lower order is
\[
 n^2\beta(C_0-1/A)-n\beta'\ge0
\]
by the averaged determinant inequality. Thus on \(g>\omega/j\) use the comparison
\((g-\omega/j)\exp(j\int^I dI/A)\) for each order \(j=m,n\), and on \(g<\omega/j\) omit the initial factor. Exactly the integration by parts in [20-reverse.md](20-reverse.md) controls both potentials \(g/(g-\omega/j)\). This also works at negative temporal frequencies since \(g-\omega/j>0\) there.

At the center \(1-\beta\) has a double zero in \(q\), since \(1-s\sim4q\); \(a,B,c=O(q^2)\), \(A,C\sim32q\), hence \(P_0=O(q)\), \(P_0/z=O(1)\). At the outer edge \(P_0\) stays bounded by the estimates below. All other endpoint factors are controlled by \(0<E/A\le1\) and \(0<\beta<1\). The trace and resonance arguments in the preceding notes therefore apply. This proves the claim subject to (1).

## Verification for \(q\le37/40\)

The scripts require only integer and rational arithmetic. Run from the repository root
```
python3 work/1970-6/experiments/20-same.py
python3 work/1970-6/experiments/20-same-edge.py
```
Retain \(t_3,t_4,T,U,V,L,B_*\) from [the opposite-sign certificate](20-reverse.md), with \(s=t_4/t_3\). Define
\[
 D=5t_3^5,\qquad
 \Phi=10t_4 T^2-5U t_3 T+t_4(t_3-t_4)^2(T+5t_4 t_3-5U).
\]
Thus \(\Phi/D=\beta\). In [20-same.py](../experiments/20-same.py) the common denominator and numerators are
\[
 \begin{split}
 M&=A C V^2 (D-\Phi),\\
 X_*&=A M-(a^2 C V^2+A B_*^2)D,\\
 Y_*&=C M-(C B_*^2+A c^2 V^2)D,\\
 W&=B_*(a C-c A)V D.
 \end{split}
\]
They give \((E,F,P_0)=(X_*,Y_*,W)/M\). The five checked functions are \(X_*\), \(A^2Y_*-4 z^2 X_*\), the cleared \(R_*,S_*\) of [20-reverse.md](20-reverse.md) with order 5, and the cleared radial expression with \(X_*=A\Phi,M=D\) and order 1.

The same degree cutoff 12000 and multiplier \(16/15\) work. The first nonzero power is at most 13 and its coefficient is a positive integer in each case. To reduce the effects of downward rounding, multiply each initial list by \(2^{512}\). In each of at most 40 coefficient passes the last coefficient may be as low as \(-2^{1000}\); the program checks this condition as well as nonnegativity of every coefficient on the last pass. By the [original polynomial comparison](20-schur.md), removing the initial power and dividing back by the scale gives the lower bound
\[
 (1/75)^{40}-40\cdot 2^{489}(37/40)^{11987}.
\]
Indeed each comparison can lose at most the size of its discarded last coefficient times \(16/15\) and the corresponding power of \(q\), and all comparison factors are at most one. For the analytic remainder use the bounds in [20-reverse.md](20-reverse.md) through radius 0.985. For clarity, sharpen the radius \(0.99\) bounds there using \(|A|\le32\sum n^2(0.99)^n<6.4\cdot10^7\). Both hyperbolic rational functions \(\coth(4t),\operatorname{csch}(4t)\) have absolute value below 51 by their power series, hence \(|c|<4\cdot10^{11}\) by (1) of the original Schur estimate. On the circle of radius \(0.985\), \(|D|,|\Phi|<10^{14}\), \(|M|<10^{51}\), \(|X_*|,|Y_*|,|W|<10^{67}\), including the alternate radial numerators. At radius 0.98 the common bound \(10^{190}\) follows by substitution after one further derivative. Thus the discarded tail after normalization is at most
\[
 10^{190}(40/37)^{13}(185/196)^{12000}/(1-185/196)<(1/75)^{40}/2 .
\]
It follows that all five inequalities are strict on this range.

## Verification for \(0<t\le1/25\)

Here dots mean \(t\partial_t\), \(w=t^2\), \(b=\pi^2/(2t)\), \(y=e^{-b}\), with the same end estimates and scaled variables as in [20-reverse.md](20-reverse.md). We have
\(s\le1.2\cdot10^{-13}(25t)^{20}\), \(|\dot s/s-b/4|\le6by\). Since \(s\le\beta\le3s\) and \(0<d\beta/ds\le3\), the multiplier \(\gamma=1/(1-\beta)\) satisfies
\[
 |\gamma-1|, |\dot\gamma|\le4w^4 .
\]
Indeed use \(b<5/t\) and evaluate the upper bounds divided by \(t^8\) at \(t=1/25\), where they are largest. Thus the initial Taylor balls in [20-same-edge.py](../experiments/20-same-edge.py) apply. In the three scaled formulas
\[
 E_s=A_s-\gamma(a_s^2/A_s+wB^2/C_s),\quad
 F_s=C_s-\gamma(wB^2/A_s+c_s^2/C_s),\quad
 P_0=\gamma B(a_s/A_s-c_s/C_s),
\]
the script verifies the same five strict bounds for \(E_s,\dot E_s,F_s,P_0,\dot P_0\) as in [20-schur.md](20-schur.md) §4. In particular \(E>0\), \(A_s^2 F_s>4t Z E_s\) with \(Z=tz^2\), and the last scaled comparisons of [20-reverse.md](20-reverse.md) with order 5 give \(\mathcal R_5(E),\mathcal S_5>0\).

For the remaining radial inequality put \(L_0=\beta A\), \(L_s=\dot g/g-1\). The logarithmic derivatives obey
\[
 \dot\beta/\beta\le0.26b,\quad
 \dot z/z\ge b/2-4,\qquad \dot A/A<0.
\]
For the first use \(s\beta_s/\beta\le1.01\) directly from the displayed polynomial for \(s<10^{-12}\) (here \(\beta_s=d\beta/ds\)); the other two follow from \(z=r(1-r^2)/g^3\) and the bounds (3) in [20-schur.md](20-schur.md). Hence
\[
 4z^2 t^2\mathcal R_1(L_0)/g
 =L_0\left[(1+L_s)(\dot z/z-\dot L_0/L_0-L_s)-\dot L_s\right]
 +4zt L_0(1+L_s)/A-4z^2 t^2
 \ge 20L_0-4z^2 t^2>0.
\]
The last strict sign follows from \(L_0\ge 3s/t\), \(z\le5s^2/t^3\) and the bound for \(s\). This completes the end check.

**Status.** The two exact checks passed with first powers \(5,9,12,13,5\) and numbers of passes \(6,7,39,19,31\) respectively in the first script. During derivation a preliminary comparison placed the smaller order first without reversing the fourth sine moment. That calculation has been discarded. The retained comparison expands the cross term with the larger order first and uses a different weight. The claim is only for two adjacent orders per quarter-turn character. In particular orders separated by eight in the same character and interactions among three or more orders need a new estimate.

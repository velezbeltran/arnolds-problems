# 1970-6 · Coupling the opposite cells by one complex parameter

[Record](../../../catalog/1970/1970-6.json) · Candidate reduction for the equal first modes. This note does not certify a frequency range.

Use the positive flow angle and the convention \(h=(X+i\omega)g=\sum u_j e^{-ij\theta}\) with \(X=\sin y\partial_x-\sin x\partial_y\), \(H=\cos x+\cos y\). The global character under \((x,y)\mapsto(y,-x)\) is \(-i\), hence \(j=1\bmod 4\) in the positive cell, \(j=3\bmod4\) in the negative one. Translate by \((\pi,\pi)\) to identify the second cell with the first, reversing the local angle to compensate for the reversal of the flow. Set
\[
 a=|H|/2,\quad z=-\log a,\quad k_0=\pi/2,\quad
 K=K(1-a^2),\quad E=K_z,\quad
 m=a K/(2k_0^2),\quad V_j=jk_0/(jk_0-\omega K).
\]
The elliptic integral takes the parameter as argument. Use torus probability measure, thus each cell has density \(m\,dz\,d\theta/(2\pi)\) or \(dI\,d\theta/(2\pi)^2\) in [20-disk](20-disk.md) notation.

## A shift with one parameter for both cells

In coordinates relative to the center of each cell put
\[
 F=(x+y)/2-i(x-y)/2 .
\]
Although \(F\) jumps, its cellwise gradient is constant across the whole torus and has squared norm one. Integration of periodic derivatives gives exactly
\[
 \int |\nabla h|^2=\sum_{\rm cells}\int|\nabla(h-\beta F)|^2-|\beta|^2
\]
for every complex scalar \(\beta\), with gradients on the right taken inside the cells. Thus **maximize** a lower bound over \(\beta\) after adding the cell estimates. In each cell the nonzero angular coefficients of \(F\), with the origin of time on \(x=y>0\) relative to the center, are
\[
 f_j=\frac{4\sin(|j|\pi/2)q^{|j|/2}}{|j|(1+q^{|j|})},
 \qquad f'_j=|j|\frac{(k_0/K)^2}{1-a^2}\frac{1-q^{|j|}}{1+q^{|j|}} f_j.
\]
Here primes denote \(z\)-derivatives and \(q\) is the elliptic nome. These follow by combining the two coordinate expansions of [20-schur](20-schur.md), reversing the sign of \(j\) in the second cell.

Write \(D_j(v)=R|v'|^2+j^2T|v|^2\) for the [sharp frame](16-axis.md) in this variable, i.e.
\[
 R^{-1}=2a^2/(1-a^2)+2(E/K)^2,\qquad T=(k_0/K)^2/(2(1-a^2)).
\]
After reserving the fraction \(p\) of this diagonal bound for all orders, omitted orders for which the potential costs \(p_0<p\) times the frame may use
\[
 pD_j(u_j-\beta f_j)\ge p_0D_j(u_j)-\frac{pp_0}{p-p_0}|\beta|^2 D_j(f_j).
\]
For all omitted \(|j|\ge b\) in one cell the sum of the last frame factors is at most
\[
 16\left[R\left(\frac{(k_0/K)^2}{1-a^2}\right)^2+T\right]\frac{q^b}{1-q^2},
\]
since each odd absolute value occurs once.

## Retained orders

Let \(u,f\) denote columns of retained coefficients and \(N,V\) the diagonal orders and potentials. For \(Y=(u,\beta/\sqrt m)^t\) (stacking columns), define
\[
 P=[1,0],\quad B=[1,-\sqrt m f],\quad C=[0,\sqrt m f'],\quad
 L=\operatorname{diag}(m'/(2m),\ldots,m'/(2m),0),
\]
where 1 denotes the identity block. The retained shifted gradients in the frame \((\partial_z,i\partial_\theta)\) are \((u'-CY,NBY)\). Let \(M\) be the compression onto the retained orders of the inverse of the physical gradient metric minus \(p\operatorname{diag}(R,T)\), meaning that the subtraction precedes inversion. For any test matrix \(Q=(Q_z,Q_\theta)^t\) in block rows, the residual gradient form is bounded below by
\[
 2\Re\left\langle QY,\binom{u'-CY}{NBY}\right\rangle-Y^*Q^*M QY.
\]
It therefore suffices to find Hermitian flux matrices \(S\) with
\[
 S'\preceq pT B^*N^2 B+B^*NQ_\theta+Q_\theta^*NB-Q^*M Q
 -\frac{(PS-Q_z)^*(PS-Q_z)}{pR}
 -C^*PS-SP^*C-P^*VP-LS-SL.
\]
Indeed subtract \((mY^*SY)'/m\), then minimize the remaining square in \(u'-CY\). This argument, adapting the trial-matrix method of reviewer 16, requires no interval matrix inversion. A numerical choice for \(Q\) solves
\[
 (M+\operatorname{diag}((pR)^{-1},0))Q=\binom{PS/(pR)}{NB}.
\]
Only the differential matrix inequality needs verification.

## Starting the shift outside the first resonance in the positive cell

One can use [20-disk](20-disk.md) unchanged on the positive-cell disk \(D=\{K<K_1=k_0/\omega\}\). Apply the shift on the rest of the torus only. Its cost is then
\[
 -(1-|D|)|\beta|^2-2\Re\left(\overline\beta\int_D\nabla\overline F\cdot\nabla h\right),
 \qquad
 \int_D\nabla\overline F\cdot\nabla h=\frac1{2\pi}\sum_j j f_j(K_1)u_j(K_1).
\]
For the second equality use Green's formula and harmonicity of \(F\). In the physical plane \(F\) is a constant multiple of \(x+iy\), and the orbit is clockwise, so \(\partial_\nu\overline F\,ds=-i\,d\overline F\) along increasing angle. The coefficient \(u_1(K_1)\) is zero by resonance. If after paying the shifted exterior potentials there are trace credits \(d_j|u_j(K_1)|^2\) in action units, their use costs at most
\[
 \frac{|\beta|^2}{2\pi}\sum_{j\ne1}\frac{j^2 f_j(K_1)^2}{d_j}.
\]
On the exterior the shifted order-one gradient costs nothing as \(V_1\le0\). The other orders require their own margins in the sharp frame. This also isolates the extent to which the low character is actually needed across the seam.

## Uniform cost bounds · 29 December 2026

For \(.4\le\omega\le .52\), use the [19-margin](19-margin.md) exterior estimates, including the [20-disk](20-disk.md) credits. The input needed is a trace credit \(d_{-3}=.04\), \(d_j=.025\) for all remaining \(j\ne1\), with at most .98 of the diagonal energy on the positive-cell exterior for orders other than 1. The estimates are in action units, so divide by \(2\pi\) in our probability normalization. Here \(K_1>3.02\) and \(q(K_1)\le e^{-\pi\omega}<.285\) since the complementary quarter period is at least \(k_0\). Thus the trace cost coefficient above is below
\[
 \frac{16}{2\pi}\left(\frac{.285^3}{.04}+\frac{.285^5}{.025(1-.285^2)}\right)<1.7 .
\]

The following integral bounds use [17-seam.cpp](../experiments/17-seam.cpp), function costs, with one term per odd absolute value and density \(m\,dz\). They bound \(\int\sum D_j(f_j)m\,dz\).

| Absolute values | Radial restriction | Upper bound |
|---|---|---|
| All from 5 | None | .0025 |
| All from 1 | \(K>9\) | .0007 |
| All from 3 | \(K>3.02\) | .019 |

The program integrates on \(0\le z\le14\) by upper sums on mesh \(1/1024\), using the geometric majorant above. A box meeting the radial restriction is included in full. The initial box in the first row costs less than \(10^{-6}\) by \(q\le (1-a^2)/(16g^2)\) with \(g=k_0/K\) from [16-axis](16-axis.md), \(R\le(1-a^2)/(2a^2)\), \(a>.99\), \(g\ge a\). On \(z>14\), \(K\ge k_0+\pi z/4>12\), \(E\ge\pi/4\), so the expression inside square brackets in the geometric majorant is below \(7/K^2\). Also \((1-q^2)^{-1}\le1+K/\pi^2\). Hence even the entire omitted integral from absolute value 1 on is bounded by \(5e^{-14}<.000005\).

Charge the following amounts times \(|\beta|^2\).

* The area cost is at most one. The positive-cell exterior shift costs at most \(49(.019)\) by Young with \(p=1,p_0=.98\), in addition to the trace cost.
* In the negative cell retain orders \(3,-1\) and optionally \(7,-5\). Apply [19-reduced](19-reduced.md) to the rest using \(p_0=.60,p=.61\), at cost \(36.6(.0025)\). For retained orders beyond the cutoff \(K_c>9\), use \(p_0=.90,p=1\) at cost \(9(.0007)\).
* At the center of the negative cell the retained-order payment below costs at most .024.

Thus the total coefficient, including the center cost, is less than
\[
 1+1.7+49(.019)+36.6(.0025)+9(.0007)+.024<4 .
\]

For the center, apply the full diagonal frame to the shifted retained orders up to \(z_0=1/128\), then Young with \(p=1,p_0=.9\). Since \(\sum D_j(f_j)\le \overline{|\nabla F|^2}=1\) by the sharp frame and \(m\le1/\pi\), the shift costs at most \(9/(128\pi)<.024\). On this interval \(V_j\le1.6\) for the retained orders, as all positive ones are at least 3. By the center estimates of [16-pair](16-pair.md), \(R\ge.996z\) and \(.9j^2T-1.6\ge .208j^2/z\), so the arithmetic-geometric mean bound gives the initial diagonal flux \(.42|j|\) for each unshifted coefficient. Here the multiplier \(m\) decreases and all retained coefficients vanish at the center. The initial entries of the last row and column are zero since the shift cost is already included in the budget.

## Verification

Use the arithmetic assumptions and interval AGM justification of [16-pair](16-pair.md) and [16-diagonal](16-diagonal.md). For \(q\), bound the complementary AGM between its geometric and arithmetic iterates. The argument of the exponential lies in \([-16,16]\), checked by assertion. The interval upper sums on the finite range were below .00245, .00068 and .0188 in row order. The extra printed value is for the absolute third order alone. Run from the repository root with

    clang++ -std=c++20 -O3 -fno-fast-math -ffp-contract=off work/1970-6/experiments/17-seam.cpp -o /tmp/arnold17seam
    /tmp/arnold17seam

This is a conditional coupling estimate. Its use in the full temporal form still requires a verified radial flux inequality and terminal comparison in the negative cell, as well as the cited independent estimates.

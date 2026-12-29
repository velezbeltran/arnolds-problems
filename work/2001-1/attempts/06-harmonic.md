# [2001-1](../../../catalog/2001/2001-1.json) · Harmonic and radial layers with any quadratic

Candidate partial theorem, 29 December 2026 UTC. For \(z=x+iy\),
\[
 f=\Re(z^5)/20+|z|^4/8+\Re(bz^3)/6+a|z|^2/2+\Re(cz^2)/2,
 \qquad b,c\in\mathbb C,\quad a\in\mathbb R
\]
has at most **ten compact Hessian components**, including solitary points and all other singular cases. Affine changes, scalar multiplication and affine summands are immaterial. The radial-quadratic case has the stronger nine bound of [06-stationary](06-stationary.md). This does not settle general quintics.

## Necessary stationary count

Suppose there are eleven compact components. In [06-minimum](06-minimum.md) only three estimates are needed. The minimum argument gives \(B=|b|>1/100\), the definite endpoint gives \(B\le17/12\), the four-root requirement on the octic gives \(|c-\bar b/18|\le4B/9\). These apply after passing to limits from generic symmetric matrices, and require no Wronskian power-sum estimate.

Apply the count and transfer arguments of [06-stationary](06-stationary.md) with eleven in place of ten and the constant layer enlarged by \((tc+t^{-1}\bar c)/2\). The leading spatial cubic and the critical algebra are unchanged. The mod-two Betti sums at large levels and level zero are four and twenty-four. Thus there are at least **twenty** real stationary points after perturbation. The norm
\[
 R(t)=16\cdot3^{10}\det\big[\text{multiplication by }2t\partial_t G\big]
\]
in the four-dimensional spatial critical algebra must either vanish identically or have at least twenty unit-circle zeros counted with multiplicity. Its \(t^9\) coefficient is \(14400 b^2\bar b\), so only the second option is available.

## Four parameters

Write
\[
 b=B e^{i\phi},\quad c=B e^{-i\phi}(X+iY),\quad
 t=e^{i\phi}v,\quad \rho=e^{5i\phi}.
\]
By expansion, the 187 terms of \(R/B\) have the form
\[
 d\,v^m \rho^n B^k(X+iY)^i(X-iY)^j,\quad d\in\mathbb Z,
\quad |m|\le12,\quad |n|\le3,\quad 0\le k\le5,\quad i+j\le4.
\]
Simultaneous conjugation lets \(\rho\) range over the upper semicircle by also reversing the sign of \(Y\). Put \(\rho=(1+iZ)/(1-iZ)\), including the limiting point at infinity, and use the box
\[
 (Z/(1+Z),B,X,Y)\in[0,1]\times[1/100,3/2]\times[-2/5,1/2]\times[-1/2,1/2].
\]
This contains the required region.

For either \(\gamma=(3+4i)/5\) or \(\gamma=1\), write
\[
 v=i^j\gamma\frac{1+(1+i)T}{1+(1-i)T},\qquad T\ge0,\quad j=0,1,2,3 .
\]
Clear by the positive factor
\(((1+T)^2+T^2)^{12}(1+Z^2)^3/(1+Z)^6\).
For each chart, the 25 ascending coefficients in \(T\) have tensor Bernstein degrees \((6,5,4,4)\) on the parameter box. Each coefficient is multiplied by its own positive constant to normalize the maximum absolute control to \(2^{60}\). This does not change any sign. Each net is stored using the floors of these normalized controls.

When converting \(x^k\) on \([A/D,B'/D]\) to Bernstein controls of degree \(N\), the value in slot \(r\) is
\[
 D^{-k}\sum_{h=0}^{\min(k,r)}
 \binom{k}{h} A^{k-h}(B'-A)^h
 \binom rh/\binom Nh.
\]
The script multiplies by \(60D^N\), a common factor clearing denominators here. In the compactified coordinate the \(Z^h\) numerator term already gives slot \(h\) after division by \(\binom6h\). The phase function expands the two paired complex binomials by Gaussian integer multiplication. Only the real parts are needed since the Laurent expansion is real on the circle.

## Comparing adjacent signs

In each chart maximize sign changes of the coefficients by retaining the best count ending with each sign as in 06-stationary. A sign is mandatory if all controls have that strict sign, allowing for an absolute error \(e\). Otherwise allow either sign. The additional test below rules out a change between two uncertain successive coefficients \(p,q\).

If for some positive \(\lambda\) we have \(s(q-\lambda p)>0\) throughout the parameter box, then the transition from sign \(s\) to \(-s\) is impossible. With stored controls \(x_i,y_i\), the function sep checks
\[
             s y_i-e > \lambda (s x_i+e)\qquad\text{for every }i
\]
by intersecting the resulting open half-lines with \((0,\infty)\). These strict control inequalities imply the claim by positivity of the Bernstein basis. Frozen signs need not be compared. Even zeros of coefficients are harmless since one may assign either sign at a zero consistently with every strict test, and deleting signs cannot increase variation. An arbitrarily small common rotation of the four charts puts all circle roots in open arcs and still satisfies every strict test, so Descartes bounds the whole circle count with multiplicities.

Accept a box when the four variation bounds total at most nineteen for either rotation. Otherwise bisect one parameter at its midpoint by de Casteljau and check both children. The choice of axis is only a heuristic based on endpoint differences. At depth \(n\) use \(e=1+6n\), since initial flooring costs at most one and each bisection uses at most six successive levels of rounded averages, with nonincreasing absolute error before each rounding. Stored values remain in \([-2^{60},2^{60}]\). Sums and differences fit signed 64 bits, and products of endpoints of absolute magnitude below \(2^{61}\) in the rational comparisons fit signed 128 bits. The strict sign flags pass to all descendants without further rounding.

From the problem directory run

~~~sh
clang++ -std=c++20 -O3 -Wall -Wextra experiments/06-harmonic.cpp -o /tmp/06-harmonic
python3 -B experiments/06-harmonic.py | /tmp/06-harmonic
~~~

The [producer](../experiments/06-harmonic.py) and [verifier](../experiments/06-harmonic.cpp) give 286209 boxes including internal nodes, 143105 leaves, zero failures, deepest split at depth 48. Thus the required twenty roots are impossible.

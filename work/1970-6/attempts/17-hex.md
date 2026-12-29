# [1970-6](../../../catalog/1970/1970-6.json) · Exact Fourier tests for a triangular lattice

29 December 2026. **Candidate computer-assisted partial proof.** Suppose \(p,q\) have common squared length \(\lambda>0\) and \(p\cdot q=-\lambda/2\), with phases \(u,v\). On the ordinary phase torus, or any finite cover, consider
\[
 H=\cos u+\cos v+h\cos(u+v)-k\sin(u+v),\qquad h,k\ge0 .
\]
There are negative harmonic tests throughout the closed region
\[
 0\le h\le 3/5,\qquad 125h^2+258k^2\le 100,\qquad
 (h\le 1/2\ \text{or}\ k\ge1/10).
 \tag{1}
\]
The same conclusion holds on
\[
  .60\le h\le .635,\qquad k\ge1/4,\qquad125h^2+293k^2\le100. \tag{1a}
\]
Combined with the analytic criteria (5), (8) in [18-hex](18-hex.md) this covers **every** \(h\le 3/5,\ h^2+k^2<1\). Negative tests give conjugate times to zero with bounded gaps via the endpoint and Wronskian argument in [the paper](../paper.tex). The union of (1) and (1a) does not require a saddle estimate or any classification of the critical points. This leaves other parameters outside the union of the tests, notably the fully symmetric triple \(h=1,k=0\).

## Integer sign computation

Use \(s=(u+v)/2,\ t=(u-v)/2\). Fourier indices \(m,n\) for \(s,t\) have the same parity, corresponding to the integer \(u,v\) indices \((m+n)/2,(m-n)/2\). After dividing the spatial gradient form by \(\lambda\) its multiplier is \(G=(m^2+3n^2)/4\). As in [17-cubic](17-cubic.md), scale time by the absolute determinant of \(p,q\), with time reversal as needed. In these units
\[
 X=H_u\partial_v-H_v\partial_u
   =-\cos s\sin t\,\partial_s+(\sin s\cos t+h\sin2s+k\cos2s)\partial_t .
\]
Set \(B=-iX,\ F=(B+\omega)g\). The output is \(iF\). The harmonic index in [Le Brigant–Preston §2.3 (6)](https://arxiv.org/pdf/2304.05674v3#page=6), in area mean up to a positive factor, becomes
\[
 \sum_{m,n} (G-1)|F_{mn}|^2+\omega\Re(\overline F_{mn}g_{mn}).
 \tag{2}
\]
The zero mode is omitted throughout because \(X\) is divergence free and \(g_{00}=0\).

Take \(R=1600,\ h=x/R,\ k=y/R,\ \omega=w/R\) at a vertex with all three numerators integral. For a Gaussian integer trial vector \(g_{mn}\) supported on \(|m|,|n|\le N\), compute \(P=4RF\) by
\[
 P_{mn}=4w g_{mn}
 +iR\!\!\sum_{a,b=\pm1}(mb-na)g_{m-a,n-b}
 +2n\!\!\sum_{a=\pm1}(y-iax)g_{m-2a,n}.
\]
This follows by expanding the displayed \(X\) as a Laurent polynomial. All output indices satisfy \(|m|\le N+2,\ |n|\le N+1\). The sign tested is that of
\[
 \sum_{m,n}(m^2+3n^2-4)|P_{mn}|^2+16w\Re(\overline P_{mn}g_{mn}) .
 \tag{3}
\]
The vector \(g\) used below depends affinely on \(x,y\), and (3) is then a polynomial of degree at most four.

## Exact tests on triangles

For a triangle with vertices \(z_j=(x_j,y_j)\), take barycentric coordinates \(\alpha_0,\alpha_1,\alpha_2\). Write \(z=\sum_j\alpha_j z_j,\ g=\sum_i\alpha_i g_i\), and keep the frequency fixed on that triangle. Denote the linear map \(g\mapsto P\) at \(z_j\) by \(A_j\). Expand
\[
 P=\sum_{i,j}\alpha_i\alpha_j A_j g_i,\qquad
 g=\sum_{i,j}\alpha_i\alpha_j g_i.
\]
Both expressions hold because \(\sum_j\alpha_j=1\). Substitution makes (3) homogeneous of degree four in the three barycentric coordinates. If its fifteen coefficients are all strictly negative it is strictly negative on the entire closed triangle.

The code collects the two degree-two expressions in the order \(00,11,22,01,02,12\), where \(ij\) denotes \(\alpha_i\alpha_j\) and both orders are summed for distinct indices. For a monomial \(\alpha_0^a\alpha_1^b\alpha_2^c\) at fixed total degree at most four the integer \(b+5c\) determines the exponents. Thus the six tags \(0,2,10,1,5,6\) add under multiplication to give distinct tags for distinct quartic monomials. The full double loop over ordered pairs of entries accumulates precisely the real coefficients in (3) and the final sign check tests all tags.

The vertex streams have Gaussian integer coefficients. Given real integer entries \(v_{mn}\) proposed by the band search, with absolute value at most \(2^{22}\) after rounding, use
\[
 (g_i)_{mn}=v_{|m|,n}-i_{\rm imag}\operatorname{sgn}(m)v_{-|m|,n}
 \quad(m\ne0),\qquad (g_i)_{0n}=2v_{0n}
\]
on allowed indices, with zero elsewhere. Here \(i_{\rm imag}=\sqrt{-1}\). The factor two avoids half-integers. The search arrays store cosine and sine coefficients in \(s\) for each \(t\)-harmonic. No relation between opposite \(n\) is required for a complex trial. Only the rounded integers enter the acceptance check. The numerical band matrix and elimination with a prescribed forcing at index \((1,-1)\) can affect the success of the search, never the validity of an accepted test.

For an overflow check, \(N\le88,\ 0\le x_j,y_j\le1016,\ 0\le w\le560\). Each component of \(g_i\) has magnitude at most \(2^{23}\), and each intermediate component for \(A_jg_i\) is bounded by \((4\cdot560+4R\cdot179+4\cdot89\cdot2032)2^{23}<2^{44}\). Products forming those components use signed 64-bit integers after the small integer factors. The collected components for \(P,g\) are below \(2^{45},2^{25}\) respectively. Each weight \(|4G-4|\) is below \(2^{15}\), so each full summand for an ordered pair in (3) is below \(2^{107}\) in magnitude. There are fewer than \(2^{20}\) summands since \(36\cdot181\cdot179<2^{20}\), even before parity restriction. Signed 128-bit accumulation therefore suffices. Squared coordinates for the ellipse guard are multiplied starting with 64-bit factors.

## Reproduction

Compile [17-hex.cpp](../experiments/17-hex.cpp) using clang++ with C++20, optimization level 3 and floating contraction disabled, then run with no arguments. It uses signed 128-bit integers and ordinary 64-bit long long. No libraries or input files are needed beyond the compiler and its standard library.

In units \(1/R\) the program tiles \([0,800]\times[0,1008]\) and \([800,960]\times[160,1008]\) by closed squares of side 16. These cover (1) since \(k\le\sqrt{100/258}<1008/R\). It discards only squares whose lower left corner lies strictly above the ellipse in (1). Each square is checked on the two triangles cut by its negative-slope diagonal. If no trial succeeds on both, the square is split exactly into four, through a minimum side of one, with any uncovered square there reported as failure. A successful run has zero failures. The cumulative counts of accepted squares after successive vertical strips of width \(1/20\) in the \(h\) variable were
\[
 315,\ 629,\ 939,\ 1247,\ 1551,\ 1850,\ 2143,\ 2440,\ 2736,\ 3054,\ 3266,\ 3532.
\]

For (1a), the extra rectangle is \([960,1016]\times[400,704]\) with side eight for its starting squares. Indeed at \(h=.60\) the ellipse forces \(k<.44\). The guard uses the new ellipse for these squares. The next seven strips have width .005 and add respectively \(37,37,36,35,35,34,39\) accepted squares, giving 3785 total.

## Joining the analytic range

For \(0<h^2+k^2<1\), set \(l=\sqrt{1-k^2},\ t_*=h/l,\ A=\pi^2/8,\ d=\arctan(t_*/\sqrt3)/(2A)\). In (5) of [18-hex](18-hex.md), the two terms are
\[
 \left[\frac{2A}{\sqrt3}(1-d^2)t_*-d\right]^2,\qquad
 \frac{2\pi A}{3}\left(\frac\pi8+\frac14\right)(1-d^2)\frac{k^2}{l^2}.
\]
Since \(0\le d\le 2/(3\pi)\) and \(d\le t_* /(2\sqrt3 A)\), these are bounded below by \(1.25t_*^2\) and \(1.58 k^2/l^2\), respectively, using \(3.1415<\pi<3.1416\). Hence \(125h^2+258k^2>100\) implies (5), as claimed. For the omitted rectangle \(1/2\le h\le3/5,\ 0\le k\le1/10\), use (8) there and its following bound with \(a=1/2,\ b=3/5,\ K=1/10\). This gives \(X_*=1/20,\ R_*<2.218\), hence
\[
 F(R_*)+3X_*^2 B(2)/(1-X_*^2)<4.617<8/\sqrt3
\]
by direct substitution and monotonicity. This last step uses the local criterion in [19-center](19-center.md).

In (1a) use the longer radial profiles at the end of [17-radial](17-radial.md). They replace \(\pi/8+1/4\) by \(\pi/4\) in the second term above, raising the lower bound to \(1.93k^2/l^2\). Thus (1a) and its analytic complement cover all \(.6\le h\le .635,\ k\ge1/4\) with \(h^2+k^2<1\).

Independent checks requested include the orientation of the \(h,k\) shifts in (3), the barycentric coefficient test and the integer bounds.



# [1970-6](../../../catalog/1970/1970-6.json) · A common gradient shift and four angular orders

29 December 2026. **Candidate computer-assisted result**, subject to an independent check of the inequalities and code. In the symmetric first mode \(H=\cos x+\cos y\), consider the temporal form for \(h=(i\omega+L)f\) of [16-symmetric](16-symmetric.md), with either odd global character under quarter turns. I obtain nonnegativity for
\[
                       .40\le\omega\le .52 .
\]
The inequalities are strict for a nonzero \(H^1\) output of that character satisfying all regular resonance zeros. This is only one frequency band. In particular this note gives no sign below .40.

## Combination with the opposite cell

Use [17-seam](17-seam.md), including its probability normalization and shift by a constant complex gradient with amplitude \(\beta\). In local angular order \(j\) use \(e^{-ij\theta}\) with increasing flow angle. Take the global character with \(j=1\bmod4\) in the positive cell and \(3\bmod4\) in the negative. The map given by translation by \((\pi,\pi)\) followed by interchange of the two Cartesian coordinates preserves the flow, swaps cells and interchanges the characters, so it suffices to do this case. In the notation of that note use
\[
 k_0=\pi/2,\quad a=|H|/2=e^{-z},\quad
 E=K_z,\quad m=aK/(2k_0^2),\quad g=m'/m=E/K-1,\quad
 V_j=\frac{jk_0}{jk_0-\omega K}.
\]
Write \(D=\operatorname{diag}(R,T)\) for the sharp diagonal lower bound of [16-pair](16-pair.md) in \((z,\theta)\). Keep the **four** negative-cell orders \(n=(3,-1,7,-5)\) and use the shift on the entire negative cell. In the positive cell start the shift only at \(K_1=k_0/\omega\). By [20-disk](20-disk.md), [19-margin](19-margin.md) and [17-seam](17-seam.md), all positive-cell costs, the negative-cell omitted orders and the constant from the shift are paid with the following total allowance:
\[
 4|\beta|^2 .
\]
This **includes** the two negative-cell endpoint losses specified below. Indeed omitted orders satisfy [19-reduced](19-reduced.md) with .60 of the diagonal energy. Reserve \(p=.61\) for them before unshifting by Young. For the retained orders use the full shifted diagonal at the two ends, applying Young there with .90 left on the unshifted orders. At the outer end \(K>9\) this costs \(9(.0007)|\beta|^2\) by [17-seam](17-seam.md). At the inner end \(z\le z_0=1/128\) it costs at most \(9z_0|\beta|^2/\pi<.024|\beta|^2\), since \(m\le1/\pi\) and the sum of the diagonal energies of the Fourier coefficients of the linear function \(F\) is at most the angular mean of \(|\nabla F|^2=1\). This uses the same allowance as the alternate shifted initialization in that note. For infinite sums the absolute potential is integrable. For smooth streams this follows from Cauchy–Schwarz on \(|h_j||(Lf)_j|\). For resonant \(H^1\) outputs, the full-cell comparison of [19-reduced](19-reduced.md) for positive omitted orders bounds their adverse integrals separately on \(K<K_j\). On \(K>K_j\), \(K_j=jk_0/\omega\), the absolute multiplier is at most \(K_j\) outside \(K-K_j<1\). On the unit collar the zero trace gives the derivative bound by Cauchy–Schwarz. More explicitly away from the collar for \(K\ge2K_j\) it is at most one. On \(K_j+1<K<2K_j\) one can use
\[
 \int_{K_j+1}^{2K_j}|u|^2 m\,dz
 \le C\int_{K_j}^{2K_j} |u_z|^2 m\,dz
\]
by \(u(K_j)=0\), exponential decay of \(m\) there and convolution with a decaying exponential. Here and below limits in \(K\) label the corresponding \(z\) limits. Since \(R\gtrsim K_j^2\) on this region the extra \(K_j\) is harmless. Negative multipliers in negative orders need no singular estimate.

### Boundary forms

Write \(u\) for the four-vector of retained coefficients. On \(0<z<z_0\), \(R\ge .996z,\ T\ge .246/z,\ V_j\le1.6\). The arithmetic-geometric mean bound on \(.9D\) minus potential gives a starting credit \(m(z_0)u^*S_0u\), with \(S_0=.42\operatorname{diag}(|n|)\), since
\[
 \sqrt{.9(.996)(.9(.246)-1.6/128)}>.42 .
\]
Use decreasing \(m\) and a sequence of inner endpoints with \(u\to0\) from the finite angular energy.

At the outer cutoff \(K_c>9,\ 0<\delta=\frac43(3k_0/\omega-K_c)<.03\) the form beyond it is bounded below in units of \(m(z_c)\) by the matrix
\[
        B_c=\operatorname{diag}\left(K_c^2/(4\delta),-1,-180,-3\right).
\]
For order 3 use the zero at resonance as in [16-pair](16-pair.md). Here \(V_3\le16/(z_3-z)\) on the adverse side, \(1/R\le2.4/K^2\), and \(.9(1-\delta)K_c^2/2.4-16\delta>K_c^2/4\). For order \(-1\) use the square \(R|u'-u/R|^2\) there, since \(.9(1-E/K-1/R)>.7>V_{-1}\). For order \(-5\) apply the constant-flux inequality of [19-reduced](19-reduced.md) with flux \(5(.39)\), using .60 of the diagonal. For 7 use its positive-order square on \(K_c<K<7k_0/\omega\) with .60 of the diagonal. In \(K\) coordinates the boundary cost after division by \(m(z_c)\) is at most
\[
 .6\,\frac{K_c^2}{2E_c}\max(0,\lambda(K_c)).
\]
Indeed the radial coefficient there is \(R E^2\le K^2/2\), the density \(m/E\), and the pole term in the logarithmic derivative decreases the cost. In the second polynomial row of [19-reduced](19-reduced.md) one has \(\lambda<2\) for \(9<K_c<12\), already by summing the absolute coefficients. Hence the cost is below 180.

## The computed lower bound

On the intervening interval use \(Y=(u,\beta/\sqrt m)^t\), \(P=[1,0]\), \(B=[1,-\sqrt m f]\), \(C=[0,\sqrt m f']\), \(L_0=\operatorname{diag}(g/2,g/2,g/2,g/2,0)\), \(N=\operatorname{diag}(n)\). Here \(f\) denotes the four angular coefficients of \(F\) as in [17-seam](17-seam.md). Reserve \(pD\) on all orders and let \(M\) be the compression of \((G-pD)^{-1}\) from [16-pair](16-pair.md), now with all four orders. Its diagonal blocks have cosine moments at order \(n_i-n_j\), and its top-right block the sine moments of the mixed entry at that signed order. This follows by taking Fourier coefficients of the radial derivative and of \(i\) times the angular derivative.

Use an affine symmetric matrix \(S\) on each step, continuous over the full interval, starting at \(\operatorname{diag}(S_0,0)\). For a real trial matrix \(Q\) with row blocks \(Q_z,Q_\theta\) require
\[
\begin{split}
 S'\preceq{}&pTB^tN^2B+B^tNQ_\theta+Q_\theta^tNB-Q^tMQ
 -(PS-Q_z)^t(PS-Q_z)/(pR)\\
 &-C^tPS-SP^tC-P^tVP-L_0S-SL_0 .
\end{split}
\]
The dual square in [17-seam](17-seam.md) proves the lower bound \((mY^*SY)'\) for the integrand with density. Summing the endpoint comparisons and paying the allowance gives at least
\[
 m(z_c) Y(z_c)^*\left[S(z_c)+\operatorname{diag}(B_c,-4)\right] Y(z_c).
\]
Eliminate coordinates 3, 7 and \(-5\) (angular indices) by positive pivots. If the remaining block is \(\left(\begin{smallmatrix}c&y\\ y&b-4\end{smallmatrix}\right)\), the test is \(c>0\) or \(b<4,\ c+y^2/(4-b)>0\). In the first case take \(\beta=0\); in the second maximize over the free complex parameter. Thus the lower bound is nonnegative, and equality requires \(u(z_c)=0\) when \(\beta=0\). The strict step inequalities below then force the retained orders to vanish on the integration interval. The inner and outer comparisons have strict margins or zero-trace derivative squares, and the remaining positive and negative cell orders have the strict comparisons of the cited notes. In particular for positive-cell order one outside its resonance the potential is strictly favorable. This gives strict positivity for nonzero outputs.

## Interval proof of the radial certificate

The code [16-four.cpp](../experiments/16-four.cpp) is standalone. Use IEEE arithmetic under the hypotheses in [16-pair](16-pair.md), which also explains the AGM, trigonometric and special-function bounds. The same quadrature is used here with the following changes and an extra interpolation check.

* The radial step \(h=1/4096\) is dyadic. Up to \(z=1/8\) use just \(G\ge D\) in the projection. Beyond, the largest needed endpoint has \(K<12\) (checked below), \(q<.664\). The code prepares some extra nodes. The angular series are truncated after \(d=\lfloor4.5K_{\rm upper}\rfloor+1\), with \(24(d+1)+4\) midpoint nodes and weights of trigonometric degree at most three. Here \(R<117,\ T<2.28,\ |t'_0|<4.55,\ Y_0^*<20,\ EA/(Kg^2_{\rm ang})<5\) where \(g_{\rm ang}=k_0/K\). Thus, as in [16-pair](16-pair.md), the scaled terms at \(j>d\) have norm below \(10^6 j q^{2j}\), and \(q^{2d}\le e^{-4.5\pi^2}\), \(d\le55\). Summing the geometric tail gives less than \(4\cdot10^{-12}\). The constant term tail, bounded before scaling by \(10^{-15}(t'_0)^2\), adds less than \(3\cdot10^{-12}\).
* The denominator now has lower bound \(.39^2\). Use the Chebyshev argument of [16-pair](16-pair.md) with endpoints \(.152,1.0001\), ratio below .44 and scaled quotient norm below 2.57. A matrix perturbation of size \(7\cdot10^{-12}\) changes the quotient with fixed determinant by less than \(10^{-9}\). Hence the unweighted and individual sine or cosine moment errors in scaled coordinates are at most \(2\cdot10^{-9}+4(2.57)(.44)^{24}<4\cdot10^{-8}\). All trigonometric dot products have fewer than 57 terms. The \(10^{-11}\) rounding allowance per absolute coefficient still suffices with 114 operations. The bound \(K<12\) on all prepared nodes follows, for example, by checking the AGM upper endpoint at the last node actually used.

### Controlling the moments throughout one step

The main numerical issue is cancellation in \(G^{-1}\) at large \(K\). Rather than using wide independent coefficient intervals throughout a radial step, interpolate the underlying inverse metric in matrix order. The routine `major` computes an upper bound \(e_*\) on the norm of its linear interpolation error in coordinates scaled on both sides by the square root of the diagonal upper bound \(D_+\) on that step. In detail:

* A triple stores value, first derivative and half the second derivative throughout the step. Multiplication and division are truncated polynomial operations. With \(A=1-a^2\) one has \(K'=E,\ E'=J=a^2(K-2E)/A,\ E''=a^2(E-2J)/A-2J/A\) by the differential equation used in [16-diagonal](16-diagonal.md). Also \(t'_0=-(k_0/K)^2/A,\ q'=-2t'_0q\). Thus all three entries of each Fourier coefficient have enclosures. Truncate uniformly using the step upper \(K\), and use a common finite number of terms in the constant series such that the next power is below \(10^{-17}\) on the full step.
* Sum the absolute half second derivative bounds for each entry as \(b_x,b_y,b_z\), including factors two for nonconstant moments. The interpolation bound is
\[
 e_*=\tfrac14 h^2(R_+ b_x+T_+ b_y+\sqrt{R_+T_+}b_z)+10^{-10}.
\]
This is the scalar interpolation remainder on each entry and the matrix triangle inequality. The added constant covers truncation both at endpoints and in the interior, even with the step scaling since \(D_+\le1.01D\). The endpoint quadratures may independently truncate at different degrees because they enclose the exact endpoint integrals.
* For positive \(U=G^{-1}\), freeze the subtracted diagonal at \(D_+\), an upper estimate for the resulting inverse. In the scaled variables \(W=D_+^{1/2}UD_+^{1/2}\), this gives \(\Phi(W)=((1-pW)^{-1}-1)/p\). The map is increasing and matrix convex by the inverse quadratic form variational principle. The step test verifies \(D_+\le(1+\epsilon)D,\ \epsilon<.01,\ e_*<.001\). The linear interpolation of \(W\) thus has operator norm at most 1.01. Adding \(e_*\mathbf1\) to it increases \(\Phi\) by at most \(7e_*\mathbf1\), since \(1/(1-.61(1.011))^2<7\).
* At an endpoint the inverse with \(D_+\) is bounded above by the ordinary inverse \((G-pD)^{-1}\) times
\[
 1+\frac{p\epsilon}{1-p(1+\epsilon)}
\]
since \(G-pD\ge(1-p)D\). This explains the endpoint rescaling in the program. The extra interpolation allowance \(7e_*D_+^{-1}\) contributes only to diagonal entries of the compression. Compression preserves matrix order. For a single common \(Q\), compute \(Q^t M Q\) using each rescaled endpoint and take the interval hull of the entries in the resulting two right sides. This encloses the linear interpolation of **upper** matrices after compression and testing against \(Q\). An entrywise upper bound on \(M\) itself would not suffice.

### Reproduction

At each step solve the small linear system proposed in [17-seam](17-seam.md) in ordinary floating point to obtain a trial \(Q\). Use only its stored entries, with no accuracy hypothesis. Try affine slopes from the midpoint right side, reducing diagonal entries until strict weighted diagonal dominance certifies the differential inequality over the full step. The weights in the row test are \(1,1,1,1,1/8\). The same positive diagonal matrix on the two sides converts the test to ordinary diagonal dominance. Replace each potential by its upper bound over a frequency band. Begin with 30 closed bands of width .004 and bisect recursively near the pole, passing the current flux to both children. The terminal Schur test uses the maximum possible \(\delta\) for each band. No interpolated numerical solution of a differential equation is assumed correct.

Run from the repository root with

    clang++ -std=c++20 -O3 -fno-fast-math -ffp-contract=off work/1970-6/experiments/16-four.cpp -o /tmp/arnold16four
    /tmp/arnold16four

My run gave 1583 leaves and 1241573 accepted steps. The remaining dependencies for this band are the ingredient estimates linked above, including the cost computation in the companion script of [17-seam](17-seam.md).

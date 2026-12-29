# [2001-1](../../../catalog/2001/2001-1.json) · Spacing of projected nodes · 29 December 2026

**Candidate necessary conditions.** Continue [the double leading root analysis](08-double.md). Assume exactly ten isolated projective Hessian points. Normalize \(A=y^2-1\) as there and remove all but the linear remainder of \(B\) by affine shear. Suppose \(B\) vanishes at just one root of \(A\), say \(-1\), and the corresponding fiber has no real points apart from the center. After rescaling \(x,f\) and possibly reversing \(x\), write
\[
 f=A x^3+6p(y+1)x^2+C(y)x+D(y),\quad
 P=C',\quad W=D'',\quad p>0,\quad P(-1)=-6(1+p^2).
\]
Indeed the quartic at \(-1\) is the square of a quadratic with two distinct nonreal roots, now \(p\pm i\). Set
\[
 D_0=(2-6p^2-P'(-1))/12,\quad
 U=(2p^3-6p+pP'(-1)+W(-1))/12,\quad
 H=\sqrt{D_0^2+U^2}.
\]
For the nine points away from the center, let \(T_i=1/(1+y_i)\), including zero at infinity, and \(b_0=1/4-3D_0/8\). Then
\[
 \max_i T_i-\min_i T_i\le H,\qquad
 \sum_{i\in S}|T_i-b_0|\le (6+|S|)H/8
       \quad(1\le |S|\le6).                                     \tag{1}
\]
These results alone do not prove impossibility.

## Projection

With \(h=y+1\), the local equation \(F=-\det D^2 f=0\) near \(x=p+i\) gives
\[
 x=p+i+\xi\sqrt h+O(h),\quad \xi^2=i f_{yy}(p+i,-1)/12=D_0+iU .
\]
This follows from \(f_{xx}=6h[(h-2)x+2p]\) and \(f_{xy}=6yx^2+12px+P\). In particular \(\xi\ne0\) by smoothness. In centered pair sums replace \(x_i+x_j\) by \(x_i+x_j-\sum x_l/2\). The three squares of these sums have expansions
\[
 4A_1 h+O(h^2),\quad -4 A_2 h+O(h^2),\quad
 -4[1+(1/3+A_1-A_2)h]+O(h^2),
\]
where \(A_1=(\Re\xi)^2,\ A_2=(\Im\xi)^2\), so \(A_1+A_2=H,\ A_1-A_2=D_0\). Indeed their sum is \(3s_1^2/4-2s_2\), where the elementary symmetric functions of the four roots are
\[
 s_1=-24p(5y-1)/a,\quad
 s_2=(144p^2+12yP-6AP')/a,\quad a=12(2y^2+1).
\]
At \(h=0\), \(s_1=4p,\ s'_1=2p,\ s_2=6p^2+2,\ s'_2=6p^2+2/3\).

Use the alternative perturbation at the end of [08-double](08-double.md) with two changes. The simple poles of \(X=xT\) over \(\alpha,\bar\alpha=(2\pm i\sqrt2)/3\) are now unramified since \(5y-1\) does not vanish there. Move them to nearby unramified values avoiding all branch fibers. Retain the given \(X\) without subtracting its trace, and use centered pair sums on each fiber instead. Although their squares have possible double poles over the moving values, the **difference** of any two squares is still a product of two disjoint differences of \(X_i\), so it has at most a simple pole. Thus the two pole factors in the degree-nine polynomial still suffice. At infinity the centered values have distinct limiting ratios \(\pm i\) with \(T\) before perturbation and retain nonzero opposite imaginary ratios after perturbation. The expansions above give the limiting coefficients required in that proof.

In particular for arbitrarily small perturbations we have
\[
 T_i+o(1)=a_0 t_i+c_0-d_0/t_i-e_0/(t_i+1)
\]
with \(a_0,d_0,e_0,t_i>0\) and the two identities (6) there after multiplying respectively by \(a_0,d_0\) and allowing additive errors tending to zero. Put \(x_i=a_0t_i,\ y_i'=d_0/t_i\), \(X_*=\sum x_i,\ Y_*=\sum y_i'\). Addition and subtraction give
\[
 H=X_*+Y_*+3(a_0+d_0)+2e_0+o(1),\qquad
 c_0-e_0/2=b_0+(Y_*-X_*+d_0-a_0)/8+o(1).
\]
No uniform control of the coordinates \(t_i\) is needed. The range is at most \(X_*+Y_*+e_0+o(1)\). For \(j=|S|\) each \(x_i\) contributes at most \((6+j)x_i/8\) to the sum of absolute deviations, including its contribution to the common translation. The same holds for \(y_i'\), while \(a_0+d_0\) contributes at most \(j(a_0+d_0)/8\). The remaining contribution is at most \(j e_0/2\).
Since \(j\le6\), \(j/2\le 2(6+j)/8\). Passing to the limit proves (1).

## The rank-zero triple

If the rank-zero count is three, there is one such point in each interval cut out by \(y=-1,1\). To see this let \(x_0(y)=-2p/(y-1)\) and
\[
 R(y)=P(y)+24p^2/(y-1)^2=f_{xy}(x_0(y),y).
\]
The determinant gradient forces \(f_{yy}=0\) at every real root of \(R\), since \(f_{xx}=0\) there with nonzero \(x\) derivative. All rank-zero points arise this way. Moreover \(A R'<0\) at the roots, since the quadratic term of \(\det D^2 f\) in \(x-x_0(y)\) at fixed \(y\) is \(6A R'\) by differentiation. The cubic coefficient \(P_3\) is strictly negative by the same leading splitting argument as in [08-double](08-double.md). Now \(R(-1)=-6\) and \(R\to+\infty\) near 1, giving the assertion by signs at infinity. Label the transformed projections \(L<0,\ M>1/2,\ 0<N<1/2\), respectively. In particular
\[
        M-L\le H,\qquad |L-b_0|+|M-b_0|+|N-b_0|\le9H/8.                 \tag{2}
\]

## Upper bounds from straight lines

Fix arbitrary real \(s,q\) with \(s\ne0\). Restrict \(F\) to \(x=p+s+qh\) and write the resulting nonnegative polynomial of degree at most six as \(|g(h)|^2\) for a complex cubic or lower, by pairing conjugate roots and halving real multiplicities. The absolute leading cubic coefficient of \(g\) is
\[
 K(q)=\sqrt{24 q^4-6P_3 q^2-6W_3 q+P_3^2}
\]
with the subscript denoting cubic coefficients. Set \(B_t=\sqrt{F(p+s+q/t,-1+1/t)}\). Then
\[
 \begin{aligned}
 V&=D_0-1/6-ps/2-s^2/2-ps^3/2-s^4/3+sq(1+s^2)+sU,\\
 \left|V+\tfrac12(L+M)(1+s^2)^2\right|
 &\le\frac{1+s^2}{12}
 \left(\frac{L^2 B_L+M^2 B_M}{M-L}+\frac{K(q)}{|LM|}\right).       \tag{3}
 \end{aligned}
\]
Indeed the constant and first derivative of \(F\) on that line at zero are \(36(1+s^2)^2\) and \(144V\) by expansion. Interpolate \(g\) at \(0,1/L,1/M\), adding its leading coefficient times \(h(h-1/L)(h-1/M)\). Then \(|g'(0)+(L+M)g(0)|\) is bounded by the parenthesis on the right. Taking the real part after multiplication by \(\overline{g(0)}\) gives (3).

In (3) the two values \(B_t\) are independent of the unknown \(W\) once the rank-zero points are imposed. At \(y=-1+1/t,\ z=x-x_0(y)\),
\[
 F(x,y)=z^2\left[a z^2-36A(x_0+2y x'_0)z-6A R'\right]
\]
by direct expansion using \(f_{yy}(x_0,y)=0\). Also \(27 W_3^2\le-25 P_3^3\) by splitting of the residual leading cubic. Thus (3) gives two-sided bounds on \(U\) in terms of \(p,P\) alone. Whether they contradict (2) in all admissible cases is unresolved.

## A second projection from conics

The same triple gives a second spacing test, now on the projections
\[
    S_i=\kappa/(T_i-1/2),\qquad
    k(T)=(T-L)(T-M)(T-N),\quad
    \kappa=4 k(1/2)/p,\qquad T_i\in\{L,M,N\}.
\]
The two other complex roots of \(R\) have transformed coordinates \(Z,\bar Z\). They are distinct since \((y-1)^2R\) is quintic and the three real roots are simple. Choose \(\Im Z>0\). Write \(Y=1/Z-1,\ x_Z=x_0(Y)\). Then
\[
 \max_i S_i-\min_i S_i\le
 \frac{|Z^3(Z-1/2)^3 f_{yy}(x_Z,Y)|}
      {12 |k(Z)|(\Im Z)^4}.                                  \tag{4}
\]

To prove this, use the birational change
\[
 T=1/(1+y),\quad d=1/2+\kappa s,\qquad
 x=\frac{pT}{T-1/2}+\frac{s k(T)}{T(T-1/2)(T-d)} .
\]
The numerator over the displayed common denominator is divisible by \(T-1/2\) by choice of \(\kappa\). For fixed \(s\) this describes a conic through the projection center and three rank-zero sites. The transformed equation
\[
 G(T,s)=T^6(T-d)^4 F(x,y)/k(T)^2
\]
is polynomial of bidegree \((4,4)\). Indeed \(T^6 F\) is polynomial in \(Tx,T\) and degree at most four in the first variable. The resulting numerator vanishes twice at each root of \(k\) since those are nodes. The leading \(T^4\) coefficient after division is \(36(1+s^2)^2\).

There are no extraneous components. In the \(Tx,T\) chart the fractional linear change of fiber coordinate is invertible except over the three roots of \(k\) (its determinant is \(k(T)\) up to sign). The primitive original quartic in that coordinate is obtained by homogenizing \(F\) in the base coefficients, so its fiber coefficients have no common root. At \(T=T_i\) the canceled order is exactly two by the ordinary quadratic term. Indeed the derivative of \(x\) in \(T\) varies nontrivially with \(s\) there. Moreover the restriction of \(G\) to that fiber has a double zero at \(s_i=(T_i-1/2)/\kappa\). In the quadratic term substitution the possible denominator is \((T_i-d)^2\), multiplied by \((T_i-d)^4\), and the leading pole coefficient is nonzero since \(s_i\ne0,\ k'(T_i)\ne0\) and the quadratic term in the \(x\) direction is nonzero. As \(G\ge0\) over the reals these are three singular points.

The other six nodes persist away from these three fibers by the invertible fiber transformation, with the following convention in case of coincidence. If a rank-zero fiber contains a second node, the point \((T_i,s_i)\) is a solitary tacnode instead of two distinct nodes. Indeed the two remaining sheets of the original fiber, counted on the normalization, are the two preimages of the second node, locally graphs over \(T\). They map to \(s_i\), and their difference acquires exactly one additional factor \(T-T_i\) by the determinant of the fractional linear transformation. Its inverse denominator is nonzero there since the second node differs from the rank-zero site. If there is no second node, the two remaining sheets are distinct conjugates and the same calculation gives an ordinary solitary node. There are no other singularities by the genus count nine on a curve of bidegree \((4,4)\) with rational normalization. Equivalently, the discriminant of the quartic in the fiber variable has degree 24. The six units of ramification of the projection to \(T\) and twice the indicated nine contacts account for all its zeros. At \(T=\infty\) there are no real points. At \(s=0\), using \(F(x_0(y),y)=R(y)^2\),
\[
 G(T,0)=36(T-Z)^2(T-\bar Z)^2,\qquad
 G_s(Z,0)=12 Z^3(Z-1/2)^3 f_{yy}(x_Z,Y)/k(Z).
\]

## Spacing for the new pencil

On the normalization let \(S=1/s\). This function has exactly two conjugate double poles by the last display and smoothness there. Vary \(S\) keeping those double poles, and independently vary \(T\) among real rational functions of degree four. We may arrange nine nearby transverse real coincidences, including two near each solitary tacnode.

Here are details for the latter assertion. The branches at a tacnode are graphs \(S(T)\) with real first derivative \(v\) and nonreal quadratic coefficients exchanged by conjugation. On the first branch choose the sign of the imaginary displacement \(\delta S-v\delta T\) opposite to the imaginary quadratic coefficient. Then two transverse real coincidences result for small positive variation, by Taylor expansion after scaling \(T-T_i\) by the square root of the variation parameter. At most two tacnodes can have \(v=0\), since each uses two units of ramification for \(S\), already ramified twice at its two poles. Varying \(S\) with fixed poles gives arbitrary conjugation-compatible values at these at most four preimages by degree-four interpolation on the parameter sphere. Then use \(\delta T\) to impose the desired signs at the other tacnodes. The first variations of a degree-four map span all sections of degree eight. In a numerator-denominator presentation \(J/K\) the expression \(\delta J K-J\delta K\) spans all binary octics by coprimality and dimension. Hence interpolation at up to six preimages is possible. In both arguments take conjugation averages for real variations. Already transverse coincidences persist by the implicit function theorem.

We can now make the variations generic within these open conditions. Take \(S\) as in the perturbation in [08-double](08-double.md) with simple distinct finite critical values. Split the two double poles of \(T\) into four simple ones at distinct finite \(S\) values \(u_j\) avoiding critical fibers. Their four \(S\) values tend to \(i,i,-i,-i\).

On the three-sheeted partition cover use the same positive parameter \(t\), now with \(S=a_0 t+c_0-d_0/t-e_0/(t+1)\). Let \(\Lambda\) denote the square of the centered pair sum of \(T\) values multiplied by \(S^2\). The expansions at the poles have exactly the form at the end of [08-double](08-double.md), with varying coefficients \(C_*,A_1,A_2,\gamma\). Indeed at a pole of \(S\) write
\[
 T=Z'+\xi/\sqrt S+O(1/S)
\]
with \(Z'\to Z\), and use the conjugate expansion at the other pole. Thus \(C_*=4(\Im Z')^2\), \(A_1+A_2=|\xi|^2/(\Im Z')^2\). In the limit \(\xi^2=G_s(Z,0)/(144(\Im Z)^2)\).

As in [09-resolvent](09-resolvent.md), with \(l,m\) the other inverse parameters over \(S(t)\), the polynomial
\[
 t^3(t+1)^2\frac{\prod_{j=1}^4(S-u_j)}{S^2}
       \frac{\Lambda(l)-\Lambda(m)}{l-m}
\]
has degree nine. At \(S=0\) the denominator cancels from the definition of \(\Lambda\). At each \(u_j\) the difference of squares has only a simple pole by the disjoint difference formula. The rational factor involving \(S\) starts \(S^2-(\sum u_j) S+O(1)\) at infinity. Hence the two sum formulas (6) in [08-double](08-double.md) apply with the two terms \(-1\) inside the numerators replaced by \(\gamma-\sum u_j\). As there are nine transverse coincidences these formulas use precisely the corresponding nine positive parameters with multiplicities. Adding the formulas after multiplying by \(a_0,d_0\) cancels that replacement. This gives the same range bound by \(A_1+A_2\) as before, proving (4) by passage to the limit.

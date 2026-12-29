# [1970-6](../../../catalog/1970/1970-6.json) · Independent check of the reciprocal-space cutoff

29 December 2026. I checked [00-dual](../attempts/00-dual.md) version 4fc9bb18. **Pass** subject to the common non-shear density and index/endpoint arguments. The theorem is sufficient at the inclusive cutoff \(14\sigma_2^2\).

The inverse Laplacian acts on a mean-zero vector because \(L\) is skew. Cauchy uses the noninvariant part of \(h\) since \(w=L^2g\) is orthogonal to all invariants. In the identity for \(4(1/x-1)\), discarding every nonnegative remainder except that at \(k\) gives precisely \((2-d)^2s^2>\|\nabla w\|^2/d\) after division by \(d\). In particular no sign assumption on the other frequencies is needed.

For the gradient expansion,
\[
 \bar g\nabla w/(i\rho)=\nabla a-d e u^2+i\rho(e a+\nabla(u^2)).
\]
The cross terms after integration by parts are each \(+2d C\). The scalar \(u\) is a unit eigenfunction, hence \(\int |\nabla(u^2)|^2=4\int u^4/3\). The distinct nonopposite pair coefficients of \(a\) and \(\partial_e(u^2)\) have factors \(i(x+x')(1-c)\) and \(-2i(x+x')yy'\). Taking a conjugate, dividing by two for ordered pairs and using parity gives
\[
 C=-2m^2+2m\mathbb E(x^3y)+2sv=2sv-2mn.
\]
The missing equal and opposite pairs contribute zero. The claimed Cauchy bound on \(h_0\) uses \(\mathbb E(y^2-1/2)^2=1/4-v\). The difference \(s/2-2sv-v(1/4-v)=(2s-v)(1/4-v)\) is nonnegative. A negative value of \(C\) requires no lower bound when increasing \(d\) to \(D\) after applying this upper estimate.

The pair Parseval formulas have the stated normalization. In particular the additional factor \(|p+q|^2=2(1+c)\) in the derivative cost gives \(2\mathbb E(1-c^2)^2\), bounded by \(2\mathbb E(1-c^2)\le1\). The frame follows by multiplying the inverse Gram matrix by its determinant. Its third vector has squared length at most twice the second squared length. Summing yields the stated residual \(1-13D/2-D^2=5/98\) at \(D=1/7\). I find no obstruction in the new cutoff argument.

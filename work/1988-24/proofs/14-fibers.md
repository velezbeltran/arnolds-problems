# [1988-24](../../../catalog/1988/1988-24.json) · Two double eigenvalues and a fiber computation

**29 December 2026 UTC · Independent bound.** Write $d=1,2,4$ for the real dimension of $\mathbb F$. For $n\ge4$ let $q=P(n)$ be the least power of two at least $n$. I obtain the same bound $\ell_\mathbb F(n)\ge dq$ as slot 13 by an independent computation. I concentrate on the extra $d-1$ in the complex and quaternionic cases beyond the single-plane bound $1+d(q-1)$. The topology needed is the mod-two real projective bundle theorem, or its $\mathbb F$-projective counterpart on $\mathbb F$-bundles. To avoid relying on an integration formula, below all pushes are just extraction of the largest basis coefficient in these free modules. The input is a real polynomial identity. The homogeneous leading-term reduction in [the draft](../paper.tex) gives the same obstruction for series at the origin.

Use mod-two cohomology, abbreviating $c_i(E)=w_{di}(E_\mathbb R)$ for an $\mathbb F$-bundle. For $\mathbb F$-projectivizations of rank $r$ bundles the powers of the tautological class $y=c_1(\text{line})$, through exponent $r-1$, form a basis over the base by Leray–Hirsch since the restrictions give the standard generator on each projective fiber. The relation is $y^r+c_1 y^{r-1}+\cdots+c_r=0$, by splitting off the tautological line. The top basis coefficient of $y^{r-1+j}$ for $j\ge0$ is the $j$th component of the formal inverse total class, directly by the recurrence. Lower powers have zero coefficient. Splitting into lines by repeated flag bundles is injective.

Take two ordered orthogonal planes $P_1,P_2$ over $\mathbb F$ and split their remaining complement into ordered lines. Each such decomposition defines a matrix with fixed distinct eigenvalues assigned to the summands. Vary the two double blocks in their bundles $N_i$ of traceless self-adjoint endomorphisms. The leading term of the discriminant on these variations is a fixed positive constant times the product of their two squared norms. The quadratic initial parts of the putative square summands represent this product and are bilinear in the two variable blocks, by vanishing on both axes. Thus they give a nowhere-zero map from the tensor product of the two tautological real lines over $\mathbb RP(N_1)\times_{\rm base}\mathbb RP(N_2)$ into a trivial bundle of rank equal to the length. The corresponding line class $t_1+t_2$ has power equal to zero at that exponent by pullback from real projective space.

Here $t_i=w_1$ of the respective tautological real lines and $w(N_i)=1+x_i$ with $x_i=c_1(P_i)$. Indeed on splitting an $\mathbb F$-plane into two lines the new bundle is one real trivial summand plus their $\mathbb F$-linear Hom. Over the universal pair of lines the latter has real rank $d$ and its only possible nonconstant class is in degree $d$. Restriction to each factor gives the generator by forgetting the trivial line, using the metric adjoint for the dual case. Thus the class is the sum of the two line classes and the assertion descends. The real projective relation gives $t_i^{d+1}=x_i t_i$. Extra flags of the complement can be omitted in nonvanishing tests since their pullback on cohomology is injective.

For $d>1$ the coefficient of $t_1^d t_2^{d-1}$ in $(t_1+t_2)^{dq-1}$ is
$$
 h_{q-2}(x_1,x_2)=\sum_{j=0}^{q-2} x_1^{q-2-j}x_2^j.
$$
Indeed all binomials of that power are odd and both displayed basis exponents are positive. If $n=4$ the two classes coincide and this becomes $x_1^2$, nonzero already for planes containing a fixed line, parametrized by $\mathbb FP^2$.

For $n\ge5$ restrict to an ambient $\mathbb F^m$ with $m=q/2+1$, setting $r=m-2=q/2-1$ so $q-2=2r$. Let $P=P_1$ vary over planes in a fixed $\mathbb F^4$, and write $x=c_1(P)$, $p=c_2(P)$. Choose an ordered line in the rank-$r$ complement in $\mathbb F^m$ and a second orthogonal line there. Let $y,z$ be their line classes. They span $P_2$ with $x_2=y+z$. The two successive top coefficient extractions are
$$
 z^{r-2+i}\longmapsto c_i(P)+y c_{i-1}(P),\qquad
 y^{r-1+j}\longmapsto c_j(P)
$$
using zero outside $0\le i,j\le2$ for the individual $c$'s. Apply these to $y\, h_{2r}(x,y+z)$. The two parts for the same final pair of classes have binomial coefficients whose lower indices differ by one, giving
$$
 \sum_{i,j=0}^2 \binom{2r-3+i+j}{r-1+i}\, x^{4-i-j} c_i(P)c_j(P).
$$
Since the complement of $P$ in $\mathbb F^4$ has rank two, $(1+x+p)^{-1}$ vanishes in graded degrees above two, in particular $x^3=0$. For $r=2^s-1\ge3$ the only odd coefficients with $i+j\ge2$ occur at $(2,0),(2,1),(2,2)$. This follows by expanding $(1+t)^N$ over the binary digits of $N$. The first two terms cancel, leaving $p^2\ne0$. Indeed pull back to ordered orthogonal lines $u,v$ in $\mathbb F^4$ with $p=uv$ in line class notation. Then $u^2v^2$ is a basis monomial since the successive projective fibers have dimensions three and two over $\mathbb F$. Thus the tested class is nonzero and the asserted bound follows.

For $d=1$ use the single-plane bound directly. The same coefficient argument works for any $d$ on one plane: $x_1^{q-2}$ on the first-plane Grassmannian is nonzero by restricting to $m=q/2+1$ and pushing $y(y+z)^{q-2}$ for an ordered orthogonal pair of lines in $\mathbb F^m$. The resulting coefficient is $\binom{q-1}{m-1}$, odd. Hence $t_1^{d(q-1)}\ne0$ on the single normal projectivization. For $d=1$ this is exactly $q-1$. The two-plane argument does not apply in size three. No sharpness is claimed.

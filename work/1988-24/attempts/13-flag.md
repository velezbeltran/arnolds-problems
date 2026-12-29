# [1988-24](../../../catalog/1988/1988-24.json) · Lower bounds from ordered and unordered flags

**29 December 2026 UTC · Candidate proof.** I checked [the question, p. 67](../../../book/arnolds-problems.pdf#page=82) and both [comments, pp. 483–484](../../../book/arnolds-problems.pdf#page=497). Use $\mathbb F=\mathbb R,\mathbb C,\mathbb H$ with $d=1,2,4$ respectively and count each self-adjoint eigenvalue once per $\mathbb F$-line. Equivalently for quaternions take forms on a real space carrying the prescribed scalar unit-quaternion action, with the multiplicity convention on its quaternionic commutant. The product discriminant is $\Delta=\prod_{i<j}(\lambda_i-\lambda_j)^2$. For $n\ge2$ put $P$ equal to the least power of two at least $n$. Any representation by $L$ real polynomial squares, or power-series squares at a scalar matrix, satisfies
$$
 L\ \ge\ 1+d(P-1),\qquad
 L\ \ge\ dP\quad(n\ge4).
$$
The two-pair strengthening was also obtained independently by slot 14 using a different nonvanishing test. The first remaining checks are independent verification of the cohomological coefficient calculations and comparison with prior work. This does not assert sharpness among sums of squares. In particular [Domokos, Theorem 7.3, p. 13](https://arxiv.org/pdf/1003.0475#page=13) gives the stronger exact answer five at $n=3,d=1$. Earlier Vandermonde and covariant arguments include [Domokos, p. 6](https://arxiv.org/pdf/1003.0475#page=6) and [the Hermitian treatment](https://arxiv.org/pdf/1301.7215). Duzhin's comment concerns larger sums and Sevryuk's discusses the underlying multiplicity strata.

## The normal obstruction

Translate the scalar matrix to zero. Taking lowest orders reduces formal or convergent series to homogeneous polynomials of degree $\binom n2$: leading real squares cannot cancel identically. On any one-double-eigenvalue configuration, write $E$ for the double eigenspace. The bundle of trace-zero self-adjoint endomorphisms $N(E)$ has real rank $d+1$. Perturbing by $tT$ on $E$ for $T\in N(E)$ splits the two eigenvalues by $2t\sqrt{\operatorname{tr}(T^2)/2}$ up to order. In the discriminant the coefficient of $t^2$ is this squared gap coefficient times the strictly positive product of all remaining squared differences at the original spectrum. Each summand vanishes at the double point. Comparison therefore gives a fiberwise injection of $N(E)$ into a trivial real $L$-plane bundle by differentiation.

Work over complete ordered orthogonal line flags, fixing the spectrum and giving lines one and two the same eigenvalue. Set $x_i=w_d(\ell_i)$, using real underlying bundles and mod-two cohomology throughout. Then $E=\ell_1\oplus\ell_2$ and
$$
 N(E)=\mathbb R\oplus\operatorname{Hom}_{\mathbb F}(\ell_1,\ell_2),
 \qquad w(N(E))=1+x_1+x_2 .
$$
Indeed the off-diagonal real $d$-plane bundle on a product of projective spaces has no classes of positive degree below $d$. Its $d$th class restricts to the generator on either factor, since fixing one line gives a tautological real bundle or its real isomorphic dual via taking adjoints. The same formulas apply after pullback. On $\mathbb F P^m$ the class $x=w_d(\ell)$ has $x^m\ne0$ by intersecting $m$ transverse linear hyperplanes given by projection sections. Together with the projective cell decomposition this gives the truncated polynomial ring. Building any remaining ordered flag by successive projectivizations preserves injections on cohomology, since powers of each line class give a fiber basis and Leray–Hirsch applies. For the real projective bundle formula and Whitney sum rule see [Hatcher, *Vector Bundles and K-Theory*, §3.1](https://pi.math.cornell.edu/~hatcher/VBKT/VB.pdf#page=82).

Write $m=P/2$. For $m\ge2$ already the ordered two-line flags in $\mathbb F^{m+1}$ have $(x_1+x_2)^{P-2}\ne0$. Here and below restrict to the first $m+1$ coordinates, adding fixed remaining lines if needed. For an elementary test, the ordered orthogonal $j$-line flags form the transverse zero set in $(\mathbb F P^m)^j$ of the direct sum of all projection sections $\ell_i\to\ell_k$, $i<k$. Transversality follows by varying each earlier line towards each later one independently at an orthogonal tuple. The mod-two dual class is therefore
$$
 V_j=\prod_{i<k}(x_i+x_k).
$$
If $V_j h\ne0$ in the product ring, then $h$ restricts nontrivially to the flags, by the Thom identity for a transverse zero set. For $j=2$ the product to test is $(x_1+x_2)^{P-1}$, in which $x_1^m x_2^{m-1}$ has coefficient one as $P$ is a power of two. The degree $d(P-2)$ term of $w(N(E))^{-1}$ thus forces the complementary bundle to have at least that rank. This proves the first bound, including the trivial $P=2$ case by rank alone.

## Two unordered pairs

For a fixed ordered eigenflag, restrict the vector of homogeneous summands to the corresponding diagonal variables. Every component vanishes when any two variables coincide, and hence is divisible by the Vandermonde. By degree it is a scalar multiple. The scalar vector is a continuous unit vector of the flag, alternating under label permutations. In particular over the quotient allowing independent swaps of lines one and two and of lines three and four, the product sign line embeds into the trivial $L$-plane. This is an ordinary real line bundle. Its first class $\alpha$ satisfies $\alpha^L=0$ by the classifying map to $\mathbb R P^{L-1}$.

The quotient in question fibers over the partial flag of two ordered orthogonal $\mathbb F$-planes $E_1,E_2$ and ordered remaining lines. The fiberwise description is the product of two real projective bundles $\mathbb P N(E_1)$ and $\mathbb P N(E_2)$. Indeed a nonzero trace-zero operator on a plane, modulo real scalar, specifies its two unordered eigenlines, and changing its sign interchanges their order. Write $u,v$ for the two real projective line classes. Then $\alpha=u+v$ and
$$
 u^{d+1}=a u,\qquad v^{d+1}=b v,\qquad
 a=w_d(E_1),\quad b=w_d(E_2).
$$
The normal bundle formulas descend by injectivity on pulling back to ordered flags. All $u^i v^j$, $0\le i,j\le d$, form a free basis over the base cohomology.

For $d=1$ the first bound already suffices. For $d=2,4$ every binomial coefficient at exponent $dP-1$ is odd. The coefficient of $u^d v^{d-1}$ in $(u+v)^{dP-1}$ is
$$
 h_{P-2}(a,b)=\sum_{i=0}^{P-2} a^i b^{P-2-i},
$$
since the contributing exponents of $u$ are $d,2d,\ldots,(P-1)d$. When $n=4$ the two planes are complementary, so $a=b$ and the displayed coefficient is $a^2\ne0$ by the two-line test. For $n\ge5$ it remains to check the four-line test
$$
 V_4\,h_{2m-2}(x_1+x_2,x_3+x_4)\ne0
 \quad\bmod (x_1^{m+1},\ldots,x_4^{m+1}),
 \qquad m=P/2\ge4 .
$$
This suffices by pulling back to ordered lines, first restricting the four lines to $\mathbb F^{m+1}$ and completing the flag in their complement.

Take the monomial with exponents $(m,m-1,3,2)$. The Vandermonde $V_4$ contributes exponent permutations $(p,q,r,s)$ of $(0,1,2,3)$. The remaining exponents
$$
 m-p,\quad m-1-q,\quad 3-r,\quad 2-s
$$
must be nonnegative and have disjoint binary supports within each of the two pairs. Indeed the coefficient in each binary-power factorization of a binomial power is one exactly in this case. For $m\ge8$, $p>0$ would force the first two exponents to share the bit $m/2$. With $p=0$ the surviving permutations are $0132,0231,0312$. For $m=4$ four further permutations survive, $1302,1320,3102,3120$. The coefficient is odd either way. Thus $\alpha^{dP-1}\ne0$, proving the stronger bound.

## Germs

At a matrix with multiplicity blocks $n_i$, even a formal sum of squares restricts to block perturbations. Its first nonzero homogeneous degree on this subspace is twice $\sum_i\binom{n_i}2$ for the discriminant, with leading term a positive constant times $\prod_i\Delta_{n_i}$. For each block one can specialize all the others to simple fixed spectra and obtain its polynomial sum of squares, then apply the same bounds with $n=n_i$. The same applies to a positive unit times the discriminant, since only the value of that unit enters the leading form. When two blocks are both present, the sign lines on their respective flag quotients tensor and their first classes add, which can sharpen an individual bound. No assertion of optimal length for arbitrary germs is made here.


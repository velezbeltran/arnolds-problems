# [1988-24](../../../catalog/1988/1988-24.json) · Two quaternionic triples require at least seventeen squares

**29 December 2026 UTC · Supplementary candidate lower bound.** Use the quaternionic Hermitian eigenvalue convention in [13-flag](13-flag.md). For a germ at a matrix with two distinct eigenvalues each of quaternionic multiplicity at least three, the minimum length is at least seventeen. The point is to go beyond the sixteen given by the ordinary mod-two test at two triples. The first remaining step is independent verification of the generalized cohomology argument. I do not claim an exact minimum here.

## The line obstruction

By restriction to two independent triple blocks with any remaining directions simple within their original clusters, as in the [draft](../paper.tex), a putative length sixteen gives a polynomial sum of sixteen squares for $\Delta_3(A)\Delta_3(B)$. More explicitly, take the first homogeneous term of the restricted series product at the original clusters. In that polynomial identity, specialize all other clusters to simple fixed spectra, and within each of two selected clusters place a variable triple at zero with the other entries distinct nonzero constants. Take the leading term in the two triples, absorbing a positive constant. The same argument works for smaller lengths by padding.

For each triple let $X=\mathbb P_\mathbb R N(E)$, where $E$ is the quaternionic orthogonal complement of a variable line in $\mathbb H^3$ over $\mathbb H P^2$ and $N(E)$ is its rank-five bundle of traceless self-adjoint endomorphisms. Write $\ell$ for the tautological real line of $X$. Applying the mixed derivative test of the draft to the two rank-one projectors (the other two eigenvalues both zero) embeds $\ell\boxtimes\ell$ in a trivial sixteen-plane over $X\times X$. Indeed the coefficient of bidegree $(2,2)$ in the discriminant product is a positive constant times the product of squared normal norms. Thus some map to $\mathbb RP^{15}$ would pull the tautological real line back to $\ell\boxtimes\ell$.

## Brown–Peterson input

Use complex oriented Brown–Peterson cohomology at two with coefficients
$$
 R=BP^*(\mathrm{pt})=\mathbb Z_{(2)}[v_1,v_2,\ldots],
 \qquad |v_i|=-2(2^i-1).
$$
The needed facts about the orientation and formal group are [Hazewinkel, *Constructing formal groups III*, §§2.2, 3.1, pp. 2–3](https://ir.cwi.nl/pub/10012/10012D.pdf#page=3). In particular its logarithm starts with $z+(v_1/2)z^2+(v_1^3/4+v_2/2)z^4$. For the associated two-series
$$
 [2](z)=2z+c_1z^2+c_2z^3+c_3z^4+\cdots
$$
this gives $c_1=-v_1$, $c_2\in \mathbb Z_{(2)}v_1^2$, $c_3\equiv-7v_2\bmod (v_1^3)$. The last assertion follows by setting $v_1=0$ and comparing the degree-four terms in $\log([2](z))=2\log(z)$. We only need odd coefficients on the indecomposables $v_1,v_2$.

Let $z=c_1^{BP}(\ell_\mathbb C)$ on $X$, and $x,y$ its two pullbacks. We have $[2](z)=0$ since the square of this line is trivial, hence the formal inverse of $z$ is $z$. The formal sum $x+_F y$ is consequently $(x-y)$ times a unit: $F(X,[-1]_F Y)$ vanishes on $X=Y$ and starts with $X-Y$. All evaluations truncate by filtration. If the map above existed then $(x-y)^8=0$, since the eighth power of the degree-two first class on $\mathbb RP^{15}$ is zero by dimension and connectivity. We prove instead $x(x-y)^8\ne0$.

## The module and the external product

The ordinary two-local cohomology of $X$ is concentrated in even degrees. As an additive group it consists of the free classes of the base in degrees $0,4,8$, and one class of order two in each even degree from $2$ through $12$. To check this, the fiber $\mathbb RP^4$ has only $H^0$ free and $H^2,H^4$ of order two. The ordinary cohomology spectral sequence has no differentials by parity since the base is simply connected with cohomology in degrees $0,4,8$. All the indicated torsion classes are realized by the powers of $c_1(\ell_\mathbb C)$. Indeed their reductions are $\alpha^{2i}$ for $\alpha=w_1(\ell)$, and $\alpha^{12}\ne0$ by $\alpha^5=h\alpha$ and $h^2\ne0$ for the generator $h\in H^4(\mathbb H P^2;\mathbb F_2)$. This is the rank-five projective bundle calculation in [13-flag](13-flag.md). The integral powers have order dividing two by tensor squaring. They therefore split all possible additive extension problems in the ordinary spectral sequence.

The Atiyah–Hirzebruch spectral sequence for $BP^*(X)$ likewise collapses by parity. As a graded $R$-module we have the direct sum of three shifted free copies (degrees $0,4,8$) and the following module:
$$
 M=R\{z,z^2,\ldots,z^6\}/
 \big\langle z^{i-1}[2](z)\ \bmod z^7:1\le i\le6\big\rangle_R.
$$
Indeed choose lifts of the three ordinary free generators in their skeletal filtrations. The BP powers lift the torsion generators by normalization of the complex orientation. The displayed relations hold by tensor squaring and $z^7=0$ by dimension. The generators suffice by finite filtration. For injectivity take a purported relation in the least filtration appearing, sorting the listed generators by their ordinary cohomological degrees. The associated graded forces its free coefficients to vanish and its powers' coefficients to be divisible by two. Subtract the displayed relations to clear the latter coefficients, increasing the least filtration. This terminates. The relation matrix is triangular with diagonal two, so in particular this module has a free resolution of length one.

For clarity, the necessary consequence is that the external product $BP^*(X)\otimes_R BP^*(X)\to BP^*(X\times X)$ is injective. Here is a spectrum-level justification to avoid assuming a general Künneth isomorphism. Denote the stable dual of $X_+$ by $DX$. The finite free presentation above is realized by a sequence of maps
$$
 F_1\longrightarrow F_0\longrightarrow BP\wedge DX
$$
where the $F_i$ are finite sums of suspensions of $BP$. For the first map use multiplication by the coefficient matrix; for the second use the representative generator maps on spheres, extended by the $BP$ multiplication. The composite is null because the relations vanish on spheres and multiplication is homotopy associative. The induced map of the cofiber of the first arrow to $BP\wedge DX$ induces an isomorphism on homotopy groups by injectivity of the relation matrix and the presentation, hence is an equivalence. Smash this cofiber sequence with $DX$. The first arrow now presents the tensor product on homotopy groups, and exactness injects its cokernel into the groups of $BP\wedge DX\wedge DX$. These are the cohomology of the product since $X$ is a finite complex. The second arrow is precisely external multiplication by the chosen generators. In particular $M\otimes_R M$ injects into the product cohomology.

## Low-degree test

In degree $18$ of $M\otimes_R M$ write $x^i y^j$ for the tensor of the corresponding powers, $1\le i,j\le6$. Define an additive functional to $\mathbb Z/4$ on the free generators with coefficients in $R$ by the following values and extend $\mathbb Z_{(2)}$-linearly.
$$
\begin{array}{c|c}
 x^5 y^4,\ x^4 y^5 & 1\\
 v_1 x^i y^j,\quad i+j=10 &2\\
 v_2 x^6 y^6 &2\\
 \text{all other degree-18 coefficient monomials}&0.
\end{array}
$$
This descends. For relations beginning with $2x^iy^j$ and $i+j=9$, the two central cases $(5,4),(4,5)$ give $2$ from the leading term and $2$ from $c_1$ in either variable. For $(6,3),(3,6)$ the relation in the saturated variable gives zero. In the other variable $c_1$ and $c_3$ each give $2$. When $i+j>9$ the coefficient multiplier has positive weight, so the leading term contributes at most twice two, and all higher terms are products of positive-weight coefficients, killed by the test. No smaller $i+j$ can enter since $R$ is nonpositive in cohomological degrees.

The test on $x(x-y)^8$ gives $70-56\equiv2\bmod4$ from the central terms, proving the desired nonvanishing. This rules out sixteen squares. The construction only addresses the length bound, not a geometric classification of maps to projective spaces.


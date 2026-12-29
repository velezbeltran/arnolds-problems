# [2002-8](../../../catalog/2002/2002-8.json) · Sharp logarithmic growth of the expected number of rows

**2026-12-29 UTC · Candidate proof.** Fix an irreducible block order of inversion rank $r\ge4$. Sample uniformly from ordered positive lengths of total $N$. Write $H$ for the number of site cycles. I claim
$$
 \mathbb E_N H\asymp_\pi\log N
$$
at **every** sufficiently large total. The upper bound follows from the shortest-row bound in [the manuscript](../paper.tex), §6. The proof below only uses the balanced path selection and height multiplicity of [11-incidence](11-incidence.md), §§2–3, and elementary congruence counting. It needs neither the incidence transfer nor the finite-cover result. A leading coefficient is unresolved.

## A terminal order permitting fixed sites

Use top and bottom labels as in the manuscript. At least one right endpoint $w$ has at least two letters after it in the opposite row. Otherwise both terminal pairs consist of the same two letters, contradicting irreducibility for $k>2$. Interchange the rows for the description if needed, which inverts an exchange and changes no cycles. Suppose $w$ ends the top row. In the bottom suffix after $w$ find $i,j$ in that order with $j$ before $i$ on top. If the suffix is increasing in top order, one top win rotates its last letter to the front, producing such a pair. Fix this path of length zero or one, with inverse length matrix $A$, to the chosen terminal order. Denote its skew matrix by $\Omega$. The row at $i$ has entries of opposite signs at $w,j$. In particular $\Omega_{iw}=\pm1$ and the hyperplane
$$
 L=\{x:(\Omega x)_i=0\}
$$
contains a strictly positive vector. Every site of the $i$th block of a terminal exchange in this hyperplane is fixed.

A complete cycle of wins by $w$ restores the terminal order. Its inverse matrix is $I+e_w v^t$ where $v$ is the indicator of the entire opposite suffix. Thus $u$ repetitions have matrix $D_u=I+u e_wv^t$ with $D_u e_i=e_i+u e_w$. Each such matrix preserves the terminal skew form since the order returns. In particular, writing $t=\Omega e_i$, we have
$$
 D_u^{-t}t=\Omega(e_i+u e_w)=:t_u .
$$

## Selecting many primitive restrictions

By balanced path selection, for every sufficiently large real $R$ there are disjoint loop cones at the initial order whose inverse products $B$ have height columns $B^t\mathbf1$ between $\delta R$ and $CR$ in every coordinate and cover at least half the initial simplex. There are $\gg R^k$ such paths, since each has normalized volume $1/\prod_j(B^t\mathbf1)_j$. Append the fixed path $A$ to each. Their cones remain disjoint. Write $c=A^tB^t\mathbf1$. For constants independent of $R$ the entries of $c$ are still comparable to $R$, and these primitive columns lie in finitely many affine translates of the same rank-$r$ plane with multiplicity $O(R^{k-r})$. This follows by applying the fixed unimodular $A^t$ to the height multiplicity result.

I claim there is a bounded $u\ge0$, possibly depending on $R$, for which $\gg R^k$ of the paths satisfy
$$
 \gcd\{\text{all two-row minors of }(D_u^tc,t)\}=1.
$$
Here $(D_u^tc,t)$ is the two-column matrix. Multiplication by $D_u^{-t}$ preserves the gcd, so failure at a prime $p$ means $c$ is proportional modulo $p$ to $t_u$. Both are nonzero there. The two columns $\Omega e_i,\Omega e_w$ have a unit minor on rows $i,w$. Thus, for any fixed $c$ and $p$, at most one residue of $u\bmod p$ is forbidden.

Fix an integer $D\ge2$ and average $u$ over the integers from zero through $\prod_{p\le D}p-1$. For each $c$ the fraction passing the tests through $D$ is at least $\prod_{p\le D}(1-1/p)\ge1/D$, by comparison with the telescoping product over all integers $2,\ldots,D$. For each fixed $u$, bound the loss at larger primes by projecting $c$ onto $r$ coordinate positions injective on its plane. Each projected column has multiplicity at most $O(R^{k-r})$ including all translates. For $D<p\le R$, membership in a fixed line modulo $p$ allows at most $p$ projected residues, even if projection loses rank mod $p$. Each residue gives $O((R/p)^r)$ projected integer points, so the number of paths lost is
$$
 O\bigg(R^k\sum_{p>D}p^{1-r}\bigg)=O(R^k D^{2-r}).
$$
The implied constant is independent of $u,D$. For $p>R$ each projected residue gives only $O(1)$ points. There is a nonzero minor of $(c,t_u)$ since $D_u^tc$ is positive and $t$ has zero $i$th entry and is nonzero. Its size is $O_u(R)$, so only primes through $O_u(R)$ matter. Summing $O(p R^{k-r})$ over that range costs $O_u(R^{k+2-r})=o(R^k)$. This last estimate is uniform over the fixed finite list of $u$ after $D$ is chosen. Since $r\ge4$, choose $D$ large enough that the first loss is smaller than half the guaranteed surviving count after small primes. Averaging then proves the claim for large $R$.

## Fixed-total lower tail

Choose a good $u$ as above, put $c'=D_u^t c$, and let $M=N/R$. The entries of $c'$ lie between fixed positive multiples of $R$. On each good path choose positive integral terminal lengths satisfying
$$
 (c')^tb=N,\qquad t^tb=0,\qquad b_i\ge c_0 M ,
$$
where $c_0$ is a sufficiently small fixed constant. There are $\gg M^{k-2}/R$ such choices uniformly when $R/M\to0$. Here are details of the lower bound. Take one fixed strictly positive real vector in $L$ and rescale it to satisfy the first equation. All its coordinates are between fixed multiples of $M$. Eliminate coordinates $i,w$, whose determinant has absolute value $c'_i\asymp R$ by $t_i=0$ and $|t_w|=1$. The slopes of the eliminated coordinates in terms of the others are uniformly bounded, since every minor is $O(R)$. Thus a cube of side comparable to $M$ in the free coordinates keeps all lengths positive and $b_i\ge c_0M$. The gcd-one condition says the two equations map $\mathbb Z^k$ onto $\mathbb Z^2$ by Smith reduction. The free integral projections therefore form a nonempty coset of index $c'_i$ containing the step lattice of spacing $c'_i$ after translation, by reducing modulo the subgroup generated by the two eliminated columns. Complete boxes of side $c'_i$ in the free cube give the asserted lower bound.

Each choice lifts to a composition $a=BAD_u b$ of total $N$ inside its original disjoint cone. First return preserves the cycle count, so $H(a)\ge b_i\ge c_0 M$. Summing over good paths and dividing by the total composition count yields
$$
 \Pr_N(H\ge c_0 M)\gg
 \frac{R^k M^{k-2}}{R N^{k-1}}=\frac1M .
$$
This estimate holds uniformly, for example throughout $N^{2/3}\le M\le N^{3/4}$. Summing the tail over dyadic bins with endpoints in that interval gives the logarithmic lower bound. In particular the uniform $O(1/B)$ tail cannot be replaced by a uniform $o(1/B)$ bound, despite tightness of the row count. The same examples give lower bounds of the right order for the shortest row on this range by $H\min q_i\le N$.

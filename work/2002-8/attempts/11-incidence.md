# 2002-8. A pointwise transfer from residue averages

29 December 2026 UTC. Candidate proof for the higher-rank fixed-total question, [catalog record](../../../catalog/2002/2002-8.json) and pp. 144, 626. This document is separate from [the frozen paper](../paper.tex). The aim is a theorem for each prescribed irreducible permutation of rank $r\ge4$. No passage from adjacent cumulative asymptotics is assumed.

## 1. Bilinear incidence lemma

Fix a rational $r$-plane $V\subset\mathbb R^k$, $r\ge4$, and finitely many fixed translates. Let $R,M\to\infty$, $N=RM$ integral,
\[
 R^2/M\to0,\qquad M/R^{r-1}\to0.
\]
Let $\mathcal C$ be any multiset of primitive positive integral columns $c$ in the translates with $\delta R\le c_i\le CR$ and multiplicity at most $CR^{k-r}$. Constants throughout may depend on the fixed data $k,V,\delta,C$ and the translates. For $0<\eta<1/2$ and integer $Q\ge1$ put
\[
 F(b)=R^{-k}\sum_{c\in\mathcal C} N\,\mathbf1_{c^tb=N},\qquad
 G(b)=R^{-k}\sum_{c\in\mathcal C}\frac{Q}{2\eta}
 \mathbf1_{c^tb\equiv N\bmod Q}\mathbf1_{|c^tb/N-1|<\eta}.
\]
For every $\epsilon>0$ there is $D$ such that for any fixed $Q$ divisible by $1,\ldots,D$,
\[
 \limsup_{\eta\downarrow0}\limsup_{N\to\infty}
 M^{-k}\sum_{b\in\mathbb N^k}|F(b)-G(b)|^2\le\epsilon ,
\]
uniformly in the multiset (here $\mathbb N$ starts at one). In the proof enlarge the summation to all $b\in\mathbb Z^k$ with a nonnegative smooth compactly supported weight $\psi(b/M)$ equal to one on $[0,2/\delta]^k$. This bounds the original sum since all nonzero contributions with $b>0$ lie in that cube.

**Proof.** There are $O(R^k)$ elements counted with multiplicity, by projection to $r$ coordinates independent on $V$. Let $F_c,G_c$ denote the summands before $R^{-k}$. The diagonal pairs are just $c=d$ by primitivity and positivity. Their total normalized squared-error contribution is
\[
 O_{\psi,Q,\eta}\big(R^{-r}(N+1)\big)=o(1).
\]
Indeed a single equation $c^tb=N$ has $O(M^{k-1}/R)$ solutions in the support by solving for one coordinate and counting complete residue boxes in the others (primitivity and $M\gg R$). The single-pair $G_c^2$ average is bounded at fixed $Q,\eta$.

For independent $c,d$ set $A=(c,d)^t$, $J=\|c\wedge d\|_2/R^2$, and $\Delta$ the gcd of the two-row minors. Let $I(s,t)$ be the smooth density of the pushforward of $\psi(y)\,dy$ by $y\mapsto Ay/R$. It is $O(1/J)$ since we can eliminate two coordinates with largest absolute minor $L\asymp_k JR^2$. Its first derivatives are uniformly bounded for $J$ bounded away from zero. Write $\chi_l$ for the indicator that $A b\equiv(N,N)\bmod l$ has an integral solution. Smith reduction has elementary divisors $1,\Delta$ since $c$ is primitive. Thus for $q=\gcd(Q,\Delta)$ the image mod $Q$ has index $q$, and $\chi_Q=\chi_q$. Exact solvability over $\mathbb Z$ without positivity is equivalent to $\chi_\Delta=1$.

With brackets denoting $M^{-k}\sum_b\psi(b/M)$ applied to the indicated product, one has
\[
\begin{aligned}
 \langle F_c F_d\rangle&=\Delta\chi_\Delta I(1,1)+o(1),\\
 \langle F_c G_d\rangle&=\frac{q\chi_q}{2\eta}\int_{|t-1|<\eta} I(1,t)\,dt+o(1),\\
 \langle G_c G_d\rangle&=\frac{q\chi_q}{4\eta^2}
 \int_{|s-1|,|t-1|<\eta} I(s,t)\,ds\,dt+o(1).
\end{aligned}
\]
Here the additive errors are uniform on $J\ge j_0,\ \Delta\le D_0$ for any fixed $j_0>0,D_0,Q,\eta$. The mixed reversed product interchanges coordinates. All four product averages are bounded above by $O(\Delta/J)$ for sufficiently large $N$ at each fixed $Q,\eta$, with the implied constant independent of these two parameters.

Here are details including the uniform majorant. For the first product solve the pair of equations for the two coordinates of the largest minor. In the other $k-2$ variables the solvable set is empty or a lattice coset of index $L/\Delta$ containing the step lattice of spacing $L$ after translation: the remaining columns generate the full image modulo the two chosen columns. Each cube of side $L$ therefore has solution fraction $\Delta/L$ when feasible. The solved coordinates are affine functions of the others with slopes bounded by one in absolute value by maximality of the minor. The resulting Riemann sum has error $O((\Delta/J)L/M)$, by uniform Lipschitz continuity after scaling the free coordinates by $M$. Indeed the free integral of $\psi$ at the solved coordinates is $(L/R^2)I(1,1)$, and $N^2/M^2=R^2$. This gives the stated first formula and its bound.

For the mixed product solve $c^tb=N$ using one coefficient $c_i\asymp R$. The projection of its integral kernel to the remaining coordinates has index $c_i$. Imposing the second congruence costs an additional factor $Q/q$ when compatible: the image of $d^t$ on $\ker_{\mathbb Z}c^t$ is $\Delta\mathbb Z$ by unimodular reduction of the primitive first row. Compatibility of one exact equation and one congruence is the same as compatibility modulo $Q$ because a solution to $c^tb\equiv N$ can be adjusted by a multiple of $Q$ to satisfy the exact equation. Cubes of side $Qc_i$ count the combined coset exactly. In the free coordinates the cutoff on $d$ gives a slab with two flat faces. Inside a fixed bounded cube the volume of the boundary neighborhood of width $O(QR/M)$ is $O(QR/M)$ independently of face direction. Consequently the error is $O_{Q,\eta}(R/M)$, uniformly even for small $J$. The free integral equals $(c_i/R)\int I(1,t)\,dt$ on the stated interval. This proves the mixed formula. For the last product count residue cubes of side $Q$ in $k$ dimensions, with fraction $q\chi_q/Q^2$. The same flat-face estimate gives $O_{Q,\eta}(1/M)$ error. The majorants now follow by the bound on $I$, since $J$ is bounded above and $\Delta\ge1$.

It remains to control exceptional pairs uniformly. Write $H=\|c\wedge d\|_2/\Delta$, the covolume of the saturated two-plane lattice, so the majorant is $R^2/H$. If $J<1/D$ or $\Delta>D$, then $H\le C_1 R^2/D$. Project onto $r$ integer linear coordinates, injectively on $V$, preserving independence of this pair. A finite list suffices: for each orthonormal pair spanning a two-plane, a generic real projection is injective on both it and $V$. Approximate by a rational matrix, clear denominators, and take a finite subcover of the compact Grassmannian. Assign each pair to one such projection. Projected vectors have length $O(R)$, each with multiplicity $O(R^{k-r})$ including the finitely many translates. Their saturated plane determinant $H'$ is at most $O(H)$: project a lattice basis of the original saturated plane and saturate again. Thus $R^2/H\ll R^2/H'$, and $H'\ll R^2/D$ on all exceptional pairs.

In $\mathbb Z^r$ the number of saturated two-plane lattices of determinant at most $X$ is $O_r(X^r)$. For completeness take a shortest nonzero vector of length $a$, necessarily primitive in its lattice. Complete it to a basis and reduce the projection of the second vector along the first to absolute value $\le a/2$. Its perpendicular length is then $\ge\sqrt3\,a/2$ and at most $X/a$. Thus $a\ll\sqrt X$. At dyadic $a\asymp A$ there are $O(A^r)$ first vectors, and $O(A(X/A)^{r-1})$ second vectors by thickening the cylinder by unit cubes. Sum $O(A^2 X^{r-1})$ over the dyadic range. For a plane containing two independent vectors of size $O(R)$ the above reduced basis has both lengths $O(R)$, so at most $O(R^2/H')$ lattice points in the ball by thickening with its fundamental parallelogram.

Consequently after both multiplicity factors and $R^{-2k}$ the exceptional contribution at dyadic $H'\asymp Z$ is
\[
 O\!\left(R^{-2r} Z^r (R^2/Z)^2 (R^2/Z)\right).
\]
Summing through $O(R^2/D)$ gives $O(D^{3-r})$. On all remaining pairs, $q=\Delta$ when $Q$ is divisible by $1,\ldots,D$, so the four terms cancel up to $O_D(\eta)+o(1)$ by uniform differentiability. This proves the lemma.

## 2. Multiplicity of terminal heights

Use labelled Rauzy paths from a fixed irreducible order $\pi$ on $k$ symbols. Let $B$ be the inverse length product and $c=B^t\mathbf1$ the terminal height column. This is primitive by unimodularity. At any fixed terminal state, all such $c$ lie in finitely many translates of the image of its inversion matrix. Moreover after discarding a set of initial directions of arbitrarily small Lebesgue measure, one may group paths by a finite initial prefix so that at each $c$ with all entries $O(R)$, their number is $O(R^{k-r})$, $r=\operatorname{rank}\Omega$. The rank is preserved since $\Omega'=B^t\Omega B$, as checked in [11-residues.md](11-residues.md). Here is a combinatorial argument which does not require $\mathbf1\in\operatorname{im}\Omega$.

Keep integer coordinates $z_i,p_i$ with $c_i=z_i-p_i$, $z_i\ge0$, $p_i\le0$. Initially $c_i=1$, $z_i=1$ only for the bottom first letter and zero elsewhere. Always $z=0$ at the top first letter and $p=0$ at the bottom first letter. At a top win say of $A$ over $b$ the height $c_b$ increases by $c_A$. Keep $z$ unchanged, decreasing $p_b$ by $c_A$. At a bottom win keep $p$ unchanged, increasing the loser's $z$ by the winner's height. These rules are symmetric under exchange of rows and $(z,p)\mapsto(-p,-z)$.

Use $A,b$ for the two last letters (top and bottom), and $T(i),D(i)$ for the respective immediate successors when defined. Record the defects
\[
 d_i=z_{T(i)}-p_{D(i)}-c_i\quad(i\ne A,b),\qquad
 s_T=p_{D(A)}+c_A,\quad s_D=z_{T(b)}-c_b,\quad d_*=s_T-s_D .
\]
Initially $|d_i|\le1$ and $s_T=0$, $s_D\in\{-1,0\}$. These bounds on the **defects** persist. In a top win the new $s_T'=p_b$ (old value). If $P$ was the bottom predecessor of $b$ and $P\ne A$, the new last bottom letter is $P$, so $s_D'=z_{T(P)}-c_P=p_b+d_P$. The new interior defect at $b$ is $z_{T(b)}-p_{D(A)}-c_b-c_A=-d_*$. Other interior defects are unchanged. If $P=A$, the bottom order stays put, and $s_D'=s_D-c_A$ while $s_T'=s_T-c_A$. This preserves the endpoint defect. Symmetry proves the bottom rule.

At a fixed terminal order the equations prescribing the defects with the two first coordinates fixed are linear in $(c,z)$. Their homogeneous solutions are exactly
\[
 z_i=\sum_{j\text{ before }i\text{ on top}}\tau_j,\qquad
 p_i=\sum_{j\text{ before }i\text{ on bottom}}\tau_j,\qquad c=-\Omega\tau .
\]
Indeed set the two terminal after-prefixes equal to the common $s_T=s_D$. For every label, the increment of the top prefixes then equals the increment of the bottom prefixes by the interior equations and terminal definitions. These increments give $\tau$. Conversely the displayed equations imply vanishing defects. This proves the assertion about finitely many translates, since the defects have only finitely many possible values. At a given $c$ the solution space for $z$ has dimension $k-r$ whenever nonempty for the prescribed defects. Since $0\le z_i\le c_i$, projection on independent coordinates gives at most $O(R^{k-r})$ integral possibilities.

It remains to justify reconstruction of paths. Call a prefix strict when $z_i>0$ away from the top first letter and $p_i<0$ away from the bottom first letter. This persists. Once strict, a subsequent top win has $s_T'=p_b<0$, hence $s_D'\le0$ by the defect bound. A bottom win has $s_D'>0$ and $s_T'\ge0$ by symmetry. Thus from terminal data we know the last winner side. The loser is just after the winner in the opposite row. Undoing this move recovers the preceding order, heights and prefix coordinates. For a prescribed strict initial prefix we stop at its height sum, which strictly decreases backwards. This proves the multiplicity bound for each such family.

To obtain strictness, expose the top first letter as bottom last and let it win $k-1$ times, rotating the other top labels. Every nonfirst top label then has positive $z$. Do the symmetric operation with the bottom first letter. Such exposures are possible by the reachability argument of [11-residues.md](11-residues.md) at any irreducible state. Append a return path to the original state. Projective recurrence and ergodicity as in [Viana, Lemma 4.16 and Corollary 4.27](https://w3.impa.br/~viana/out/ietf.pdf) ensure this word occurs almost surely. Except for an arbitrarily small set, strictness is therefore reached within a fixed number $J$ of steps. Use each length-$J$ strict prefix as a separate family. The excluded set at this stage is a finite union of cones up to null boundaries, and its ordinary grid proportions also converge to its Lebesgue proportion.

## 3. Choosing the induction scale

Use a fixed positive loop product $P$ at the initial state, constructed in [11-residues.md](11-residues.md). We use the scale selection of [15-density.md, final section](../proofs/15-density.md). For each $\epsilon>0$, uniformly for large $R$, one has disjoint open path cones covering all but $O(\epsilon)$ of the initial unit simplex in normalized Lebesgue measure. Each ends at the initial state, has a strict prefix of bounded length, and obeys $\delta R\le c_i\le CR$ with constants depending on $\epsilon$. To recall the argument, the projective suspension with roof the log decrease of total length has a finite invariant measure equivalent to simplex measure times age on the roof intervals. This is the projection of the finite pre-stratum measure, as detailed in the cited note. Each roof is in $(0,\log 2]$ off ties. Start a uniform simplex point with uniform conditional age in its roof interval. Its images are uniformly absolutely continuous with respect to invariant probability. At time $\log R$ the probability of not encountering a completion of $P$ in the next time $K$ is therefore uniformly small as $K$ grows, by recurrence and ergodicity. The corresponding inverse product $B$ has column sum ratio bounded in terms of $P$. The total of $B^{-1}x$ at completion is between $1/(2e^K R)$ and $1/R$, and $c^t B^{-1}x=1$. Thus the claimed bounds hold. Take the first completion satisfying the height bounds, which depend on the path alone. This gives disjoint cones. Discard the nonstrict prefixes from §2. Height sums strictly increase so there are finitely many chosen paths for each $R$.

Choose now $R=N^\theta$, $1/r<\theta<1/3$, $M=N/R$. The cone of each path contains exactly as many positive integral input compositions of total $N$ as there are positive $b$ with $c^tb=N$. Every such $b$ lifts, with strict comparisons on that path, since the inverse matrices add positive lengths. The count is uniformly
\[
 \frac{N^{k-1}}{(k-1)!\prod_i c_i}\big(1+O_{\epsilon}(R/M)\big).
\]
Indeed eliminate a coordinate $i$, requiring one congruence modulo $c_i$ on the others. Each box of side $c_i$ contains exactly fraction $1/c_i$ solutions by primitivity. The projected simplex has side scales comparable to $M$, and boundary boxes cost relative $O_\epsilon(R/M)$, counting full-box congruence solutions to bound their contribution. The normalized volume of the path simplex is $1/\prod_i c_i$, by unimodularity and integration over all totals below one. Summing the counts of these disjoint cones proves that only $O(\epsilon)+o(1)$ probability is discarded, without counting lattice points on the omitted moving boundaries separately.

**Alternative to prefix truncation.** In fact the multiplicity bound holds for all paths. When the last winner is ambiguous one must have $s_T\le0\le s_D$ at the terminal state since a top win has $s_T'=p_b$ and a bottom win $s_D'=z_A$. Then $|d_*|\le1$ implies that the actually increased coordinate among $z_i,-p_i$ previously had value at most one. Each of the $2k$ nondecreasing integral coordinates increases at most twice from such a value. A reverse tree of valid histories has at most two children per node and at most $4k$ branching nodes along any path, hence at most $2^{4k}$ leaves. The tree is finite because the sum of heights decreases. This argument of the independent reviewer in slot 14 removes any need to truncate at $J$.

## 4. The pointwise transfer theorem

Write $X(a)$ for the sorted normalized cycle lengths of the permutation, padded with zeros, and $H(a)$ for the cycle count. Take a real test $f(a)$ of absolute value at most one, and write
\[
 E_N(f)=\binom{N-1}{k-1}^{-1}\sum_{a>0,\ |a|_1=N}f(a).
\]
Here are sufficient hypotheses on the given irreducible pattern of rank at least four.

1. For every modulus $Q$ and residue $v$, the average of $f$ among positive integral $b\equiv v\bmod Q$ in $MU$ tends as $M\to\infty$ to a number $f_Q(v)$ independent of the bounded positive-volume Jordan region $U$.
2. For every compact box of terminal scaled lengths, the maximum of $|f(Bb)-f(b)|$ over the selected loop paths with $\delta R\le(B^t\mathbf1)_i\le CR$ tends to zero in probability on the $1/M$ grid of the box. Also $f_Q(Bv)=f_Q(v)$ for each fixed loop $B$.

Under these hypotheses put
\[
 P_Q(N)=Q^{1-k}\sum_{v:\ \mathbf1^t v=N\bmod Q} f_Q(v).
\]
Then
\[
 \lim_{j\to\infty}\ \limsup_{N\to\infty}
 \big|E_N(f)-P_{j!}(N)\big|=0. \tag{1}
\]
In particular $P_{j!}$ converges **uniformly** as a function on the profinite integers, to a continuous function $P$ and $E_N(f)=P(N)+o(1)$ at individual totals. This last assertion follows since the sup norm of the difference of two periodic functions equals the limsup along positive integers. Each simultaneous residue modulo their common period is attained arbitrarily far out.

**Proof.** Fix the tolerated loss $\epsilon$ in §3, then choose the path collections there at each $N$. Let $\mathcal C$ record their terminal heights with multiplicity. By §2 all hypotheses of §1 hold, since the terminal state is fixed. The weighted mass $M^{-k}\sum_{b>0}F(b)^2$ is bounded uniformly for large $N$; this follows from §1 by fixing any one sufficiently good $Q,\eta$ and using the trivial uniform bound on $G$ and its fixed compact support in $b/M$. Thus by Cauchy–Schwarz and hypothesis 2, replacing the actual statistic $f(Bb)$ by $f(b)$ on every cone costs $o(1)$ after summing all paths, since all feasible $b/M$ belong to the bounded cube of §1. Boxes touching a coordinate plane can also be exhausted from the interior, with the omitted portion negligible by the same square bound. The formula $M^{-k}R^{-k}N=N^{1-k}$ gives
\[
 E_N(f)=(k-1)!\,M^{-k}\sum_{b>0} F(b)f(b)+O(\epsilon)+o(1).
\]
By §1 and Cauchy–Schwarz on this cube we can replace $F$ by $G$ with arbitrarily small error, for every sufficiently divisible fixed $Q$, on taking small fixed $\eta$ and then large $N$. The constants in §1 may depend on the earlier $\epsilon$, which is held fixed.

For the latter sum the relevant positive region for path height $c$ is
\[
 U_{c/R}=\{y>0: |(c/R)^ty-1|<\eta\}.
\]
Hypothesis 1 applies uniformly to these regions at fixed $Q,\eta$, since $c/R\in[\delta,C]^k$. Indeed one may use a finite net and bound the symmetric differences by slabs of arbitrarily small width about the two faces of the net regions. Unrestricted grid counting bounds the error, since $|f|\le1$. For each $c$ the congruence is $c^tv=N\bmod Q$. By unimodularity $v\mapsto Bv$ takes this set bijectively to $\mathbf1^tv=N\bmod Q$, with unchanged $f_Q$ by hypothesis 2. Consequently
\[
\begin{aligned}
 (k-1)!M^{-k}\sum_{b>0} G(b) f(b)
 &=P_Q(N)\frac{(1+\eta)^k-(1-\eta)^k}{2k\eta}
     \sum_{c\in\mathcal C}\frac1{\prod_i c_i}+o(1).
\end{aligned}
\]
Here we used $\operatorname{vol}(U_{c/R})=R^k((1+\eta)^k-(1-\eta)^k)/(k!\prod_i c_i)$ and the $O(R^k)$ bound on path count. The sum of volumes is between $1-O(\epsilon)$ and one by §3. First making the incidence error small, then $\eta$ small, gives (1) since $\epsilon$ was arbitrary.

### Transitivity

For the transitive indicator hypothesis 2 holds exactly by first return. Hypothesis 1 follows from [11-residues.md](11-residues.md) and the unrestricted cutoff input, with the reduction in [14-residue-audit.md](../proofs/14-residue-audit.md) for marked degeneracies. This route is independent of a finite-cover theorem. Let $\alpha$ be the unrestricted cutoff transitive fraction, and $S_2$ the orbit in §1 of 11-residues. Write
\[
 A_2(N)=\frac{2\#\{v\in S_2:\sum v_i=N\bmod 2\}}{|S_2|}.
\]
The resulting **individual total** formula is
\[
 T_N=\alpha A_2(N)
 \begin{cases}
 \displaystyle\prod_{p>2}\frac{1-p^{1-r}\mathbf1_{p\mid N}}{1-p^{-r}},
       &\mathbf1\in\operatorname{im}_{\mathbb R}\Omega,\\
 1,&\text{otherwise}
 \end{cases}
 +o(1). \tag{2}
\]
Indeed the residue densities are $Q^k\alpha/|S_Q|$ on the orbit and zero elsewhere. For every odd prime the orbit excludes precisely the kernel. The prefix identifications in Theorem 7.2 of the manuscript show that both rank and the dichotomy of the sum on the kernel are unchanged over every prime. If the sum vanishes there, the omitted kernel lies entirely in the zero sum class; otherwise the omitted vectors are equally distributed. Every lift of the prime orbit occurs, so higher powers give the same local factor. Chinese remaindering multiplies the factors. Absolute convergence is uniform for $r\ge4$. For a full reversal $A_2(N)=1+(-1)^N(k-3)/(k+1)$; the product occurs exactly when $k$ is even. In particular the four-block test case uses $p_1=4/9$ and $\alpha=p_1/\zeta(4)$ from the one-band result ([Zorich, Lecture 11, slide 25, PDF p. 38](https://webusers.imj-prg.fr/~anton.zorich/Lectures2026/2026_M2_11.pdf)). Whenever the kernel condition of Theorem 7.1 holds, substituting (2) in its divisor sum gives the pointwise cyclic asymptotic. The divisor tail is uniformly bounded by $\sum_{b>B} b^{1-k}$, so errors in the finitely many remaining terms vanish.

### The full normalized diagram law

For $f(a)=\varphi(H(a),X(a))$ with $\varphi$ bounded Lipschitz for discrete count and $\ell^1$ rows, hypothesis 1 is exactly the full-dimensional residue assertion of [13-fourier.md, Fixed rational frequencies](13-fourier.md), using [13-positive-law.md](13-positive-law.md). This is a separate geometric input to audit; the incidence theorem itself makes no assumption about the source of the full-dimensional limits. Hypothesis 2 uses uniform occupation of input blocks by each terminal cycle, proved in 13-positive-law under almost-everywhere unique ergodicity. More explicitly, if $\widehat b=b/|b|_1$, every terminal visit vector $u$ satisfies
\[
 \left\|u/|u|_1-\widehat b\right\|_1\le e(b)
\]
with $e(b)\to0$ in probability on the grids in question. The original cycle corresponding to it has length $c^tu$, and the total is $c^tb$. Thus its normalized length differs from $|u|_1/|b|_1$ by at most $(C/\delta)e(b)|u|_1/|b|_1$. Summation and sorting give the same bound on the entire $\ell^1$ distance. The count is unchanged exactly. This argument applies also to each fixed loop on a fixed residue class. Applying the region law on both the original and the image region proves the residue invariance in hypothesis 2.

For each coherent residue system $\rho$ choose any sequence of positive totals converging to it and tending to infinity, for instance by prescribing successive factorial residues. Theorem 6.1 of the manuscript gives tightness of $(H,X)$ jointly, and bounded Lipschitz tests determine the limit uniquely by (1). Hence there is a common limit law $K_\rho$ independent of that sequence. Its expectation of each such test is the uniform limit of the periodic predictors at $\rho$. It varies continuously in $\rho$ in weak topology. All subsequential limits arise this way by diagonal extraction. In particular one need not choose a modulus increasing with $N$ at any specified rate.

### Cyclicity for all irreducible patterns of rank at least four

Let $u_h$ denote the partition into $h$ equal parts. The answer in terms of the laws just obtained is
\[
 C_N=\sum_{h\mid N}K_N\{H=h,X=u_h\}+o(1), \tag{3}
\]
where the integer $N$ also denotes its image in the profinite integers. Each summand with fixed $h$ is a continuous function of that profinite argument before imposing the divisibility condition. This assertion requires an argument because rectangular shapes are not an open-and-closed event in row space.

First take any sequence with a joint limiting law for $(H,X)$ as $N$ tends to infinity. Retain the graph state and the widths as in the proof of Theorem 7.2 in the paper, after further extraction. The integer relations on the vector of limiting heights are almost surely exactly the relations of the graph on the seam-zero circulation space. The potential identity and its converse there show that $y_i=y_j$ if and only if $\Omega b_i=\Omega b_j$ for the corresponding visit vectors of each realization of the state. Here the right side is determined by the graph, even though the vectors themselves may vary. On all states of positive limiting probability each actual cycle length exceeds one with probability tending to one by the short-cycle bound. So all translations agree in such a rectangular limiting state and are primitive, giving $g(a)=H$ in the notation of Section 7. Conversely $g(a)=H$ forces one orbit per residue class modulo $H$, hence lengths differing by at most one. This proves convergence of $\Pr(g(a)=H=h)$ to the rectangular atom of the limiting law, along every such sequence. Apply Theorem 7.1 of the paper and sum only up to a fixed height cutoff. The $O(1/h)$ bound for the tail from Theorem 6.1 is uniform in $N$.

To see continuity of these atom probabilities on the profinite integers, approximate any convergent sequence of profinite arguments by a diagonal sequence of ordinary large totals, matching the first $j$ residues and each desired atom probability within $1/j$ at stage $j$. The preceding paragraph applies to that ordinary sequence. Thus the prediction in (3) is continuous, since divisibility is locally constant and the tails are uniformly small. This proves (3) by subsequence extraction. Along primes the formula reduces asymptotically to the transitive prediction, since heights $>1$ dividing the total would have to equal the total itself.

### Completing the direct-sum description

Here are details of how the transfer applies to arbitrary positive-composition sampling, including small ranks. They are a consequence rather than an extra input. Decompose into irreducible pieces, with block counts $s_j$. For a single irreducible rank-two piece the manuscript gives the answer. The two-run case can require the additional limiting parameter $\lim\varphi(N)/N$; we do not claim a profinite continuous law in that case. For a direct sum of at least two pieces, along $N$ tending to $\rho$ in the profinite integers:

* Draw real mass proportions $P$ with Dirichlet parameters $(s_j)$ and independently draw profinite totals $Z_j$ with uniform Haar law subject to $\sum_j Z_j=\rho$. This last description means choose all but the last independently Haar and subtract from the prescribed total.
* For each high-rank piece use its $K_{Z_j}$ independently conditional on $Z$. For a rank-two three-run piece use the three-block rectangle law from the manuscript, independent of $Z$. In a two-run piece sample an independent Haar profinite integer $U_j$. Use the rectangle $u_h$ with $h=\gcd(U_j,Z_j)$, meaning the product over primes of $p$ to the minimum of their two valuations. The gcd is finite almost surely since its probability of being divisible by any integer $d$ is $d^{-2}$. The sum of those probabilities over $d>R$ is $O(1/R)$. At a singleton put all mass in rows of vanishing normalized size.
* Multiply the rows from each piece by $P_j$ and sort the combined list. Without singletons the convergence is in distribution in $\ell^1$, jointly with the finite total number of rows. With singletons the row count diverges in probability and the topology is coordinatewise, with the singleton shares constituting the missing mass.

For justification, component totals have weights proportional to $\prod_j\binom{m_j-1}{s_j-1}$ on $\sum m_j=N$. The same polynomial Riemann sums as in Section 5, restricted to residues modulo any fixed common modulus in all but the last total, give precisely the stated product of the Dirichlet law and the finite reductions of the Haar law. This remains true with two-run pieces split into their individual run totals as separate coordinates. The first run residues then add independent Haar variables, since addition and keeping the first coordinate give an invertible integral map on each pair. Summing the split real coordinates recovers the original Dirichlet parameters. This proves the assertion for any finite list of congruence tests. The tests for a two-run piece can be truncated uniformly because the probability its gcd exceeds $R$ is $O_k(1/R)$: for each $d>R$ use the bound $O_k(d^{-2})$ for divisibility of both run totals by $d$, obtained by at most $(N/d)^2$ choices for the two, composing the remaining positive total among the other blocks, and the original composition denominator. The exceeding-gcd event is covered by the union over all $d>R$. For the other pieces component totals tend to infinity in probability. Conditioned on the totals the internal choices are independent. Uniform approximation (1) for a finite list of bounded Lipschitz test functions then gives the joint law on products of component tests. The bounds on tails of counts and compactness at bounded count ensure tightness for the nonsingleton pieces. Sorting is continuous for these finite lists and passes to the limit by truncation. Singleton sizes tend to infinity in probability since their Dirichlet proportions are positive almost surely.

This gives a specification of every limiting normalized law in these conventions, conditional on the full-dimensional residue inputs cited above. It does not give finite-size error rates for the transfer, a closed density for each stratum, or asymptotics for arbitrary moving tests of the entire integer partition.

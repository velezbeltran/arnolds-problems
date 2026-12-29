# [2002-8](../../../catalog/2002/2002-8.json) · Ordinary means by radial comparison

**29 December 2026 UTC · Candidate proof.** Fix a full reversal of $k\ge4$ positive blocks. Use the notation of [the main draft](../paper.tex) for a uniform composition of total $n$, the probabilities $T_n,C_n$ of transitivity and cyclicity, and $\alpha=p_1/\zeta(k)$, $\delta=(k-3)/(k+1)$. The four limits in its parity theorem hold also with $X^{-1}\sum_{n\le X}$ in place of logarithmic averaging. The first unresolved step is an individual fixed-total asymptotic within the parity classes. This argument extends the lead's loop and martingale method. It uses no radial invariance of a subsequential measure.

Take simultaneous vague limits along any subsequence after further extraction for the labelled states and residue measures of the draft, now **without averaging**, using
$$
 X^{-k}\sum_{a>0\,\text{integral},\ a\equiv v\ (2),\ T_{\pi,a}\,\text{transitive}}\delta_{a/X}.
$$
As in the draft the limiting densities $f_{\pi,v}$ are bounded by $2^{-k}$. At the reversal omit $\pi$. For every inverse loop product $D$ we have
$$
 f_{Dv}(Dx)=f_v(x)
$$
almost everywhere on the full positive cone by the exact integral bijection and unit determinant. Here and below matrices act on residue subscripts modulo two. By [DGZZ, Theorem 1.14 and Corollary 1.15, pp. 15–16](https://arxiv.org/pdf/1612.08374) and the single-band Möbius inversion in the draft, $\sum_v f_v=\alpha$ almost everywhere. Indeed use the same argument on every bounded rational box inside the cone, bounding the unrestricted count for dilates by $O_{\rm box}((X/b)^k)$ for scaling factor $b$. The only possible nonzero summands are indexed by the set $S$ of weight-one and weight-two vectors by the involution argument.

Write $A=I+e_k\sum_{l<k} e_l^t$, $L_i=I+e_i\sum_{l>i}e_l^t$, $P_i=I+e_k\sum_{l<i}e_l^t$ for $i<k$. Use the following families of inverse loops, $m\ge1$:
$$
 U_{k,m}=A^m,\qquad U_{i,m}=P_i L_i^m P_i^{-1} A.
$$
The latter repeats $m$ times the bottom-win loop after $i-1$ top wins and then completes the top-win loop. All $U_{i,m}$ are affine in $m$ with nonnegative intercept and slope, since $P_i^{-1}A$ is a nonnegative suffix. The generators $R_i=U_{i,m+1}U_{i,m}^{-1}$ act modulo two by adding the sum of all other coordinates to coordinate $i$. They connect all of $S$. Every inverse loop $D$ permutes $S$. To see this, take the nonempty set of residues attained by actual transitive compositions, nonempty by $\alpha>0$. It is contained in $S$ and invariant under all inverse loops, since the loops map it into itself injectively. It is then invariant under their inverses on the finite residue space, hence under every $R_i$. It equals $S$ by transitivity.

Let $\Delta$ be the positive unit simplex, $[x]=x/|x|_1$. For positive rational $b$ define
$$
 g_v(x)=b^{-1}\int_0^b f_v(tx)\,dt,\qquad x\in\Delta .
$$
Fix the positive loop $P$ from the draft. Almost every direction $x_0$ in its cylinder returns infinitely often to that cylinder by [Viana, Lemma 4.16, p. 136](https://w3.impa.br/~viana/out/ietf.pdf#page=136). Choose disjoint occurrences. The successive path atoms through $x_0$ shrink by column contraction as in the draft. Consequently for almost every such $x_0$ the mean of $|g_v-g_v(x_0)|^2$ on these atoms tends to zero simultaneously for every $b,v$. This follows by martingale convergence for $g_v$ and $g_v^2$, since the point is recovered by the atom centroids on the measurable shrinking event.

At the ends of the occurrences write $D=BP$ for the path product. Its column sums have bounded ratio uniformly in $B$. Pass to a subsequence constant modulo two, $D\equiv D_0$. For each **fixed** inverse loop $U$ the map $x\mapsto[DUx]$ has Jacobian $|DUx|_1^{-k}$, bounded below by a fixed positive multiple depending on $P,U$ of the relative volume of the $D$-atom. Indeed, if $M$ and $m_0$ bound the largest and smallest column sums of $D$, that volume is at most $m_0^{-k}$ while the Jacobian is at least $(M\max_j|Ue_j|_1)^{-k}$. Its image lies inside the $D$-atom. Thus in $L^2(\Delta)$ with uniform probability,
$$
 g_{DUz}([DUx])=b^{-1}\int_0^b f_z(tx/|DUx|_1)\,dt
 \longrightarrow g_{D_0Uz}(x_0).
$$
Here the formula holds almost everywhere by the full cone identity and Fubini.

Apply this for $U=U_{i,m}$ and $U'=U_{i,m+1}$. The ratio $|DU'x|_1/|DUx|_1$ lies in $[1,1+1/m]$ by the affine nonnegative formula. The two integrals average the same bounded function on initial intervals with endpoint ratio in this range. They differ by at most $2/m$. First let $D$ tend along the chosen sequence. Then take $z=U^{-1}v$ modulo two, giving
$$
 |g_{D_0v}(x_0)-g_{D_0R_i v}(x_0)|\le2/m .
$$
Now let $m\to\infty$. The estimates for fixed $U$ need no uniform distortion bound in $m$. Since $D_0$ permutes $S$, all the $g_v(x_0)$ for $v\in S$ are equal. Using all rational $b$ and differentiating indefinite integrals yields equality of all those $f_v$ almost everywhere in the full cone of $P$. Pulling back by $P$ gives equality on the entire orthant. Each therefore equals $\alpha/|S|$ there.

Integration on the open simplex of total below one, using unrestricted grid bounds near its boundary, gives
$$
 \sum_{n<X}\binom{n-1}{k-1}(-1)^nT_n\sim \delta\alpha X^k/k!.
$$
The unsigned version has $\alpha$ in place of $\delta\alpha$. Partial summation with the reciprocal binomial weight gives ordinary means $\delta\alpha$ and $\alpha$. For example replacing the binomial by $n^{k-1}/(k-1)!$ costs $O_k(X^{k-1})$ in the weighted sum, and partial summation of $cX^k/k+o(X^k)$ against $X^{1-k}$ gives $cX+o(X)$. Finally the draft's single-band divisor formula for $C_n$ has mean error $o(1)$. Each divisor $d$ contributes an ordinary mean bounded in magnitude by $d^{-k}$, with limit $d^{-k}\alpha$ for unsigned means or even $d$ and $d^{-k}\delta\alpha$ for signed means at odd $d$. Summing proves the other two limits.

## All finite moduli

The argument gives an ordinary mean on every fixed progression. For any integer $d\ge1$, let $S_d$ be the set of residues $x\in(\mathbb Z/d)^k$ with $\Omega x\ne0\bmod p$ for every prime $p\mid d$, and, when $2\mid d$, weight one or two modulo two. Here $(\Omega x)_i=\sum_{j>i}x_j-\sum_{j<i}x_j$. The limiting density for transitive lengths in any given residue class in the cone is $\alpha/|S_d|$ on $S_d$ and zero elsewhere. Indeed the restrictions are necessary by preservation of site residues and the involution argument. Every step of radial comparison applies unchanged provided the $R_i$ act transitively on $S_d$. Over the integers, $R_i=I+e_i\Omega_i$ for $i<k$, with $\Omega_i$ the $i$th row, and $R_k=I-e_k\Omega_k$. Inverting the last generator permits either sign.

Here is the transitivity proof. Powers of these shears add arbitrary multiples of $(\Omega x)_i$ to $x_i$, preserving the condition of being outside the kernel modulo each prime. Work first modulo an odd prime $p$, and take a vector of smallest support in an orbit. A singleton support already suffices. Otherwise $(\Omega x)_j$ must vanish at each supported $j$, since one could set its coordinate to zero. Restricted to the support in order, the entries alternate between $a$ and $-a$ by subtracting consecutive equations, and the support size must be odd, hence at least three. Pick an outside coordinate $i$ with $(\Omega x)_i\ne0$, and insert a nonzero value there. Now every old supported coordinate can be removed individually by a shear. At least two old consecutive support entries lie on the same side of $i$, contributing opposite nonzero amounts to $(\Omega x)_i$. Choose one whose removal keeps this sum nonzero, remove it, and then clear the new entry $i$. This contradicts minimality. All singleton vectors are connected since one may insert any nonzero value in a different coordinate and then erase the original one. Modulo two use the pair and singleton argument above.

Lift inductively from $p^s$ to $p^{s+1}$, $s\ge1$. First bring the given vector to $e_1$ modulo $p^s$. Write $H_i=I+e_i\Omega_i$. Applying $H_j^{p^s}$ for $j>1$ changes the vector by $-p^s e_j$ modulo $p^{s+1}$. Applying $H_2 H_1^{p^s} H_2^{-1}$ changes it by $p^s(e_1-e_2)$ because $H_2^{-1}e_1=e_1+e_2$. These directions span the full correction space and the changes add modulo $p^{s+1}$. Finally the Chinese remainder theorem on each shear exponent realizes the prime power actions independently. This proves the transitivity claim. The same attainable-set argument as for parity establishes invariance under every return loop without a classification of the full loop group.

Consequently, for each fixed $a\bmod d$,
$$
 \lim_{X\to\infty}\frac{d}{X}\sum_{n\le X,\ n\equiv a\ (d)} T_n
 =\alpha\, d\,\frac{\#\{x\in S_d:\sum x_i=a\pmod d\}}{|S_d|}
 =:A(d,a).
$$
The factor multiplying $\alpha$ is a product over primes dividing $d$, since lifting a specified sum introduces the same number of choices for each allowed residue modulo each prime. At $2$ the factor is $1+(-1)^a\delta$. At an odd prime $p$ the factor is $1$ for odd $k$, as the omitted alternating kernel line projects bijectively onto all sums. For even $k$ only zero is omitted, so the factor is $(1-p^{1-k}\mathbf1_{p\mid a})/(1-p^{-k})$.

For the cyclic probability the corresponding progression mean is
$$
 \sum_{b\ge1,\ g=\gcd(b,d),\ g\mid a}
 g b^{-k} A\big(d/g,(b/g)^{-1}(a/g)\big),
$$
interpreting the residue at modulus one as zero. Indeed put $n=bm$ in the single-band formula. The permitted $m$ form one progression modulo $d/g$ when $g\mid a$ and otherwise none. The weight tends to $b^{1-k}$ and the normalized count of allowed multiples has limit $g/b$. For fixed $d$ the bound $d b^{-k}$ gives dominated convergence. These conditional means do not establish fixed-total asymptotics.

### Simplified cyclic factors

The cyclic mean equals $p_1$ times a product over $p^s\Vert d$. Write $A_0,A_1$ for the local factors of $A/\alpha$ for units and multiples of $p$, respectively. Put $v=\min(v_p(a),s)$ and $z=p^{1-k}$. The factor at this prime is
$$
 (1-p^{-k})A_1\sum_{j=0}^{v-1}z^j+
 z^v\begin{cases}
 (1-p^{-k})A_0,&v<s,\\
 1,&v=s .
 \end{cases}
$$
Indeed the contribution from $v_p(b)=j$ in the divisor formula gains $p^{\min(j,s)}$, is excluded for $j>v$ if $v<s$, and no longer tests this prime when $j\ge s$. Extract the Euler product $\zeta(k)$ using absolute convergence. For even $k$ the odd-prime factors all simplify to one. For odd $k$ every odd-prime factor retains the displayed form with $A_0=A_1=1$. For both parities use $A_0=1-\delta,A_1=1+\delta$ at $2$. In particular even when odd-prime divisibility affects the transitive means it cancels in the cyclic means.

**Finite check.** The [independent script](../experiments/15-enumerate.py) generates the shear orbit of $e_1$ and compares membership and total residue frequencies by exact arithmetic against the allowed subset in all 27 cases $k=4,5,6,7$ with $2\le d\le12,9,6,4$ respectively. All 267,402 residue vectors passed. This tests the orbit and local transitive factors only. It provides no quantitative estimate of convergence.

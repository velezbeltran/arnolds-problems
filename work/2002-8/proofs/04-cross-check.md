# [2002-8](../../../catalog/2002/2002-8.json) · Cross-check of bands and tightness

**Independent audit and candidate strengthening, 2026-12-29 UTC.** Fix a nonidentity output order on \(k\) blocks, preserve internal order and sample positive ordered compositions uniformly at each total \(n\), as on pp. 144 and 626. I checked the higher-rank arguments in [the draft](../paper.tex), [reversal chains](../attempts/13-gap-chains.md) and [cycle tails](../attempts/13-cycle-tail.md). I found no failure of their stated bounds. Here is a direct proof of \(\Pr(M\le L)\ll_k L/n\) and hence \(\Pr(H\ge R)\ll_k 1/R\) for rank at least four without isolated blocks. It combines the team's circuit coordinates with a shortest-band choice. This refinement awaits independent review. No computational test is used. The higher-rank macroscopic row law remains undetermined.

## Checks

* In the short-cycle proof, if \(\Omega b=0\) for nonnegative visits, the weighted inversion sum forces the support to contain no inversion. An exterior vertex cannot invert across this support in both directions by transitivity of the ordering. Thus every supported vertex is isolated. For the primitive normal, its common residue modulo the gcd of differences is invertible. Eliminating the two extreme coordinates puts precisely the modulus \(B/g\) in the remaining congruence, and joint coprimality with that modulus suffices for surjectivity.
* The strip construction cuts precisely at the noncyclic gaps. Internal gaps and their inverse images are internal, so each strip maps onto a whole strip. At a terminal gap before block \(h\) the left side continues after \(h-1\), hence before \(h-2\) for reversals with cyclic indices. The shift by two joins all labels at odd \(k\), and the seam joins both parity classes at even \(k\). The signed bipartite incidence rank and the extra bridge equation in 13 therefore hold. In the equal-pair bridge count, dependence would force \(m_l=n\delta_l\) outside that pair, impossible with positive widths summing to at most \(n\). For two bands a common height divides 1, also impossible. The seam fixes the site labelling after reconstruction, including for width-one strips.
* Equal visit vectors give coincident itineraries from the respective smallest sites. All intermediate gaps then avoid every cut, so the cycles belong to one band. Replicating selected cycles in multiplicities between 0 and \(p-1\) preserves these distinct visit types. Divisibility of all resulting lengths by \(p\) forces each type multiplicity divisible by \(p\) by compression. This checks independence modulo each prime. Restricting to two cycles gives the claimed isotropy by net displacement. In particular \(h\le k-\operatorname{rank}(\Omega)/2\) for \(h\) bands.
* Both area counts in 13-cycle-tail Case I work, including the additive one in the congruence count. For Case II with two Hamiltonian circuits using \(h+1\) edges, the \(h-1\) shared edges force the remaining tail and head, so the different edges are parallel. For each successive pair of bands start both boundary lists at the same specified chain. There are at most two chains and their lengths agree on the two sides, so horizontal passage preserves phase up to translation. It commutes with the block permutation even at chain ends. A power of horizontal successor has its wrap at an input cut since it cannot split a block. This indeed forces a cyclic shift of the block list.

## Direct shortest-band estimate

Discard fixed points at cost \(O_k(1/n)\) by the nonzero displacement forms. For the remaining data use the circulation on bands with \(k\) edges, one per chain. The positive flow decomposes into simple directed circuits by successive minimum subtraction. Each step kills an edge permanently, giving independent indicators. Exactly one circuit uses the seam, with coefficient one. Write \(S_0\) for its vertices and \(S_1,\ldots,S_d\) for the others, with coefficients \(x_j\ge1\). The connected graph has circulation dimension \(k-h+1\). Thus \(1\le d\le D=k-h\), with \(D\ge2\) by isotropy. Each band occurs on a nonseam circuit since \(q_l\ge2\). Put
\[
 q_l=\mathbf1_{l\in S_0}+\sum_{j\ge1:l\in S_j}x_j,\qquad
 W_j=\sum_{l\in S_j}m_l,\qquad n=W_0+\sum_{j\ge1}W_jx_j .
\]
At fixed combinatorial data, widths and coefficients there are at most \(\prod_l q_l\) twists by phase reconstruction. All choices of combinatorial data and circuit lists cost a bounded factor.

Choose a shortest band \(i\), with \(Q=q_i\le L\). In particular \(\sum_l m_l\le n/Q\). If every nonseam circuit visits \(i\), on a dyadic shell \(V\le Q<2V\) every height is at most \(1+Q\), each width at most \(n/V\), and every coefficient at most \(2V\). Area fixes the last coefficient. The normalized count is
\[
 \ll_k (n/V)^h V^{d-1} V^h/n^{k-1}\le (V/n)^{D-1}.
\]
Summing over \(V\le L\) costs \(O_k(L/n)\).

Otherwise choose a nonseam circuit \(j\) avoiding \(i\) and one \(b\) containing it. Let \(A\) be the union of all nonseam circuits avoiding \(i\). Fix the widths in \(A\). For each \(Q\le L\) with \(QW_j\le n\), each other width except \(m_i\) outside \(A\) has at most \(n/Q\) choices and twist at most \(1+Q\), since every contributing nonseam circuit visits \(i\). Inside \(A\) twists cost at most \(n/m_l\) per band. Choose all coefficients except \(x_b,x_j\), at most \(n\) choices each, improved to \(n/W_c\) for each other circuit \(c\) avoiding \(i\). The height \(Q\) fixes \(x_b\), independently of \(x_j,m_i\). The residual area equation becomes
\[
 Qm_i+W_jx_j=N .
\]
The number of positive solutions is at most \(1+n\gcd(Q,W_j)/(QW_j)\), at most twice its second term. The twist \(Q\) cancels the first denominator. Summing over \(Q\le L\) uses \(\sum_{Q\le L}\gcd(Q,W_j)\le L\tau(W_j)\) by summing divisors. The normalized count at fixed widths in \(A\) is therefore at most
\[
 C_k\,\frac L n\,
 \frac{\tau(W_j)}{\prod_{c\ge1:\ i\notin S_c} W_c}
 \prod_{l\in A}m_l^{-1},
\]
using \(h+d\le k\). This is summable uniformly. Indeed \(\tau(W_j)\le2\sqrt{W_j}\) and the product of the square roots of the denominator weights dominates \(\prod_{l\in A}m_l^{1/(2k)}\) by geometric means. This proves the claimed shortest-cycle bound. Finally \(MH\le n\) gives the row tail. Compactness of mass-one partitions of bounded row count in \(\ell^1\) then proves tightness and almost sure finiteness of the partition under any subsequential limit.
